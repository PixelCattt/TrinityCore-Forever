-- Dire Maul: the six outside entrance portals face the doorway and stand at it (Discord 12-14, PixelCatt: "the entrance portal
-- is sideways", "too small and offset from the door"; the exit portals inside are the client's own and look right).
-- 2026_10_13_40 put an Instance Portal (1100001) at each entrance trigger's centre, all with orientation 0. The swirl is a flat
-- plane that faces along its orientation: right for the doors that face east/west (1, 4, 5), sideways for 2, 3 and 6.
-- Facing: the way out of each door, from where the matching exit puts you (world_safe_locs 1103190-1103196: from the trigger
-- centre the exit point lies 6-10 yd straight out of the door) and the trigger box (2026_09_28_02 hotfixes area_trigger:
-- box sizes and yaw; door 3 is turned 27 degrees, its box yaw 0.4712, so its way out is 117 degrees).
-- Position: INFERRED, the outer face of the trigger box (centre + half the box depth along the way out), where the doorway is,
-- instead of the middle of the box (4 yd inside door 1). Size unchanged (template shared with other dungeons); needs a look.
-- Safe to run again.

UPDATE `gameobject` SET `position_x`=-3735.17, `position_y`=933.98, `orientation`=3.1416, `rotation0`=0, `rotation1`=0, `rotation2`=1.000000, `rotation3`=0.000000 WHERE `guid`=21500022 AND `id`=1100001; -- Dire Maul 1 (trigger 3183)
UPDATE `gameobject` SET `position_x`=-3981.58, `position_y`=774.18, `orientation`=1.5708, `rotation0`=0, `rotation1`=0, `rotation2`=0.707107, `rotation3`=0.707107 WHERE `guid`=21500023 AND `id`=1100001; -- Dire Maul 2 (trigger 3184)
UPDATE `gameobject` SET `position_x`=-4029.25, `position_y`=126.01, `orientation`=2.0420, `rotation0`=0, `rotation1`=0, `rotation2`=0.852631, `rotation3`=0.522514 WHERE `guid`=21500024 AND `id`=1100001; -- Dire Maul 3 (trigger 3185)
UPDATE `gameobject` SET `position_x`=-3833.69, `position_y`=1250.23, `orientation`=0.0000, `rotation0`=0, `rotation1`=0, `rotation2`=0.000000, `rotation3`=1.000000 WHERE `guid`=21500025 AND `id`=1100001; -- Dire Maul 4 (trigger 3186)
UPDATE `gameobject` SET `position_x`=-3745.89, `position_y`=1249.18, `orientation`=3.1416, `rotation0`=0, `rotation1`=0, `rotation2`=1.000000, `rotation3`=0.000000 WHERE `guid`=21500026 AND `id`=1100001; -- Dire Maul 5 (trigger 3187)
UPDATE `gameobject` SET `position_x`=-3520.65, `position_y`=1074.65, `orientation`=1.5708, `rotation0`=0, `rotation1`=0, `rotation2`=0.707107, `rotation3`=0.707107 WHERE `guid`=21500027 AND `id`=1100001; -- Dire Maul 6 (trigger 3189)
