-- WoW Forever: three Alliance Tier 0.5 chain quests live has and ours lacked (their Horde twins were in): 84180 Anthion's
-- Parting Words (hunter), 84195 Saving the Best for Last (druid), 84196 Saving the Best for Last (hunter). Without them an
-- Alliance hunter or druid could not get those Tier 0.5 pieces (and the vendor rows keyed on these quests).
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS (builds
-- 1.60.1.71037-71346: title, Alliance race mask, zone 1537, level 60/58, XP x2, objectives and their ids, rewards,
-- details and objective text). Changed: converted to our tables.
-- Built as copies of the Horde twins 84188/84203/84204 with live's Alliance values. INFERRED: the request/reward texts
-- (copied from the Horde twin, live's are not known), givers/enders as the Alliance siblings (84180 from Anthion Harmon
-- 16016, the other two from Deliana 230319; all end at Deliana), and 84195/84196 PrevQuestID 8997 as Alliance sibling 84197.
-- Safe to run again.
-- 84180 Anthion's Parting Words (hunter): Alliance copy of Horde 84188; words and objective ids from live.
DELETE FROM `quest_template` WHERE `ID`=84180;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`;
CREATE TEMPORARY TABLE `tmp_q` AS SELECT * FROM `quest_template` WHERE `ID`=84188;
UPDATE `tmp_q` SET `ID`=84180, `QuestSortID`=1537, `RewardXPMultiplier`=2, `AllowableRaces`=6130900294268439629, `LogDescription`='Return to Deliana in Ironforge with a set of Beaststalker''s Boots, Beaststalker''s Pants and Beaststalker''s Mantle.', `QuestDescription`='Valthalak''s soul was stored in this amulet.  In our greed we foolishly split it into three parts, not knowing the curse that would await us.$B$BThe only way to stop Valthalak''s spell is to put the medallion back together.  Return to Deliana and tell her that Bodley is her only hope for finding the remaining pieces.  Speak to her about any rewards you''ve arranged for.$B$BI, for once, shall rest in peace.  I wish you the best of luck; you shall need every bit of it!', `VerifiedBuild`=71346;
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
DELETE FROM `quest_template_addon` WHERE `ID`=84180;
INSERT INTO `quest_template_addon` (`ID`,`AllowableClasses`,`PrevQuestID`) VALUES (84180,0,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=84180;
DROP TEMPORARY TABLE IF EXISTS `tmp_o`;
CREATE TEMPORARY TABLE `tmp_o` AS SELECT * FROM `quest_objectives` WHERE `QuestID`=84188;
UPDATE `tmp_o` SET `QuestID`=84180, `ID`=CASE `StorageIndex` WHEN 0 THEN 451958 WHEN 1 THEN 451959 WHEN 2 THEN 451960 END, `VerifiedBuild`=71346;
INSERT INTO `quest_objectives` SELECT * FROM `tmp_o`;
DELETE FROM `quest_classic_level` WHERE `ID`=84180;
DROP TEMPORARY TABLE IF EXISTS `tmp_t`;
CREATE TEMPORARY TABLE `tmp_t` AS SELECT * FROM `quest_classic_level` WHERE `ID`=84188;
UPDATE `tmp_t` SET `ID`=84180;
INSERT INTO `quest_classic_level` SELECT * FROM `tmp_t`;
DELETE FROM `quest_request_items` WHERE `ID`=84180;
DROP TEMPORARY TABLE IF EXISTS `tmp_t`;
CREATE TEMPORARY TABLE `tmp_t` AS SELECT * FROM `quest_request_items` WHERE `ID`=84188;
UPDATE `tmp_t` SET `ID`=84180;
INSERT INTO `quest_request_items` SELECT * FROM `tmp_t`;
DELETE FROM `quest_offer_reward` WHERE `ID`=84180;
DROP TEMPORARY TABLE IF EXISTS `tmp_t`;
CREATE TEMPORARY TABLE `tmp_t` AS SELECT * FROM `quest_offer_reward` WHERE `ID`=84188;
UPDATE `tmp_t` SET `ID`=84180;
INSERT INTO `quest_offer_reward` SELECT * FROM `tmp_t`;
DELETE FROM `creature_queststarter` WHERE `quest`=84180;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (16016,84180);
DELETE FROM `creature_questender` WHERE `quest`=84180;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (230319,84180);
-- 84195 Saving the Best for Last (druid): Alliance copy of Horde 84203; words and objective ids from live.
DELETE FROM `quest_template` WHERE `ID`=84195;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`;
CREATE TEMPORARY TABLE `tmp_q` AS SELECT * FROM `quest_template` WHERE `ID`=84203;
UPDATE `tmp_q` SET `ID`=84195, `QuestSortID`=1537, `RewardXPMultiplier`=2, `AllowableRaces`=6130900294268439629, `LogDescription`='Give Deliana your Wildheart Cowl and Wildheart Vest.', `QuestDescription`='That''s an amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved. Now maybe I''ll be able to sleep at night with both eyes shut.$B$BAs to your reward, I believe I have a few things that you''ll really enjoy.', `VerifiedBuild`=71346;
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
DELETE FROM `quest_template_addon` WHERE `ID`=84195;
INSERT INTO `quest_template_addon` (`ID`,`AllowableClasses`,`PrevQuestID`) VALUES (84195,1024,8997);
DELETE FROM `quest_objectives` WHERE `QuestID`=84195;
DROP TEMPORARY TABLE IF EXISTS `tmp_o`;
CREATE TEMPORARY TABLE `tmp_o` AS SELECT * FROM `quest_objectives` WHERE `QuestID`=84203;
UPDATE `tmp_o` SET `QuestID`=84195, `ID`=CASE `StorageIndex` WHEN 0 THEN 452047 WHEN 1 THEN 452048 END, `VerifiedBuild`=71346;
INSERT INTO `quest_objectives` SELECT * FROM `tmp_o`;
DELETE FROM `quest_classic_level` WHERE `ID`=84195;
DROP TEMPORARY TABLE IF EXISTS `tmp_t`;
CREATE TEMPORARY TABLE `tmp_t` AS SELECT * FROM `quest_classic_level` WHERE `ID`=84203;
UPDATE `tmp_t` SET `ID`=84195;
INSERT INTO `quest_classic_level` SELECT * FROM `tmp_t`;
DELETE FROM `quest_request_items` WHERE `ID`=84195;
DROP TEMPORARY TABLE IF EXISTS `tmp_t`;
CREATE TEMPORARY TABLE `tmp_t` AS SELECT * FROM `quest_request_items` WHERE `ID`=84203;
UPDATE `tmp_t` SET `ID`=84195;
INSERT INTO `quest_request_items` SELECT * FROM `tmp_t`;
DELETE FROM `quest_offer_reward` WHERE `ID`=84195;
DROP TEMPORARY TABLE IF EXISTS `tmp_t`;
CREATE TEMPORARY TABLE `tmp_t` AS SELECT * FROM `quest_offer_reward` WHERE `ID`=84203;
UPDATE `tmp_t` SET `ID`=84195;
INSERT INTO `quest_offer_reward` SELECT * FROM `tmp_t`;
DELETE FROM `creature_queststarter` WHERE `quest`=84195;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (230319,84195);
DELETE FROM `creature_questender` WHERE `quest`=84195;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (230319,84195);
-- 84196 Saving the Best for Last (hunter): Alliance copy of Horde 84204; words and objective ids from live.
DELETE FROM `quest_template` WHERE `ID`=84196;
DROP TEMPORARY TABLE IF EXISTS `tmp_q`;
CREATE TEMPORARY TABLE `tmp_q` AS SELECT * FROM `quest_template` WHERE `ID`=84204;
UPDATE `tmp_q` SET `ID`=84196, `QuestSortID`=1537, `RewardXPMultiplier`=2, `AllowableRaces`=6130900294268439629, `LogDescription`='Give Deliana your Beaststalker''s Cap and Beaststalker''s Tunic.', `QuestDescription`='That''s an amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved. Now maybe I''ll be able to sleep at night with both eyes shut.$B$BAs to your reward, I believe I have a few things that you''ll really enjoy.', `VerifiedBuild`=71346;
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
DELETE FROM `quest_template_addon` WHERE `ID`=84196;
INSERT INTO `quest_template_addon` (`ID`,`AllowableClasses`,`PrevQuestID`) VALUES (84196,4,8997);
DELETE FROM `quest_objectives` WHERE `QuestID`=84196;
DROP TEMPORARY TABLE IF EXISTS `tmp_o`;
CREATE TEMPORARY TABLE `tmp_o` AS SELECT * FROM `quest_objectives` WHERE `QuestID`=84204;
UPDATE `tmp_o` SET `QuestID`=84196, `ID`=CASE `StorageIndex` WHEN 0 THEN 452051 WHEN 1 THEN 452052 END, `VerifiedBuild`=71346;
INSERT INTO `quest_objectives` SELECT * FROM `tmp_o`;
DELETE FROM `quest_classic_level` WHERE `ID`=84196;
DROP TEMPORARY TABLE IF EXISTS `tmp_t`;
CREATE TEMPORARY TABLE `tmp_t` AS SELECT * FROM `quest_classic_level` WHERE `ID`=84204;
UPDATE `tmp_t` SET `ID`=84196;
INSERT INTO `quest_classic_level` SELECT * FROM `tmp_t`;
DELETE FROM `quest_request_items` WHERE `ID`=84196;
DROP TEMPORARY TABLE IF EXISTS `tmp_t`;
CREATE TEMPORARY TABLE `tmp_t` AS SELECT * FROM `quest_request_items` WHERE `ID`=84204;
UPDATE `tmp_t` SET `ID`=84196;
INSERT INTO `quest_request_items` SELECT * FROM `tmp_t`;
DELETE FROM `quest_offer_reward` WHERE `ID`=84196;
DROP TEMPORARY TABLE IF EXISTS `tmp_t`;
CREATE TEMPORARY TABLE `tmp_t` AS SELECT * FROM `quest_offer_reward` WHERE `ID`=84204;
UPDATE `tmp_t` SET `ID`=84196;
INSERT INTO `quest_offer_reward` SELECT * FROM `tmp_t`;
DELETE FROM `creature_queststarter` WHERE `quest`=84196;
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (230319,84196);
DELETE FROM `creature_questender` WHERE `quest`=84196;
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (230319,84196);
DROP TEMPORARY TABLE IF EXISTS `tmp_q`; DROP TEMPORARY TABLE IF EXISTS `tmp_o`; DROP TEMPORARY TABLE IF EXISTS `tmp_t`;
