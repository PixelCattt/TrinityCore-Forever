-- WoW Forever: live greetings for seven more quest givers whose live greeting text we already ship but never show
-- (follow-up to 2026_12_11_54 and 2026_12_11_58).
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf texts.enUS gossip
-- broadcastTextIds (builds 1.60.1.71139-71346). Changed: converted to our tables.
-- All texts are already in our hotfixes (2026_10_01_02, 2026_11_13_53, 2026_12_03_86), so no hotfix file is needed.
-- Own menus: 90000000 + entry. Shared menus (Sam's 42965, the inn menu 342) are left alone; those givers get their own copy.
-- Safe to run again.

-- Kelsey Fargo 247226 (Junior Mining Trainer): own menu 39900 showed npc_text 1 (50429 "Greetings, $n."); live greets with 293810.
DELETE FROM `npc_text` WHERE `ID`=90247226;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90247226,1,293810,71346);
UPDATE `gossip_menu` SET `TextID`=90247226 WHERE `MenuID`=39900 AND `TextID`=1;

-- Ott 3539 (Weaponsmith): own menu 91003539 showed npc_text 68 (50429); live greets with 325094.
DELETE FROM `npc_text` WHERE `ID`=90003539;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90003539,1,325094,71346);
UPDATE `gossip_menu` SET `TextID`=90003539 WHERE `MenuID`=91003539 AND `TextID`=68;

-- Gorg 256655 (Cook): live shows the classic cooking trainer texts 9685/9686/9687, which are menu 5854 (texts picked by
-- Cooking skill through conditions, the same menu as the other cooking trainers). His own menu 2998014 showed 50429.
-- Trainer list 36 stays; creature_trainer gets the row for menu 5854 option 0.
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=256655;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (256655,5854,71346);
DELETE FROM `creature_trainer` WHERE `CreatureID`=256655 AND `MenuID`=5854 AND `OptionID`=0;
INSERT INTO `creature_trainer` (`CreatureID`,`TrainerID`,`MenuID`,`OptionID`) VALUES (256655,36,5854,0);

-- Sam Sarsaparilla 263399 (13 quests): ours showed 313486 from menu 42965 (shared by 7 NPCs); live greets with 313261.
DELETE FROM `npc_text` WHERE `ID`=90263399;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90263399,1,313261,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90263399;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90263399,90263399,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=263399;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (263399,90263399,71346);

-- Innkeeper Zizplink 255894: ours showed the shared inn menu 342 ("Welcome to my Inn", 2821); live greets with 308645.
-- His own menu copies all six inn options (and their holiday conditions) with new option ids 90255890-90255895;
-- his Trick or Treat SmartAI line follows the new menu.
DELETE FROM `npc_text` WHERE `ID`=90255894;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90255894,1,308645,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90255894;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90255894,90255894,71346);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=90255894;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 90255894, 90255890 + `OptionID`, `OptionID`, `OptionNpc`, `OptionText`, `OptionBroadcastTextID`, `Language`, `Flags`, `ActionMenuID`, `ActionPoiID`,
       `GossipNpcOptionID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `SpellID`, `OverrideIconID`, 71346
FROM `gossip_menu_option` WHERE `MenuID`=342 AND `OptionID` BETWEEN 0 AND 5;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=90255894;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
SELECT `SourceTypeOrReferenceId`, 90255894, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`,
       `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, CONCAT('Innkeeper Zizplink: ', `Comment`)
FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=342;
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=255894;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (255894,90255894,71346);
UPDATE `smart_scripts` SET `event_param1`=90255894 WHERE `entryorguid`=255894 AND `source_type`=0 AND `id`=0 AND `event_type`=62 AND `event_param1`=342;

-- Keeper Remulos 11832 and Zor Lonetree 4047: no menu at all; live greets both with "Greetings, traveler." (live uses two
-- text ids with that same wording, 255545 and 313486; 313486 picked, the words are identical). Remulos's third live id
-- 303445 has no known text and is left out (INFERRED: one text for every state).
DELETE FROM `npc_text` WHERE `ID` IN (90011832,90004047);
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90011832,1,313486,71346),(90004047,1,313486,71346);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (90011832,90004047);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90011832,90011832,71346),(90004047,90004047,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (11832,4047);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (11832,90011832,71346),(4047,90004047,71346);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (11832,4047);
