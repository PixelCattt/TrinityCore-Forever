-- Ten more raid epics that were blank placeholder rows in the client until the live hotfix cache of 15 Dec 2026 18:13 UTC
-- (raidbots mirror, client 71427): 269027 Sonya's Darkened Glaive, 278670 Edge of Obsession, 278937 Flickerstep Treads,
-- 278943 Bracers of Elsewhere, 278957 Buriza-Do Kyanon (item level 70), 278978 Bracers of Unending Watch, 278980 Hunter's
-- Trophy, 278981 Signet of Darkhallow (72), 279499 Paradox Band, 279503 Talons of the Iron Raven (75). Item and item_sparse
-- rows as live sends them. No boss is known for any of them yet (no loot list we use has them), so they are NOT put on a
-- loot list. hotfix_data 2121821-2121840. Safe to run again.
DELETE FROM `item` WHERE `ID` IN (269027,278670,278937,278943,278957,278978,278980,278981,279499,279503);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(269027,2,7,1,13,3,0,-1,0,8,0,0,0,0,0,0,0,71346),
(278670,2,15,1,13,3,0,-1,0,8,0,0,0,0,0,0,0,71346),
(278937,4,3,5,8,0,0,-1,132553,11,0,0,0,0,0,0,0,71346),
(278943,4,3,5,9,0,0,-1,132604,10,0,0,0,0,0,0,0,71346),
(278957,2,18,2,26,0,0,-1,0,12,0,0,2,0,0,0,0,71346),
(278978,4,3,5,9,0,0,-1,132609,10,0,0,0,0,0,0,0,71346),
(278980,4,0,3,2,0,0,-1,133293,14,0,0,0,0,0,0,0,71346),
(278981,4,0,5,11,0,0,-1,133358,14,0,0,0,0,0,0,0,71346),
(279499,4,0,5,11,0,0,-1,133352,14,0,0,0,0,0,0,0,71346),
(279503,4,2,8,10,0,0,-1,132947,7,0,0,0,0,0,0,0,71346);
DELETE FROM `item_sparse` WHERE `ID` IN (269027,278670,278937,278943,278957,278978,278980,278981,279499,279503);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(269027,'','','','','Sonya''s Darkened Glaive',0,0.6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-5000,0,0,0,0,0,0,0,0,0,7,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,3,19,1,1,1.0356,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2500,0,0,0,70,-1,0,0,0,0,0,0,3,1,0,1,0,0,0,0,60,13,4,0,71346),
(278670,'','','','','Edge of Obsession',0,0.6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,6666,3000,15714,0,0,0,0,0,0,0,3,7,127,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,1076,5380,1,1,1.0073,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1800,0,0,0,70,-1,0,0,0,0,0,0,3,1,0,1,0,0,0,0,60,13,4,0,71346),
(278937,'','','','','Flickerstep Treads',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3611,5833,4722,8684,0,0,0,0,0,0,7,4,5,126,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,23791,118957,1,1,1.0107,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,8,4,0,71346),
(278943,'','','','','Bracers of Elsewhere',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4074,5357,1785,2962,0,0,0,0,0,0,7,45,47,5,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,840,4202,1,1,0.9592,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,9,4,0,71346),
(278957,'','','','','Buriza-Do Kyanon',0,0.4,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0,5000,0,0,0,0,0,0,0,0,0,3,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,9350,46752,1,1,1.0106,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3100,0,0,0,70,-1,0,0,0,0,0,0,0,2,0,1,0,0,0,0,60,26,4,2,71346),
(278978,'','','','','Bracers of Unending Watch',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4074,3333,4444,10000,3333,0,0,0,0,0,7,5,36,41,42,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,12794,63973,1,1,1.0406,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,9,4,0,71346),
(278980,'','','','','Hunter''s Trophy',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5555,4074,3703,11379,0,0,0,0,0,0,31,3,7,125,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,16396,65585,1,1,1.048,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,3,0,1,0,0,0,0,60,2,4,0,71346),
(278981,'','','','','Signet of Darkhallow',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2962,2962,5517,1034,4137,0,0,0,0,0,7,5,45,47,31,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,34589,172948,1,1,0.9516,524288,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,11,4,0,71346),
(279499,'','','','','Paradox Band',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3333,0,12333,0,0,0,0,0,0,0,7,-1,89,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,34589,172948,1,1,0.9997,524288,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,75,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,11,4,0,71346),
(279503,'','','','','Talons of the Iron Raven',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3000,2500,5000,5000,1750,0,0,0,0,0,7,3,4,37,12,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,11371,56859,1,1,1.0144,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,75,-1,0,0,0,0,0,0,0,8,0,1,0,0,0,0,60,10,4,0,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2121821 AND 2121840;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((1344507586,269027),(1344507586,278670),(1344507586,278937),(1344507586,278943),(1344507586,278957),(1344507586,278978),(1344507586,278980),(1344507586,278981),(1344507586,279499),(1344507586,279503),(2442913102,269027),(2442913102,278670),(2442913102,278937),(2442913102,278943),(2442913102,278957),(2442913102,278978),(2442913102,278980),(2442913102,278981),(2442913102,279499),(2442913102,279503));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2121821,1397841821,1344507586,269027,1,71346),
(2121822,1397841822,1344507586,278670,1,71346),
(2121823,1397841823,1344507586,278937,1,71346),
(2121824,1397841824,1344507586,278943,1,71346),
(2121825,1397841825,1344507586,278957,1,71346),
(2121826,1397841826,1344507586,278978,1,71346),
(2121827,1397841827,1344507586,278980,1,71346),
(2121828,1397841828,1344507586,278981,1,71346),
(2121829,1397841829,1344507586,279499,1,71346),
(2121830,1397841830,1344507586,279503,1,71346),
(2121831,1397841831,2442913102,269027,1,71346),
(2121832,1397841832,2442913102,278670,1,71346),
(2121833,1397841833,2442913102,278937,1,71346),
(2121834,1397841834,2442913102,278943,1,71346),
(2121835,1397841835,2442913102,278957,1,71346),
(2121836,1397841836,2442913102,278978,1,71346),
(2121837,1397841837,2442913102,278980,1,71346),
(2121838,1397841838,2442913102,278981,1,71346),
(2121839,1397841839,2442913102,279499,1,71346),
(2121840,1397841840,2442913102,279503,1,71346);
