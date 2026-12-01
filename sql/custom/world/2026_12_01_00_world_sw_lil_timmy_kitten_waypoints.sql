-- White Kitten (Entry 7386, Spawn GUID 20053705) follows behind Lil Timmy.
DELETE FROM `waypoint_path` WHERE `PathId` = 800455011;
INSERT INTO `waypoint_path` (`PathId`, `MoveType`, `Flags`, `Velocity`, `Comment`)
VALUES (800455011, 0, 0, NULL, 'White Kitten (7386) follows Lil Timmy (8666)');

DELETE FROM `waypoint_path_node` WHERE `PathId` = 800455011;
INSERT INTO `waypoint_path_node` (`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(800455011, 1, -8639.3941, 915.7811, 99.1397, NULL, 0), -- right, 1.0179 yd lateral, 0.25 yd back
(800455011, 2, -8643.4636, 909.3762, 98.9288, NULL, 0), -- left, 1.0789 yd lateral, 0.25 yd back
(800455011, 3, -8659.8198, 895.2043, 97.5968, NULL, 0), -- left, 1.0866 yd lateral, 0.25 yd back
(800455011, 4, -8677.3626, 886.5716, 97.1424, NULL, 0), -- right, 1.1826 yd lateral, 0.25 yd back
(800455011, 5, -8673.3560, 868.0438, 97.1462, NULL, 0), -- right, 1.0262 yd lateral, 0.25 yd back
(800455011, 6, -8666.8443, 858.2807, 97.0173, NULL, 0), -- left, 1.0111 yd lateral, 0.25 yd back
(800455011, 7, -8655.4699, 848.2720, 97.0388, NULL, 0), -- left, 1.1948 yd lateral, 0.25 yd back
(800455011, 8, -8654.8508, 843.3193, 97.2150, NULL, 0), -- right, 1.1363 yd lateral, 0.25 yd back
(800455011, 9, -8650.2977, 833.0727, 96.7387, NULL, 0), -- right, 1.1630 yd lateral, 0.25 yd back
(800455011, 10, -8641.6510, 827.2525, 96.6251, NULL, 0), -- left, 1.0029 yd lateral, 0.25 yd back
(800455011, 11, -8636.6570, 820.3124, 96.9887, NULL, 0), -- left, 1.2400 yd lateral, 0.25 yd back
(800455011, 12, -8634.2093, 798.9319, 96.8883, NULL, 0), -- left, 1.0582 yd lateral, 0.25 yd back
(800455011, 13, -8636.3089, 791.8666, 96.9283, NULL, 0), -- right, 1.0755 yd lateral, 0.25 yd back
(800455011, 14, -8641.0011, 774.0380, 97.0533, NULL, 0), -- left, 1.1733 yd lateral, 0.25 yd back
(800455011, 15, -8648.4102, 778.6040, 96.6542, NULL, 0), -- right, 1.1172 yd lateral, 0.25 yd back
(800455011, 16, -8656.8744, 764.4916, 96.7540, NULL, 0), -- right, 1.0093 yd lateral, 0.25 yd back
(800455011, 17, -8657.1139, 750.1666, 96.9712, NULL, 0), -- right, 1.0305 yd lateral, 0.25 yd back
(800455011, 18, -8647.4299, 745.5183, 96.9712, NULL, 0), -- right, 1.0798 yd lateral, 0.25 yd back
(800455011, 19, -8631.4698, 735.1258, 97.0142, NULL, 0), -- right, 1.2197 yd lateral, 0.25 yd back
(800455011, 20, -8627.0101, 725.4015, 96.7423, NULL, 0), -- right, 1.0307 yd lateral, 0.25 yd back
(800455011, 21, -8616.0115, 716.1131, 96.7479, NULL, 0), -- left, 1.1434 yd lateral, 0.25 yd back
(800455011, 22, -8609.5179, 712.7149, 96.7792, NULL, 0), -- left, 1.0191 yd lateral, 0.25 yd back
(800455011, 23, -8598.4167, 712.8928, 96.6746, NULL, 0), -- left, 1.2012 yd lateral, 0.25 yd back
(800455011, 24, -8584.7950, 707.1341, 97.0168, NULL, 0), -- right, 1.1783 yd lateral, 0.25 yd back
(800455011, 25, -8585.4373, 701.5167, 97.1524, NULL, 0), -- right, 1.1706 yd lateral, 0.25 yd back
(800455011, 26, -8578.0166, 696.9510, 97.0538, NULL, 0), -- right, 1.0649 yd lateral, 0.25 yd back
(800455011, 27, -8569.6402, 688.1515, 97.0165, NULL, 0), -- left, 1.0398 yd lateral, 0.25 yd back
(800455011, 28, -8560.3666, 677.9281, 97.1385, NULL, 0), -- left, 1.2035 yd lateral, 0.25 yd back
(800455011, 29, -8549.1128, 682.7326, 97.3540, NULL, 0), -- right, 1.2017 yd lateral, 0.25 yd back
(800455011, 30, -8540.5000, 685.0170, 97.7540, NULL, 0), -- left, 1.1253 yd lateral, 0.25 yd back
(800455011, 31, -8527.0679, 676.0650, 102.1180, NULL, 0), -- right, 1.1052 yd lateral, 0.25 yd back
(800455011, 32, -8521.2745, 674.4728, 102.6680, NULL, 0), -- left, 1.0701 yd lateral, 0.25 yd back
(800455011, 33, -8520.4836, 670.2417, 102.9030, NULL, 0), -- left, 1.2330 yd lateral, 0.25 yd back
(800455011, 34, -8511.1214, 652.2584, 100.2920, NULL, 0), -- right, 1.0209 yd lateral, 0.25 yd back
(800455011, 35, -8513.3165, 650.0199, 100.2920, NULL, 0), -- right, 1.2081 yd lateral, 0.25 yd back
(800455011, 36, -8523.2045, 641.2962, 99.9655, NULL, 0), -- left, 1.1943 yd lateral, 0.25 yd back
(800455011, 37, -8527.2517, 635.8058, 99.9950, NULL, 0), -- right, 1.0339 yd lateral, 0.25 yd back
(800455011, 38, -8534.9719, 630.7594, 100.3450, NULL, 0), -- left, 1.1695 yd lateral, 0.25 yd back
(800455011, 39, -8552.2162, 622.3996, 101.9170, NULL, 0), -- right, 1.0969 yd lateral, 0.25 yd back
(800455011, 40, -8555.5728, 617.0915, 102.1040, NULL, 0), -- left, 1.1565 yd lateral, 0.25 yd back
(800455011, 41, -8564.8938, 610.2140, 102.6870, NULL, 0), -- left, 1.0659 yd lateral, 0.25 yd back
(800455011, 42, -8575.5181, 605.0742, 103.2970, NULL, 0), -- right, 1.1969 yd lateral, 0.25 yd back
(800455011, 43, -8573.9040, 600.7417, 103.2600, NULL, 0), -- left, 1.0960 yd lateral, 0.25 yd back
(800455011, 44, -8582.8209, 587.3066, 103.7630, NULL, 0), -- right, 1.0987 yd lateral, 0.25 yd back
(800455011, 45, -8583.2011, 579.5500, 103.2190, NULL, 0), -- left, 1.0399 yd lateral, 0.25 yd back
(800455011, 46, -8578.9112, 573.4736, 102.9850, NULL, 0), -- left, 1.0346 yd lateral, 0.25 yd back
(800455011, 47, -8578.4381, 559.0417, 101.8510, NULL, 0), -- left, 1.1952 yd lateral, 0.25 yd back
(800455011, 48, -8580.7900, 554.8438, 101.8420, NULL, 0), -- left, 1.2274 yd lateral, 0.25 yd back
(800455011, 49, -8578.4381, 538.3533, 102.2660, NULL, 0), -- left, 1.2391 yd lateral, 0.25 yd back
(800455011, 50, -8591.3173, 535.6721, 104.7600, NULL, 0), -- right, 1.1835 yd lateral, 0.25 yd back
(800455011, 51, -8592.4414, 531.2417, 105.2250, NULL, 0), -- right, 1.2247 yd lateral, 0.25 yd back
(800455011, 52, -8598.4375, 528.6173, 106.3990, NULL, 0), -- right, 1.1055 yd lateral, 0.25 yd back
(800455011, 53, -8604.1562, 519.9598, 105.7480, NULL, 0), -- left, 1.1083 yd lateral, 0.25 yd back
(800455011, 54, -8614.7836, 514.5670, 103.4010, NULL, 0), -- right, 1.0004 yd lateral, 0.25 yd back
(800455011, 55, -8626.7540, 526.5352, 101.9190, NULL, 0), -- left, 1.2331 yd lateral, 0.25 yd back
(800455011, 56, -8629.7305, 531.7344, 101.1030, NULL, 0), -- right, 1.1158 yd lateral, 0.25 yd back
(800455011, 57, -8633.8020, 533.5760, 99.9833, NULL, 0), -- left, 1.2307 yd lateral, 0.25 yd back
(800455011, 58, -8642.6065, 540.4359, 98.9286, NULL, 0), -- left, 1.0385 yd lateral, 0.25 yd back
(800455011, 59, -8650.5119, 549.2008, 96.9836, NULL, 0), -- right, 1.2301 yd lateral, 0.25 yd back
(800455011, 60, -8652.5128, 551.5917, 96.9070, NULL, 0), -- left, 1.0628 yd lateral, 0.25 yd back
(800455011, 61, -8665.1001, 552.9912, 97.0334, NULL, 0), -- right, 1.1495 yd lateral, 0.25 yd back
(800455011, 62, -8672.5327, 549.3910, 97.3885, NULL, 0), -- right, 1.0201 yd lateral, 0.25 yd back
(800455011, 63, -8675.3712, 551.0383, 97.3789, NULL, 0), -- left, 1.0735 yd lateral, 0.25 yd back
(800455011, 64, -8675.9369, 548.0028, 97.3789, NULL, 0), -- left, 1.0310 yd lateral, 0.25 yd back
(800455011, 65, -8686.7366, 542.5487, 97.7841, NULL, 0), -- right, 1.2275 yd lateral, 0.25 yd back
(800455011, 66, -8700.6216, 532.1037, 97.7173, NULL, 0), -- right, 1.2025 yd lateral, 0.25 yd back
(800455011, 67, -8716.5229, 525.1576, 97.8400, NULL, 0), -- right, 1.1069 yd lateral, 0.25 yd back
(800455011, 68, -8721.7985, 530.1256, 99.3708, NULL, 0), -- left, 1.1864 yd lateral, 0.25 yd back
(800455011, 69, -8730.7993, 540.5645, 101.1330, NULL, 0), -- left, 1.0015 yd lateral, 0.25 yd back
(800455011, 70, -8733.4107, 544.0064, 101.1280, NULL, 0), -- left, 1.2211 yd lateral, 0.25 yd back
(800455011, 71, -8740.8672, 555.8115, 98.5501, NULL, 0), -- right, 1.0260 yd lateral, 0.25 yd back
(800455011, 72, -8743.0677, 559.1907, 97.7368, NULL, 0), -- right, 1.0942 yd lateral, 0.25 yd back
(800455011, 73, -8745.3657, 568.9667, 97.3820, NULL, 0), -- left, 1.2489 yd lateral, 0.25 yd back
(800455011, 74, -8742.0501, 570.4608, 97.4257, NULL, 0), -- left, 1.2441 yd lateral, 0.25 yd back
(800455011, 75, -8730.9881, 576.9663, 97.3885, NULL, 0), -- left, 1.0825 yd lateral, 0.25 yd back
(800455011, 76, -8722.0290, 590.4855, 98.7048, NULL, 0), -- left, 1.1300 yd lateral, 0.25 yd back
(800455011, 77, -8714.9847, 597.6477, 98.6079, NULL, 0), -- left, 1.1424 yd lateral, 0.25 yd back
(800455011, 78, -8706.7834, 599.3993, 98.9982, NULL, 0), -- right, 1.0964 yd lateral, 0.25 yd back
(800455011, 79, -8708.2115, 603.7167, 99.1340, NULL, 0), -- left, 1.1614 yd lateral, 0.25 yd back
(800455011, 80, -8703.5727, 627.9300, 100.4810, NULL, 0), -- right, 1.1897 yd lateral, 0.25 yd back
(800455011, 81, -8712.6990, 652.0665, 99.5027, NULL, 0), -- left, 1.1277 yd lateral, 0.25 yd back
(800455011, 82, -8719.6005, 665.7536, 98.8681, NULL, 0), -- left, 1.2062 yd lateral, 0.25 yd back
(800455011, 83, -8722.1937, 677.1450, 98.6317, NULL, 0), -- right, 1.0631 yd lateral, 0.25 yd back
(800455011, 84, -8731.2071, 693.6513, 99.0260, NULL, 0), -- left, 1.1666 yd lateral, 0.25 yd back
(800455011, 85, -8737.8331, 700.2469, 98.7035, NULL, 0), -- left, 1.1922 yd lateral, 0.25 yd back
(800455011, 86, -8747.3547, 717.8669, 98.1399, NULL, 0), -- left, 1.1775 yd lateral, 0.25 yd back
(800455011, 87, -8732.4850, 720.8923, 101.6910, NULL, 0), -- right, 1.1994 yd lateral, 0.25 yd back
(800455011, 88, -8730.4668, 723.2132, 101.6620, NULL, 0), -- left, 1.0966 yd lateral, 0.25 yd back
(800455011, 89, -8728.9348, 725.9809, 100.9240, NULL, 0), -- left, 1.0769 yd lateral, 0.25 yd back
(800455011, 90, -8715.5283, 738.5092, 97.9598, NULL, 0), -- right, 1.2346 yd lateral, 0.25 yd back
(800455011, 91, -8717.5057, 743.4179, 97.8203, NULL, 0), -- right, 1.1886 yd lateral, 0.25 yd back
(800455011, 92, -8720.7001, 741.8733, 98.0135, NULL, 0), -- left, 1.0933 yd lateral, 0.25 yd back
(800455011, 93, -8726.6479, 774.2638, 98.0319, NULL, 0), -- right, 1.2272 yd lateral, 0.25 yd back
(800455011, 94, -8724.3137, 781.5891, 98.1447, NULL, 0), -- left, 1.0917 yd lateral, 0.25 yd back
(800455011, 95, -8719.4787, 785.3770, 97.4970, NULL, 0), -- left, 1.0755 yd lateral, 0.25 yd back
(800455011, 96, -8717.5638, 794.8416, 96.9687, NULL, 0), -- right, 1.0696 yd lateral, 0.25 yd back
(800455011, 97, -8719.7996, 799.0331, 97.1275, NULL, 0), -- right, 1.2160 yd lateral, 0.25 yd back
(800455011, 98, -8726.7473, 822.4154, 97.0941, NULL, 0), -- left, 1.2324 yd lateral, 0.25 yd back
(800455011, 99, -8724.3144, 836.7128, 96.1540, NULL, 0), -- left, 1.0205 yd lateral, 0.25 yd back
(800455011, 100, -8719.7370, 844.1769, 96.4861, NULL, 0), -- left, 1.1597 yd lateral, 0.25 yd back
(800455011, 101, -8719.8786, 846.9666, 96.4357, NULL, 0), -- left, 1.2452 yd lateral, 0.25 yd back
(800455011, 102, -8712.8520, 864.7898, 99.3783, NULL, 0), -- left, 1.1587 yd lateral, 0.25 yd back
(800455011, 103, -8708.0520, 857.2741, 97.0060, NULL, 0), -- right, 1.0374 yd lateral, 0.25 yd back
(800455011, 104, -8703.5531, 865.0487, 97.2090, NULL, 0), -- left, 1.1991 yd lateral, 0.25 yd back
(800455011, 105, -8695.1633, 866.9007, 97.1801, NULL, 0), -- right, 1.1785 yd lateral, 0.25 yd back
(800455011, 106, -8682.3675, 879.1427, 97.0173, NULL, 0), -- left, 1.0013 yd lateral, 0.25 yd back
(800455011, 107, -8666.3011, 893.1169, 97.5536, NULL, 0), -- left, 1.1696 yd lateral, 0.25 yd back
(800455011, 108, -8655.3954, 901.8705, 97.9323, NULL, 0); -- right, 1.1428 yd lateral, 0.25 yd back

-- 5. Assign the offset path to the White Kitten spawn and use waypoint movement.
INSERT INTO `creature_addon` (`guid`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`)
VALUES (20053705, 800455011, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, NULL)
    ON DUPLICATE KEY UPDATE `PathId` = 800455011;

UPDATE `creature` SET `MovementType` = 2, `wander_distance` = 0 WHERE `guid` = 20053705 AND `id` = 7386;
