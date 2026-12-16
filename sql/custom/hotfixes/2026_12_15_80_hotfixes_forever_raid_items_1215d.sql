-- Live hotfix cache (raidbots mirror, 15 Dec 2026 23:10 UTC, client 71427), taken as live sends it:
--  eight raid epics that were blank placeholder rows in the client: 278556 Sayaadstep Sandals (item level 70), 278913
--   Umbrinoth's Heart, 278946 Deepburn Mantle, 278976 Footpads of Final Judgment, 278977 Nightwarden Bindings, 278979
--   Warden's Resolve, 278988 Legionmaster's Handgrips, 280212 Band of Fallen Ambition (72). No boss is known for any of
--   them yet, so they are NOT put on a loot list.
--  push 115098: a second effect on spell 1295687 (SpellEffect 1317895, effect index 1, aura 255, 50).
-- hotfix_data 2134000-2134016. Safe to run again.
DELETE FROM `item` WHERE `ID` IN (278556,278913,278946,278976,278977,278979,278988,280212);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(278556,4,1,7,8,0,0,-1,132570,7,0,0,0,0,0,0,0,71346),
(278913,4,0,3,2,0,0,-1,134338,14,0,0,0,0,0,0,0,71346),
(278946,4,1,7,3,0,0,-1,135034,7,0,0,0,0,0,0,0,71346),
(278976,4,1,7,8,0,0,-1,132558,7,0,0,0,0,0,0,0,71346),
(278977,4,2,8,9,0,0,-1,0,7,0,0,0,0,0,0,0,71346),
(278979,4,4,8,5,0,0,-1,132751,9,0,0,0,0,0,0,0,71346),
(278988,4,3,5,10,0,0,-1,0,10,0,0,0,0,0,0,0,71346),
(280212,4,0,4,11,0,0,-1,133427,14,0,0,0,0,0,0,0,71346);
DELETE FROM `item_sparse` WHERE `ID` IN (278556,278913,278946,278976,278977,278979,278988,280212);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(278556,'','','','','Sayaadstep Sandals',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3055,6666,2777,9736,3333,0,0,0,0,0,7,5,6,41,42,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,9001,45009,1,1,0.9771,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,70,-1,0,0,0,0,0,0,0,7,0,1,0,0,0,0,60,8,4,0,71346),
(278913,'','','','','Umbrinoth''s Heart',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4074,3333,13793,4444,3703,0,0,0,0,0,7,5,41,42,6,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,12503,50012,1,1,0.9962,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,3,0,1,0,0,0,0,60,2,4,0,71346),
(278946,'','','','','Deepburn Mantle',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3947,2777,3684,6842,0,0,0,0,0,0,31,7,32,45,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,16162,80813,1,1,0.9702,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,7,0,1,0,0,0,0,60,3,4,0,71346),
(278976,'','','','','Footpads of Final Judgment',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2222,5000,5526,7894,0,0,0,0,0,0,7,5,45,133,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,17158,85794,1,1,1.0333,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,7,0,1,0,0,0,0,60,8,4,0,71346),
(278977,'','','','','Nightwarden Bindings',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3333,6666,5185,0,0,0,0,0,0,0,7,3,31,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,771,3858,1,1,1.037,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,8,0,1,0,0,0,0,60,9,4,0,71346),
(278979,'','','','','Warden''s Resolve',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4042,5744,2000,6000,0,0,0,0,0,0,4,7,12,48,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,15003,75015,1,1,1.0443,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,8,0,1,0,0,0,0,60,5,4,0,71346),
(278988,'','','','','Legionmaster''s Handgrips',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3157,6052,3684,1052,3157,0,0,0,0,0,7,45,32,47,31,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,17210,86054,1,1,0.9773,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,10,4,0,71346),
(280212,'','','','','Band of Fallen Ambition',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5555,4814,5555,0,0,0,0,0,0,0,4,3,31,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,33215,166075,1,1,1.0076,524288,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,4,0,1,0,0,0,0,60,11,4,0,71346);
DELETE FROM `spell_effect` WHERE `ID` IN (1317895);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1317895,255,0,1,6,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,50,0,0,33,0,12,0,0,0,0,0,104,0,1295687,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2134000 AND 2134016;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((1344507586,278556),(1344507586,278913),(1344507586,278946),(1344507586,278976),(1344507586,278977),(1344507586,278979),(1344507586,278988),(1344507586,280212),(2442913102,278556),(2442913102,278913),(2442913102,278946),(2442913102,278976),(2442913102,278977),(2442913102,278979),(2442913102,278988),(2442913102,280212),(4030871717,1317895));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2134000,1397854000,1344507586,278556,1,71346),
(2134001,1397854001,1344507586,278913,1,71346),
(2134002,1397854002,1344507586,278946,1,71346),
(2134003,1397854003,1344507586,278976,1,71346),
(2134004,1397854004,1344507586,278977,1,71346),
(2134005,1397854005,1344507586,278979,1,71346),
(2134006,1397854006,1344507586,278988,1,71346),
(2134007,1397854007,1344507586,280212,1,71346),
(2134008,1397854008,2442913102,278556,1,71346),
(2134009,1397854009,2442913102,278913,1,71346),
(2134010,1397854010,2442913102,278946,1,71346),
(2134011,1397854011,2442913102,278976,1,71346),
(2134012,1397854012,2442913102,278977,1,71346),
(2134013,1397854013,2442913102,278979,1,71346),
(2134014,1397854014,2442913102,278988,1,71346),
(2134015,1397854015,2442913102,280212,1,71346),
(2134016,1397854016,4030871717,1317895,1,71346);
