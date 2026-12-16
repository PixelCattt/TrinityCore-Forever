-- Riverglades: one creature standing as two (Discord, TheOlz 15 Dec: "duplicated NPCs in Riverglades"). Follows 2026_12_11_91.
-- A. Two imports of the same live spawn. Riverglades already had these from the live captures (2026_11_29_91 kill-quest spawns,
--    2026_11_30_50 live spawn gaps, 2026_12_02_22); apennismightier's V6 pack (2026_12_01_58) and the Everlake world file
--    (2026_11_29_50) added the same creature again 1 to 3.3 yards away, so it stood twice. The live-capture spawn stays:
--    Meadowsbrook Farmhand x2, Turner's Mill Lumberjack, Twilight Fanatic, Twilight Champion x2, Eastsea Raider, Farholde Priest Initiate
--    (V6 copies) and Coyote Prowler, Venomweb Spitter x2 (Everlake copies).
-- B. One-of-a-kind named NPCs from the restored Forever quest data (2026_11_05_99) that stood 2 to 4 times, about 15 to 125 yards
--    apart (one spawn per map pin). One stays, the lowest guid: Lieutenant Prenish, Lieutenant Shelby (her second copy stood
--    inside Prenish), Sentry Denning, Sentry Price, Sentry Gellin, Sleebo Fizzlespout and Marcus (4 -> 1).
--    Lieutenant Maclan and Blademaster Kaijo also have several spawns, but those are pooled (one spot at a time) and stay.
-- Each row goes only while that guid still holds that creature. Safe to run again.
DROP TEMPORARY TABLE IF EXISTS `rgdouble_drop`;
CREATE TEMPORARY TABLE `rgdouble_drop` (`guid` BIGINT UNSIGNED NOT NULL PRIMARY KEY, `id` INT UNSIGNED NOT NULL);
INSERT INTO `rgdouble_drop` (`guid`,`id`) VALUES
(987603112,256383),
(987603113,256383),
(987603423,256434),
(987601303,256795),
(987601529,256799),
(987601532,256799),
(987601018,257915),
(987603216,270667),
(920095188,259263),
(920095293,270664),
(920095285,270664),
(25684001,256840),
(26006201,260062),
(26005001,260050),
(26006001,260060),
(26006601,260066),
(26336701,263367),
(26968301,269683),
(26968302,269683),
(26968303,269683);
DELETE a FROM `creature_addon` a JOIN `rgdouble_drop` d ON d.`guid`=a.`guid` JOIN `creature` c ON c.`guid`=d.`guid` AND c.`id`=d.`id`;
DELETE s FROM `spawn_group` s JOIN `rgdouble_drop` d ON d.`guid`=s.`spawnId` AND s.`spawnType`=0 JOIN `creature` c ON c.`guid`=d.`guid` AND c.`id`=d.`id`;
DELETE p FROM `pool_members` p JOIN `rgdouble_drop` d ON d.`guid`=p.`spawnId` AND p.`type`=0 JOIN `creature` c ON c.`guid`=d.`guid` AND c.`id`=d.`id`;
DELETE c FROM `creature` c JOIN `rgdouble_drop` d ON d.`guid`=c.`guid` AND d.`id`=c.`id`;
DROP TEMPORARY TABLE `rgdouble_drop`;
