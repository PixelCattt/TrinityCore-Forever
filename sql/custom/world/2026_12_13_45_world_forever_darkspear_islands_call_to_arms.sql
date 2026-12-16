-- Call to Arms: Darkspear Islands (holiday 1840 in the 1.60.1 client: looping, 168 hours on, 336 hours off, first start
-- 2026-04-21 08:00, so one week in three, in turn with the new Arathi Basin 1841 and Warsong Gulch 1842 weeks).
-- The Darkspear Islands banners (659361 Horde, 659520 Alliance) and the Theramore (268047) and Darkspear (268048) Emissaries
-- came in with our 1.60 sniff and stood all year round, one banner right by the Undercity lift. Live shows them only during
-- that week: none of them in the live captures of 12-01 to 12-06, all of them from 12-08 on (week 12-08 08:00 to 12-15 08:00).
-- Event 122 runs them on that week. GameEventMgr takes the length and the repeat from Holidays.db2 for holiday 1840; the row
-- holds the same numbers so the event keeps them either way.
-- The step-aside rows of 2026_12_10_58 (-121/-18) and 2026_12_12_71 are replaced: the emissaries are now only up during their
-- own week, and live never runs two Calls to Arms in the same week. Safe to run more than once.
DELETE FROM `game_event` WHERE `eventEntry` = 122;
INSERT INTO `game_event` (`eventEntry`,`start_time`,`end_time`,`occurence`,`length`,`holiday`,`holidayStage`,`WorldStateId`,`description`,`world_event`,`announce`) VALUES
(122,'2026-04-21 08:00:00','2037-12-31 23:59:59',30240,10080,1840,1,NULL,'Call to Arms: Darkspear Islands',0,0);

DELETE FROM `game_event_creature` WHERE `guid` IN (21200348,21200349,21200350,21200351,13060002,13060003,
    21200352,21200353,21200354,21200355,21200356,21200618,21200619,21200620,21200621,21200622,21200623,21200624,21200625,
    21200626,21200627,21200628);
INSERT INTO `game_event_creature` (`eventEntry`,`guid`) VALUES
-- Theramore Emissary 268047, Stormwind
(122,21200348),(122,21200349),(122,21200350),(122,21200351),(122,13060002),(122,13060003),
-- Darkspear Emissary 268048, Undercity
(122,21200352),(122,21200353),(122,21200354),(122,21200355),(122,21200356),
-- Darkspear Emissary 268048, Thunder Bluff and Orgrimmar
(122,21200618),(122,21200619),(122,21200620),(122,21200621),(122,21200622),(122,21200623),(122,21200624),(122,21200625),
(122,21200626),(122,21200627),(122,21200628);

DELETE FROM `game_event_gameobject` WHERE `guid` IN (21201401,21201402,21201403,21201404,21201405,21201406,21201407,21201408,
    21202656,21202657,21202658,21202659,21202660,21202661,21202662,21202663);
INSERT INTO `game_event_gameobject` (`eventEntry`,`guid`) VALUES
-- PVP HOLIDAY HORDE DARKSPEAR ISLANDS 659361, Undercity (21201403 by the lift)
(122,21201401),(122,21201402),(122,21201403),
-- PVP HOLIDAY ALLIANCE DARKSPEAR ISLANDS 659520, Stormwind
(122,21201404),(122,21201405),(122,21201406),(122,21201407),(122,21201408),
-- PVP HOLIDAY HORDE DARKSPEAR ISLANDS 659361, Thunder Bluff and Orgrimmar
(122,21202656),(122,21202657),(122,21202658),(122,21202659),(122,21202660),(122,21202661),(122,21202662),(122,21202663);
