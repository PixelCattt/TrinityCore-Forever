-- Elwynn Forest mine kobold elites and Mother Fang, checked against live WoW Forever (scourn, Discord 12-13/12-14).
-- Live = our 1.60.1 sniffs (create blocks and monster moves, 1-2 Dec 2026). Safe to run again: rows are matched by guid and entry.
--
-- 1. Shinyfinder Narf (248362), Echo Ridge Mine: live has one Narf, always seen at (-8587.54, -172.81, 91.17). A fresh world had two,
--    21200081 there and 21200080 34 yards away in the corner of the side room (a 70170 sniff of the same Narf); a world with only
--    one of them (dev) keeps that one. Whatever is there, one Narf stays (21200081 when it exists, else 21200080), at the live spot,
--    and when none is left one is added as 21200081.
-- 2. Nimsy (248464), Fargodeep Mine: live has her at (-9788.55, 91.14, 28.40) above the steps in the upper part of the mine
--    (15 of 17 sightings, the other two in fights nearby). Ours stood at the side entrance (-9842, 185), where a pull dragged
--    about five kobolds. Moved to the live spot.
-- 3. Geosculptor Yip (248474), Jasperlode Mine: live has one Yip at (-9072.20, -595.19, 61.68). We had a pool of three spots
--    (1400002, one at a time); the other two (42000035/42000036) were Wowhead pins in the passage. Only the live spot stays.
-- 4. Mother Fang (471), Jasperlode Mine: live she walks from her spawn a short way up the corridor and back (sniff 2 Dec:
--    spawn -> (-9031.2, -596.9) -> (-9031.2, -590.7), about 52 s there, back to her spawn, 55 s or more there). Our VMaNGOS path
--    800809890 took her 65 yards up to (-9037, -557), almost to the webbed kobolds. The path now follows the live walk; the
--    pauses are ESTIMATED from that one sniffed walk.
-- The Rumblers these elites call (248463) are only summoned in the fight since world 2026_12_11_90.

-- 1. Narf: one spawn, at the live spot
DELETE FROM `creature_addon` WHERE `guid`=21200080
  AND `guid` IN (SELECT `guid` FROM (SELECT `guid` FROM `creature` WHERE `guid`=21200080 AND `id`=248362) AS t)
  AND EXISTS (SELECT 1 FROM (SELECT `guid` FROM `creature` WHERE `guid`=21200081 AND `id`=248362) AS k);
DELETE c FROM `creature` c WHERE c.`guid`=21200080 AND c.`id`=248362
  AND EXISTS (SELECT 1 FROM (SELECT `guid` FROM `creature` WHERE `guid`=21200081 AND `id`=248362) AS k);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,
 `position_x`,`position_y`,`position_z`,`orientation`,`modelid`,`equipment_id`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,
 `curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`VerifiedBuild`)
SELECT 21200081,248362,0,0,0,'0',0,0,0,-1,-8587.54,-172.807,91.168,2.993431,0,1,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',70170
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=248362) AND NOT EXISTS (SELECT 1 FROM `creature` WHERE `guid`=21200081);
UPDATE `creature` SET `position_x`=-8587.54, `position_y`=-172.807, `position_z`=91.168, `orientation`=2.993431
WHERE `guid` IN (21200080,21200081) AND `id`=248362;

-- 2. Nimsy: live spot
UPDATE `creature` SET `position_x`=-9788.55, `position_y`=91.14, `position_z`=28.40 WHERE `guid`=24846400 AND `id`=248464;

-- 3. Yip: live spot only
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (42000035,42000036) AND `poolSpawnId`=1400002;
DELETE FROM `creature_addon` WHERE `guid` IN (42000035,42000036)
  AND `guid` IN (SELECT `guid` FROM (SELECT `guid` FROM `creature` WHERE `guid` IN (42000035,42000036) AND `id`=248474) AS t);
DELETE FROM `creature` WHERE `guid` IN (42000035,42000036) AND `id`=248474;
UPDATE `creature` SET `position_x`=-9072.20, `position_y`=-595.19, `position_z`=61.68 WHERE `guid`=42000037 AND `id`=248474;

-- 4. Mother Fang: the live walk
DELETE FROM `waypoint_path_node` WHERE `PathId`=800809890;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(800809890,1,-9044.5,-610.6,52.5,NULL,0),
(800809890,2,-9031.2,-596.9,56.3,NULL,0),
(800809890,3,-9031.2,-590.7,56.2,NULL,52000),
(800809890,4,-9034.9,-599.5,55.9,NULL,0),
(800809890,5,-9051.8,-621.3,53.8,NULL,55000);
UPDATE `waypoint_path` SET `Comment`='Mother Fang: live 1.60.1 walk (sniff 2 Dec 2026)' WHERE `PathId`=800809890;
