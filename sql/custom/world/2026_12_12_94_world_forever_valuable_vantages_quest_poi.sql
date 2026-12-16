-- Valuable Vantages (98095, Hillsbrad Foothills), RU forum 12-14 (_barselon_, row 825): the quest showed nothing on the map.
-- Map areas (UiMap 1424 Hillsbrad Foothills, Flags 2 as our other objective areas) around the three vial credit NPCs where
-- 2026_12_06_73 placed them (western = the live-sniffed 270575; northern 270574; southern 270573 at Wowhead Forever 74.2 73.5),
-- and the turn-in point on Deathstalker Masoj 270438. INFERRED: live's own quest_poi rows for 98095 are not in any data we have.
-- Only our own rows (VerifiedBuild 0) are replaced. Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID`=98095 AND `VerifiedBuild`=0;
DELETE FROM `quest_poi_points` WHERE `QuestID`=98095 AND `VerifiedBuild`=0;
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(98095,0,0,-1,0,0,0,1424,0,0,0,0,0,0,0,0),
(98095,0,1,0,476860,270575,0,1424,0,2,0,0,0,0,0,0),
(98095,0,2,1,476861,270574,0,1424,0,2,0,0,0,0,0,0),
(98095,0,3,2,476862,270573,0,1424,0,2,0,0,0,0,0,0);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(98095,0,0,-748,-981,54,0),
(98095,1,0,-294,-317,170,0),
(98095,1,1,-254,-317,170,0),
(98095,1,2,-254,-277,170,0),
(98095,1,3,-294,-277,170,0),
(98095,2,0,-268,-1242,119,0),
(98095,2,1,-228,-1242,119,0),
(98095,2,2,-228,-1202,119,0),
(98095,2,3,-268,-1202,119,0),
(98095,3,0,-1188,-1328,86,0),
(98095,3,1,-1148,-1328,86,0),
(98095,3,2,-1148,-1288,86,0),
(98095,3,3,-1188,-1288,86,0);
