-- The Angry Scytheclaws 905 (Barrens): the map showed only the turn-in, no marks for the three raptor nests (Discord 12-16,
-- KRUK31). The quest asks you to visit the Blue (6907), Yellow (6908) and Red (6906) Raptor Nest objects; each objective now
-- gets an area on the Barrens map (UiMap 1413) around its nest, 40 yards a side, as 2026_12_12_94 does for Valuable Vantages.
-- The turn-in mark (Idx1 5, from the WotLK POI data) stays. Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID`=905 AND `Idx1` IN (0,1,2);
DELETE FROM `quest_poi_points` WHERE `QuestID`=905 AND `Idx1` IN (0,1,2);
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(905,0,0,0,90009050,6907,1,1413,0,2,0,0,0,0,0,0),
(905,0,1,1,90009051,6908,1,1413,0,2,0,0,0,0,0,0),
(905,0,2,2,90009052,6906,1,1413,0,2,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(905,0,0,-1522,-2727,93,0),
(905,0,1,-1482,-2727,93,0),
(905,0,2,-1482,-2687,93,0),
(905,0,3,-1522,-2687,93,0),
(905,1,0,-1547,-2668,92,0),
(905,1,1,-1507,-2668,92,0),
(905,1,2,-1507,-2628,92,0),
(905,1,3,-1547,-2628,92,0),
(905,2,0,-1553,-2713,91,0),
(905,2,1,-1513,-2713,91,0),
(905,2,2,-1513,-2673,91,0),
(905,2,3,-1553,-2673,91,0);
