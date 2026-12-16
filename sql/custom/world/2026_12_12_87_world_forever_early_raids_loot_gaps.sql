-- Hyjal Summit / Barrow Deeps early raids: the last loot gaps against the public per-boss loot tables (wowtbc.gg WoW Forever
-- Hyjal Summit and Barrow Deeps loot tables, read 12 Dec; facts only). Item ids from the live client cache (item names).
-- 23 items each boss's list was missing. Legplates of Mourning (278474): wowtbc lists it under Kathris, method.gg under Nythus;
-- it now drops from both lists until a source settles it. Trash drops (Hyjal 6 items, Barrow 3) are left out: these early
-- raids have no trash yet. Ravus/Darlissa, Del'lynar and Sonya still have no loot listed anywhere. Safe to run again.
DELETE FROM `reference_loot_template` WHERE (`Entry` = 48181802 AND `Item` = 278498) OR (`Entry` = 48181802 AND `Item` = 278539) OR (`Entry` = 48181803 AND `Item` = 278298) OR (`Entry` = 48181803 AND `Item` = 278537) OR (`Entry` = 48181803 AND `Item` = 278547) OR (`Entry` = 48181804 AND `Item` = 278538) OR (`Entry` = 48181805 AND `Item` = 278501) OR (`Entry` = 48181805 AND `Item` = 278222) OR (`Entry` = 48181806 AND `Item` = 278502) OR (`Entry` = 48181806 AND `Item` = 278410) OR (`Entry` = 48181806 AND `Item` = 278411) OR (`Entry` = 48181807 AND `Item` = 278497) OR (`Entry` = 48181807 AND `Item` = 278216) OR (`Entry` = 48181809 AND `Item` = 278505) OR (`Entry` = 48181809 AND `Item` = 278474) OR (`Entry` = 48181811 AND `Item` = 279495) OR (`Entry` = 48181811 AND `Item` = 278667) OR (`Entry` = 48181811 AND `Item` = 278927) OR (`Entry` = 48181812 AND `Item` = 279494) OR (`Entry` = 48181812 AND `Item` = 278663) OR (`Entry` = 48181816 AND `Item` = 278506) OR (`Entry` = 48181816 AND `Item` = 279488) OR (`Entry` = 48181816 AND `Item` = 279490);
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181802,0,278498,0,0,1,1,1,1,'Time-Lost Battalion: Astraea''s Promise'),
(48181802,0,278539,0,0,1,1,1,1,'Time-Lost Battalion: Astral Veil'),
(48181803,0,278298,0,0,1,1,1,1,'Sylvestris Dusksong: Skywarden Pendant'),
(48181803,0,278537,0,0,1,1,1,1,'Sylvestris Dusksong: Great-Horn Gauntlets'),
(48181803,0,278547,0,0,1,1,1,1,'Sylvestris Dusksong: Nighthunt Signet'),
(48181804,0,278538,0,0,1,1,1,1,'Anara Chillwind: Oath of Elune'),
(48181805,0,278501,0,0,1,1,1,1,'Elder Minderel: Blackthorne Boots'),
(48181805,0,278222,0,0,1,1,1,1,'Elder Minderel: Beastbreaker'),
(48181806,0,278502,0,0,1,1,1,1,'Tracker Stillwind: Stillwind''s Bindings'),
(48181806,0,278410,0,0,1,1,1,1,'Tracker Stillwind: Spaulders of the King''s Hunt'),
(48181806,0,278411,0,0,1,1,1,1,'Tracker Stillwind: Legplates of Predatory Instinct'),
(48181807,0,278497,0,0,1,1,1,1,'Ancient of Decay: Cord of Ancient Burden'),
(48181807,0,278216,0,0,1,1,1,1,'Ancient of Decay: Bulwark of Lost Seasons'),
(48181809,0,278505,0,0,1,1,1,1,'Kathris the Haunted: Shackles of Lost Sisters'),
(48181809,0,278474,0,0,1,1,1,1,'Kathris the Haunted: Legplates of Mourning'),
(48181811,0,279495,0,0,1,1,1,1,'Well of Sorrow: Leggings of Overwhelming Power'),
(48181811,0,278667,0,0,1,1,1,1,'Well of Sorrow: Sorrow''s Reflection'),
(48181811,0,278927,0,0,1,1,1,1,'Well of Sorrow: Purified Loop'),
(48181812,0,279494,0,0,1,1,1,1,'Amethrax: Vambraces of Echoing Stone'),
(48181812,0,278663,0,0,1,1,1,1,'Amethrax: Cabochon-Stitched Leggings'),
(48181816,0,278506,0,0,1,1,1,1,'Council of Thorns: Ring of Root and Star'),
(48181816,0,279488,0,0,1,1,1,1,'Council of Thorns: Nightsaber Leggings'),
(48181816,0,279490,0,0,1,1,1,1,'Council of Thorns: Vanguard Greathelm');
