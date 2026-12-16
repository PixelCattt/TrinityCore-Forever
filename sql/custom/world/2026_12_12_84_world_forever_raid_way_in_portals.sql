-- The two new raid ways in get their portal objects (for 0.1.43). Ground measured on dev 12 Dec (TestPlayer .go, 12 yd north,
-- east, south and west of each trigger): Summit of Eternity 1665.80 / 1675.95 / 1686.41 / 1671.51 (a slope rising to the
-- south), Ruins of Kel'Theril 694.57 / 692.46 / 694.69 / 695.52. Each object sits at the middle of its four (half a yard down,
-- so it doesn't float on the slope), and each trigger cylinder is centred on that height now.
-- Which live object stands at each spot is INFERRED: live has three "Instance Portal" objects with the same look (display
-- 6450): 630537 (Mount Hyjal, sniffed), 630538 (Blackmaw Hold, sniffed) and 630546 (never seen placed) -> the third Barrow
-- Deeps way in, Winterspring. Hyjal Summit gets 620184 (an unplaced "Instance Portal", display 672). Orientation INFERRED.
-- Safe to run again.
DELETE FROM `gameobject` WHERE `guid` IN (48181110,48181111);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48181110,620184,1,616,16849,'0',0,0,0,-1,5547.8,-4041.9,1674.4,1.5708,0,0,0.7071068,0.7071068,7200,255,1,'',NULL,0),
(48181111,630546,1,618,2252,'0',0,0,0,-1,6301.1,-3851.8,693.8,1.5708,0,0,0.7071068,0.7071068,7200,255,1,'',NULL,0);
UPDATE `areatrigger` SET `PosZ` = 1674.9 WHERE `SpawnId` = 48181904 AND `IsCustom` = 1;
UPDATE `areatrigger` SET `PosZ` = 694.3 WHERE `SpawnId` = 48181905 AND `IsCustom` = 1;
