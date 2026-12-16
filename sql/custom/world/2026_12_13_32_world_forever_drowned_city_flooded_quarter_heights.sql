-- WoW Forever: The Drowned City (map 2970), flooded quarter. 18 mobs of 2026_11_19_67 stood at a guessed height on the
-- outdoor terrain (z 0 to 13, the water surface and the rocks above it) instead of on the underwater floor where the packs
-- and the Undying Offerings are; a player diving down saw a single naga (Mansen, Discord 12-13). New height = the floor
-- (VMap surface, dev probe .playerbot groundz 12-13) under the same live x, y that is closest to the neighbouring floor
-- spawns (the offerings stand at -45..-47). The x, y stay the live kill spots. Which floor, where there are two: INFERRED.
UPDATE `creature` SET `position_z` = -39.01 WHERE `guid` = 48100025 AND `id` = 250187; -- Bladetooth Frenzy, was 13.24
UPDATE `creature` SET `position_z` = -39.23 WHERE `guid` = 48100026 AND `id` = 258799; -- Brinescale Explorer, was 12.12
UPDATE `creature` SET `position_z` = -45.30 WHERE `guid` = 48100035 AND `id` = 250187; -- Bladetooth Frenzy, was 8.32
UPDATE `creature` SET `position_z` = -55.00 WHERE `guid` = 48100038 AND `id` = 250187; -- Bladetooth Frenzy, was 7.52
UPDATE `creature` SET `position_z` = -35.58 WHERE `guid` = 48100030 AND `id` = 250187; -- Bladetooth Frenzy, was 7.17
UPDATE `creature` SET `position_z` = -38.81 WHERE `guid` = 48100032 AND `id` = 258804; -- Brinescale Sorceress, was 5.82
UPDATE `creature` SET `position_z` = -35.62 WHERE `guid` = 48100031 AND `id` = 258799; -- Brinescale Explorer, was 4.15
UPDATE `creature` SET `position_z` = -47.43 WHERE `guid` = 48100079 AND `id` = 268462; -- Mana-Rich Frenzy, was 0.39
UPDATE `creature` SET `position_z` = -43.65 WHERE `guid` = 48100027 AND `id` = 250187; -- Bladetooth Frenzy, was 0.31
UPDATE `creature` SET `position_z` = -42.80 WHERE `guid` = 48100028 AND `id` = 268462; -- Mana-Rich Frenzy, was 0.30
UPDATE `creature` SET `position_z` = -50.55 WHERE `guid` = 48100063 AND `id` = 250187; -- Bladetooth Frenzy, was 0.18
UPDATE `creature` SET `position_z` = -47.52 WHERE `guid` = 48100065 AND `id` = 250187; -- Bladetooth Frenzy, was 0.18
UPDATE `creature` SET `position_z` = -46.33 WHERE `guid` = 48100067 AND `id` = 250187; -- Bladetooth Frenzy, was 0.18
UPDATE `creature` SET `position_z` = -43.80 WHERE `guid` = 48100068 AND `id` = 258799; -- Brinescale Explorer, was 0.18
UPDATE `creature` SET `position_z` = -47.47 WHERE `guid` = 48100070 AND `id` = 258804; -- Brinescale Sorceress, was 0.18
UPDATE `creature` SET `position_z` = -45.97 WHERE `guid` = 48100058 AND `id` = 250187; -- Bladetooth Frenzy, was 0.05
UPDATE `creature` SET `position_z` = -35.85 WHERE `guid` = 48100053 AND `id` = 250187; -- Bladetooth Frenzy, was 0.05
UPDATE `creature` SET `position_z` = -35.92 WHERE `guid` = 48100055 AND `id` = 268462; -- Mana-Rich Frenzy, was 0.05
