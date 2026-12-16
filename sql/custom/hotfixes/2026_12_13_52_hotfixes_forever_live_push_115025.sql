-- WoW Forever: live hotfix push 115025 (13 Dec 2026, client 1.60.1.71346), which our imports did not have yet
-- (follows 2026_12_13_51, pushes 114969-115019).
-- Source: the public live hotfix cache (raidbots-static mirror, written 13 Dec 01:16Z). Converted with
-- tools/full_forever/live_hotfix_sql.py, statuses 1-2.
-- Content: Barrow Deeps spell 1293537 (Well of Sorrow): SpellEffect 1314261 (effect 0 now a periodic trigger of itself
-- every 3 s on the caster) and SpellInterrupts 242296 (aura ends at end of encounter). Our stand-in boss does not cast
-- this spell, so nothing on the server changes behaviour; clients get live's tooltip and data.
-- Left out: the push also marks SpellScript record 139385 invalid (status 3); SpellScript has no server table, as in
-- earlier imports. hotfix_data ids 2127300-2127301 (block 2127300-2127309 here). Safe to run again.
DELETE FROM `spell_effect` WHERE `ID` IN (1314261);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1314261,23,0,0,6,0,0,3000,0,1,0,0,0,0,0,0,1293537,0,1,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,1293537,71346);
DELETE FROM `spell_interrupts` WHERE `ID` IN (242296);
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(242296,0,0,524288,16777216,0,0,1293537,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2127300 AND 2127309;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((4030871717,1314261),(1720692227,242296));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2127300,1397847300,4030871717,1314261,1,71346),
(2127301,1397847301,1720692227,242296,1,71346);
