-- Radio Free Haven: Captain Crosstalk, a pirate DJ, talks about the wars, the map and the player's own luck.
-- He only talks: nothing here touches credits, standing, ships or the galaxy. lines.lua holds what he says.

local GAP = 75             -- game seconds between two broadcasts at least
local BANTER = { 480, 840 } -- quiet game seconds before he fills the silence
local CALLIN_GAP = 2700    -- game seconds between two call-ins
local FIGHT_QUIET = 20     -- he holds his tongue this long after the player's ship was hit
local BIG_SALE = 250000
local BROKE = 5000

local MINE = { Player = true, PlayerRealm = true }
local BIG = { Battleship = true, CapitalShip = true }

-- prio: the higher goes first; ttl: old news is dropped after this many seconds; cool: seconds before the same subject comes again;
-- news: also heard in "just the big news"
local KIND = {
  you   = { prio = 5, ttl = 400, cool = 60, news = true },
  war   = { prio = 4, ttl = 900, cool = 0, news = true },
  yours = { prio = 4, ttl = 600, cool = 120, news = true },
  world = { prio = 3, ttl = 400, cool = 900, news = true },
  feat  = { prio = 3, ttl = 300, cool = 0 },
  life  = { prio = 2, ttl = 200, cool = 900 },
  place = { prio = 1, ttl = 60, cool = 2400 },
}

local queue = {}      -- waiting broadcasts; not saved: old news is no news
local next_at = 0     -- game time of the next broadcast at the earliest
local talking = false -- a question of his is open
local last_hit = -1000
local banter_at = 0

local function now() return game.time() end
local function mode() return store.mode or "lots" end

