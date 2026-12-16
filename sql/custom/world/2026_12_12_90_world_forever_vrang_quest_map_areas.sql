-- Bruised Pride and Lion Hides 95494 and Vrang's Game 95507 (Vrang Wildgore 3682, the Barrens) show no area on the map: the quests
-- have no quest_poi rows at all (dreamcye_18196, Discord 2026-12-12). Built from our own spawns, as the Durotar areas of
-- 2026_11_12_09: one area per spawn group, 15 yards wider, plus Vrang's spot for the turn-in.
-- Savannah Lion Hide 269715 drops from Savannah Patriarch 3241 (near Vrang) and Savannah Matriarch 3416 (south Barrens);
-- Trapped Game 269719 from the Sprung Traps 640104 around Vrang. INFERRED: live areas are not sniffed, so the shapes are ours,
-- not Blizzard's. Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID` IN (95494,95507);
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(95494,0,0,-1,0,0,1,1413,0,0,0,0,0,0,0,0),
(95494,0,1,1,470742,269715,1,1413,0,0,0,0,0,0,0,0),
(95494,1,2,1,470742,269715,1,1413,0,0,0,0,0,0,0,0),
(95507,0,0,-1,0,0,1,1413,0,0,0,0,0,0,0,0),
(95507,0,1,1,470747,269719,1,1413,0,0,0,0,0,0,0,0);

DELETE FROM `quest_poi_points` WHERE `QuestID` IN (95494,95507);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
-- Vrang Wildgore
(95494,0,0,787,-1815,92,0),
-- Savannah Patriarch 3241 near Vrang
(95494,1,0,476,-1818,92,0),(95494,1,1,480,-1998,92,0),(95494,1,2,693,-2149,92,0),(95494,1,3,677,-1881,92,0),(95494,1,4,598,-1730,92,0),
-- Savannah Matriarch 3416 (and the one Patriarch there), south Barrens
(95494,2,0,-805,-3326,92,0),(95494,2,1,-645,-3709,92,0),(95494,2,2,-572,-3681,92,0),(95494,2,3,-560,-3663,92,0),
(95494,2,4,-567,-3640,92,0),(95494,2,5,-788,-3329,92,0),
-- Vrang Wildgore
(95507,0,0,787,-1815,92,0),
-- Sprung Trap 640104
(95507,1,0,168,-1695,92,0),(95507,1,1,758,-2478,92,0),(95507,1,2,875,-2241,92,0),(95507,1,3,676,-1689,92,0);
