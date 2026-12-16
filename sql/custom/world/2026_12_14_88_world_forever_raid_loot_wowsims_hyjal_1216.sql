-- Raid loot: Hyjal Summit drops the wowsims per-boss raid drop table added on 16 Dec (wowsims/forever fb9076952, commit
-- 4ff0d9b0e, tools/database/overrides/raid_boss_drops.go, MIT, credit wowsims) that our lists did not have yet. Every other
-- item it names (260 rows) is already on the same boss here. Sylvestris Dusksong 1, Anara Chillwind 1, Tracker Stillwind 1,
-- Council of Thorns 3 (group loot, no npc), Elder Minderel 2, and 5 more Valdrus Blackthorne (250079) items on The Wild King's
-- list (INFERRED that Valdrus is The Wild King's boss, encounter 3349, as in world 2026_12_14_86). 280208 Bracers of the Unmade
-- King (on no list until now) is one of them. Each list keeps its equal-chance group. Item rows: all in our hotfixes; 278499
-- Kindred Bands is added by hotfixes 2026_12_15_87. Safe to run again.
DELETE FROM `reference_loot_template` WHERE (`Entry` = 48181803 AND `Item` IN (278499))
    OR (`Entry` = 48181804 AND `Item` IN (278540))
    OR (`Entry` = 48181806 AND `Item` IN (278393))
    OR (`Entry` = 48181816 AND `Item` IN (278446,278458,278460))
    OR (`Entry` = 48181805 AND `Item` IN (278223,278323))
    OR (`Entry` = 48181817 AND `Item` IN (278478,278487,278495,280208,280210));
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181803,0,278499,0,0,1,1,1,1,'Sylvestris Dusksong: Kindred Bands (wowsims)'),
(48181804,0,278540,0,0,1,1,1,1,'Anara Chillwind: Starlight Throwing Knives (wowsims)'),
(48181806,0,278393,0,0,1,1,1,1,'Tracker Stillwind: Primeval Beast Girdle (wowsims)'),
(48181816,0,278446,0,0,1,1,1,1,'Council of Thorns: Cloak of the Verdant Conclave (wowsims)'),
(48181816,0,278458,0,0,1,1,1,1,'Council of Thorns: Bracers of Natural Order (wowsims)'),
(48181816,0,278460,0,0,1,1,1,1,'Council of Thorns: Idol of the Wild Court (wowsims)'),
(48181805,0,278223,0,0,1,1,1,1,'Elder Minderel: Fang of the Forlorn (wowsims)'),
(48181805,0,278323,0,0,1,1,1,1,'Elder Minderel: Great Bear''s Mark (wowsims)'),
(48181817,0,278478,0,0,1,1,1,1,'The Wild King: Temerabor, Greatsword of Reckoning (wowsims Valdrus Blackthorne, INFERRED boss)'),
(48181817,0,278487,0,0,1,1,1,1,'The Wild King: Wild God''s Favor (wowsims Valdrus Blackthorne, INFERRED boss)'),
(48181817,0,278495,0,0,1,1,1,1,'The Wild King: King''s Covenant (wowsims Valdrus Blackthorne, INFERRED boss)'),
(48181817,0,280208,0,0,1,1,1,1,'The Wild King: Bracers of the Unmade King (wowsims Valdrus Blackthorne, INFERRED boss)'),
(48181817,0,280210,0,0,1,1,1,1,'The Wild King: Ritualforged Breastplate (wowsims Valdrus Blackthorne, INFERRED boss)');
