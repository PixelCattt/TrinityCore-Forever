-- WoW Forever: greeting menus that live's quest givers show and ours did not (sweep of live greetings vs our menus, 12 Dec).
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf texts.enUS (gossip
-- broadcastTextIds, all builds to 1.60.1.71346). Changed: converted to our tables. The texts are in hotfixes 2026_12_11_52.
-- Only givers where live always showed one text, whose text we can read, and that are not vendors (a new menu on a vendor
-- would need its shop option too). Texts whose words no source has (not in the client tables, not in live's hotfixes) are
-- left out: without the words the server drops the menu (as with Loremaster Dibbs, 2026_12_01_41).
-- A) New menus (id 90000000 + entry) for six quest givers that had none.
-- Leonid Barthalomew the Revered 267008: greeting 317287.
DELETE FROM `npc_text` WHERE `ID`=90267008;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90267008,1,317287,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90267008;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90267008,90267008,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=267008;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (267008,90267008,71346);
-- Wizzle Brassbolts 4453: greeting 212747.
DELETE FROM `npc_text` WHERE `ID`=90004453;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90004453,1,212747,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90004453;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90004453,90004453,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=4453;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (4453,90004453,71346);
-- Krom'rosh 256418: greeting 304915.
DELETE FROM `npc_text` WHERE `ID`=90256418;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90256418,1,304915,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90256418;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90256418,90256418,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=256418;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (256418,90256418,71346);
-- Sirra Von'Indi 268: greeting 322132.
DELETE FROM `npc_text` WHERE `ID`=90000268;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90000268,1,322132,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90000268;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90000268,90000268,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=268;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (268,90000268,71346);
-- Ketharas 256222: greeting 311483.
DELETE FROM `npc_text` WHERE `ID`=90256222;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90256222,1,311483,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90256222;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90256222,90256222,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=256222;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (256222,90256222,71346);
-- Nami 228216: greeting 269614.
DELETE FROM `npc_text` WHERE `ID`=90228216;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90228216,1,269614,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90228216;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90228216,90228216,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=228216;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (228216,90228216,71346);
-- B) Five givers whose own menu (used by no one else) showed the stock text 68 instead of live's greeting; options stay.
-- Aldia 3608: menu 91003608, greeting 320568.
DELETE FROM `npc_text` WHERE `ID`=90003608;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90003608,1,320568,71346);
UPDATE `gossip_menu` SET `TextID`=90003608 WHERE `MenuID`=91003608 AND `TextID` IN (68,90003608);
-- Brom Killian 4598: menu 91004598, greeting 320568.
DELETE FROM `npc_text` WHERE `ID`=90004598;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90004598,1,320568,71346);
UPDATE `gossip_menu` SET `TextID`=90004598 WHERE `MenuID`=91004598 AND `TextID` IN (68,90004598);
-- Mirelle Tremayne 5819: menu 91005819, greeting 319820.
DELETE FROM `npc_text` WHERE `ID`=90005819;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90005819,1,319820,71346);
UPDATE `gossip_menu` SET `TextID`=90005819 WHERE `MenuID`=91005819 AND `TextID` IN (68,90005819);
-- Evie Whirlbrew 11188: menu 91011188, greeting 320568.
DELETE FROM `npc_text` WHERE `ID`=90011188;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90011188,1,320568,71346);
UPDATE `gossip_menu` SET `TextID`=90011188 WHERE `MenuID`=91011188 AND `TextID` IN (68,90011188);
-- Boarton Shadetotem 205729: menu 2998005, greeting 242630.
DELETE FROM `npc_text` WHERE `ID`=90205729;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90205729,1,242630,71346);
UPDATE `gossip_menu` SET `TextID`=90205729 WHERE `MenuID`=2998005 AND `TextID` IN (68,90205729);
-- Safe to run again.
