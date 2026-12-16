-- Live hotfix cache (raidbots mirror, 15 Dec 2026 21:51 UTC, client 71427), raid records newer than push 115038, taken as
-- live sends them:
--  item 278964 Darlissa's Embrace (item level 70; a blank placeholder in the client until now). No boss is known for it
--   (not in any loot list we use), so it is NOT put on a loot list.
--  Barrow Deeps spell values lowered (pushes 115040 / 115042 / 115095): 1305105 (Chillhowl's Stalagmite Upheaval impact)
--   60 -> 50, 1302989 50 -> 40, 1298920 16.5 -> 15, and 1295687's effect row re-sent; SpellMisc of Coiled Gallows 1308194
--   (Khalith) re-sent with range index 3 (was 476) (push 115047).
-- hotfix_data 2121969-2121975. Safe to run again.
DELETE FROM `item` WHERE `ID` IN (278964);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(278964,4,1,7,20,0,0,-1,132658,7,0,0,0,0,0,0,0,71346);
DELETE FROM `item_sparse` WHERE `ID` IN (278964);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(278964,'','','','','Darlissa''s Embrace',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3829,1224,6122,7142,0,0,0,0,0,0,7,47,45,135,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,6668,33340,1,1,0.9627,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,-1,0,0,0,0,0,0,0,7,0,1,0,0,0,0,60,20,4,0,71346);
DELETE FROM `spell_effect` WHERE `ID` IN (1317894,1322815,1328756,1332078);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1317894,0,0,0,2,0,0,0,0,1,0,0,33,0,0,0,0,0,1,0,0,0,1,270,0,0,0,0,12,0,0,0,0,0,104,0,1295687,71346),
(1322815,0,0,0,2,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0.05,0,1,15,0,0,0,0,0,22,0,0,0,0,22,15,1298920,71346),
(1328756,0,0,0,2,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,40,0,0,0,0,0,0,0,0,0,0,6,0,1302989,71346),
(1332078,0,0,0,2,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,50,0,0,0,0,0,8,0,0,0,0,87,16,1305105,71346);
DELETE FROM `spell_misc` WHERE `ID` IN (854924);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(854924,690225152,1192,4734980,273088512,8388608,3014664,4096,64,0,0,0,0,0,0,0,0,0,0,15,0,0,3,1,0,0,0,237430,0,0,0,0,0,1308194,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2121969 AND 2121975;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((1344507586,278964),(2442913102,278964),(4030871717,1317894),(4030871717,1322815),(4030871717,1328756),(4030871717,1332078),(3322146344,854924));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2121969,1397841969,1344507586,278964,1,71346),
(2121970,1397841970,2442913102,278964,1,71346),
(2121971,1397841971,4030871717,1317894,1,71346),
(2121972,1397841972,4030871717,1322815,1,71346),
(2121973,1397841973,4030871717,1328756,1,71346),
(2121974,1397841974,4030871717,1332078,1,71346),
(2121975,1397841975,3322146344,854924,1,71346);
