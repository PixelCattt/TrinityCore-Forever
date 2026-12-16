-- Reputation spillover as live. Live hand-ins (EG Link turn_ins, Efficient Games, https://efficient.games, CC BY 4.0, every
-- wowf build up to 1.60.1.71346) show, for quests that reward one faction:
--   Alliance city (47, 54, 69, 72): 25% to the other three cities AND 25% to Alliance (469).
--   Horde city (68, 76, 81, 530): 25% to the other three cities AND 25% to Horde (67).
--   Steamwheedle goblin town (21, 369, 470, 577): 50% to the other three AND 50% to Steamwheedle Cartel (169) and 50% to 2827.
--   2827: 50% to 21, 169, 369, 470, 577. Horde 67 / Alliance 469 / Cartel 169 themselves give 100% to their member factions:
--   that is the core's own Faction.db2 path (they have no parent, so they can't have a row here) and needs nothing.
-- Ours spilled city rep to Exodar/Gilneas/Silvermoon/Bilgewater (930/1134/911/1133, not in this game) and never to 67/469/169/2827.
-- Ranks stay 7 (spill up to Exalted), as before. Safe to run again.
DELETE FROM `reputation_spillover_template` WHERE `faction` IN (21,47,54,67,68,69,72,76,81,169,369,469,470,530,577,2827,911,930,1133,1134);
INSERT INTO `reputation_spillover_template` (`faction`,`faction1`,`rate_1`,`rank_1`,`faction2`,`rate_2`,`rank_2`,`faction3`,`rate_3`,`rank_3`,`faction4`,`rate_4`,`rank_4`,`faction5`,`rate_5`,`rank_5`) VALUES
(47,  72,0.25,7,  54,0.25,7,  69,0.25,7, 469,0.25,7,    0,0,0),
(54,  47,0.25,7,  72,0.25,7,  69,0.25,7, 469,0.25,7,    0,0,0),
(69,  47,0.25,7,  54,0.25,7,  72,0.25,7, 469,0.25,7,    0,0,0),
(72,  47,0.25,7,  54,0.25,7,  69,0.25,7, 469,0.25,7,    0,0,0),
(68,  76,0.25,7,  81,0.25,7, 530,0.25,7,  67,0.25,7,    0,0,0),
(76,  68,0.25,7,  81,0.25,7, 530,0.25,7,  67,0.25,7,    0,0,0),
(81,  76,0.25,7,  68,0.25,7, 530,0.25,7,  67,0.25,7,    0,0,0),
(530, 76,0.25,7,  81,0.25,7,  68,0.25,7,  67,0.25,7,    0,0,0),
(21, 369,0.5,7,  470,0.5,7,  577,0.5,7,  169,0.5,7,  2827,0.5,7),
(369, 21,0.5,7,  470,0.5,7,  577,0.5,7,  169,0.5,7,  2827,0.5,7),
(470,369,0.5,7,   21,0.5,7,  577,0.5,7,  169,0.5,7,  2827,0.5,7),
(577,369,0.5,7,  470,0.5,7,   21,0.5,7,  169,0.5,7,  2827,0.5,7),
(2827,21,0.5,7,  169,0.5,7,  369,0.5,7,  470,0.5,7,   577,0.5,7);
