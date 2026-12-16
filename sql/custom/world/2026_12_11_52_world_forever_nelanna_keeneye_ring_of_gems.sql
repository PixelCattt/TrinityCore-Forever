-- WoW Forever: Nelanna Keeneye 266861, the Watchers' quartermaster in Winterspring, and her quest A Ring of Gems 97235, both new
-- on live with the Barrow Deeps (live build 71346). Neither was in our world.
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf build 1.60.1.71346 (npcs,
-- creature_details, vendors, quests, texts, turn_ins). Changed: converted to our tables.
-- Live: level 63 elite humanoid, title Quartermaster, display 144275 scale 1.05, CreatureDifficultyID 350476, flags 0x8000000,
-- health multiplier 1, friendly to the Horde; gossip + vendor (repairs) + quest giver; seen standing at 6622, -4076.7
-- (map 1, Winterspring) on two visits; sells Intricate Filigree 277153 and Gray Warden Saber Mount 280579; greeting text 318415
-- (added by hotfixes 2026_12_11_51); vendor option 140760 "I would like to buy from you.".
-- INFERRED: faction 35 (live only shows "friendly"); z 662.5 and facing (ground of the Solid Chest 6 yd away, guid 30049139);
-- no wander; respawn 300 s; ContentTuning 0 like our other level 63 quest givers. Thera Duskwhisper 268606 stands next to her on
-- live; she only takes Unsullied Owl Statuette 97267, whose statuette drops from Barrow Deeps trash we do not have yet, so she
-- is left for the raid work. Safe to run again.
DELETE FROM `creature_template` WHERE `entry`=266861;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(266861,0,0,'Nelanna Keeneye',NULL,'Quartermaster',NULL,NULL,0,0,35,4227,1.0,1.142857,1.05,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71346);
DELETE FROM `creature_template_difficulty` WHERE `Entry`=266861;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(266861,0,0,0,0,0,1,1,1,1,350476,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71346);
DELETE FROM `creature_template_model` WHERE `CreatureID`=266861;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(266861,0,144275,1.05,1,71346);
DELETE FROM `creature_classic_level` WHERE `entry`=266861;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (266861,63,63);
-- Gossip: greeting 318415, the vendor option, and the menu on the template (ids 90000000 + entry).
DELETE FROM `npc_text` WHERE `ID`=90266861;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90266861,1,318415,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90266861;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90266861,90266861,71346);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=90266861;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(90266861,140760,0,1,'I would like to buy from you.',2583,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=266861;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (266861,90266861,71346);
-- Vendor: the two items live sells (price and any reputation need come from the items' own data).
DELETE FROM `npc_vendor` WHERE `entry`=266861;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`) VALUES
(266861,1,277153,0,0,0,1,NULL,0,0,71346),
(266861,2,280579,0,0,0,1,NULL,0,0,71346);
-- Spawn (guid from our block 48188000-48188999).
DELETE FROM `creature` WHERE `guid`=48188001;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48188001,266861,1,618,0,'0',0,0,0,-1,0,0,6622.0,-4076.7,662.5,3.14,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71346);
-- 97235 A Ring of Gems (level 60, min 60, live build 71346): Nelanna Keeneye 266861 in Winterspring gives and takes it (EG Link npcs offers/takes). Live gates it in some way to players who have helped in the Barrow Deeps (her greeting says so); the gate is not known, so it is open to every level 60 (INFERRED).
DELETE FROM `quest_template` WHERE `ID`=97235;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(97235,2,618,0,0,0,1.0,0,1.0,0,0,3145736,0,0,0,18446744073709551615,275968,1,275969,1,275970,1,275971,1,'A Ring of Gems','Acquire $1oa Enchanted Thorium Bars for Nelanna Keeneye in Winterspring.','$n, a moment of your time, please?

I have heard the others speak praise of your deeds within the Barrow Deeps. Conveniently, I was recently commissioned to create rings to empower our ranks. I would like to give you the opportunity to pick the first among those I craft. I have the gemstones necessary, but without enchanted metals they will fail to be of any use.

Enchanted Thorium Bars will satisfy this need. I, and the Watchers, would be grateful if you could procure some for us.','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=97235;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(475493,97235,1,0,0,12655,8,0,1,NULL,71346);
DELETE FROM `quest_template_addon` WHERE `ID`=97235;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97235,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97235;
DELETE FROM `quest_classic_level` WHERE `ID`=97235;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97235,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97235;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97235,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=97235;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (97235,0,0,0,0,'I can craft the rings quickly once I have the metal. Have you had any luck?',71346);
DELETE FROM `quest_offer_reward` WHERE `ID`=97235;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97235,0,0,0,0,0,0,0,0,'Marvelous, I will begin crafting these immediately. You are free to observe, perhaps you will have a favorite picked out before I am even finished.',71346);
DELETE FROM `creature_queststarter` WHERE `quest`=97235;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97235;
DELETE FROM `creature_questender` WHERE `quest`=97235;
DELETE FROM `gameobject_questender` WHERE `quest`=97235;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (266861,97235,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (266861,97235,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (266861);

