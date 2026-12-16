-- Quest drops that do not show on the creature's tooltip (Discord, 'Show of Force' 98407: Redridge Thrashers drop the Spiked
-- Collar 280911 but hovering them does not list it). The tooltip's quest line comes from the creature's quest item list
-- (creature_questitem, sent with the creature query). 2026_10_27_30 / 2026_10_27_31 filled it only for Forever creatures
-- (entry 200000+); quest drops that later files gave to classic creatures (2026_10_24_63, 2026_10_26_39, 2026_11_01_13,
-- 2026_11_05_99, ...) never got a row. An offline check of our SQL found about 300 such creature + item pairs, for example
-- Redridge Thrasher 712 / Spiked Collar 280911, Harvest Golem 36 and Harvest Watcher 114 / 255007 in Westfall.
-- Rows: every creature whose normal-difficulty kill loot (its LootID) has a quest-only drop (QuestRequired 1, a plain item, not a
-- reference) that a quest objective asks for, with no row for that item yet. Idx follows the rows the creature already has.
-- Clients that cached the creature need the Cache folder cleared once to see it. Safe to run again (adds only missing pairs).
DROP TEMPORARY TABLE IF EXISTS `qtip_new`;
CREATE TEMPORARY TABLE `qtip_new` (`CreatureEntry` INT UNSIGNED NOT NULL, `ItemId` INT UNSIGNED NOT NULL, PRIMARY KEY (`CreatureEntry`,`ItemId`));
INSERT IGNORE INTO `qtip_new` (`CreatureEntry`,`ItemId`)
SELECT DISTINCT d.`Entry`, l.`Item`
FROM `creature_template_difficulty` d
JOIN `creature_loot_template` l ON l.`Entry` = d.`LootID` AND l.`ItemType` = 0 AND l.`QuestRequired` = 1
JOIN `quest_objectives` o ON o.`Type` = 1 AND o.`ObjectID` = l.`Item`
WHERE d.`DifficultyID` = 0 AND d.`LootID` <> 0
  AND NOT EXISTS (SELECT 1 FROM `creature_questitem` q WHERE q.`CreatureEntry` = d.`Entry` AND q.`DifficultyID` = 0 AND q.`ItemId` = l.`Item`);
INSERT INTO `creature_questitem` (`CreatureEntry`,`DifficultyID`,`Idx`,`ItemId`,`VerifiedBuild`)
SELECT n.`CreatureEntry`, 0, COALESCE(m.`mx`, -1) + ROW_NUMBER() OVER (PARTITION BY n.`CreatureEntry` ORDER BY n.`ItemId`), n.`ItemId`, 0
FROM `qtip_new` n
LEFT JOIN (SELECT `CreatureEntry`, MAX(`Idx`) AS `mx` FROM `creature_questitem` WHERE `DifficultyID` = 0 GROUP BY `CreatureEntry`) m
  ON m.`CreatureEntry` = n.`CreatureEntry`;
DROP TEMPORARY TABLE `qtip_new`;
