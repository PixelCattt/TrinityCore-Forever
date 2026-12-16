-- Classic 1.60: damage of 5 creatures of the new Forever dungeons down to what the live Forever combat logs show.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (EG Link, all wowf builds to 71346).
-- Same method as 2026_12_12_37 (ours = vanilla normal warrior hit at the creature's level x DamageModifier), the other way:
-- these hit 1.5x-6x softer on live than our placeholder modifier 1.0 gives. Only creatures with 100+ live hits, scale <= 0.67.
UPDATE `creature_template_difficulty` SET `DamageModifier` = 0.17 WHERE `Entry` = 269467; -- Arcane Manaling map 2959 L30, 464 live hits, x0.17 (was 1.0)
UPDATE `creature_template_difficulty` SET `DamageModifier` = 0.45 WHERE `Entry` = 246602; -- Mana Fiend map 2959 L26/27, 499 live hits, x0.45 (was 1.0)
UPDATE `creature_template_difficulty` SET `DamageModifier` = 0.59 WHERE `Entry` = 255247; -- Swarming Imp map 2974 L55/56, 100 live hits, x0.59 (was 1.0)
UPDATE `creature_template_difficulty` SET `DamageModifier` = 0.66 WHERE `Entry` = 277474; -- Blackmaw Devotee map 2974 L56/57, 246 live hits, x0.66 (was 1.0)
UPDATE `creature_template_difficulty` SET `DamageModifier` = 0.67 WHERE `Entry` = 269133; -- Skeleton map 2959 L29-31, 1832 live hits, x0.67 (was 1.0)
