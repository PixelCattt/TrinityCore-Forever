-- For Honor (96822, Razor Hill) and Threat from Below (99052, Razor Hill), EN forum 12-13: the Raider's Bow, Battleaxe and Shield
-- stood upright in the air, and neither quest showed anything on the map.
-- Objects: live position, facing and rotation from our live sniff (build 71309, 2026-12-05, one create packet each); our spawns all
-- had rotation 0,0,0,1, so the models stood on end. The spawns live did not show (second bow from Wowhead pins, two more axes)
-- keep their place and take the live rotation of their kind; the axe 3 yd from the live one goes down to the live height.
UPDATE `gameobject` SET `position_x`=-180.365,`position_y`=-5103.19,`position_z`=23.224,`orientation`=0.023348,`rotation0`=0.080996,`rotation1`=0.62941,`rotation2`=-0.063158,`rotation3`=0.770256 WHERE `guid`=48167014 AND `id`=656180;
UPDATE `gameobject` SET `orientation`=0.023348,`rotation0`=0.080996,`rotation1`=0.62941,`rotation2`=-0.063158,`rotation3`=0.770256 WHERE `guid`=65618000 AND `id`=656180;
UPDATE `gameobject` SET `position_x`=-180.847,`position_y`=-4995.635,`position_z`=23.203,`orientation`=3.95049,`rotation0`=0.113268,`rotation1`=-0.578098,`rotation2`=-0.703593,`rotation3`=0.397403 WHERE `guid`=65618100 AND `id`=656181;
UPDATE `gameobject` SET `position_z`=23.203,`orientation`=3.95049,`rotation0`=0.113268,`rotation1`=-0.578098,`rotation2`=-0.703593,`rotation3`=0.397403 WHERE `guid`=65618101 AND `id`=656181;
UPDATE `gameobject` SET `orientation`=3.95049,`rotation0`=0.113268,`rotation1`=-0.578098,`rotation2`=-0.703593,`rotation3`=0.397403 WHERE `guid`=65618102 AND `id`=656181;
UPDATE `gameobject` SET `position_x`=-59.663,`position_y`=-4951.528,`position_z`=21.418,`orientation`=4.52634,`rotation0`=-0.23153,`rotation1`=-0.185679,`rotation2`=-0.736018,`rotation3`=0.608436 WHERE `guid`=65618200 AND `id`=656182;

-- Map areas (UiMap 1411 Durotar). Objective areas (Flags 2, as the 12-12 Riverglades rows) around where live players picked the
-- items up (EG Link objectives data, CC BY 4.0, build 71346) and our spawns; Aggor the Young 275666 (drops 286009) at his spawn.
-- Turn-in points on the enders, Turroc 266940 and Orgnil Soulscar 3142. INFERRED: live's own quest_poi rows are not sniffed.
-- Only our own rows (VerifiedBuild 0) are replaced. Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID` IN (96822,99052) AND `VerifiedBuild`=0;
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (96822,99052) AND `VerifiedBuild`=0;
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(96822,0,0,-1,0,0,1,1411,0,0,0,0,0,0,0,0),
(96822,0,1,0,474471,275713,1,1411,0,2,0,0,0,0,0,0),
(96822,1,2,0,474471,275713,1,1411,0,2,0,0,0,0,0,0),
(96822,0,3,1,474472,275716,1,1411,0,2,0,0,0,0,0,0),
(96822,0,4,2,474473,275717,1,1411,0,2,0,0,0,0,0,0),
(99052,0,0,-1,0,0,1,1411,0,0,0,0,0,0,0,0),
(99052,0,1,0,479288,286009,1,1411,0,2,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(96822,0,0,307,-4815,10,0),
(96822,1,0,-192,-5115,23,0),
(96822,1,1,-168,-5115,23,0),
(96822,1,2,-168,-5091,23,0),
(96822,1,3,-192,-5091,23,0),
(96822,2,0,-245,-5004,21,0),
(96822,2,1,-221,-5004,21,0),
(96822,2,2,-221,-4980,21,0),
(96822,2,3,-245,-4980,21,0),
(96822,3,0,-195,-5015,23,0),
(96822,3,1,-168,-5015,23,0),
(96822,3,2,-168,-4984,23,0),
(96822,3,3,-195,-4984,23,0),
(96822,4,0,-72,-4964,21,0),
(96822,4,1,-48,-4964,21,0),
(96822,4,2,-48,-4940,21,0),
(96822,4,3,-72,-4940,21,0),
(99052,0,0,287,-4725,13,0),
(99052,1,0,1167,-5126,0,0),
(99052,1,1,1217,-5126,0,0),
(99052,1,2,1217,-5076,0,0),
(99052,1,3,1167,-5076,0,0);
