-- Live raid tuning, WoW: Forever hotfixes of 10 and 11 December 2026 (Blizzard notes; spell values in hotfixes
-- 2026_12_13_82). This file does the server-side parts.
-- 1. All enemies in Barrow Deeps and Hyjal Summit: melee damage -25%.
-- 2. Boss health. Barrow Deeps bosses get live's own health modifier (client CreatureDifficulty, the same numbers EG Link's
--    combat logs show: Chillhowl 131 = 623953 hp at 63) times the hotfix cut: Chillhowl 131 x 0.8, Khalith 72 x 0.9, Elder
--    Tangleclaw 120 x 0.8, Amethrax 180 (no cut). Our dev/shipped config uses the Forever health curve
--    (Classic.ForeverCreatureHealth = 1), so health_multiplier is live's modifier. Bosses with no live number get the cut on
--    our own value: Well of Sorrow -20%, Bandalar -20%, Ancient of Decay -20%, Anara Chillwind -20%, Elder Minderel -10%.
--    Broodweaver Arrax (271308, 108 x 0.9) is not in our Khalith fight yet.
-- 3. Anara Chillwind: Lunar Mark cooldown +7 s, Lunar Fire cooldown -2 s.
-- INFERRED: our boss melee base was never matched to live, so the -25% is applied to what we have. Not done (we have none of
-- them): Snow Giants, Treants, Mist-Forgotten Horrors, Corrupted Tears, Tangleclaw's totems, Ala'ro, Starfall and Singularity
-- casts (no timers), the two Winterspring portal enemies live removed.

-- 1. melee -25%: bosses (vanilla stat path) and Forever-path creatures (Barrow trash, Hyjal portal guards)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 12.75 WHERE `entry` = 249787; -- 17 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 12.75 WHERE `entry` = 249790; -- 17 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 12.75 WHERE `entry` = 250070; -- 17 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 13.5 WHERE `entry` = 250074; -- 18 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 14.25 WHERE `entry` = 250075; -- 19 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 13.5 WHERE `entry` = 250076; -- 18 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 14.25 WHERE `entry` = 250077; -- 19 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 15.0 WHERE `entry` = 250078; -- 20 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 12.75 WHERE `entry` = 253861; -- 17 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 12.0 WHERE `entry` = 257638; -- 16 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 7.5 WHERE `entry` = 259866; -- 10 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 8.25 WHERE `entry` = 259867; -- 11 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 8.25 WHERE `entry` = 259902; -- 11 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 9.0 WHERE `entry` = 259904; -- 12 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 9.0 WHERE `entry` = 259907; -- 12 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 12.75 WHERE `entry` = 263564; -- 17 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 10.5 WHERE `entry` = 8387004; -- 14 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 10.5 WHERE `entry` = 8387011; -- 14 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 9.75 WHERE `entry` = 8387012; -- 13 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 10.5 WHERE `entry` = 8387013; -- 14 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 16.5 WHERE `entry` = 8387015; -- 22 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 7.5 WHERE `entry` = 8387023; -- 10 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 6.0 WHERE `entry` = 8387024; -- 8 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 9.75 WHERE `entry` = 8387025; -- 13 x 0.75
UPDATE `creature_classic_stats` SET `damage_multiplier` = 10.5 WHERE `entry` = 8387026; -- 14 x 0.75
UPDATE `creature_template_difficulty` SET `DamageModifier` = 0.75 WHERE `DifficultyID` = 0 AND `Entry` IN
(260151,260152,260154,260433,260451,260452,260455,260456,260574,260575,265694,265713,266586,266590,266592,266595,266598,266605,
 266607,266749,267527,267528,267530,267531,267532,267533,267535,267799,267834,271356,271381,271405,271408,271411,271412,271419,
 280917,280918);

-- 2. boss health
UPDATE `creature_classic_stats` SET `health_multiplier` = 104.8 WHERE `entry` = 259867; -- Chillhowl: live 131, -20%
UPDATE `creature_classic_stats` SET `health_multiplier` = 64.8  WHERE `entry` = 259902; -- Khalith: live 72, -10%
UPDATE `creature_classic_stats` SET `health_multiplier` = 96    WHERE `entry` = 259904; -- Elder Tangleclaw: live 120, -20%
UPDATE `creature_classic_stats` SET `health_multiplier` = 180   WHERE `entry` = 259907; -- Amethrax: live 180
UPDATE `creature_classic_stats` SET `health_multiplier` = 196   WHERE `entry` = 259866; -- Well of Sorrow: 245, -20%
UPDATE `creature_classic_stats` SET `health_multiplier` = 260   WHERE `entry` = 249790; -- Bandalar: 325, -20%
UPDATE `creature_classic_stats` SET `health_multiplier` = 300   WHERE `entry` = 250076; -- Ancient of Decay: 375, -20%
UPDATE `creature_classic_stats` SET `health_multiplier` = 280   WHERE `entry` = 249787; -- Anara Chillwind: 350, -20%
UPDATE `creature_classic_stats` SET `health_multiplier` = 315   WHERE `entry` = 253861; -- Elder Minderel: 350, -10%

-- 3. Anara Chillwind timers
UPDATE `smart_scripts` SET `event_param3` = 22000, `event_param4` = 25000,
  `comment` = 'Anara Chillwind - Lunar Mark (timer INFERRED; live 11 Dec: cooldown +7 s)'
  WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` = 22;
UPDATE `smart_scripts` SET `event_param3` = 18000, `event_param4` = 23000,
  `comment` = 'Anara Chillwind - Lunar Fire on the tank (timer INFERRED; live 11 Dec: cooldown -2 s)'
  WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` = 23;
