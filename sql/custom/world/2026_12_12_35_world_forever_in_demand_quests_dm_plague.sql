-- Pix Xizzix (Booty Bay) "In Demand" quests 96076 Ancient Elven Curiosities (Dire Maul) and 96087 Plague Records
-- (Scholomance / Stratholme): live has them next to 96075 and 96088, which we already have; ours lacked both, and the six
-- boss items never dropped. Safe to run again.
-- Live quest data (titles, texts, objectives, flags, reward): Data from Efficient Games (https://efficient.games), licensed
-- under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests,
-- creature_details (quest items). Changed: converted to our tables, built like our 96088.
-- INFERRED: the turn-in texts (live has none captured; the reward text is the series' own, the request line follows the
-- series' pattern), and the drop chance 25 % (live 2 of 8 loot windows for the sibling Nefarian's Remit).
DELETE FROM `quest_template` WHERE `ID` IN (96076,96087);
CREATE TEMPORARY TABLE `tmp_q` SELECT * FROM `quest_template` WHERE `ID`=96088;
UPDATE `tmp_q` SET `ID`=96076, `LogTitle`='In Demand - Ancient Elven Curiosities',
  `LogDescription`='Travel to Dire Maul to acquire a Felvine Seed from Alzzin the Wildshaper, an Ancient Memento from Prince Tortheldrin, and an Earthstone Diamond Pinky Ring from King Gordok, and bring them to Pix Xizzix in Booty Bay.',
  `QuestDescription`='My employers are looking to get their hands on magical curiosities from the ruined elven city of Eldre''Thalas, now known as Dire Maul. Some kind of magical research. In any case, if you could acquire these items, I can afford to reward you generously.\r\n\r\nRetrieve a Felvine Seed from Alzzin the Wildshaper in the eastern wing, an Ancient Memento from Prince Tortheldrin in the western wing, and an Earthstone Diamond Pinky Ring from King Gordok in the northern wing.',
  `VerifiedBuild`=71346;
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
UPDATE `tmp_q` SET `ID`=96087, `LogTitle`='In Demand - Plague Records',
  `LogDescription`='Acquire Headmaster''s Records from Darkmaster Gandling, Grain Shipment Orders from Baron Rivendare, and Dathrohan''s Correspondence from Grand Crusader Saidan Dathrohan, and bring them to Pix Xizzix in Booty Bay.',
  `QuestDescription`='A group of historians contracted me to recover records of the great plague. Prove who''s guilty and who''s not or some such. Acquire a few of these records for me, and I''ll reward you generously.\r\n\r\nRetrieve the Headmaster''s Records from Darkmaster Gandling in the Scholomance, Grain Shipment Orders from Baron Rivendare in the ever-burning city of Stratholme, and Dathrohan''s Correspondence from Grand Crusader Saidan Dathrohan in the Scarlet Bastion of Stratholme.';
INSERT INTO `quest_template` SELECT * FROM `tmp_q`;
DROP TEMPORARY TABLE `tmp_q`;

DELETE FROM `quest_objectives` WHERE `QuestID` IN (96076,96087);
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Description`,`Visible`,`VerifiedBuild`) VALUES
(472097,96076,1,0,1,272020,1,0,0,0,'',1,71346),
(472098,96076,1,1,4,272022,1,0,0,0,'',1,71346),
(472099,96076,1,2,5,272021,1,0,0,0,'',1,71346),
(472147,96087,1,0,0,272023,1,0,0,0,'',1,71346),
(472148,96087,1,1,2,272024,1,0,0,0,'',1,71346),
(472149,96087,1,2,3,272025,1,0,0,0,'',1,71346);

DELETE FROM `quest_template_addon` WHERE `ID` IN (96076,96087);
INSERT INTO `quest_template_addon` SELECT 96076,`MaxLevel`,`AllowableClasses`,`SourceSpellID`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`BreadcrumbForQuestId`,`RewardMailTemplateID`,`RewardMailDelay`,`RequiredSkillID`,`RequiredSkillPoints`,`RequiredMinRepFaction`,`RequiredMaxRepFaction`,`RequiredMinRepValue`,`RequiredMaxRepValue`,`ProvidedItemCount`,`SpecialFlags`,`ScriptName` FROM `quest_template_addon` WHERE `ID`=96088;
INSERT INTO `quest_template_addon` SELECT 96087,`MaxLevel`,`AllowableClasses`,`SourceSpellID`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`BreadcrumbForQuestId`,`RewardMailTemplateID`,`RewardMailDelay`,`RequiredSkillID`,`RequiredSkillPoints`,`RequiredMinRepFaction`,`RequiredMaxRepFaction`,`RequiredMinRepValue`,`RequiredMaxRepValue`,`ProvidedItemCount`,`SpecialFlags`,`ScriptName` FROM `quest_template_addon` WHERE `ID`=96088;

DELETE FROM `quest_template_classic_level` WHERE `ID` IN (96076,96087);
INSERT INTO `quest_template_classic_level` SELECT 96076,`LevelType`,`QuestLevel` FROM `quest_template_classic_level` WHERE `ID`=96088;
INSERT INTO `quest_template_classic_level` SELECT 96087,`LevelType`,`QuestLevel` FROM `quest_template_classic_level` WHERE `ID`=96088;
DELETE FROM `quest_classic_level` WHERE `ID` IN (96076,96087);
INSERT INTO `quest_classic_level` SELECT 96076,`QuestLevel`,`MinLevel`,`MaxLevel` FROM `quest_classic_level` WHERE `ID`=96088;
INSERT INTO `quest_classic_level` SELECT 96087,`QuestLevel`,`MinLevel`,`MaxLevel` FROM `quest_classic_level` WHERE `ID`=96088;

DELETE FROM `quest_offer_reward` WHERE `ID` IN (96076,96087);
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES
(96076,'Well done. My buyers will pay well for these. Enjoy the spoils!',0),
(96087,'Well done. My buyers will pay well for these. Enjoy the spoils!',0);
DELETE FROM `quest_request_items` WHERE `ID` IN (96076,96087);
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES
(96076,'You fetch me those curiosities yet?',0),
(96087,'You fetch me those records yet?',0);

DELETE FROM `creature_queststarter` WHERE `quest` IN (96076,96087);
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (227853,96076),(227853,96087);
DELETE FROM `creature_questender` WHERE `quest` IN (96076,96087);
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (227853,96076),(227853,96087);

-- The six items, only while the quest needs them (Dathrohan's loot table is Balnazzar's, 10813).
DELETE FROM `creature_loot_template` WHERE `Item` BETWEEN 272020 AND 272025;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(11492,0,272020,25,1,1,0,1,1,'In Demand 96076: Felvine Seed (live quest item of Alzzin; chance INFERRED)'),
(11486,0,272021,25,1,1,0,1,1,'In Demand 96076: Ancient Memento (live quest item of Tortheldrin; chance INFERRED)'),
(11501,0,272022,25,1,1,0,1,1,'In Demand 96076: Earthstone Diamond Pinky Ring (live quest item of King Gordok; chance INFERRED)'),
(1853,0,272023,25,1,1,0,1,1,'In Demand 96087: Headmaster''s Records (live quest item of Gandling; chance INFERRED)'),
(10440,0,272024,25,1,1,0,1,1,'In Demand 96087: Grain Shipment Orders (live quest item of Rivendare; chance INFERRED)'),
(10813,0,272025,25,1,1,0,1,1,'In Demand 96087: Dathrohan''s Correspondence (live quest item of Dathrohan/Balnazzar; chance INFERRED)');
