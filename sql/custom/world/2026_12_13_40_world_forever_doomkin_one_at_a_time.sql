-- WoW Forever: one Doomkin 221333 (Hinterlands rare) at a time (manutevi, Discord bug forum 'RARE Doomkin', 12-11: many of him
-- around 57.3 43.3). 2026_11_21_10 placed him on all eight Wowhead map dots (guids 47600423-47600430, all within about 60 yards
-- of each other), and as eight plain spawns all eight stood up together. They become one pool (one up, at a random spot of the
-- eight). Pool 48193000 (bugs-4 block 48193000-48193009). Only spawns that exist are added.
-- He also had no level row, so he stood at level 1. Wowhead Forever (npc=221333, read 2026-12-12) shows Rare, not elite, level
-- "??", no drops. Level ESTIMATED the same way as the other Hinterlands mission bosses Florius 221331 and Ghamoo-Raja 221334
-- (2026_11_21_22: mission quest level 52 + 1 = 53). No loot added: Wowhead lists none. Running it again changes nothing.
DELETE FROM `creature_classic_level` WHERE `entry` = 221333;
INSERT INTO `creature_classic_level` (`entry`, `level_min`, `level_max`) VALUES
(221333, 53, 53);
DELETE FROM `pool_members` WHERE `type` = 0 AND `spawnId` BETWEEN 47600423 AND 47600430;
DELETE FROM `pool_members` WHERE `poolSpawnId` = 48193000;
DELETE FROM `pool_template` WHERE `entry` = 48193000;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(48193000, 1, 'The Hinterlands - Doomkin, one of eight spots');
INSERT INTO `pool_members` (`type`, `spawnId`, `poolSpawnId`, `chance`, `description`)
SELECT 0, `guid`, 48193000, 0, 'Doomkin' FROM `creature` WHERE `guid` BETWEEN 47600423 AND 47600430 AND `id` = 221333;
