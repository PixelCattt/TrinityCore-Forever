-- Raid loot: items the wowsims per-boss raid drop table (wowsims/forever 0f8644400, tools/database/overrides/raid_boss_drops.go,
-- MIT, credit wowsims) gives a boss that our lists did not have yet. Every other item it names is already on the same boss here.
-- Anara Chillwind 1, Elder Minderel 3, Council of Thorns 5 (group loot, no npc), and the 5 items wowsims lists for Valdrus
-- Blackthorne (250079) go on The Wild King's list: INFERRED that Valdrus is The Wild King's boss (encounter 3349). wowsims lists
-- the Hyjal bosses in encounter order and Valdrus stands where 3349 is, after Nythus; it also says only part of The Wild King's
-- loot is known, and Valdrus is the one partial list. Our Wild King stand-in (8387015) keeps its id.
-- Vaelorian (250081): wowsims's 18 items are exactly our Time-Lost Battalion list (263564), so nothing to add.
-- Not added: trash drops (4 Barrow, 7 Hyjal; no drop chances anywhere) and Onyxia's Black Court Bindings (already on her
-- list, world 2026_12_11_83). Each list keeps its equal-chance group. Safe to run again.
DELETE FROM `reference_loot_template` WHERE (`Entry` = 48181804 AND `Item` IN (279487))
    OR (`Entry` = 48181805 AND `Item` IN (278321,278322,278544))
    OR (`Entry` = 48181816 AND `Item` IN (278407,278409,278447,278454,278457))
    OR (`Entry` = 48181817 AND `Item` IN (278427,278481,279482,280207,291869));
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181804,0,279487,0,0,1,1,1,1,'Anara Chillwind: Shoulders of the First Priestess (wowsims)'),
(48181805,0,278321,0,0,1,1,1,1,'Elder Minderel: Snowdrift Bindings (wowsims)'),
(48181805,0,278322,0,0,1,1,1,1,'Elder Minderel: Bearclaw Bracers (wowsims)'),
(48181805,0,278544,0,0,1,1,1,1,'Elder Minderel: Wildfang Chainmail (wowsims)'),
(48181816,0,278407,0,0,1,1,1,1,'Council of Thorns: Gloves of Flourishing Grace (wowsims)'),
(48181816,0,278409,0,0,1,1,1,1,'Council of Thorns: Ashleaf Treads (wowsims)'),
(48181816,0,278447,0,0,1,1,1,1,'Council of Thorns: Sacred Glade Talwar (wowsims)'),
(48181816,0,278454,0,0,1,1,1,1,'Council of Thorns: Astralthorn Dagger (wowsims)'),
(48181816,0,278457,0,0,1,1,1,1,'Council of Thorns: Starsong Circlet (wowsims)'),
(48181817,0,278427,0,0,1,1,1,1,'The Wild King: Worldspine Maul (wowsims Valdrus Blackthorne, INFERRED boss)'),
(48181817,0,278481,0,0,1,1,1,1,'The Wild King: Final Bloom Spaulders (wowsims Valdrus Blackthorne, INFERRED boss)'),
(48181817,0,279482,0,0,1,1,1,1,'The Wild King: Mantle of Malignant Ascension (wowsims Valdrus Blackthorne, INFERRED boss)'),
(48181817,0,280207,0,0,1,1,1,1,'The Wild King: Amalgamation Splitter (wowsims Valdrus Blackthorne, INFERRED boss)'),
(48181817,0,291869,0,0,1,1,1,1,'The Wild King: Wild God''s Blessing (wowsims Valdrus Blackthorne, INFERRED boss)');