local function pick(cue)
  local lines = LINES[cue]
  if not lines then return end
  -- every line once before any comes again
  store.heard = store.heard or {}
  local heard = store.heard[cue] or {}
  local fresh = {}
  for i = 1, #lines do
    if not heard["l" .. i] then fresh[#fresh + 1] = i end
  end
  if #fresh == 0 then
    heard = { last = heard.last }
    for i = 1, #lines do
      if i ~= heard.last or #lines == 1 then fresh[#fresh + 1] = i end
    end
  end
  local i = fresh[math.random(#fresh)]
  heard["l" .. i], heard.last = true, i
  store.heard[cue] = heard
  return lines[i][1], lines[i][2]
end

local function call(cue)
  local text, voice = pick(cue)
  if not text then return end
  return { text = text, voice = voice, name = "Captain Crosstalk", face = "Crosstalk", role = "dispatch", female = false, stance = "friendly" }
end

local function spoke()
  next_at = now() + GAP
  banter_at = now() + math.random(BANTER[1], BANTER[2])
end

local function say(cue)
  local c = call(cue)
  if c and game.comms(c) then spoke() return true end
end

local function ask(cue, choices, on_choice)
  local c = call(cue)
  if not c then return end
  c.choices, c.seconds = choices, 30
  c.on_choice = function(ev)
    talking = false
    spoke()
    on_choice(ev.choice)
  end
  if game.dialog(c) then talking = true return true end
end

-- a subject for the next free moment
local function air(cue, kind, subject)
  local k = KIND[kind]
  if mode() == "off" or (mode() == "news" and not k.news) or not LINES[cue] then return end
  store.cool = store.cool or {}
  subject = subject or cue
  if (store.cool[subject] or 0) > now() then return end
  store.cool[subject] = now() + k.cool
  for _, q in ipairs(queue) do
    if q.cue == cue then return end
  end
  queue[#queue + 1] = { cue = cue, prio = k.prio, till = now() + k.ttl }
end

local function kind_of(id)
  for _, f in ipairs(game.factions()) do
    if f.id == id then return f.kind end
  end
end

local function other_seat(ev) return ev.seat and ev.seat ~= 0 end -- a guest's doings in a shared galaxy

-- ---- the wars and the map ----

game.on("war_declared", function(ev)
  local cue = "war_" .. ev.a .. "_" .. ev.b
  if not LINES[cue] then cue = "war_" .. ev.b .. "_" .. ev.a end
  if not LINES[cue] then cue = "war_other" end
  air(cue, "war")
  store.wars_seen = (store.wars_seen or 0) + 1
end)

game.on("peace", function() air("peace", "war") end)

game.on("sector_owner_changed", function(ev)
  if MINE[ev.new] then return air("sector_yours", "yours") end
  if MINE[ev.old] then return air("sector_lost_yours", "yours") end
  if not ev.new then return end
  local kind = kind_of(ev.new)
  if kind == "pirate" then air("sector_pirate", "world")
  elseif kind == "alien" then air("sector_monster", "world")
  else air("sector_" .. ev.new, "world") end
end)

game.on("station_captured", function(ev)
  if MINE[ev.new] and MINE[ev.old] then return end
  if MINE[ev.new] then air("station_captured_yours", "yours")
  elseif MINE[ev.old] then air("station_lost_yours", "yours")
  else air("station_captured", "world") end
end)

game.on("station_destroyed", function(ev)
  if MINE[ev.owner] then air("station_destroyed_yours", "yours") else air("station_destroyed", "world") end
end)

-- ---- the player's wins and losses ----

game.on("ship_destroyed", function(ev)
  if other_seat(ev) then return end
  if ev.player_ship then
    queue = {}
    return air("you_died", "you")
  end
  if not ev.by_player or MINE[ev.owner] then return end
  store.kills = (store.kills or 0) + 1
  if store.kills == 1 then return air("kill_first", "feat") end
  if LINES["streak_" .. store.kills] then return air("streak_" .. store.kills, "feat") end
  local row = game.table("ship_classes", ev.class)
  if row and BIG[row.class] then return air("kill_big", "life") end
  if LINES["kill_" .. ev.owner] then return air("kill_" .. ev.owner, "life") end
  if kind_of(ev.owner) == "alien" then air("kill_monster", "life") end
end)

game.on("damaged", function(ev) if not other_seat(ev) then last_hit = now() end end)

local function mine(event, cue, kind)
  game.on(event, function(ev) if not other_seat(ev) then air(cue, kind) end end)
end
mine("ship_captured", "ship_captured", "yours")
mine("mission_completed", "mission_done", "life")
mine("mission_failed", "mission_failed", "life")
mine("level_up", "level_up", "life")
mine("promoted", "promoted", "feat")
mine("demoted", "demoted", "feat")
mine("enlisted", "enlisted", "feat")
mine("discharged", "discharged", "feat")
mine("satellite_lost", "satellite_lost", "life")

game.on("boarded", function(ev) if not other_seat(ev) and not ev.won then air("boarding_lost", "life") end end)
game.on("sold", function(ev) if not other_seat(ev) and ev.total >= BIG_SALE then air("big_sale", "life") end end)
game.on("payday", function(ev) if ev.credits < BROKE then air("broke", "life") end end)

game.on("sector_entered", function(ev)
  if other_seat(ev) or not ev.owner or MINE[ev.owner] then return end
  local kind = kind_of(ev.owner)
  if kind == "pirate" then air("enter_pirate", "place")
  elseif kind == "alien" then air("enter_monster", "place")
  else
    local s = game.sector(ev.sector)
    if s and s.capital then air("enter_capital", "place") end
  end
end)

-- another mod may put one of his lines on the air: game.emit("rfh.air", { cue = "peace" })
game.on("mod:rfh.air", function(ev) if type(ev.cue) == "string" then air(ev.cue, "war", "mod:" .. ev.cue) end end)

-- ---- his questions ----

local function ask_how_often()
  return ask("how_often", { "Lots!", "Just the big news", "Turn it off" }, function(n)
    store.asked = true
    if n == 0 then return end
    store.mode = ({ "lots", "news", "off" })[n]
    say(({ "set_lots", "set_news", "set_off" })[n])
  end)
end

local function ask_again()
  return ask("ask_again", { "Turn it on", "Just the big news", "Not now", "Never ask again" }, function(n)
    if n == 1 or n == 2 then
      store.mode = ({ "lots", "news" })[n]
      say(({ "set_lots", "set_news" })[n])
    elseif n == 4 then store.never = true end
  end)
end

local function call_in()
  local war = (store.wars_seen or 0) > (store.wars_asked or 0)
  local cue = war and "callin_war" or "callin_song"
  local choices = war and { "The side with more ships", "Nobody", "The arms dealers" } or { "The fast one", "The slow one", "The illegal one" }
  store.callin_at = now() + CALLIN_GAP
  if war then store.wars_asked = store.wars_seen end
  return ask(cue, choices, function(n) if n > 0 then say(cue .. "_" .. n) end end)
end

-- ---- the show ----

local intro, again = false, false

game.on("start", function(ev)
  next_at, banter_at = now() + 20, now() + math.random(BANTER[1], BANTER[2])
  if ev.reload and store.met then return end
  if not store.met then
    intro = true
    store.callin_at = now() + 1500
    -- an old save: what was reached before the radio came is no news
    store.rich1, store.rich10 = game.credits() >= 1e6, game.credits() >= 1e7
  elseif mode() == "off" then again = not store.never
  else air("welcome_back", "feat") end
end)

local function money()
  if not store.rich10 and game.credits() >= 1e7 then
    store.rich1, store.rich10 = true, true
    air("rich_10m", "feat")
  elseif not store.rich1 and game.credits() >= 1e6 then
    store.rich1 = true
    air("rich_1m", "feat")
  end
end

game.every(2, function()
  local t = now()
  local ship = game.ship()
  if talking or t < next_at or not ship or ship.docked_at or t - last_hit < FIGHT_QUIET then return end
  if intro then
    if say("intro") then intro, store.met, next_at = false, true, t + 60 end
    return
  end
  if again then again = false ask_again() return end
  if mode() == "off" then return end
  if not store.asked then ask_how_often() return end
  money()
  local best
  for i = #queue, 1, -1 do
    if queue[i].till < t then table.remove(queue, i)
    elseif not best or queue[i].prio >= queue[best].prio then best = i end
  end
  if best then
    if say(queue[best].cue) then table.remove(queue, best) end
    return
  end
  if mode() ~= "lots" or t < banter_at then return end
  if t >= (store.callin_at or 0) then call_in()
  else
    store.banter = (store.banter or 0) + 1
    say(store.banter % 4 == 0 and "station_id" or "banter")
  end
end)
