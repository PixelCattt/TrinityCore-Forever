-- Open-world creature loot as live Forever drops it. Safe to run again.
-- Live drops: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf loot (solo corpse windows).
-- Chance = live drops / live loot windows. Only items 3+ times in 20+ windows (5 %+), or quest items 3+ times.

-- 1) Six Forever humanoids/dragonkin had NO loot table on our side (gold only); live drops cloth, potions and world drops.
--    Built like their camp neighbours' tables: live items (2+ drops) + the same Waylaid Crates / writ references the neighbours use.
--    Their rare Forever greens 213543-213547/262889 at the neighbours' rates (INFERRED: live saw single drops of them).
DELETE FROM `creature_loot_template` WHERE `Entry` IN (259052,257915,256795,256797,256749,262477);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(259052,0,4306,33.33,0,0,0,1,1,'EG Link live 13/39: Silk Cloth'),
(259052,0,4338,5.13,0,0,0,1,1,'EG Link live 2/39: Mageweave Cloth'),
(259052,0,213543,0.13,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(259052,0,213544,0.1,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(259052,0,213545,0.17,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(259052,0,213546,0.09,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(259052,0,213547,0.19,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(259052,0,262889,0.36,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(259052,1,9248631,0.4114,0,0,0,1,1,'Waylaid Crates, white Expert (normal, open world, level 38: like zone 16591)'),
(259052,1,9248632,0.047,0,0,0,1,1,'Waylaid Crates, green Expert (normal, open world, level 38: like zone 16591)'),
(259052,1,9500002,0.5,0,0,0,1,1,'Craftsman''s Writ world drop'),
(257915,0,4306,18.92,0,0,0,1,1,'EG Link live 7/37: Silk Cloth'),
(257915,0,4338,18.92,0,0,0,1,1,'EG Link live 7/37: Mageweave Cloth'),
(257915,0,213543,0.13,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(257915,0,213544,0.1,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(257915,0,213545,0.17,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(257915,0,213546,0.09,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(257915,0,213547,0.19,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(257915,0,262889,0.36,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(257915,1,9248631,0.4114,0,0,0,1,1,'Waylaid Crates, white Expert (normal, open world, level 44: like zone 16591)'),
(257915,1,9248632,0.047,0,0,0,1,1,'Waylaid Crates, green Expert (normal, open world, level 44: like zone 16591)'),
(257915,1,9500002,0.5,0,0,0,1,1,'Craftsman''s Writ world drop'),
(256795,0,4338,21.43,0,0,0,1,1,'EG Link live 6/28: Mageweave Cloth'),
(256795,0,4306,10.71,0,0,0,1,1,'EG Link live 3/28: Silk Cloth'),
(256795,0,5431,7.14,0,0,0,1,1,'EG Link live 2/28: Empty Hip Flask'),
(256795,0,213543,0.13,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256795,0,213544,0.1,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256795,0,213545,0.17,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256795,0,213546,0.09,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256795,0,213547,0.19,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256795,0,262889,0.36,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256795,1,9248631,0.4114,0,0,0,1,1,'Waylaid Crates, white Expert (normal, open world, level 42: like zone 16591)'),
(256795,1,9248632,0.047,0,0,0,1,1,'Waylaid Crates, green Expert (normal, open world, level 42: like zone 16591)'),
(256795,1,9500002,0.5,0,0,0,1,1,'Craftsman''s Writ world drop'),
(256797,0,4338,39.29,0,0,0,1,1,'EG Link live 11/28: Mageweave Cloth'),
(256797,0,4306,7.14,0,0,0,1,1,'EG Link live 2/28: Silk Cloth'),
(256797,0,5429,7.14,0,0,0,1,1,'EG Link live 2/28: A Pretty Rock'),
(256797,0,213543,0.13,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256797,0,213544,0.1,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256797,0,213545,0.17,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256797,0,213546,0.09,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256797,0,213547,0.19,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256797,0,262889,0.36,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256797,1,9248631,0.4114,0,0,0,1,1,'Waylaid Crates, white Expert (normal, open world, level 42: like zone 16591)'),
(256797,1,9248632,0.047,0,0,0,1,1,'Waylaid Crates, green Expert (normal, open world, level 42: like zone 16591)'),
(256797,1,9500002,0.5,0,0,0,1,1,'Craftsman''s Writ world drop'),
(256749,0,4306,28.57,0,0,0,1,1,'EG Link live 6/21: Silk Cloth'),
(256749,0,213543,0.13,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256749,0,213544,0.1,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256749,0,213545,0.17,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256749,0,213546,0.09,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256749,0,213547,0.19,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256749,0,262889,0.36,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(256749,1,9248631,0.4114,0,0,0,1,1,'Waylaid Crates, white Expert (normal, open world, level 38: like zone 16591)'),
(256749,1,9248632,0.047,0,0,0,1,1,'Waylaid Crates, green Expert (normal, open world, level 38: like zone 16591)'),
(256749,1,9500002,0.5,0,0,0,1,1,'Craftsman''s Writ world drop'),
(262477,0,213543,0.13,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(262477,0,213544,0.1,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(262477,0,213545,0.17,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(262477,0,213546,0.09,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(262477,0,213547,0.19,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(262477,0,262889,0.36,0,0,0,1,1,'as camp neighbours (INFERRED)'),
(262477,1,9248631,0.4114,0,0,0,1,1,'Waylaid Crates, white Expert (normal, open world, level 41: like zone 16591)'),
(262477,1,9248632,0.047,0,0,0,1,1,'Waylaid Crates, green Expert (normal, open world, level 41: like zone 16591)');
UPDATE `creature_template_difficulty` SET `LootID`=`Entry` WHERE `Entry` IN (259052,257915,256795,256797,256749,262477) AND `DifficultyID`=0;

-- 2) Items live drops from these creatures that our tables never give.
--    (Not added: Miniaturization Residue 18956 on the Feralas giants; ours drops it from the zapped giants 14603/14604/14638-14640, as the quest works.)
DELETE FROM `creature_loot_template` WHERE `Entry`=1501 AND `ItemType`=0 AND `Item`=2589;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (1501,0,2589,35.1,0,0,0,1,1,'EG Link live 27/77: Mindless Zombie Linen Cloth'); -- Mindless Zombie
DELETE FROM `creature_loot_template` WHERE `Entry`=1502 AND `ItemType`=0 AND `Item`=2589;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (1502,0,2589,27.4,0,0,0,1,1,'EG Link live 20/73: Wretched Zombie Linen Cloth'); -- Wretched Zombie
DELETE FROM `creature_loot_template` WHERE `Entry`=3101 AND `ItemType`=0 AND `Item`=2589;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (3101,0,2589,34.1,0,0,0,1,1,'EG Link live 56/164: Vile Familiar Linen Cloth'); -- Vile Familiar
DELETE FROM `creature_loot_template` WHERE `Entry`=8959 AND `ItemType`=0 AND `Item`=277959;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (8959,0,277959,30.8,1,0,0,1,1,'EG Link live 4/13: Felpaw Wolf Putrescent Wolf Organs'); -- Felpaw Wolf
DELETE FROM `creature_loot_template` WHERE `Entry`=243509 AND `ItemType`=0 AND `Item`=3671;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (243509,0,3671,5.7,0,0,0,1,1,'EG Link live 3/53: Noxious Slime Lifeless Skull'); -- Noxious Slime
DELETE FROM `creature_loot_template` WHERE `Entry`=243509 AND `ItemType`=0 AND `Item`=20763;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (243509,0,20763,13.2,0,0,0,1,1,'EG Link live 7/53: Noxious Slime Broken Weapon'); -- Noxious Slime
DELETE FROM `creature_loot_template` WHERE `Entry`=243509 AND `ItemType`=0 AND `Item`=20768;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (243509,0,20768,7.5,0,0,0,1,1,'EG Link live 4/53: Noxious Slime Oozing Bag'); -- Noxious Slime
DELETE FROM `creature_loot_template` WHERE `Entry`=243509 AND `ItemType`=0 AND `Item`=20770;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (243509,0,20770,13.2,0,0,0,1,1,'EG Link live 7/53: Noxious Slime Bubbling Green Ichor'); -- Noxious Slime
DELETE FROM `creature_loot_template` WHERE `Entry`=249230 AND `ItemType`=0 AND `Item`=12662;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249230,0,12662,12.5,0,0,0,1,1,'EG Link live 3/24: Defiling Hound Demonic Rune'); -- Defiling Hound
DELETE FROM `creature_loot_template` WHERE `Entry`=254588 AND `ItemType`=0 AND `Item`=1419;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (254588,0,1419,8.8,0,0,0,1,1,'EG Link live 3/34: Windsong Crawler Worn Leather Boots'); -- Windsong Crawler
DELETE FROM `creature_loot_template` WHERE `Entry`=255769 AND `ItemType`=0 AND `Item`=3402;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (255769,0,3402,9.1,0,0,0,1,1,'EG Link live 3/33: Redridge Brute Soft Patch of Fur'); -- Redridge Brute
DELETE FROM `creature_loot_template` WHERE `Entry`=255769 AND `ItemType`=0 AND `Item`=20763;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (255769,0,20763,9.1,0,0,0,1,1,'EG Link live 3/33: Redridge Brute Broken Weapon'); -- Redridge Brute
DELETE FROM `creature_loot_template` WHERE `Entry`=255770 AND `ItemType`=0 AND `Item`=20763;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (255770,0,20763,8.6,0,0,0,1,1,'EG Link live 3/35: Redridge Mystic Broken Weapon'); -- Redridge Mystic
DELETE FROM `creature_loot_template` WHERE `Entry`=255772 AND `ItemType`=0 AND `Item`=3402;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (255772,0,3402,7.5,0,0,0,1,1,'EG Link live 4/53: Redridge Trapper Soft Patch of Fur'); -- Redridge Trapper
DELETE FROM `creature_loot_template` WHERE `Entry`=255772 AND `ItemType`=0 AND `Item`=4338;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (255772,0,4338,5.7,0,0,0,1,1,'EG Link live 3/53: Redridge Trapper Mageweave Cloth'); -- Redridge Trapper
DELETE FROM `creature_loot_template` WHERE `Entry`=255774 AND `ItemType`=0 AND `Item`=20763;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (255774,0,20763,13.0,0,0,0,1,1,'EG Link live 3/23: Redridge Scout Broken Weapon'); -- Redridge Scout
DELETE FROM `creature_loot_template` WHERE `Entry`=255901 AND `ItemType`=0 AND `Item`=12206;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (255901,0,12206,50.0,0,0,0,1,1,'EG Link live 10/20: Sand Crawler Tender Crab Meat'); -- Sand Crawler
DELETE FROM `creature_loot_template` WHERE `Entry`=256798 AND `ItemType`=0 AND `Item`=4338;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (256798,0,4338,5.9,0,0,0,1,1,'EG Link live 3/51: Twilight Neophyte Mageweave Cloth'); -- Twilight Neophyte
DELETE FROM `creature_loot_template` WHERE `Entry`=256798 AND `ItemType`=0 AND `Item`=5429;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (256798,0,5429,5.9,0,0,0,1,1,'EG Link live 3/51: Twilight Neophyte A Pretty Rock'); -- Twilight Neophyte
DELETE FROM `creature_loot_template` WHERE `Entry`=256798 AND `ItemType`=0 AND `Item`=6438;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (256798,0,6438,7.8,0,0,0,1,1,'EG Link live 4/51: Twilight Neophyte Dull Elemental Bracer'); -- Twilight Neophyte
DELETE FROM `creature_loot_template` WHERE `Entry`=256807 AND `ItemType`=0 AND `Item`=12206;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (256807,0,12206,28.0,0,0,0,1,1,'EG Link live 7/25: Shore Crawler Tender Crab Meat'); -- Shore Crawler
DELETE FROM `creature_loot_template` WHERE `Entry`=256807 AND `ItemType`=0 AND `Item`=17057;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (256807,0,17057,32.0,0,0,0,1,1,'EG Link live 8/25: Shore Crawler Shiny Fish Scales'); -- Shore Crawler
DELETE FROM `creature_loot_template` WHERE `Entry`=257901 AND `ItemType`=0 AND `Item`=4306;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (257901,0,4306,14.8,0,0,0,1,1,'EG Link live 4/27: Eastsea Buccaneer Silk Cloth'); -- Eastsea Buccaneer
DELETE FROM `creature_loot_template` WHERE `Entry`=259055 AND `ItemType`=0 AND `Item`=5637;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (259055,0,5637,13.0,0,0,0,1,1,'EG Link live 3/23: Wildplains Huntress Large Fang'); -- Wildplains Huntress
DELETE FROM `creature_loot_template` WHERE `Entry`=275663 AND `ItemType`=0 AND `Item`=4604;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (275663,0,4604,9.3,0,0,0,1,1,'EG Link live 4/43: Spitelash Attendant Forest Mushroom Cap'); -- Spitelash Attendant
