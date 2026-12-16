-- Nine raid epics that were blank placeholder rows in the client until the live hotfix cache of 15 Dec 2026 17:13 UTC
-- (raidbots mirror, client 71427): 278665 Riftbite, 278671 Parallax, 278941, 278945, 278966, 278969, 278971, 278975
-- (Songwood Grasps, The Uncertain Circle, Footpads of Secret Trysts, Idol of Primal Attraction, Gloves of Distant Self,
-- Inverted Stopwatch; item level 70) and 279498 Locket of Forbidden Love (item level 75). Item and item_sparse rows as live sends them.
-- No boss is known for any of them yet (not in the cache's journal data or any loot list we use), so they are NOT put on
-- a loot list. hotfix_data 2121803-2121820. Safe to run again.
DELETE FROM `item` WHERE `ID` IN (278665,278671,278941,278945,278966,278969,278971,278975,279498);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(278665,2,0,1,13,3,0,-1,0,8,0,0,0,0,0,0,0,71346),
(278671,2,10,2,17,2,0,-1,135141,13,0,0,0,0,0,0,0,71346),
(278941,4,2,8,10,0,0,-1,132948,7,0,0,0,0,0,0,0,71346),
(278945,4,0,4,11,0,0,-1,133363,14,0,0,0,0,0,0,0,71346),
(278966,4,2,8,8,0,0,-1,132537,7,0,0,0,0,0,0,0,71346),
(278969,4,8,2,28,0,0,-1,134912,12,0,0,0,0,0,0,0,71346),
(278971,4,1,7,10,0,0,-1,132954,7,0,0,0,0,0,0,0,71346),
(278975,4,0,4,12,0,0,-1,134377,13,0,0,0,0,0,0,0,71346),
(279498,4,0,3,2,0,0,-1,133292,14,0,0,0,0,0,0,0,71346);
DELETE FROM `item_sparse` WHERE `ID` IN (278665,278671,278941,278945,278966,278969,278971,278975,279498);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(278665,'','','','','Riftbite',0,0.6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,52427,262137,1,1,0.9624,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1800,0,0,0,70,-1,0,0,0,0,0,0,3,1,0,1,0,0,0,0,60,13,4,0,71346),
(278671,'','','','','Parallax',0,0.4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5531,5102,4081,816,0,0,0,0,0,0,7,5,36,43,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,51335,256679,1,1,1.011,0,1073741824,0,32,768,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3200,0,0,0,70,-1,0,0,0,0,0,0,2,2,0,1,0,0,0,0,60,17,4,0,71346),
(278941,'','','','','Songwood Grasps',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3055,5000,5000,3157,2631,0,0,0,0,0,7,31,45,5,36,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,3334,16673,1,1,1.0254,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,-1,0,0,0,0,0,0,0,8,0,1,0,0,0,0,60,10,4,0,71346),
(278945,'','','','','The Uncertain Circle',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7037,4444,3333,0,0,0,0,0,0,0,3,7,37,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,33462,167311,1,1,0.9665,524288,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,-1,0,0,0,0,0,0,0,4,0,1,0,0,0,0,60,11,4,0,71346),
(278966,'','','','','Footpads of Secret Trysts',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2777,5277,3684,5000,2500,0,0,0,0,0,7,6,32,45,5,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,3590,17953,1,1,0.9701,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,-1,0,0,0,0,0,0,0,8,0,1,0,0,0,0,60,8,4,0,71346),
(278969,'','','','','Idol of Primal Attraction',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,13067,65339,1,1,0.9811,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,32767,0,0,0,0,0,0,0,2,0,1,0,0,0,0,60,28,4,0,71346),
(278971,'','','','','Gloves of Distant Self',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4166,5526,6578,0,0,0,0,0,0,0,5,32,45,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,1304,6522,1,1,0.9884,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,-1,0,0,0,0,0,0,0,7,0,1,0,0,0,0,60,10,4,0,71346),
(278975,'Best kept in your back pocket.','','','','Inverted Stopwatch',0,0,0,0,0,1048576,0,0,0,0,0,0,0,0,0,0,0,0,0,3947,0,0,0,0,0,0,0,0,0,36,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,34471,172356,1,1,1.0296,524288,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,-1,0,0,0,0,0,0,0,4,0,1,0,0,0,0,60,12,4,0,71346),
(279498,'','','','','Locket of Forbidden Love',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3333,7000,3333,3333,0,0,0,0,0,0,3,32,7,37,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,16396,65585,1,1,0.996,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,75,-1,0,0,0,0,0,0,0,3,0,1,0,0,0,0,60,2,4,0,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2121803 AND 2121820;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((1344507586,278665),(1344507586,278671),(1344507586,278941),(1344507586,278945),(1344507586,278966),(1344507586,278969),(1344507586,278971),(1344507586,278975),(1344507586,279498),(2442913102,278665),(2442913102,278671),(2442913102,278941),(2442913102,278945),(2442913102,278966),(2442913102,278969),(2442913102,278971),(2442913102,278975),(2442913102,279498));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2121803,1397841803,1344507586,278665,1,71346),
(2121804,1397841804,1344507586,278671,1,71346),
(2121805,1397841805,1344507586,278941,1,71346),
(2121806,1397841806,1344507586,278945,1,71346),
(2121807,1397841807,1344507586,278966,1,71346),
(2121808,1397841808,1344507586,278969,1,71346),
(2121809,1397841809,1344507586,278971,1,71346),
(2121810,1397841810,1344507586,278975,1,71346),
(2121811,1397841811,1344507586,279498,1,71346),
(2121812,1397841812,2442913102,278665,1,71346),
(2121813,1397841813,2442913102,278671,1,71346),
(2121814,1397841814,2442913102,278941,1,71346),
(2121815,1397841815,2442913102,278945,1,71346),
(2121816,1397841816,2442913102,278966,1,71346),
(2121817,1397841817,2442913102,278969,1,71346),
(2121818,1397841818,2442913102,278971,1,71346),
(2121819,1397841819,2442913102,278975,1,71346),
(2121820,1397841820,2442913102,279498,1,71346);
