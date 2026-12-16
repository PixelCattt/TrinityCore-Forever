-- 13 exploration quests show their one step twice (twinwtf, Discord 2026-12-11: The Jasperlode Mine 76 has "both conditions"):
-- 2026_10_25_02 gave quests without an exploration objective a display-only one (Type 10, ID 9000xxxx, ObjectID -1 or the
-- trigger), and later the live objective of the same quests came in from the client cache (2026_11_12_03 / 2026_11_12_14,
-- EG Link, VerifiedBuild 70862/70888) on the same storage index. Both lines tick together, but the quest log lists two.
-- The live objective stays (its id is the client's); it takes over our text where it has none (the cache row carried no
-- text), and the locale rows of ours move to it. Then ours goes. Safe to run again.
UPDATE `quest_objectives` `b`
JOIN `quest_objectives` `a` ON `a`.`QuestID` = `b`.`QuestID` AND `a`.`StorageIndex` = `b`.`StorageIndex` AND `a`.`Type` = `b`.`Type`
SET `b`.`Description` = `a`.`Description`
WHERE `a`.`ID` IN (90000760,90002010,90005780,90008700,90011490,90014480,90060250,90016580,90022400,90029890,90012650,90048420,90048110)
  AND `b`.`ID` IN (385473,385476,385482,385484,385491,385492,385496,385504,385513,385514,385516,385518,385519)
  AND (`b`.`Description` IS NULL OR `b`.`Description` = '');

INSERT IGNORE INTO `quest_objectives_locale` (`ID`,`locale`,`QuestId`,`StorageIndex`,`Description`,`VerifiedBuild`)
SELECT `b`.`ID`, `l`.`locale`, `l`.`QuestId`, `l`.`StorageIndex`, `l`.`Description`, 0
FROM `quest_objectives_locale` `l`
JOIN `quest_objectives` `a` ON `a`.`ID` = `l`.`ID`
JOIN `quest_objectives` `b` ON `b`.`QuestID` = `a`.`QuestID` AND `b`.`StorageIndex` = `a`.`StorageIndex` AND `b`.`Type` = `a`.`Type`
WHERE `l`.`ID` IN (90000760,90002010,90005780,90008700,90011490,90014480,90060250,90016580,90022400,90029890,90012650,90048420,90048110)
  AND `b`.`ID` IN (385473,385476,385482,385484,385491,385492,385496,385504,385513,385514,385516,385518,385519);

DELETE FROM `quest_objectives_locale` WHERE `ID` IN (90000760,90002010,90005780,90008700,90011490,90014480,90060250,90016580,90022400,90029890,90012650,90048420,90048110);
DELETE FROM `quest_objectives` WHERE `VerifiedBuild` = 0 AND `ID` IN (90000760,90002010,90005780,90008700,90011490,90014480,90060250,90016580,90022400,90029890,90012650,90048420,90048110);
