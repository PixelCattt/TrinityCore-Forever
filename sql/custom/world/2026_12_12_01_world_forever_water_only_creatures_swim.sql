-- Old Serra'kis swims at the top of The Forgotten Pool in Blackfathom Deeps, up against the rock, not down in the water (Discord
-- #bug-reports 12-06 dumpins "Old serra'kis": "swims in the rock"). His path (800274020) runs 7 to 19 yd under the surface, but a
-- dev probe (serrakis-1212) tracked him for 90 s at z -30.9 with the water surface at -31.8: on top of the water the whole time.
-- Cause: the core lets a creature swim under water only with unit flag UNIT_FLAG_CAN_SWIM (0x8000, Unit::CanSwim); without it the
-- path and height rules keep it on the surface. The water-only creatures (static flags CAN_SWIM + AQUATIC, 0x10040000: sharks,
-- threshers, eels, frenzies, Serra'kis, Deep Pool Threshfin, The Lurker Below ...) came from the classic port with unit_flags 0, so
-- none of them could dive. The static flag CAN_SWIM stands for that unit flag (CreatureData.h); this gives it to every creature
-- that has both static flags and lacks the unit flag. Amphibious creatures (murlocs, crabs: they walk the floor) are left alone.
-- Safe to run again.
UPDATE `creature_template` t
JOIN `creature_template_difficulty` d ON d.`Entry` = t.`entry` AND d.`DifficultyID` = 0
SET t.`unit_flags` = t.`unit_flags` | 0x8000
WHERE (d.`StaticFlags1` & 0x10040000) = 0x10040000 AND (t.`unit_flags` & 0x8000) = 0;
