-- The Barrow Deeps (raid 3052) and Hyjal Summit (raid 2981): the ways in as live has them (0.1.42.1 fix).
-- Players could not get into the Barrow Deeps: our only way in was the portal past the last boss of Blackmaw Hold, a
-- 5-player dungeon, so a 10-player raid could never reach it together. Live has THREE ways in (Icy Veins and Warcraft Tavern
-- Barrow Deeps guides, Warcraft Wiki):
--  1. Mount Hyjal, north of the Tainted Foothills, up a ramp: /way #2482 68.87 62.47 = map 1 (4858, -3315). That is the live
--     Instance Portal 630537 in area 16853 "Tainted Foothills" we sniffed on 10 Dec (4867.9, -3377.8) and had wired to Hyjal
--     Summit by mistake. It now leads into the Barrow Deeps.
--  2. Winterspring, the ruins south of Lake Kel'Theril: /way #1452 49.79 47.16 = map 1 (6301.1, -3851.8). New trigger.
--  3. Blackmaw Hold, behind Varrox Bleakhoof (portal 630538): unchanged.
-- Hyjal Summit's own way in is in the north-east of the Summit of Eternity (area 16849): /way #2482 89.81 32.68 = map 1
-- (5547.8, -4041.9). New trigger there.
-- Map spots come from the client's UiMapAssignment boxes (uiMap 2482 and 1452). The ground height at the two new spots is
-- not known yet (no spawn near them), so those triggers are tall cylinders (radius 8 yd, 160 yd high, centred on a guess)
-- that catch a player at any ground height there. No portal objects at the two new spots until the height is checked.
-- The way out of the Barrow Deeps now puts you outside the Mount Hyjal portal (it put you inside Blackmaw Hold before).
-- The way out of Hyjal Summit still puts you by the Mount Hyjal portal (a known safe spot) until the Summit ground is checked.
-- Safe to run again.

-- 1. Mount Hyjal portal -> The Barrow Deeps
UPDATE `areatrigger_template_actions` SET `ActionParam` = 1104151 WHERE `AreaTriggerId` = 48181900 AND `IsCustom` = 1;
UPDATE `areatrigger` SET `Comment` = 'The Barrow Deeps - raid entrance, Mount Hyjal (live Instance Portal 630537, Tainted Foothills)'
WHERE `SpawnId` = 48181900 AND `IsCustom` = 1;

-- way out of the Barrow Deeps: outside the Mount Hyjal portal, up the path (same spot as the Hyjal Summit way out)
UPDATE `world_safe_locs` SET `MapID` = 1, `LocX` = 4868.0, `LocY` = -3354.0, `LocZ` = 1182.0, `Facing` = 1.7419,
    `Comment` = 'The Barrow Deeps (raid) - exit outside, up the path from the Mount Hyjal Instance Portal 630537'
WHERE `ID` = 1104152;
UPDATE `world_safe_locs` SET `Comment` = 'Hyjal Summit (raid) - exit outside, by the Mount Hyjal Instance Portal 630537 (Summit of Eternity ground not checked yet)'
WHERE `ID` = 1104150;
UPDATE `game_tele` SET `position_x` = 4868.0, `position_y` = -3354.0, `position_z` = 1182.0, `orientation` = 4.88, `map` = 1
WHERE `id` = 2365 AND `name` = 'BarrowDeepsEntrance';

-- 2. Winterspring way in (48181905) and Hyjal Summit's way in (48181904)
DELETE FROM `areatrigger_template` WHERE `IsCustom` = 1 AND `Id` IN (48181904,48181905);
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES
(48181904,1,0,0,0,0),
(48181905,1,0,0,0,0);
DELETE FROM `areatrigger_template_actions` WHERE `IsCustom` = 1 AND `AreaTriggerId` IN (48181904,48181905);
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`,`IsCustom`,`ActionType`,`ActionParam`,`TargetType`) VALUES
(48181904,1,2,1104149,5),
(48181905,1,2,1104151,5);
DELETE FROM `areatrigger_create_properties` WHERE `IsCustom` = 1 AND `Id` IN (48181904,48181905);
INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Flags`,`MoveCurveId`,`ScaleCurveId`,`MorphCurveId`,`FacingCurveId`,`AnimId`,`AnimKitId`,`DecalPropertiesId`,`SpellForVisuals`,`PositionalSoundKitId`,`TimeToTargetScale`,`Speed`,`SpeedIsTime`,`Shape`,`ShapeData0`,`ShapeData1`,`ShapeData2`,`ShapeData3`,`ShapeData4`,`ShapeData5`,`ShapeData6`,`ShapeData7`,`Roll`,`Pitch`,`Yaw`,`TargetRoll`,`TargetPitch`,`TargetYaw`,`ScriptName`,`VerifiedBuild`) VALUES
(48181904,1,48181904,1,0,0,0,0,0,-1,0,0,NULL,0,0,0,0,4,8,8,160,160,-80,-80,0,0,0,0,0,NULL,NULL,NULL,'',0),
(48181905,1,48181905,1,0,0,0,0,0,-1,0,0,NULL,0,0,0,0,4,8,8,160,160,-80,-80,0,0,0,0,0,NULL,NULL,NULL,'',0);
DELETE FROM `areatrigger` WHERE `SpawnId` IN (48181904,48181905);
INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,`PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`) VALUES
(48181904,48181904,1,1,'0',5547.8,-4041.9,1620.0,0,1,0,0,'','Hyjal Summit - raid entrance, NE Summit of Eternity (guide /way 89.81 32.68; height INFERRED, tall cylinder)',0),
(48181905,48181905,1,1,'0',6301.1,-3851.8,715.0,0,1,0,0,'','The Barrow Deeps - raid entrance, Winterspring ruins S of Lake Kel''Theril (guide /way 49.79 47.16; height INFERRED, tall cylinder)',0);
