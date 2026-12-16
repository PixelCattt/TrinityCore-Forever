-- Three raid loot items dev did not have ("item does not exist" in the r12/r17 checks): Tracker Stillwind's Legplates of
-- Predatory Instinct 278411 and Stillwind's Bindings 278502, and The Wild King's crown 278488. Item + item_sparse rows from
-- the public live hotfix cache (raidbots mirror, 12 Dec 00:23Z, per-item answers), converted with
-- tools/full_forever/live_hotfix_sql.py. hotfix_data 2121100-2121105 (raids block 2121000-2121999). Safe to run again.
DELETE FROM `item` WHERE `ID` IN (278411,278488,278502);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(278411,4,4,6,7,0,0,-1,134673,9,0,0,0,0,0,0,0,71346),
(278488,4,2,8,1,0,0,-1,0,7,0,0,0,0,0,0,0,71346),
(278502,4,2,8,9,0,0,-1,132612,7,0,0,0,0,0,0,0,71346);
DELETE FROM `item_sparse` WHERE `ID` IN (278411,278488,278502);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(278411,'','','','','Legplates of Predatory Instinct',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4893,2978,3191,4468,2765,0,0,0,0,0,4,31,5,7,45,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,14375,71879,1,1,1.0068,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,65,-1,0,0,0,0,0,0,0,6,0,1,0,0,0,0,60,7,4,0,71346),
(278488,'','','','','Thaloruun, Crown of the Wild King',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5384,3846,2884,4038,1923,0,0,0,0,0,4,7,3,32,37,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,21404,107021,1,1,1.0217,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,75,-1,0,0,0,0,0,0,0,8,0,1,0,0,0,0,60,1,4,0,71346),
(278502,'','','','','Stillwind''s Bindings',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4333,4666,3333,333,0,0,0,0,0,0,3,7,31,103,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,771,3858,1,1,0.9996,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,75,-1,0,0,0,0,0,0,0,8,0,1,0,0,0,0,60,9,4,0,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2121100 AND 2121199;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((1344507586,278411),(1344507586,278488),(1344507586,278502),(2442913102,278411),(2442913102,278488),(2442913102,278502));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2121100,1397841100,1344507586,278411,1,71346),
(2121101,1397841101,1344507586,278488,1,71346),
(2121102,1397841102,1344507586,278502,1,71346),
(2121103,1397841103,2442913102,278411,1,71346),
(2121104,1397841104,2442913102,278488,1,71346),
(2121105,1397841105,2442913102,278502,1,71346);
