-- Wooden Chairs 164759-164767 are passengers of the boats: in the live sniffs the same nine chairs, in the same layout, sit at the
-- Ratchet and Stormwind docks only while a boat is in and move with it. Two imports (2026_10_27_72 at Ratchet, the 15 Nov Stormwind
-- and Westfall sniff at Stormwind harbour) caught them as world objects, so they floated over the water once the boat left
-- (faitheborne, Discord 13 Dec: "floating chairs just off the dock at Ratchet").
DELETE FROM `gameobject` WHERE `guid` IN (43000053,43000054,43000055,43000056,43000057,43000058,43000059,43000060,43000061,
                                          46120200,46120201,46120202,46120203,46120204,46120205,46120206,46120207,46120208);
DELETE FROM `gameobject_addon` WHERE `guid` IN (43000053,43000054,43000055,43000056,43000057,43000058,43000059,43000060,43000061,
                                                46120200,46120201,46120202,46120203,46120204,46120205,46120206,46120207,46120208);

-- Moonbrook Suspicious Crate 581777: 26 of the 28 restore-import spawns sit where the live sniff has them; two had guessed spots,
-- one a yard up in the air inside a house (Aithien, Discord 13 Dec). Live positions and rotations.
UPDATE `gameobject` SET `position_x`=-11006.195, `position_y`=1530.847, `position_z`=44.075, `orientation`=5.58982,
    `rotation0`=0, `rotation1`=0, `rotation2`=-0.339779, `rotation3`=0.940505 WHERE `guid`=58177704 AND `id`=581777;
UPDATE `gameobject` SET `position_x`=-10993.252, `position_y`=1498.694, `position_z`=43.754, `orientation`=5.61636,
    `rotation0`=0, `rotation1`=0, `rotation2`=-0.327271, `rotation3`=0.944931 WHERE `guid`=58177706 AND `id`=581777;
