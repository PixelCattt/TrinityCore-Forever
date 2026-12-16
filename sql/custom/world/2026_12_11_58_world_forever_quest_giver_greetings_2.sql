-- WoW Forever: greeting menus for nine more quest givers live greets with a text and ours did not (follow-up to 2026_12_11_54).
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf texts.enUS gossip
-- broadcastTextIds and npcs.json interactions (builds 1.60.1.71139-71346). Changed: converted to our tables.
-- The texts: seven are already in our hotfixes (2026_11_13_53, 2026_12_03_86); Bel'dugur's and Dibbs's come with hotfixes
-- 2026_12_11_53 (from the live hotfix cache). Menus are 90000000 + entry; npcflag gets the gossip bit, as live shows Gossip.
-- Kin'weelay keeps his shop (ours sells The Tale of I'lalai books there): his menu gets a shop option with live's option words
-- ("I have lost my copy of The Tale of I'lalai...", live option 139256). On live that option hands the book over by script;
-- opening the shop instead is INFERRED/ours. Ashe Amberhall's "Tell me about Farholde." is left out (its answer is unknown).
-- Loremaster Dibbs: redoes 2026_12_01_40/41 now the text is known. Safe to run again.
-- Keeper Bel'dugur 2934: greeting 212752.
DELETE FROM `npc_text` WHERE `ID`=90002934;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90002934,1,212752,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90002934;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90002934,90002934,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=2934;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (2934,90002934,71346);
-- Lotwil Veriatus 2921: greeting 212751.
DELETE FROM `npc_text` WHERE `ID`=90002921;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90002921,1,212751,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90002921;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90002921,90002921,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=2921;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (2921,90002921,71346);
-- Captain Pentigast 5396: greeting 302854.
DELETE FROM `npc_text` WHERE `ID`=90005396;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90005396,1,302854,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90005396;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90005396,90005396,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=5396;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (5396,90005396,71346);
-- Halligan Turner 256438: greeting 304927.
DELETE FROM `npc_text` WHERE `ID`=90256438;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90256438,1,304927,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90256438;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90256438,90256438,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=256438;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (256438,90256438,71346);
-- Demar Brant 257558: greeting 307841.
DELETE FROM `npc_text` WHERE `ID`=90257558;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90257558,1,307841,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90257558;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90257558,90257558,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=257558;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (257558,90257558,71346);
-- Ashe Amberhall 257591: greeting 307855.
DELETE FROM `npc_text` WHERE `ID`=90257591;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90257591,1,307855,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90257591;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90257591,90257591,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=257591;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (257591,90257591,71346);
-- Dudd Fizzlescroll 260873: greeting 310080.
DELETE FROM `npc_text` WHERE `ID`=90260873;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90260873,1,310080,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90260873;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90260873,90260873,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=260873;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (260873,90260873,71346);
-- Loremaster Dibbs 2277: greeting 321010.
DELETE FROM `npc_text` WHERE `ID`=90002277;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90002277,1,321010,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90002277;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90002277,90002277,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=2277;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (2277,90002277,71346);
-- Kin'weelay 2519: greeting 311861.
DELETE FROM `npc_text` WHERE `ID`=90002519;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90002519,1,311861,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90002519;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90002519,90002519,71346);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=90002519;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(90002519,139256,0,1,'I have lost my copy of The Tale of I''lalai. Can I have another?',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=2519;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (2519,90002519,71346);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (2934,2921,5396,256438,257558,257591,260873,2277,2519);
