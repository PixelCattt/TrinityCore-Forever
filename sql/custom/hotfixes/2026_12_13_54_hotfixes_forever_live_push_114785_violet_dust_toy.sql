-- WoW Forever: live hotfix push 114785 (8 Dec 2026), which our imports missed: the 12-09 import took 114755/114795/114796
-- only. Blizzard ended the WoW: Forever Launch Celebration and took Pouch of Violet Dust 289439 (Twitch drop, "Throw
-- Violet Dust" 1328348) out of every Toy Box: Toy record 1792 now points at item 5263 instead of 289439. The push also
-- re-sent SpellMisc 873655 of 1328348 with the same values.
-- Source: the public live hotfix cache (raidbots-static mirror, 13 Dec 01:16Z), build 71346. Converted with
-- tools/full_forever/live_hotfix_sql.py, statuses 1-2. Left out: SpellScript records (status 3, no server table).
-- hotfix_data ids 2127400-2127401 (block 2127400-2127409 here). Safe to run again.
DELETE FROM `spell_misc` WHERE `ID` IN (873655);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(873655,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0,7,1,4,0,0,2060145,0,0,0,0,0,1328348,71346);
DELETE FROM `toy` WHERE `ID` IN (1792);
INSERT INTO `toy` (`ID`,`SourceText`,`ItemID`,`Flags`,`SourceTypeEnum`,`VerifiedBuild`) VALUES
(1792,'',5263,2,-1,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2127400 AND 2127409;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((3322146344,873655),(2063803484,1792));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2127400,1397847400,3322146344,873655,1,71346),
(2127401,1397847401,2063803484,1792,1,71346);
