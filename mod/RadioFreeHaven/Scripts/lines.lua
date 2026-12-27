-- Written by tools/voice.py from tools/lines.json: what the DJ says, and the recording of it.
LINES = {
 intro = {
  { "You found the frequency! This is Radio Free Haven, and I'm Captain Crosstalk. No license, no sponsors we'd admit to, no fixed address. Fly safe, and keep the dial right here.", "Sounds/Radio/intro_1.wav" },
 },
 welcome_back = {
  { "And our favorite listener is back in the chair! Captain Crosstalk, Radio Free Haven. You missed nothing. That is a lie, but a kind one.", "Sounds/Radio/welcome_back_1.wav" },
  { "Welcome back to Radio Free Haven. We kept your seat warm. Gus sat in it. I'm sorry.", "Sounds/Radio/welcome_back_2.wav" },
  { "There you are! The galaxy got quiet without you. I hated it. This is Captain Crosstalk, and we are live.", "Sounds/Radio/welcome_back_3.wav" },
 },
 station_id = {
  { "This is Radio Free Haven, broadcasting from a place we will be leaving very shortly.", "Sounds/Radio/station_id_1.wav" },
  { "Radio Free Haven. If you can hear this, you're too close to the transmitter. If you can't, disregard.", "Sounds/Radio/station_id_2.wav" },
  { "You're tuned to Radio Free Haven, the only station with a bounty on its antenna.", "Sounds/Radio/station_id_3.wav" },
  { "Radio Free Haven. All of the news, some of the facts. I'm Captain Crosstalk.", "Sounds/Radio/station_id_4.wav" },
 },
 war_Helion_Varda = {
  { "Breaking news! Helion and Varda are at war. The poets against the parade ground. Haulers, find another road. Varda does not aim around you.", "Sounds/Radio/war_helion_varda_1.wav" },
 },
 war_Helion_Orion = {
  { "Breaking news! Helion and Orion are at war. Two republics who agree on everything except who said it first. Mind the crossfire.", "Sounds/Radio/war_helion_orion_1.wav" },
 },
 war_Helion_Caldera = {
  { "Breaking news! Helion and Caldera are shooting. Helion says it's about principle. Caldera has already sent them an invoice for it.", "Sounds/Radio/war_helion_caldera_1.wav" },
 },
 war_Helion_Meridian = {
  { "Breaking news! Helion and Meridian are at war. The sun worshippers against the gardeners. You'd think those two would get along.", "Sounds/Radio/war_helion_meridian_1.wav" },
 },
 war_Varda_Orion = {
  { "Breaking news! Varda and Orion are at war. One side can't stop marching and the other can't stop voting. Gun prices are up, my friends.", "Sounds/Radio/war_varda_orion_1.wav" },
 },
 war_Varda_Caldera = {
  { "Breaking news! Varda and Caldera are at war. The biggest fleet in space against the people who built it. Awkward.", "Sounds/Radio/war_varda_caldera_1.wav" },
 },
 war_Varda_Meridian = {
  { "Breaking news! Varda has gone to war with Meridian. Warships against orchards. Do not bet on the orchards being harmless.", "Sounds/Radio/war_varda_meridian_1.wav" },
 },
 war_Orion_Caldera = {
  { "Breaking news! Orion and Caldera are at war. Free worlds against paid ones. Both sides owe me money, so I'm staying neutral.", "Sounds/Radio/war_orion_caldera_1.wav" },
 },
 war_Orion_Meridian = {
  { "Breaking news! Orion and Meridian are at war. Somebody insulted somebody's tomatoes, and here we are. Fly careful out there.", "Sounds/Radio/war_orion_meridian_1.wav" },
 },
 war_Caldera_Meridian = {
  { "Breaking news! Caldera and Meridian are at war. Smokestacks versus sunflowers. If you're hauling food, name your price.", "Sounds/Radio/war_caldera_meridian_1.wav" },
 },
 war_other = {
  { "Breaking news! We have ourselves a brand new war. Check your map, check your shields, and check who you're friends with.", "Sounds/Radio/war_other_1.wav" },
 },
 peace = {
  { "Put your guns down, it's peace! Two great powers just signed a treaty. I give it a month, and I'm an optimist.", "Sounds/Radio/peace_1.wav" },
  { "Peace has broken out! Admirals are weeping. Arms dealers are weeping louder. Radio Free Haven sends its condolences.", "Sounds/Radio/peace_2.wav" },
  { "The shooting stopped, folks. They shook hands and everything. If you were fighting in that war, somebody should really go and tell you.", "Sounds/Radio/peace_3.wav" },
 },
 sector_Helion = {
  { "Helion just raised its flag over a new sector. Expect sunshine, science, and a great deal of paperwork.", "Sounds/Radio/sector_helion_1.wav" },
  { "Another sector goes to Helion. They'll have a library up by morning, and a customs office by lunch.", "Sounds/Radio/sector_helion_2.wav" },
 },
 sector_Varda = {
  { "Varda just took a sector. If you live there, stand up straight. If you smuggle there, stand up and run.", "Sounds/Radio/sector_varda_1.wav" },
  { "The Dominion rolls on! Another sector under Varda's boot. They've already banned this station. We're honored.", "Sounds/Radio/sector_varda_2.wav" },
 },
 sector_Orion = {
  { "Orion has taken a sector! The locals get freedom, a vote, and an argument about the vote.", "Sounds/Radio/sector_orion_1.wav" },
  { "Chalk up a sector for the Free Worlds. The victory party has already split into three smaller parties.", "Sounds/Radio/sector_orion_2.wav" },
 },
 sector_Caldera = {
  { "Caldera just acquired a sector. That's their word. Acquired. The air there now comes with a monthly fee.", "Sounds/Radio/sector_caldera_1.wav" },
  { "Another sector goes to the Syndicate. Everything in it is for sale, including the sign that says so.", "Sounds/Radio/sector_caldera_2.wav" },
 },
 sector_Meridian = {
  { "Meridian has a new sector. Lovely people. They'll plant a garden on the wreckage, and they'll mean it.", "Sounds/Radio/sector_meridian_1.wav" },
  { "The Union grows, and I mean that literally. A new sector for Meridian. Mind the seedlings.", "Sounds/Radio/sector_meridian_2.wav" },
 },
 sector_pirate = {
  { "Pirates just took a whole sector! I'm a journalist, so I'm not cheering. Gus is cheering. Gus, stop cheering.", "Sounds/Radio/sector_pirate_1.wav" },
  { "A sector has fallen to the clans. Prices there are now whatever the man with the gun says they are.", "Sounds/Radio/sector_pirate_2.wav" },
 },
 sector_monster = {
  { "We just lost a sector to something that doesn't take calls. Stay out of there. This is not a bit, folks. Stay out.", "Sounds/Radio/sector_monster_1.wav" },
  { "A sector's gone dark. No people left on that side of the gate. If you've got family out that way, go and get them.", "Sounds/Radio/sector_monster_2.wav" },
 },
 sector_yours = {
  { "Hold everything! That new flag on the map belongs to our own listener! You own a sector! Do we get a tax break? We should talk about a tax break.", "Sounds/Radio/sector_yours_1.wav" },
  { "Our favorite pilot just claimed a sector. Remember the little people. Specifically, remember the one with the microphone.", "Sounds/Radio/sector_yours_2.wav" },
 },
 sector_lost_yours = {
  { "This one hurts. Our listener just lost a sector. Pour something strong, count your ships, and go take it back.", "Sounds/Radio/sector_lost_yours_1.wav" },
 },
 station_captured = {
  { "A station just changed hands. New owners, same terrible coffee.", "Sounds/Radio/station_captured_1.wav" },
  { "Word is that a station got taken. Boarders in the front, managers out the back.", "Sounds/Radio/station_captured_2.wav" },
  { "Somebody just captured a station. If you had cargo in there, it's a donation now.", "Sounds/Radio/station_captured_3.wav" },
 },
 station_captured_yours = {
  { "You took a station? You took a station! Ladies and gentlemen, our listener has stolen a building!", "Sounds/Radio/station_captured_yours_1.wav" },
  { "That station is yours now, pilot. Change the locks. Then change them again. I know people.", "Sounds/Radio/station_captured_yours_2.wav" },
 },
 station_lost_yours = {
  { "Bad news, pilot. Somebody just took one of your stations. I'd say something comforting, but I'd rather you got angry.", "Sounds/Radio/station_lost_yours_1.wav" },
  { "They took your station, friend. Your chairs, your docks, your little plants. Go get your plants back.", "Sounds/Radio/station_lost_yours_2.wav" },
 },
 station_destroyed = {
  { "We've lost a station, folks. The whole thing. A moment of quiet, please. Alright. Watch out for the debris.", "Sounds/Radio/station_destroyed_1.wav" },
  { "A station just went up. If you're nearby with an empty hold, there may be people out there. Look for them first.", "Sounds/Radio/station_destroyed_2.wav" },
 },
 station_destroyed_yours = {
  { "Pilot, I'm sorry. One of your stations is gone. This next minute of static is for you.", "Sounds/Radio/station_destroyed_yours_1.wav" },
  { "They burned your station down. I've got no joke for that one. Build it bigger.", "Sounds/Radio/station_destroyed_yours_2.wav" },
 },
 you_died = {
  { "And our listener has exploded! They're fine. They're in a pod. The ship is in several places at once.", "Sounds/Radio/you_died_1.wav" },
  { "Ooh. That was your ship, wasn't it? I'll read the names of the parts at the top of the hour.", "Sounds/Radio/you_died_2.wav" },
  { "Friends, we've lost a ship. The pilot is alive, embarrassed, and in need of a loan.", "Sounds/Radio/you_died_3.wav" },
  { "Well, that's one way to stop paying upkeep. Shake it off, pilot. Everybody in Haven has blown up at least twice.", "Sounds/Radio/you_died_4.wav" },
  { "Rest in pieces, little ship. Pilot, get another one. The show needs you.", "Sounds/Radio/you_died_5.wav" },
 },
 kill_first = {
  { "First blood of the broadcast! Our listener just put somebody out of business. Permanently, by the look of it.", "Sounds/Radio/kill_first_1.wav" },
 },
 kill_big = {
  { "Did you all see that? Somebody just dropped a capital ship! That was a whole town with engines on it!", "Sounds/Radio/kill_big_1.wav" },
  { "A giant is down! Our listener just cracked a capital hull. Gus is updating the wall. We have a wall.", "Sounds/Radio/kill_big_2.wav" },
  { "Timber! That big one took years to build, pilot. You took it apart in one afternoon.", "Sounds/Radio/kill_big_3.wav" },
 },
 kill_Ashen = {
  { "One less Ashen Reaver on the road. Haulers, buy that pilot a drink. Reavers, please stop writing to me.", "Sounds/Radio/kill_ashen_1.wav" },
  { "That was an Ashen ship. Was. Rusted right through, if you ask me. You basically recycled it.", "Sounds/Radio/kill_ashen_2.wav" },
 },
 kill_BlackComet = {
  { "Black Comet just lost one. Now, I know some of those boys. That one owed me for a carburetor.", "Sounds/Radio/kill_blackcomet_1.wav" },
  { "You got a Black Comet! They strike fast from the dark. You struck faster. Simple as that.", "Sounds/Radio/kill_blackcomet_2.wav" },
 },
 kill_RedJackals = {
  { "A Red Jackal goes down! They hunt in packs, so do count again before you celebrate.", "Sounds/Radio/kill_redjackals_1.wav" },
  { "That's a Jackal for our listener. The rest of the pack just remembered an appointment elsewhere.", "Sounds/Radio/kill_redjackals_2.wav" },
 },
 kill_monster = {
  { "You killed one of those things? Good. From everybody on every side of every war, good.", "Sounds/Radio/kill_monster_1.wav" },
  { "Whatever that was, it isn't anymore. Nice shooting, pilot. That one was for all of us.", "Sounds/Radio/kill_monster_2.wav" },
 },
 streak_10 = {
  { "That's ten, folks! Ten kills for our listener. I'd give out a prize, but the prize budget is a sandwich.", "Sounds/Radio/streak_10_1.wav" },
 },
 streak_25 = {
  { "Twenty five kills! Somewhere, an insurance company just said your name out loud.", "Sounds/Radio/streak_25_1.wav" },
 },
 streak_50 = {
  { "Fifty! Fifty ships! Pilot, at this point you are not a listener. You are the weather.", "Sounds/Radio/streak_50_1.wav" },
 },
 streak_100 = {
  { "One hundred kills. The wall is full. Gus has started on the ceiling. Radio Free Haven salutes you, and would like to stay on your good side.", "Sounds/Radio/streak_100_1.wav" },
 },
 ship_captured = {
  { "Our listener has a new ship! Did they buy it? They did not! That's the Haven spirit!", "Sounds/Radio/ship_captured_1.wav" },
  { "One careful owner, one careless owner, and now you. Congratulations on the new ship, pilot.", "Sounds/Radio/ship_captured_2.wav" },
 },
 boarding_lost = {
  { "I'm hearing that the boarding went badly. Set out some glasses tonight for the ones who didn't come back.", "Sounds/Radio/boarding_lost_1.wav" },
 },
 mission_done = {
  { "Job done, credits paid, nobody asked any questions. Beautiful work, pilot.", "Sounds/Radio/mission_done_1.wav" },
  { "Our listener finished a contract! On purpose, even. Hire this pilot, folks.", "Sounds/Radio/mission_done_2.wav" },
  { "Another job in the book. Reliable! I'd put you on the staff, but you'd want wages.", "Sounds/Radio/mission_done_3.wav" },
 },
 mission_failed = {
  { "That contract did not go to plan. It happens. The client has some words for you. I can't say them, and I'm a pirate.", "Sounds/Radio/mission_failed_1.wav" },
  { "So the job fell through. Listen, I once lost a cargo of bees. Indoors. You'll be fine.", "Sounds/Radio/mission_failed_2.wav" },
 },
 level_up = {
  { "Somebody's getting good at this! Our listener just went up a level. Remember us when you're famous.", "Sounds/Radio/level_up_1.wav" },
  { "New level, pilot! You're officially harder to kill and more expensive to insure.", "Sounds/Radio/level_up_2.wav" },
 },
 promoted = {
  { "A promotion! Our listener has a new rank, a new badge, and exactly the same chances of getting shot.", "Sounds/Radio/promoted_1.wav" },
  { "Attention on deck! Our listener's been promoted. I'd salute, but I'm holding a soldering iron.", "Sounds/Radio/promoted_2.wav" },
 },
 demoted = {
  { "Demoted? Ouch. Listen, rank is just a hat. Pirates don't have ranks. We do have hats.", "Sounds/Radio/demoted_1.wav" },
 },
 enlisted = {
  { "You signed up? With a navy? A real one? I'm not angry. I'm just going to play this sad little note.", "Sounds/Radio/enlisted_1.wav" },
 },
 discharged = {
  { "Our listener is a free pilot again! No more orders, no more uniform, no more regular meals. Welcome home.", "Sounds/Radio/discharged_1.wav" },
 },
 big_sale = {
  { "Somebody just sold a mountain of cargo in one go! Pilot, dinner's on you. For the sector.", "Sounds/Radio/big_sale_1.wav" },
  { "The market just felt that one. A monster sale by our listener. Dock crews are asking for a holiday.", "Sounds/Radio/big_sale_2.wav" },
 },
 rich_1m = {
  { "Our listener is a millionaire! One million credits! I have always loved you, and I want that on the record.", "Sounds/Radio/rich_1m_1.wav" },
 },
 rich_10m = {
  { "Ten million credits. Ten! Pilot, buy a moon. Buy two, and lease me the small one.", "Sounds/Radio/rich_10m_1.wav" },
 },
 broke = {
  { "Payday came and went, and our listener's account is looking very thin. Soup is a meal, friend. Soup is a meal.", "Sounds/Radio/broke_1.wav" },
  { "I'm told that payday cleaned you out. Been there. Sell something. Sell Gus. He says he's willing.", "Sounds/Radio/broke_2.wav" },
 },
 satellite_lost = {
  { "One of your satellites just went quiet, pilot. Somebody out there doesn't like being watched. Makes you wonder why.", "Sounds/Radio/satellite_lost_1.wav" },
 },
 enter_pirate = {
  { "You're in clan space now. Say hello for me. From a distance. With your shields up.", "Sounds/Radio/enter_pirate_1.wav" },
  { "Welcome to the bad part of the map! I grew up near here. Do not stop for anybody who's waving.", "Sounds/Radio/enter_pirate_2.wav" },
 },
 enter_capital = {
  { "Look at you, in a capital sector. Clean lanes, big guns, no fun. Don't tell them where you heard us.", "Sounds/Radio/enter_capital_1.wav" },
 },
 enter_monster = {
  { "Pilot, there are no stations where you are. Nobody friendly, either. I'll keep talking so that you know somebody's here.", "Sounds/Radio/enter_monster_1.wav" },
 },
 banter = {
  { "Traffic report! There is traffic. Some of it is shooting at the rest of it. Back to you, me.", "Sounds/Radio/banter_1.wav" },
  { "Tonight's weather is vacuum, with a chance of vacuum. Pack a suit.", "Sounds/Radio/banter_2.wav" },
  { "This hour is brought to you by Big Olga's Barely Used Hulls. If it holds air, it holds value. Big Olga's!", "Sounds/Radio/banter_3.wav" },
  { "Vantor Heavy Industries has written to say we can't use its name. So I won't tell you that Vantor plating dents if you look at it.", "Sounds/Radio/banter_4.wav" },
  { "Solenne says its new ration bar tastes like real food. Gus ate one. Gus would like to know what real food did wrong.", "Sounds/Radio/banter_5.wav" },
  { "Quantix has a new targeting chip, and it can think for itself. Its first thought was to ask for a different job.", "Sounds/Radio/banter_6.wav" },
  { "Lost and found! We've found one left boot, magnetic, size eleven, still attached to a hull. Call in and describe the hull.", "Sounds/Radio/banter_7.wav" },
  { "A listener asks, Captain, where do you broadcast from? Nice try, Varda Dominion. Nice try.", "Sounds/Radio/banter_8.wav" },
  { "If you see a Void Drifter out there today, just let it go by. They've got no guns, no borders and no opinions. Best people in the galaxy.", "Sounds/Radio/banter_9.wav" },
  { "Dear Captain Crosstalk, my autopilot is ignoring me. Dear listener, mine does that too. His name is Gus.", "Sounds/Radio/banter_10.wav" },
  { "Remember, folks, an escort is cheaper than a funeral. And the escort will laugh at your jokes.", "Sounds/Radio/banter_11.wav" },
  { "Today in history, somebody drew a line on a map, and somebody else took it personally. That's it. That's all of history.", "Sounds/Radio/banter_12.wav" },
  { "Caldera has raised the price of raising prices. I read that twice, and it cost me four credits.", "Sounds/Radio/banter_13.wav" },
  { "Quick word for the miners. We hear you. Not on the radio, you never call. Through the hull. Please drill quieter.", "Sounds/Radio/banter_14.wav" },
  { "Starlane Transit apologizes for the delays. The delays were pirates. The pirates also apologize. They were running late.", "Sounds/Radio/banter_15.wav" },
  { "It's a big, dark, quiet galaxy out there. That's why we leave the radio on. You're not alone, pilot.", "Sounds/Radio/banter_16.wav" },
 },
 how_often = {
  { "Quick question from the management. The management is me. How much Radio Free Haven do you want in your life?", "Sounds/Radio/how_often_1.wav" },
 },
 set_lots = {
  { "Lots of radio, coming right up! I knew I liked you.", "Sounds/Radio/set_lots_1.wav" },
 },
 set_news = {
  { "Just the big news, then. Very serious. I'll put on a tie.", "Sounds/Radio/set_news_1.wav" },
 },
 set_off = {
  { "Off the air it is. I'll check in when you load your next game, in case you miss me. You'll miss me.", "Sounds/Radio/set_off_1.wav" },
 },
 ask_again = {
  { "Hey, it's Captain Crosstalk. You switched us off last time. Want the radio back on?", "Sounds/Radio/ask_again_1.wav" },
 },
 callin_war = {
  { "We've got a real pilot on the line! You, in the cockpit, you're live. There's a war on. Who's going to win it?", "Sounds/Radio/callin_war_1.wav" },
 },
 callin_war_1 = {
  { "The side with more ships! Cold, sensible, probably right. Boo.", "Sounds/Radio/callin_war_1_1.wav" },
 },
 callin_war_2 = {
  { "Nobody! There's a poet on line one, folks. Somebody write that on a wall.", "Sounds/Radio/callin_war_2_1.wav" },
 },
 callin_war_3 = {
  { "The arms dealers! Ha! Straight to the truth. You've done this before.", "Sounds/Radio/callin_war_3_1.wav" },
 },
 callin_song = {
  { "It's request hour, and you're our caller! We own three records, pilot. What'll it be?", "Sounds/Radio/callin_song_1.wav" },
 },
 callin_song_1 = {
  { "The fast one! Good choice. I'm playing it right now. You can't hear it? That's how fast it is.", "Sounds/Radio/callin_song_1_1.wav" },
 },
 callin_song_2 = {
  { "The slow one. For the lonely haulers out there. Hum along, everybody. Not you, Gus.", "Sounds/Radio/callin_song_2_1.wav" },
 },
 callin_song_3 = {
  { "The illegal one! Banned in nine sectors, and the singer still owes me rent. Here we go.", "Sounds/Radio/callin_song_3_1.wav" },
 },
}
