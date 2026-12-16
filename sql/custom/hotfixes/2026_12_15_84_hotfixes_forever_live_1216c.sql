-- Live hotfix cache (raidbots mirror, 16 Dec 2026 03:42 UTC, client 71427), taken as live sends it:
--  278968 Mantle of Desire (raid epic, item level 70; was a blank placeholder): Item, ItemSparse, ItemSearchName. No boss
--   is known yet, so it is NOT put on a loot list.
--  push 115108: item 249796 Hyjal Berries changed (Item, ItemSparse); item 14867 and creature 244530 hidden by live
--   (status 3; neither is used anywhere in our world data).
-- hotfix_data 2134025-2134043. Safe to run again.
DELETE FROM `item` WHERE `ID` IN (249796,278968);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(249796,0,5,0,0,0,6,-1,133996,16,0,0,0,0,0,0,0,71346),
(278968,4,4,6,3,0,0,-1,135062,11,0,0,0,0,0,0,0,71346);
DELETE FROM `item_search_name` WHERE `ID` IN (278968);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(278968,'Mantle of Desire',4,0,0,0,-1,60,0,0,0,70,0,1073741828,0,32,0,-1,-1,71346);
DELETE FROM `item_sparse` WHERE `ID` IN (249796,278968);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(249796,'','','','','Hyjal Berries',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,20,0,0,0,-1,-1,100,400,1,1,0.9733,0,24580,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,55,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,45,0,1,0,71346),
(278968,'','','','','Mantle of Desire',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7500,2631,3055,3684,0,0,0,0,0,0,4,36,5,45,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,14204,71024,1,1,0.9774,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,-1,0,0,0,0,0,0,0,6,0,1,0,0,0,0,60,3,4,0,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2134025 AND 2134043;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((3386291891,244530),(1344507586,14867),(1344507586,249796),(1344507586,278968),(428746933,14867),(428746933,249796),(428746933,278968),(2442913102,14867),(2442913102,249796),(2442913102,278968),(3465080266,14867),(3465080266,249796),(3465080266,278968),(3037505077,14867),(3037505077,249796),(3037505077,278968),(1417785224,14867),(1417785224,249796),(1417785224,278968));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2134025,1397854025,3386291891,244530,3,71346),
(2134026,1397854026,1344507586,14867,3,71346),
(2134027,1397854027,1344507586,249796,1,71346),
(2134028,1397854028,1344507586,278968,1,71346),
(2134029,1397854029,428746933,14867,3,71346),
(2134030,1397854030,428746933,249796,3,71346),
(2134031,1397854031,428746933,278968,1,71346),
(2134032,1397854032,2442913102,14867,3,71346),
(2134033,1397854033,2442913102,249796,1,71346),
(2134034,1397854034,2442913102,278968,1,71346),
(2134035,1397854035,3465080266,14867,3,71346),
(2134036,1397854036,3465080266,249796,3,71346),
(2134037,1397854037,3465080266,278968,3,71346),
(2134038,1397854038,3037505077,14867,3,71346),
(2134039,1397854039,3037505077,249796,3,71346),
(2134040,1397854040,3037505077,278968,3,71346),
(2134041,1397854041,1417785224,14867,3,71346),
(2134042,1397854042,1417785224,249796,3,71346),
(2134043,1397854043,1417785224,278968,3,71346);
