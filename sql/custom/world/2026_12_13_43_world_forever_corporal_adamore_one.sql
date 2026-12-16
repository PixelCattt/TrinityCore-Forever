-- The Barrens, Trouble in the Valley 95621 (elsolotoro, Discord 12-13: Corporal Adamore stands all over the harpy camp).
-- 2026_11_05_99 put Corporal Adamore 262119 on all seven Wowhead Forever map dots (guids 26211900-26211906, spread over about
-- 230 x 150 yd across the Kul Tiras camp, which shares the valley with the Witchwing harpies), and as seven plain spawns seven
-- corporals stood up together. On live there is one: Wowhead comments "He's at 42, 15" and "his marine posse all pulled with
-- him" (npc=262119, read 2026-12-13); the quest needs one item 270151 from him (Polestar hotspot 41.8,15.6). They become one pool
-- (one up, at a random dot of the seven), the same as the Doomkin fix. Pool 48193001 (bugs-4 block 48193000-48193009).
-- Kul Tiras Marine 26136804 stood on the exact spot of the Horde quest giver Walton 261366 (842.287 -1633.08 213.275, his
-- Wowhead dot, 41.97,11.44) on the cliff above the valley: a hostile marine on top of the giver. Removed; the other nine marines
-- stay in the valley. Running it again changes nothing.
DELETE FROM `creature` WHERE `guid` = 26136804 AND `id` = 261368;
DELETE FROM `pool_members` WHERE `type` = 0 AND `spawnId` BETWEEN 26211900 AND 26211906;
DELETE FROM `pool_members` WHERE `poolSpawnId` = 48193001;
DELETE FROM `pool_template` WHERE `entry` = 48193001;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(48193001, 1, 'The Barrens - Corporal Adamore, one of seven spots');
INSERT INTO `pool_members` (`type`, `spawnId`, `poolSpawnId`, `chance`, `description`)
SELECT 0, `guid`, 48193001, 0, 'Corporal Adamore' FROM `creature` WHERE `guid` BETWEEN 26211900 AND 26211906 AND `id` = 262119;
