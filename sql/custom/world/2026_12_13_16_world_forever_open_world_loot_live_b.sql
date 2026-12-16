-- Open-world creatures with no loot that drop loot on live Forever (second pass). Safe to run again.
-- Live drops: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf loot (solo corpse windows).
-- Of our creatures pointing at no or an empty loot table, only these four were looted on live (5-9 windows each); none of
-- the others was ever killed in the live data. Small samples, so they use their neighbours' tables or rates (INFERRED).

-- 0) FIX for owc-1213c (2026_12_13_15): its 89 new rows had LootMode 0, and the core only rolls rows whose LootMode
--    matches (normal loot = 1), so they never dropped. Set them to 1 like every other row.
UPDATE `creature_loot_template` SET `LootMode`=1 WHERE `LootMode`=0 AND `Entry` IN (256749,256795,256797,257915,259052,262477,
  1501,1502,3101,8959,243509,249230,254588,255769,255770,255772,255774,255901,256798,256807,257901,259055,275663);

-- Predatory Hyjal Stag: live drops Stag Meat 4/5, Broken Antler 2/5 and Hyjal Stag items, which the Hyjal Stag table gives.
UPDATE `creature_template_difficulty` SET `LootID`=248041 WHERE `Entry`=256809 AND `DifficultyID`=0;
-- Farholde Priest: live Silk Cloth 2/8; same camp and level as Farholde Scout 257926 (Silk Cloth 20.69 % + crates).
UPDATE `creature_template_difficulty` SET `LootID`=257926 WHERE `Entry`=270667 AND `DifficultyID`=0;

-- Blackthorne Adept: live Runecloth 3/9 and the quest 92533 item 273828; built like Blackthorne Cultist + Blackthorne Priest rows.
DELETE FROM `creature_loot_template` WHERE `Entry`=264570;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(264570,0,14047,29.59,0,1,0,1,1,'Blackthorne Adept: Runecloth (live 3/9; rate as Blackthorne Cultist)'),
(264570,0,273828,15,1,1,0,1,1,'quest 92533 (live 1/9; rate as Blackthorne Priest)'),
(264570,1,9248641,0.5356,0,1,0,1,1,'Waylaid Crates, white Artisan (normal, open world, level 60: like zone 616)'),
(264570,1,9248642,0.0265,0,1,0,1,1,'Waylaid Crates, green Artisan (normal, open world, level 60: like zone 616)');
UPDATE `creature_template_difficulty` SET `LootID`=264570 WHERE `Entry`=264570 AND `DifficultyID`=0;

-- Ogre Miner (level 42): live Silk Cloth 2/6.
DELETE FROM `creature_loot_template` WHERE `Entry`=260995;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(260995,0,4306,26.2,0,1,0,1,1,'Ogre Miner: Silk Cloth (live 2/6; rate as Twilight Peon)'),
(260995,1,9248631,0.4114,0,1,0,1,1,'Waylaid Crates, white Expert (normal, open world, level 42: like zone 16591)'),
(260995,1,9248632,0.047,0,1,0,1,1,'Waylaid Crates, green Expert (normal, open world, level 42: like zone 16591)');
UPDATE `creature_template_difficulty` SET `LootID`=260995 WHERE `Entry`=260995 AND `DifficultyID`=0;
