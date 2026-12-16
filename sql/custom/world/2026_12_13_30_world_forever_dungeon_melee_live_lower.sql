-- Classic 1.60: melee hits of 12 dungeon creatures down to what the live Forever combat logs show.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (EG Link, all wowf builds to 71346).
-- Live hits (after the players' armor) of these creatures are 2x-3x below our VMaNGOS hit.
-- Scale = (live mid hit / our mid hit) / (the same ratio of dungeon creatures level 10-44: elites 0.567, normal 1.059),
-- and / 1.10 for level 50+ (the core already adds the 1 December 2026 +10 % dungeon damage). Same method as
-- 2026_12_12_36 (that one raised the hits that were too low). Only creatures with 15+ live hits and scale <= 0.5.
UPDATE `creature_classic_melee` SET `dmg_min` = 50.84, `dmg_max` = 57.97 WHERE `entry` = 4528; -- Stone Rumbler Razorfen Kraul L21-26, 29 live hits, x0.31 (was 164-187)
UPDATE `creature_classic_melee` SET `dmg_min` = 40.30, `dmg_max` = 48.36 WHERE `entry` = 8656; -- Hukku's Voidwalker Sunken Temple L52-52, 32 live hits, x0.31 (was 130-156)
UPDATE `creature_classic_melee` SET `dmg_min` = 200.64, `dmg_max` = 258.78 WHERE `entry` = 11551; -- Necrofiend Scholomance L58-60, 27 live hits, x0.38 (was 528-681)
UPDATE `creature_classic_melee` SET `dmg_min` = 79.13, `dmg_max` = 102.09 WHERE `entry` = 4294; -- Scarlet Sorcerer Scarlet Monastery L37-38, 46 live hits, x0.41 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 81.06, `dmg_max` = 104.58 WHERE `entry` = 4291; -- Scarlet Diviner Scarlet Monastery L34-35, 33 live hits, x0.42 (was 193-249)
UPDATE `creature_classic_melee` SET `dmg_min` = 21.00, `dmg_max` = 21.00 WHERE `entry` = 7226; -- Sand Storm Uldaman L44-44, 15 live hits, x0.42 (was 50-50)
UPDATE `creature_classic_melee` SET `dmg_min` = 106.72, `dmg_max` = 127.88 WHERE `entry` = 11197; -- Mindless Skeleton Stratholme L62-62, 64 live hits, x0.46 (was 232-278)
UPDATE `creature_classic_melee` SET `dmg_min` = 50.88, `dmg_max` = 65.28 WHERE `entry` = 4823; -- Barbed Crustacean Blackfathom Deeps L25-26, 74 live hits, x0.48 (was 106-136)
UPDATE `creature_classic_melee` SET `dmg_min` = 70.08, `dmg_max` = 83.52 WHERE `entry` = 10387; -- Vengeful Phantom Stratholme L56-57, 17 live hits, x0.48 (was 146-174)
UPDATE `creature_classic_melee` SET `dmg_min` = 54.88, `dmg_max` = 70.56 WHERE `entry` = 4534; -- Tamed Hyena Razorfen Kraul L27-28, 81 live hits, x0.49 (was 112-144)
UPDATE `creature_classic_melee` SET `dmg_min` = 115.64, `dmg_max` = 139.16 WHERE `entry` = 14514; -- Banal Spirit Scholomance L60-60, 52 live hits, x0.49 (was 236-284)
UPDATE `creature_classic_melee` SET `dmg_min` = 134.50, `dmg_max` = 173.00 WHERE `entry` = 7606; -- Oro Eyegouge Zul'Farrak L44-44, 21 live hits, x0.50 (was 269-346)
