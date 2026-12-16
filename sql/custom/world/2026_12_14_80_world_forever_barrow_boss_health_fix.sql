-- Barrow Deeps boss health (fix of world 2026_12_13_88): dev measured the vanilla stat path's per-point health at level 63 as
-- 3331 (warrior class) and 2665 (caster class), not the Forever curve's 4763, so the live modifiers are turned into our
-- multiplier with those. Targets (live modifier x 4763 x the 10 Dec cut): Chillhowl 499162, Khalith 308642, Elder Tangleclaw
-- 457248, Amethrax 857340. Bosses cut on our own values in _88 (Anara, Bandalar, Ancient of Decay, Minderel, Well) are right.
UPDATE `creature_classic_stats` SET `health_multiplier` = 149.85 WHERE `entry` = 259867; -- Chillhowl (class 1): 499162 / 3331
UPDATE `creature_classic_stats` SET `health_multiplier` = 92.66  WHERE `entry` = 259902; -- Khalith (class 1): 308642 / 3331
UPDATE `creature_classic_stats` SET `health_multiplier` = 171.58 WHERE `entry` = 259904; -- Elder Tangleclaw (class 2): 457248 / 2665
UPDATE `creature_classic_stats` SET `health_multiplier` = 257.38 WHERE `entry` = 259907; -- Amethrax (class 1): 857340 / 3331
