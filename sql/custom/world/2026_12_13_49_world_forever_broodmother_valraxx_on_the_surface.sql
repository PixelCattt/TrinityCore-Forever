-- Broodmother Valraxx 264082 (quest 96261 The Broodmother) stood under Gloomrise, not on it (player report 2026-12-13:
-- "She fell off the map", with a screenshot from under the ground).
-- Her spawn (guid 26408200, from the 2026-11-05 Forever quest data restore) had the height of the Boulderslide Cavern floor
-- under that spot (102.23, the cave's vmap floor), while Gloomrise, the burial ground the quest sends players to, is on the
-- surface above it. Measured on dev 2026-12-13 at her spot: GroundZ 198.70 (surface), FloorZ 102.06 (cave). The rest of
-- the Gloomrise brood (264079, 264081, 264083) stands on that surface at 165-197, the nearest hatchling 16 yd away at 196.6.
-- Same spot, surface height. Changes the row only while it still has the cave height. Running it again changes nothing.
UPDATE `creature` SET `position_z` = 198.7
WHERE `guid` = 26408200 AND `id` = 264082 AND `map` = 1 AND `position_z` BETWEEN 102.0 AND 102.5;
