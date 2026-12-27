-- fires every event at a copy of the mod with a fake game, and lists what he says
local function world(st, credits)
  local W = { t = 0, said = {}, asked = {}, on = {}, every = {}, credits = credits or 1000, dock = nil, hull = true }
  local g = {
    on = function(e, f) W.on[e] = W.on[e] or {} table.insert(W.on[e], f) end,
    every = function(s, f) table.insert(W.every, f) end,
    time = function() return W.t end, credits = function() return W.credits end,
    ship = function() return W.hull and { id = 1, docked_at = W.dock } or nil end,
    sector = function(id) return { id = id, capital = id == 1 } end,
    factions = function() return { {id="Helion",kind="core"},{id="Varda",kind="core"},{id="Orion",kind="core"},{id="Caldera",kind="core"},{id="Meridian",kind="core"},{id="Ashen",kind="pirate"},{id="BlackComet",kind="pirate"},{id="RedJackals",kind="pirate"},{id="Axiom",kind="alien"},{id="PlayerRealm",kind="player_realm"} } end,
    table = function(_, id) return { class = id } end,
    comms = function(c) assert(c.text and c.voice) table.insert(W.said, c.voice:match("Radio/(.+)_%d+%.wav")) return true end,
    dialog = function(c) assert(c.text and c.voice and #c.choices <= 4) table.insert(W.said, "?" .. c.voice:match("Radio/(.+)_%d+%.wav")) W.open = c return 1 end,
  }
  local env = setmetatable({ game = g, store = st, LINES = LINES }, { __index = _G })
  assert(load(MAIN, "main", "t", env))()
  function W.fire(e, ev) for _, f in ipairs(W.on[e] or {}) do f(ev or {}) end end
  function W.run(s) for _ = 1, s // 10 do W.t = W.t + 10 for _, f in ipairs(W.every) do f() end end end
  function W.answer(n) local c = W.open W.open = nil c.on_choice{ choice = n } end
  return W
end
local bad = 0
local function eq(name, got, want) if got ~= want then bad = bad + 1 FAILS = (FAILS or "") .. "\n" .. (name .. ": " .. tostring(got) .. " / " .. tostring(want)) end end
local function base(m) return { met = true, asked = true, mode = m or "lots", callin_at = 1e9, wars_seen = 0 } end
local CASES = {
 {"war_declared",{a="Orion",b="Helion"},"war_helion_orion"},{"war_declared",{a="X",b="Y"},"war_other"},{"peace",{a="Orion",b="Helion"},"peace"},
 {"sector_owner_changed",{new="Varda"},"sector_varda"},{"sector_owner_changed",{new="Ashen"},"sector_pirate"},{"sector_owner_changed",{new="Axiom"},"sector_monster"},
 {"sector_owner_changed",{new="PlayerRealm"},"sector_yours"},{"sector_owner_changed",{new="Varda",old="PlayerRealm"},"sector_lost_yours"},{"sector_owner_changed",{old="Varda"},""},
 {"station_captured",{new="Varda",old="Orion"},"station_captured"},{"station_captured",{new="Player",old="Orion"},"station_captured_yours"},{"station_captured",{new="Varda",old="Player"},"station_lost_yours"},
 {"station_destroyed",{owner="Orion"},"station_destroyed"},{"station_destroyed",{owner="Player"},"station_destroyed_yours"},
 {"ship_destroyed",{player_ship=true,owner="Player",class="F"},"you_died"},{"ship_destroyed",{by_player=true,owner="Ashen",class="F"},"kill_first"},{"ship_destroyed",{owner="Ashen",class="F"},""},{"ship_destroyed",{by_player=true,owner="Ashen",class="F",seat=1},""},
 {"ship_captured",{},"ship_captured"},{"mission_completed",{},"mission_done"},{"mission_failed",{},"mission_failed"},{"level_up",{},"level_up"},{"promoted",{},"promoted"},{"demoted",{},"demoted"},{"enlisted",{},"enlisted"},{"discharged",{},"discharged"},{"satellite_lost",{},"satellite_lost"},
 {"boarded",{won=false},"boarding_lost"},{"boarded",{won=true},""},{"sold",{total=3e5},"big_sale"},{"sold",{total=3e3},""},{"payday",{credits=10},"broke"},
 {"sector_entered",{owner="Ashen",sector=2},"enter_pirate"},{"sector_entered",{owner="Axiom",sector=2},"enter_monster"},{"sector_entered",{owner="Helion",sector=1},"enter_capital"},{"sector_entered",{owner="Helion",sector=2},""},
}
local parts = {}
parts[1] = function() for i, c in ipairs(CASES) do if i <= 18 then local W = world(base()) W.fire("start", { reload = true }) W.run(100) W.fire(c[1], c[2]) W.run(20) eq(c[1] .. i, table.concat(W.said, ","), c[3]) end end end
parts[2] = function() for i, c in ipairs(CASES) do if i > 18 then local W = world(base()) W.fire("start", { reload = true }) W.run(100) W.fire(c[1], c[2]) W.run(20) eq(c[1] .. i, table.concat(W.said, ","), c[3]) end end end
parts[3] = function()
  local s = base() local W = world(s) W.fire("start", { reload = true }) W.run(100)
  for i = 1, 100 do W.t = W.t + 100 W.fire("ship_destroyed", { by_player = true, owner = "Ashen", class = i == 30 and "Battleship" or "F" }) W.run(10) end
  print("100 kills: " .. table.concat(W.said, " "))
end
parts[4] = function()
  local s = {} local W = world(s, 5e6) W.fire("start", { new_game = false }) W.run(40) eq("intro", table.concat(W.said, ","), "intro")
  W.run(100) eq("ask", W.said[2], "?how_often") W.fire("peace", {}) W.run(60) eq("waits", #W.said, 2) W.answer(3) eq("off", W.said[3], "set_off") eq("mode", s.mode, "off")
  W.fire("war_declared", { a = "Helion", b = "Orion" }) W.run(3000) eq("silent when off", #W.said, 3)
  local V = world(s) V.t = W.t V.fire("start", { new_game = false }) V.run(60) eq("again", V.said[1], "?ask_again") V.answer(4) eq("never", s.never, true) V.run(500) eq("never2", #V.said, 1)
  local U = world(s) U.fire("start", {}) U.run(500) eq("never3", #U.said, 0)
end
parts[5] = function()
  local W = world(base("news")) W.fire("start", { reload = true }) W.run(100) W.fire("level_up") W.run(2000) eq("news only", #W.said, 0) W.fire("peace") W.run(20) eq("news", #W.said, 1)
  W = world(base()) W.fire("start", { reload = true }) W.run(100) W.dock = 4 W.fire("peace") W.run(300) eq("docked", #W.said, 0) W.dock = nil W.run(10) eq("undocked", W.said[1], "peace")
  W = world(base()) W.fire("start", { reload = true }) W.run(100) W.dock = 4 W.fire("peace") W.run(1000) W.dock = nil W.run(10) eq("stale", W.said[1] == "peace", false)
  W = world(base()) W.fire("start", { reload = true }) W.run(100) W.fire("damaged", { hull = 50 }) W.fire("peace") W.run(10) eq("under fire", #W.said, 0) W.run(20) eq("after fire", #W.said, 1)
  W = world(base()) W.fire("start", { reload = true }) W.run(100) W.credits = 2e6 W.run(20) eq("rich", W.said[1], "rich_1m") W.credits = 2e7 W.run(200) eq("rich10", W.said[2], "rich_10m")
  W = world(base()) W.fire("start", {}) W.run(60) eq("back", W.said[1], "welcome_back")
end
parts[6] = function()
  local s = base() s.callin_at = 1500 local W = world(s) W.fire("start", {})
  for _ = 1, 60 do W.run(100) if W.open then W.answer(2) end end
  print("100 quiet minutes: " .. table.concat(W.said, " "))
end
local n = 0
game.every(1, function() n = n + 1 if parts[n] then parts[n]() elseif n == #parts + 1 then print("selftest done, failures: " .. bad .. (FAILS or "")) end end)
