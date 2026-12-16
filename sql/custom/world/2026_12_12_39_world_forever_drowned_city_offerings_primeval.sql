-- The Drowned City (map 2970): the Undying Offerings and the Primeval Elemental (Mansen, Discord 13 Dec 2026: "the underwater mobs
-- needed to summon the Primeval Elemental aren't there").
--  * The six Undying Offerings 263899 stood at guessed heights (2026_11_19_67: water surface or a ledge, -5.6 to 5.7) far above the
--    floor of the circular underwater arena. Their live kill spots (EG Link, Efficient Games, CC BY 4.0, builds 70938/70959) are
--    kept; each moves down onto the arena floor, the one surface every spot and the Primeval spot share (dev .playerbot groundz
--    13 Dec 2026: -44.98 to -47.19; a second plane 11 yd lower is under it).
--  * The Primeval Elemental 263886 no longer stands there from the start: killing every Offering brings it (dungeon guides; the
--    instance script summons it at the live kill spot, on the arena floor). Its spawn 48100007 goes.
-- INFERRED: that the arena floor (not the ledge 40 yd higher) is where live keeps them.
UPDATE `creature` SET `position_z` = -46.81 WHERE `guid` = 48100076 AND `id` = 263899;
UPDATE `creature` SET `position_z` = -46.87 WHERE `guid` = 48100078 AND `id` = 263899;
UPDATE `creature` SET `position_z` = -47.17 WHERE `guid` = 48100081 AND `id` = 263899;
UPDATE `creature` SET `position_z` = -44.98 WHERE `guid` = 48100091 AND `id` = 263899;
UPDATE `creature` SET `position_z` = -46.97 WHERE `guid` = 48100094 AND `id` = 263899;
UPDATE `creature` SET `position_z` = -46.26 WHERE `guid` = 48100095 AND `id` = 263899;
DELETE FROM `creature` WHERE `guid` = 48100007 AND `id` = 263886;
DELETE FROM `creature_addon` WHERE `guid` = 48100007;
