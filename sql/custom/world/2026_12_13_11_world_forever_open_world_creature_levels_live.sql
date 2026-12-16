-- Open-world creature levels as live Forever shows them. Safe to run again.
-- Live levels: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf creatures (combat logs).
-- Changed: levels seen on at least a tenth of the live sightings (8+ sightings), turned into our level rows.
-- Left alone: summons and event mobs whose live level follows the summoner or the event (Treant, Marsh Owl, Frostwolf Emissary, Fen Dweller).

DELETE FROM `creature_classic_level` WHERE `entry` IN (2358,7427,264079,260430,347,250921,255002,256996,262119,275703,276800,276803,2359,2413,6123,253272,256799,258588,10721,254572,255849,255850,255898,255901,256383,256434,256673,256675,256710,256749,256801,257901,257915,257926,259267,262388,262838,263071,263440,270310,270667,237732,248041,249053,249230,260822,249493,252063,252116,274257,274258,256904,257450,243509);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(2358,32,33), -- Dalaran Summoner: live 32-33 (150 sightings), ours 34-35
(7427,60,61), -- Taim Ragetotem: live 60-61 (9 sightings), ours 61-61
(264079,27,28), -- Gloomrise Hatchling: live 27-28 (398 sightings), ours 27-27
(260430,10,12), -- Shadowvale Mystic: live 10-12 (91 sightings), ours 9-11
(347,60,61), -- Grizzle Halfmane: live 60-61 (11 sightings), ours 61-61
(250921,7,8), -- Forest Sprite: live 7-8 (49 sightings), ours 7-7
(255002,5,6), -- Ryff: live 5-6 (13 sightings), ours 6-6
(256996,7,8), -- Al'Aketh Warrior: live 7-8 (10 sightings), ours 8-8
(262119,18,18), -- Corporal Adamore: live 18-18 (10 sightings), ours 17-17
(275703,6,7), -- Lasher Sproutling: live 6-7 (34 sightings), ours 7-7
(276800,1,2), -- Swift Olive Raptor: live 1-2 (18 sightings), ours 2-2
(276803,1,2), -- Swift Blue Raptor: live 1-2 (20 sightings), ours 2-2
(2359,32,33), -- Elemental Slave: live 32-33 (182 sightings), ours 33-34
(2413,33,33), -- Dermot: live 33-33 (21 sightings), ours 34-34
(6123,10,11), -- Dark Iron Spy: live 10-11 (42 sightings), ours 9-10
(253272,42,43), -- Magram Necromancer: live 42-43 (216 sightings), ours 43-43
(256799,43,44), -- Twilight Champion: live 43-44 (277 sightings), ours 43-43
(258588,38,40), -- Jumbo Crawfish: live 38-40 (319 sightings), ours 39-40
(10721,5,6), -- Novice Warrior: live 5-6 (59 sightings), ours 5-5
(254572,41,42), -- Malevolent Marigold: live 41-42 (124 sightings), ours 42-42
(255849,40,41), -- Bolder'ok Magus: live 40-41 (58 sightings), ours 41-41
(255850,42,44), -- Bolder'ok Brute: live 42-44 (126 sightings), ours 41-41
(255898,38,39), -- Murloc Oracle: live 38-39 (106 sightings), ours 39-39
(255901,36,37), -- Sand Crawler: live 36-37 (166 sightings), ours 37-37
(256383,35,36), -- Meadowsbrook Farmhand: live 35-36 (64 sightings), ours 36-36
(256434,37,38), -- Turner's Mill Lumberjack: live 37-38 (180 sightings), ours 37-37
(256673,38,38), -- Grik: live 38-38 (10 sightings), ours 39-39
(256675,38,38), -- Innkeeper Toka: live 38-38 (18 sightings), ours 39-39
(256710,39,39), -- Tran'gul: live 39-39 (35 sightings), ours 38-38
(256749,38,39), -- Rog'mar Trainee: live 38-39 (155 sightings), ours 39-39
(256801,40,41), -- Murloc Warrior: live 40-41 (93 sightings), ours 39-39
(257901,41,42), -- Eastsea Buccaneer: live 41-42 (196 sightings), ours 42-43
(257915,44,45), -- Eastsea Raider: live 44-45 (180 sightings), ours 45-45
(257926,38,39), -- Farholde Scout: live 38-39 (231 sightings), ours 39-39
(259267,36,37), -- Plains Coyote: live 36-37 (81 sightings), ours 36-36
(262388,49,49), -- Juo: live 49-49 (8 sightings), ours 50-50
(262838,41,43), -- Magram Marauder: live 41-43 (58 sightings), ours 43-43
(263071,42,42), -- Blademaster Kaijo: live 42-42 (8 sightings), ours 41-41
(263440,42,42), -- Hamur: live 42-42 (8 sightings), ours 41-41
(270310,34,35), -- Farholde Steed: live 34-35 (51 sightings), ours 36-36
(270667,38,39), -- Farholde Priest: live 38-39 (47 sightings), ours 39-39
(237732,47,48), -- Blackmaw Warrior: live 47-48 (30 sightings), ours 48-48
(248041,56,57), -- Hyjal Stag: live 56-57 (115 sightings), ours 57-57
(249053,56,57), -- Hyjal Owl: live 56-57 (121 sightings), ours 55-56
(249230,58,59), -- Defiling Hound: live 58-59 (75 sightings), ours 57-58
(260822,56,57), -- Tainted Grovewalker: live 56-57 (41 sightings), ours 57-57
(249493,57,59), -- Nightsaber Guardian: live 57-59 (13 sightings), ours 60-60
(252063,56,57), -- Deadwood Den Guardian: live 56-57 (41 sightings), ours 56-56
(252116,56,57), -- Deadwood Totemic: live 56-57 (37 sightings), ours 57-57
(274257,62,62), -- Ice Elemental: live 62-62 (5 sightings), ours 56-56
(274258,62,62), -- Deepscar Brute: live 62-62 (6 sightings), ours 1-1
(256904,39,41), -- Farholde Scout: live 39-41 (21 sightings), ours had no level row
(257450,38,41), -- Rog'mar Scout: live 38-41 (36 sightings), ours had no level row
(243509,56,57); -- Noxious Slime: live 56-57 (121 sightings), ours had no level row
