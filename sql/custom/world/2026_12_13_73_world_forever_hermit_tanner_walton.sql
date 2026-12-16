-- DreamCye (Discord 12-13), Barrens: Walton 261366 (the hermit tanner on the ridge over the Dry Hills).
-- 1. The Hermit Tanner 95495 had no quest POI, so the map showed nowhere to hand it in: turn-in POI at Walton (like 95621).
DELETE FROM `quest_poi` WHERE `QuestID`=95495;
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(95495,0,0,-1,0,0,1,1413,0,0,0,0,0,0,0,0);
DELETE FROM `quest_poi_points` WHERE `QuestID`=95495;
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(95495,0,0,842,-1633,213,0);
-- 2. Unwelcome Guests 95508: Terry Longdrink and his two Kul Tiras Marines were summoned with 1 in action_param4, which is the
--    stored-target id, not "attack the invoker" (that is flag 4 in action_param5). They stood idle and despawned after 3 min.
UPDATE `smart_scripts` SET `action_param4`=0, `action_param5`=4 WHERE `entryorguid`=261366 AND `source_type`=0 AND `id` IN (0,1,2) AND `action_type`=12;
