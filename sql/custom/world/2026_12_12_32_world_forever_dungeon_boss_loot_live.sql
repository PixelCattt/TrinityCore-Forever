-- Dungeon boss loot that live Forever kills drop and ours never could. Safe to run again.
-- Live drops: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf loot (boss loot rolls).
-- Changed: counted per kill and turned into loot rows.
-- 1) Workstation fuels: live drops them on every kill seen (Anastari 6 of 6, Ras 5 of 5, Ezra Grimm 4 of 4, Vectus 1 of 1),
--    like the Golem Heart and Maker's Spark we already drop. Vectus's 100 % is INFERRED from those (one kill seen).
DELETE FROM `creature_loot_template` WHERE (`Entry`,`Item`) IN ((10436,273131),(10508,273125),(11058,273129),(10432,273130));
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(10436,0,273131,100,0,1,0,1,1,'EG live: Bottled Screams, 6 of 6 kills'),
(10508,0,273125,100,0,1,0,1,1,'EG live: Lich''s Index Finger, 5 of 5 kills'),
(11058,0,273129,100,0,1,0,1,1,'EG live: Essence of Anarchy, 4 of 4 kills'),
(10432,0,273130,100,0,1,0,1,1,'EG live: Undeath Engine, 1 of 1 kills (INFERRED 100 %, like the other fuels)');
-- 2) Stratholme's new boss items: one of them on every live kill (Malor 3+2 of 5, Black Guard Swordsmith 2+1+1 of 4,
--    Crimson Hammersmith 3+2 of 5, Ezra Grimm 3+1 of 4). Group 20, equal shares (too few kills to weigh them).
DELETE FROM `creature_loot_template` WHERE `Entry` IN (11032,11121,11120,11058) AND `GroupId`=20;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(11032,0,276397,0,0,1,20,1,1,'EG live: Hand of the Zealous, 3 of 5 kills'),
(11032,0,276399,0,0,1,20,1,1,'EG live: Plate of the Scarlet Bastion, 2 of 5 kills'),
(11121,0,276434,0,0,1,20,1,1,'EG live: Black Guard Skullcap, 2 of 4 kills'),
(11121,0,276455,0,0,1,20,1,1,'EG live: Swordsmith Mitts, 1 of 4 kills'),
(11121,0,276456,0,0,1,20,1,1,'EG live: Plague Defiled Buckler, 1 of 4 kills'),
(11120,0,276404,0,0,1,20,1,1,'EG live: Masterwork Crimson Hammer, 3 of 5 kills'),
(11120,0,276419,0,0,1,20,1,1,'EG live: Lightcrest Hammer, 2 of 5 kills'),
(11058,0,276394,0,0,1,20,1,1,'EG live: Luxurious Smoking Jacket, 3 of 4 kills'),
(11058,0,276395,0,0,1,20,1,1,'EG live: Grimm''s Packing Gloves, 1 of 4 kills');
