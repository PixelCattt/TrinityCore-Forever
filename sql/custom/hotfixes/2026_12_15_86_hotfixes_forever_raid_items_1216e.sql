-- Raid epics from the live hotfix cache (raidbots mirror, 16 Dec 2026 06:44 UTC, client 71427), Item, ItemSparse and
-- ItemSearchName rows as live sends them: 278678 Drazhuul, Harvester of Empires (item level 70), 278925 Skullforged
-- Pauldrons and 278970 Legwraps of Gathering Flame (72; blank placeholders until now), and the newest rows of 280208
-- Bracers of the Unmade King (72; live changed its ItemSparse; first added in hotfixes 2026_12_13_81). No boss is known for
-- any of them yet, so none is put on a loot list. hotfix_data 2134047-2134058. Safe to run again.
DELETE FROM `item` WHERE `ID` IN (278678,278925,278970,280208);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(278678,2,6,1,17,2,0,-1,0,9,0,0,0,0,0,0,0,71346),
(278925,4,3,5,3,0,0,-1,135096,10,0,0,0,0,0,0,0,71346),
(278970,4,1,7,7,0,0,-1,134591,7,0,0,0,0,0,0,0,71346),
(280208,4,1,7,9,0,0,-1,0,7,0,0,0,0,0,0,0,71346);
DELETE FROM `item_search_name` WHERE `ID` IN (278678,278925,278970,280208);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(278678,'Drazhuul, Harvester of Empires',4,0,0,0,-1,60,0,0,0,70,0,1073741824,0,32,0,-1,-1,71346),
(278925,'Skullforged Pauldrons',4,0,0,0,-1,60,0,0,0,72,0,1073741828,0,32,0,-1,-1,71346),
(278970,'Legwraps of Gathering Flame',4,0,0,0,-1,60,0,0,0,72,0,1073741828,0,32,0,-1,-1,71346),
(280208,'Bracers of the Unmade King',4,0,0,0,-1,60,0,0,0,72,0,1073741824,0,32,0,-1,-1,71346);
DELETE FROM `item_sparse` WHERE `ID` IN (278678,278925,278970,280208);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(278678,'','','','','Drazhuul, Harvester of Empires',0,0.4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5106,3191,3191,15306,0,0,0,0,0,0,4,7,31,127,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,4,23,1,1,1.0367,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3800,0,0,0,70,-1,0,0,0,0,0,0,2,1,0,1,0,0,0,0,60,17,4,0,71346),
(278925,'','','','','Skullforged Pauldrons',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5833,2777,5277,8684,0,0,0,0,0,0,3,7,5,127,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,22503,112518,1,1,1.0402,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,60,3,4,0,71346),
(278970,'','','','','Legwraps of Gathering Flame',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5000,3400,0,0,2800,0,0,0,0,0,7,5,-1,-1,32,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,20588,102943,1,1,0.9847,0,1073741828,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,7,0,1,0,0,0,0,60,7,4,0,71346),
(280208,'','','','','Bracers of the Unmade King',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4482,4074,6206,1034,0,0,0,0,0,0,7,5,45,47,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,8103,40516,1,1,0.9664,0,1073741824,0,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,-1,0,0,0,0,0,0,0,7,0,1,0,0,0,0,60,9,4,0,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2134047 AND 2134058;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((1344507586,278678),(1344507586,278925),(1344507586,278970),(1344507586,280208),(428746933,278678),(428746933,278925),(428746933,278970),(428746933,280208),(2442913102,278678),(2442913102,278925),(2442913102,278970),(2442913102,280208));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2134047,1397854047,1344507586,278678,1,71346),
(2134048,1397854048,1344507586,278925,1,71346),
(2134049,1397854049,1344507586,278970,1,71346),
(2134050,1397854050,1344507586,280208,1,71346),
(2134051,1397854051,428746933,278678,1,71346),
(2134052,1397854052,428746933,278925,1,71346),
(2134053,1397854053,428746933,278970,1,71346),
(2134054,1397854054,428746933,280208,1,71346),
(2134055,1397854055,2442913102,278678,1,71346),
(2134056,1397854056,2442913102,278925,1,71346),
(2134057,1397854057,2442913102,278970,1,71346),
(2134058,1397854058,2442913102,280208,1,71346);
