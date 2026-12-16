-- Live raid boss spell values of 15 Dec 2026: the live hotfix cache (raidbots mirror, 15 Dec 15:07 UTC, client 71427) has
-- pushes 115036 / 115038 sent again with lower SpellEffect values. Rows taken as they are:
--   Boiling Scream 1263086 (Gharalis) -20%, Dreamfall 1269185 (The Wild King) -15%, Power Overwhelming 1293537 (Well of
--   Sorrow) -10%, Thorns Aura 1330887 (Bandalar) -15%, 1292328 (Ruinous Blight, Broodweaver Arrax) hit -10% / periodic -15%,
--   1258971 (Ancient of Decay) -33%, 1293180 -50%, 1292406 -22%, 1271351 (Anara Chillwind) -10%, and the new effect
--   1306457 of spell 1288391. Replaces the older rows of hotfixes 2026_12_13_82 for these effects.
-- hotfix_data 2121792-2121802. Safe to run again.
DELETE FROM `spell_effect` WHERE `ID` IN (1267807,1273645,1280851,1284009,1306457,1312307,1312311,1312451,1313663,1314270,1371241);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1267807,3,0,0,6,0,0,1000,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,8,0,0,0,0,0,0,0,0,0,0,1,0,1258971,71346),
(1273645,3,0,0,6,0,0,2000,0,1,0,0,0,0,0,0,0,0,1,0,0.2,0,1,6.4,0,0,0,0,0,419,0,0,0,0,22,15,1263086,71346),
(1280851,0,0,0,2,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0.1,0,1,9.18,0,0,0,0,0,22,0,0,0,0,22,7,1269185,71346),
(1284009,3,0,0,6,0,0,1000,0,1,0,0,0,0,0,0,0,0,1,0,0.05,0,1,20.45,0,0,0,0,0,22,0,0,0,0,22,15,1271351,71346),
(1306457,0,0,0,2,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0.1504,0,1,42.5,0,0,0,0,0,26,0,0,0,0,22,15,1288391,71346),
(1312307,0,0,0,2,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,60.75,0,0,0,0,0,22,0,0,0,0,22,15,1292328,71346),
(1312311,3,0,1,6,0,0,3000,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,10.2,0,0,0,0,0,22,0,0,0,0,22,15,1292328,71346),
(1312451,0,0,0,2,1,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,70,0,0,0,0,0,13,0,0,0,0,87,8,1292406,71346),
(1313663,0,0,0,2,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,40,0,0,0,0,0,10,0,0,0,0,22,15,1293180,71346),
(1314270,0,0,4,2,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,1.08,0,0,0,0,0,14,0,0,0,0,22,7,1293537,71346),
(1371241,0,0,0,2,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0.2,0,1,3.6125,0,0,0,0,0,0,0,0,0,0,25,0,1330887,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2121792 AND 2121802;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((4030871717,1267807),(4030871717,1273645),(4030871717,1280851),(4030871717,1284009),(4030871717,1306457),(4030871717,1312307),(4030871717,1312311),(4030871717,1312451),(4030871717,1313663),(4030871717,1314270),(4030871717,1371241));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2121792,1397841792,4030871717,1267807,1,71346),
(2121793,1397841793,4030871717,1273645,1,71346),
(2121794,1397841794,4030871717,1280851,1,71346),
(2121795,1397841795,4030871717,1284009,1,71346),
(2121796,1397841796,4030871717,1306457,1,71346),
(2121797,1397841797,4030871717,1312307,1,71346),
(2121798,1397841798,4030871717,1312311,1,71346),
(2121799,1397841799,4030871717,1312451,1,71346),
(2121800,1397841800,4030871717,1313663,1,71346),
(2121801,1397841801,4030871717,1314270,1,71346),
(2121802,1397841802,4030871717,1371241,1,71346);
