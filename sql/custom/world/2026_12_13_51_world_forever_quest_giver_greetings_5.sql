-- WoW Forever: live greeting menus for 43 more quest givers (follow-up to 2026_12_11_54, _58 and 2026_12_13_50).
-- Live facts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf texts.enUS gossip
-- broadcastTextIds and npcs.json interactions/options (builds 1.60.1.70205-71346). Changed: converted to our tables.
-- Texts come with hotfixes 2026_12_13_53 (Anthion Harmon's 11905 is already in the base hotfixes).
-- Menus are 90000000 + entry; npcflag gets the gossip bit, as live shows Gossip. Givers that sell or fly keep that through
-- an option with live's words and option id (Pix Xizzix, Molkar, Kreza Darkthorn, Toron Rockhoof, Fayran Elthas);
-- Amaryllis Webb's own shop menu 93176000 only lacked its text. Live options whose answers are unknown are left out.
-- Not here: Rethiel 1244 (bugs thread kit rethiel-1211), Leonid Barthalomew 11036 and Rhylin Stonethorn 255151 (ours sell,
-- live shows no shop), Walton 261366 (ours trains, live shows no trainer). Safe to run again.
-- Apothecary Renferrel 1937: greeting 296783
DELETE FROM `npc_text` WHERE `ID`=90001937;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90001937,1,296783,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90001937;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90001937,90001937,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=1937;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (1937,90001937,71346);
-- Hadric Harlson 267009: greeting 316461
DELETE FROM `npc_text` WHERE `ID`=90267009;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90267009,1,316461,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90267009;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90267009,90267009,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=267009;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (267009,90267009,71346);
-- Pix Xizzix 227853: greeting 276311
DELETE FROM `npc_text` WHERE `ID`=90227853;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90227853,1,276311,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90227853;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90227853,90227853,71346);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=90227853;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (90227853,125269,0,1,'What can I purchase?',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=227853;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (227853,90227853,71346);
-- Mazu'kon 264074: greeting 326950
DELETE FROM `npc_text` WHERE `ID`=90264074;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90264074,1,326950,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90264074;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90264074,90264074,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=264074;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (264074,90264074,71346);
-- Rau Cliffrunner 4722: greeting 313824 (live option 'What do you know about this note?' left out: its answer is unknown)
DELETE FROM `npc_text` WHERE `ID`=90004722;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90004722,1,313824,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90004722;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90004722,90004722,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=4722;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (4722,90004722,71346);
-- Amaryllis Webb 217412: greeting 255583
DELETE FROM `npc_text` WHERE `ID`=90217412;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90217412,1,255583,71346);
-- her own shop menu 93176000 had its option but no gossip_menu row (no text): it gets one.
DELETE FROM `gossip_menu` WHERE `MenuID`=93176000;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (93176000,90217412,71346);
-- Umarak 253066: greeting 313982
DELETE FROM `npc_text` WHERE `ID`=90253066;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90253066,1,313982,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90253066;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90253066,90253066,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=253066;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (253066,90253066,71346);
-- Molkar 253140: greeting 303592
DELETE FROM `npc_text` WHERE `ID`=90253140;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90253140,1,303592,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90253140;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90253140,90253140,71346);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=90253140;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (90253140,137077,0,1,'I would like to buy from you.',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=253140;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (253140,90253140,71346);
-- Gurda Wildmane 5412: greeting 302860
DELETE FROM `npc_text` WHERE `ID`=90005412;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90005412,1,302860,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90005412;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90005412,90005412,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=5412;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (5412,90005412,71346);
-- Mithera 254578: greeting 303234
DELETE FROM `npc_text` WHERE `ID`=90254578;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90254578,1,303234,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90254578;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90254578,90254578,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=254578;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (254578,90254578,71346);
-- Woodwyrd 254674: greeting 303328
DELETE FROM `npc_text` WHERE `ID`=90254674;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90254674,1,303328,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90254674;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90254674,90254674,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=254674;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (254674,90254674,71346);
-- Historian Biraxas 255486: greeting 327297
DELETE FROM `npc_text` WHERE `ID`=90255486;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90255486,1,327297,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90255486;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90255486,90255486,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=255486;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (255486,90255486,71346);
-- Kreza Darkthorn 256657: greeting 309569
DELETE FROM `npc_text` WHERE `ID`=90256657;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90256657,1,309569,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90256657;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90256657,90256657,71346);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=90256657;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (90256657,138694,0,1,'Let me browse your goods.',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=256657;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (256657,90256657,71346);
-- Lumina Windsinger 259620: greeting 308733
DELETE FROM `npc_text` WHERE `ID`=90259620;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90259620,1,308733,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90259620;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90259620,90259620,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=259620;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (259620,90259620,71346);
-- Mus'hale 269647: greeting 319607
DELETE FROM `npc_text` WHERE `ID`=90269647;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90269647,1,319607,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90269647;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90269647,90269647,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=269647;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (269647,90269647,71346);
-- Jezap Jinglesprocket 257062: greeting 305875
DELETE FROM `npc_text` WHERE `ID`=90257062;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90257062,1,305875,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90257062;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90257062,90257062,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=257062;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (257062,90257062,71346);
-- "Flipfin" 267806: greeting 317202
DELETE FROM `npc_text` WHERE `ID`=90267806;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90267806,1,317202,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90267806;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90267806,90267806,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=267806;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (267806,90267806,71346);
-- Fayran Elthas 41861: greeting 314852
DELETE FROM `npc_text` WHERE `ID`=90041861;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90041861,1,314852,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90041861;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90041861,90041861,71346);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=90041861;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (90041861,139830,0,2,'I require flight services out of Hyjal.',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=41861;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (41861,90041861,71346);
-- Toron Rockhoof 243855: greeting 303452
DELETE FROM `npc_text` WHERE `ID`=90243855;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90243855,1,303452,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90243855;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90243855,90243855,71346);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=90243855;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES (90243855,137018,0,1,'I''d like to see your wares.',0,0,0,0,0,NULL,0,0,NULL,0,NULL,NULL,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=243855;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (243855,90243855,71346);
-- Zet'gan 244511: greeting 314543
DELETE FROM `npc_text` WHERE `ID`=90244511;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90244511,1,314543,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90244511;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90244511,90244511,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=244511;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (244511,90244511,71346);
-- Skylord Omnuron 254131: greeting 303445
DELETE FROM `npc_text` WHERE `ID`=90254131;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90254131,1,303445,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90254131;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90254131,90254131,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=254131;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (254131,90254131,71346);
-- Thisalee Crow 254915: greeting 317948
DELETE FROM `npc_text` WHERE `ID`=90254915;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90254915,1,317948,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90254915;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90254915,90254915,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=254915;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (254915,90254915,71346);
-- Shalla'kal 255683: greeting 309393
DELETE FROM `npc_text` WHERE `ID`=90255683;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90255683,1,309393,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90255683;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90255683,90255683,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=255683;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (255683,90255683,71346);
-- Kala'th 255693: greeting 318589
DELETE FROM `npc_text` WHERE `ID`=90255693;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90255693,1,318589,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90255693;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90255693,90255693,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=255693;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (255693,90255693,71346);
-- Elder Mistpaw 256627: greeting 314588
DELETE FROM `npc_text` WHERE `ID`=90256627;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90256627,1,314588,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90256627;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90256627,90256627,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=256627;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (256627,90256627,71346);
-- Osi Mistpaw 256646: greeting 309803
DELETE FROM `npc_text` WHERE `ID`=90256646;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90256646,1,309803,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90256646;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90256646,90256646,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=256646;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (256646,90256646,71346);
-- Elder Pinespeaker 256650: greeting 314587
DELETE FROM `npc_text` WHERE `ID`=90256650;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90256650,1,314587,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90256650;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90256650,90256650,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=256650;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (256650,90256650,71346);
-- Thobon Sapclaw 256660: greeting 310113
DELETE FROM `npc_text` WHERE `ID`=90256660;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90256660,1,310113,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90256660;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90256660,90256660,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=256660;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (256660,90256660,71346);
-- Renalard 259695: greeting 318591
DELETE FROM `npc_text` WHERE `ID`=90259695;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90259695,1,318591,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90259695;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90259695,90259695,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=259695;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (259695,90259695,71346);
-- Suma Mossmane 260661: greeting 309817
DELETE FROM `npc_text` WHERE `ID`=90260661;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90260661,1,309817,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90260661;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90260661,90260661,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=260661;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (260661,90260661,71346);
-- Eluneth 264089: greeting 314339
DELETE FROM `npc_text` WHERE `ID`=90264089;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90264089,1,314339,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90264089;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90264089,90264089,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=264089;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (264089,90264089,71346);
-- Marn Euhorn 264795: greeting 316215
DELETE FROM `npc_text` WHERE `ID`=90264795;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90264795,1,316215,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90264795;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90264795,90264795,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=264795;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (264795,90264795,71346);
-- Maerion Thaelemaches 267097: greeting 316553
DELETE FROM `npc_text` WHERE `ID`=90267097;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90267097,1,316553,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90267097;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90267097,90267097,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=267097;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (267097,90267097,71346);
-- Yashiro 267121: greeting 316708
DELETE FROM `npc_text` WHERE `ID`=90267121;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90267121,1,316708,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90267121;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90267121,90267121,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=267121;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (267121,90267121,71346);
-- Jereman 267158: greeting 325388 (live option 'two Jereman questions' left out: its answer is unknown)
DELETE FROM `npc_text` WHERE `ID`=90267158;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90267158,1,325388,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90267158;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90267158,90267158,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=267158;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (267158,90267158,71346);
-- Tiala Whitemane 40833: greeting 316103
DELETE FROM `npc_text` WHERE `ID`=90040833;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90040833,1,316103,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90040833;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90040833,90040833,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=40833;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (40833,90040833,71346);
-- Liranne 255385: greeting 303927
DELETE FROM `npc_text` WHERE `ID`=90255385;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90255385,1,303927,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90255385;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90255385,90255385,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=255385;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (255385,90255385,71346);
-- Marshal Ryan 257250: greeting 308441
DELETE FROM `npc_text` WHERE `ID`=90257250;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90257250,1,308441,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90257250;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90257250,90257250,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=257250;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (257250,90257250,71346);
-- Bruegs Kindleborn 257597: greeting 307503
DELETE FROM `npc_text` WHERE `ID`=90257597;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90257597,1,307503,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90257597;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90257597,90257597,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=257597;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (257597,90257597,71346);
-- Ember Bladewhisper 260080: greeting 309427
DELETE FROM `npc_text` WHERE `ID`=90260080;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90260080,1,309427,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90260080;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90260080,90260080,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=260080;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (260080,90260080,71346);
-- Gerrig Bonegrip 2786: greeting 212753
DELETE FROM `npc_text` WHERE `ID`=90002786;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90002786,1,212753,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90002786;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90002786,90002786,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=2786;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (2786,90002786,71346);
-- Archaeologist Hollee 2913: greeting 322483
DELETE FROM `npc_text` WHERE `ID`=90002913;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90002913,1,322483,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90002913;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90002913,90002913,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=2913;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (2913,90002913,71346);
-- Anthion Harmon 16016: greeting 11905
DELETE FROM `npc_text` WHERE `ID`=90016016;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90016016,1,11905,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90016016;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90016016,90016016,71346);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=16016;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (16016,90016016,71346);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (1937,267009,227853,264074,4722,217412,253066,253140,5412,254578,254674,255486,256657,259620,269647,257062,267806,41861,243855,244511,254131,254915,255683,255693,256627,256646,256650,256660,259695,260661,264089,264795,267097,267121,267158,40833,255385,257250,257597,260080,2786,2913,16016);
