-- Raid melee as live (Karrz 14 Dec: "make them blizzlike"): Barrow Deeps and Hyjal Summit hit as hard as live, after live's
-- -25% raid melee cut of 10 Dec (world 2026_12_13_88 applied that cut to our old, too low values; this file sets the values
-- from live instead). Live hits: EG Link combat logs of client 71346 (data from Efficient Games, https://efficient.games,
-- licensed under CC BY 4.0), logged before the 10 Dec nerf (Chillhowl's logged health 623953 = his pre-nerf modifier 131).
-- Our hit for a live hit: the same calibration as the new-dungeon damage kit (world 2026_12_12_37): our raw hit = live
-- mitigated mid hit / 0.574 for elites and bosses (1.116 for normal creatures), from level 10-44 dungeon creatures whose
-- damage we trust; then x 0.75 for the 10 Dec cut. Barrow trash (Forever path): DamageModifier = that hit / the level's
-- vanilla normal hit. Chillhowl (vanilla stat path, 127.722 per point at 63): (2527+3326)/2 / 0.574 x 0.75 = 29.94.
-- INFERRED: the calibration; all other raid bosses have no live melee numbers, so they get Chillhowl's ratio to our old value
-- (x 3.63 on world _88's values). Hyjal portal guards stay at _88's 0.75 (no live hits). Safe to run again (absolute values).

UPDATE `creature_template_difficulty` SET `DamageModifier` = 16.75 WHERE `DifficultyID` = 0 AND `Entry` = 260151; -- Hoarfrost Revenant L61, 84 live hits, mid 1580
UPDATE `creature_template_difficulty` SET `DamageModifier` = 10.42 WHERE `DifficultyID` = 0 AND `Entry` = 260152; -- Frost Elemental L61, 572 live hits, mid 983
UPDATE `creature_template_difficulty` SET `DamageModifier` = 29.94 WHERE `DifficultyID` = 0 AND `Entry` = 260154; -- Frost Giant L62, 24 live hits, mid 2876
UPDATE `creature_template_difficulty` SET `DamageModifier` = 37.22 WHERE `DifficultyID` = 0 AND `Entry` = 260433; -- Fungal Abomination L62, 94 live hits, mid 3575
UPDATE `creature_template_difficulty` SET `DamageModifier` = 17.79 WHERE `DifficultyID` = 0 AND `Entry` = 260451; -- Forlorn Sentinel L61, 392 live hits, mid 1677
UPDATE `creature_template_difficulty` SET `DamageModifier` = 9.25 WHERE `DifficultyID` = 0 AND `Entry` = 260452; -- Phantom Druid L60, 72 live hits, mid 856
UPDATE `creature_template_difficulty` SET `DamageModifier` = 13.75 WHERE `DifficultyID` = 0 AND `Entry` = 260455; -- Doomed Naturalist L61, 180 live hits, mid 1296
UPDATE `creature_template_difficulty` SET `DamageModifier` = 1.5 WHERE `DifficultyID` = 0 AND `Entry` = 260456; -- Spectral Wildkin L61, 42 live hits, mid 141
UPDATE `creature_template_difficulty` SET `DamageModifier` = 2.28 WHERE `DifficultyID` = 0 AND `Entry` = 260574; -- Deathvenom Spiderling L61, 440 live hits, mid 418 (normal)
UPDATE `creature_template_difficulty` SET `DamageModifier` = 16.32 WHERE `DifficultyID` = 0 AND `Entry` = 260575; -- Deathvenom Spider L61, 96 live hits, mid 1538
UPDATE `creature_template_difficulty` SET `DamageModifier` = 8.9 WHERE `DifficultyID` = 0 AND `Entry` = 265694; -- Deathvenom Crawler L61, 168 live hits, mid 840
UPDATE `creature_template_difficulty` SET `DamageModifier` = 30.04 WHERE `DifficultyID` = 0 AND `Entry` = 265713; -- Fungal Brute L61, 104 live hits, mid 2833
UPDATE `creature_template_difficulty` SET `DamageModifier` = 23.24 WHERE `DifficultyID` = 0 AND `Entry` = 266586; -- Deepfrost Weaver L61, 134 live hits, mid 2192
UPDATE `creature_template_difficulty` SET `DamageModifier` = 28.8 WHERE `DifficultyID` = 0 AND `Entry` = 266590; -- Deepscar Yeti L61, 134 live hits, mid 2716
UPDATE `creature_template_difficulty` SET `DamageModifier` = 17.85 WHERE `DifficultyID` = 0 AND `Entry` = 266592; -- Deepscar Wendigo L61, 188 live hits, mid 1684
UPDATE `creature_template_difficulty` SET `DamageModifier` = 10.92 WHERE `DifficultyID` = 0 AND `Entry` = 266595; -- Deepscar Seer L61, 186 live hits, mid 1030
UPDATE `creature_template_difficulty` SET `DamageModifier` = 18.68 WHERE `DifficultyID` = 0 AND `Entry` = 266598; -- Deepscar Brute L62, 132 live hits, mid 1794
UPDATE `creature_template_difficulty` SET `DamageModifier` = 18.52 WHERE `DifficultyID` = 0 AND `Entry` = 266605; -- Deepfrost Matriarch L62, 80 live hits, mid 1779
UPDATE `creature_template_difficulty` SET `DamageModifier` = 2.29 WHERE `DifficultyID` = 0 AND `Entry` = 266607; -- Deepfrost Spiderling L61, 334 live hits, mid 420 (normal)
UPDATE `creature_template_difficulty` SET `DamageModifier` = 16.79 WHERE `DifficultyID` = 0 AND `Entry` = 266749; -- Ice Elemental L61, 78 live hits, mid 1584
UPDATE `creature_template_difficulty` SET `DamageModifier` = 14.32 WHERE `DifficultyID` = 0 AND `Entry` = 267527; -- Blackmaw Totemic L61, 36 live hits, mid 1350
UPDATE `creature_template_difficulty` SET `DamageModifier` = 19.54 WHERE `DifficultyID` = 0 AND `Entry` = 267528; -- Blackmaw Avenger L62, 32 live hits, mid 1877
UPDATE `creature_template_difficulty` SET `DamageModifier` = 8.33 WHERE `DifficultyID` = 0 AND `Entry` = 267530; -- Blackmaw Augur L61, 68 live hits, mid 785
UPDATE `creature_template_difficulty` SET `DamageModifier` = 18.87 WHERE `DifficultyID` = 0 AND `Entry` = 267531; -- Blackmaw Defender L61, 26 live hits, mid 1779
UPDATE `creature_template_difficulty` SET `DamageModifier` = 17.16 WHERE `DifficultyID` = 0 AND `Entry` = 267532; -- Blackmaw Shaman L61, 380 live hits, mid 1618
UPDATE `creature_template_difficulty` SET `DamageModifier` = 24.1 WHERE `DifficultyID` = 0 AND `Entry` = 267533; -- Blackmaw Warrior L61, 253 live hits, mid 2272
UPDATE `creature_template_difficulty` SET `DamageModifier` = 12.17 WHERE `DifficultyID` = 0 AND `Entry` = 267535; -- Blackmaw Ursa L62, 668 live hits, mid 1168
UPDATE `creature_template_difficulty` SET `DamageModifier` = 15.02 WHERE `DifficultyID` = 0 AND `Entry` = 267799; -- Blackmaw Hunter L61, 54 live hits, mid 1416
UPDATE `creature_template_difficulty` SET `DamageModifier` = 13.06 WHERE `DifficultyID` = 0 AND `Entry` = 267834; -- Crystal Revenant L61, 98 live hits, mid 1231
UPDATE `creature_template_difficulty` SET `DamageModifier` = 38.04 WHERE `DifficultyID` = 0 AND `Entry` = 271356; -- Stone Giant L62, 40 live hits, mid 3654
UPDATE `creature_template_difficulty` SET `DamageModifier` = 19.94 WHERE `DifficultyID` = 0 AND `Entry` = 271381; -- Rime Elemental L61, 34 live hits, mid 1880
UPDATE `creature_template_difficulty` SET `DamageModifier` = 15.45 WHERE `DifficultyID` = 0 AND `Entry` = 271405; -- Legashi Spiritcaller L61, 88 live hits, mid 1457
UPDATE `creature_template_difficulty` SET `DamageModifier` = 1.51 WHERE `DifficultyID` = 0 AND `Entry` = 271408; -- Fel Pollutant L61, 42 live hits, mid 142
UPDATE `creature_template_difficulty` SET `DamageModifier` = 11.71 WHERE `DifficultyID` = 0 AND `Entry` = 271411; -- Legashi Warlock L61, 65 live hits, mid 1104
UPDATE `creature_template_difficulty` SET `DamageModifier` = 20.93 WHERE `DifficultyID` = 0 AND `Entry` = 271412; -- Legashi Slayer L62, 166 live hits, mid 2010
UPDATE `creature_template_difficulty` SET `DamageModifier` = 2.24 WHERE `DifficultyID` = 0 AND `Entry` = 271419; -- Blackmaw Screecher L61, 130 live hits, mid 410 (normal)

UPDATE `creature_classic_stats` SET `damage_multiplier` = 46.28 WHERE `entry` = 249787; -- Anara Chillwind: 12.75 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 46.28 WHERE `entry` = 249790; -- Bandalar: 12.75 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 46.28 WHERE `entry` = 250070; -- Old Gloomlurker: 12.75 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 49.0 WHERE `entry` = 250074; -- Tracker Stillwind: 13.5 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 51.73 WHERE `entry` = 250075; -- Gharalis the Abyssal: 14.25 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 49.0 WHERE `entry` = 250076; -- Ancient of Decay: 13.5 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 51.73 WHERE `entry` = 250077; -- Kathris the Haunted: 14.25 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 54.45 WHERE `entry` = 250078; -- Nythus the Dreambound: 15 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 46.28 WHERE `entry` = 253861; -- Elder Minderel: 12.75 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 43.56 WHERE `entry` = 257638; -- Sylvestris Dusksong: 12 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 27.22 WHERE `entry` = 259866; -- Well of Sorrow: 7.5 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 29.94 WHERE `entry` = 259867; -- Chillhowl: live: 2527-3326 hits
UPDATE `creature_classic_stats` SET `damage_multiplier` = 29.95 WHERE `entry` = 259902; -- Khalith the Dreadspinner: 8.25 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 32.67 WHERE `entry` = 259904; -- Elder Tangleclaw: 9 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 32.67 WHERE `entry` = 259907; -- Amethrax: 9 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 46.28 WHERE `entry` = 263564; -- Time-Lost Battalion: 12.75 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 38.12 WHERE `entry` = 8387004; -- Stormwraith: 10.5 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 38.12 WHERE `entry` = 8387011; -- Council of Thorns: 10.5 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 35.39 WHERE `entry` = 8387012; -- Council of Thorns: 9.75 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 38.12 WHERE `entry` = 8387013; -- Council of Thorns: 10.5 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 59.89 WHERE `entry` = 8387015; -- The Wild King: 16.5 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 27.22 WHERE `entry` = 8387023; -- Ravus: 7.5 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 21.78 WHERE `entry` = 8387024; -- Darlissa: 6 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 35.39 WHERE `entry` = 8387025; -- Del'lynar Songwood: 9.75 x 3.63 (Chillhowl ratio, INFERRED)
UPDATE `creature_classic_stats` SET `damage_multiplier` = 38.12 WHERE `entry` = 8387026; -- Sonya Darkhallow: 10.5 x 3.63 (Chillhowl ratio, INFERRED)
