-- Alcaz Prison (map 2994): Tidemistress Ca'zass (255997) had no spawn. 2026_11_27_40 took her out because the 26 November live
-- capture never showed her, but live players kill her in every run: EG Link (Efficient Games, CC BY 4.0, https://efficient.games)
-- encounter 3410 "Tidemistress Ca'zass", builds 71037 and 71139: 8 kills in 8 runs, pulled at (-8797.0, 2962.8) and
-- (-8797.0, 2968.5), level 50, casts Frostbolt Volley / Frost Nova / Blizzard (our classic_boss_alcaz_cazass). Without her,
-- A Little Payback (96332) and A Bit of Wet Work (96381) can't be finished (they need her head, 273883).
-- Spot: live's pull spot. Height: the upper walkway her Strashaz Enchantresses stand on (z 18.7, same y line), not Katerina's
-- floor 12 y below (z 5.86), so the two bosses don't pull together: INFERRED. Facing INFERRED. Respawn 1 day like the other bosses.
DELETE FROM `creature` WHERE `guid` = 48186004;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48186004,255997,2994,16620,16620,'1,201',0,0,0,-1,0,0,-8797.0,2965.6,18.7,4.712,86400,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);
