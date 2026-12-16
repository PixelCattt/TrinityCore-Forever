-- NPCs standing twice on one spot, second sweep (after Deliana, Discord 12-14 Aithien, 2026_12_14_47). The dev world was scanned
-- for same-name creature spawns under 1.5 yd apart on one map, outside pools and events (12-14, 66,527 spawns): 58 pairs have two
-- different entries. The live sniff imports skipped only a spawn of the same entry nearby, so a live entry landed on our older one.
-- 1. Display mounts at the riding vendors (Milli Featherwhistle in Dun Morogh, Veron Amberstill's rams, the Southshore and
--    Theramore steeds): live shows them under the new entries (2026_11_15_56, 2026_11_20_93, 2026_12_01_43, 2026_12_04_30); our
--    vanilla ones stood inside them, 0.0-1.0 yd. As on 2026_10_28_81 for the stable mounts: the live ones stay, ours go.
--    Blue 12363 / 267687, Green 12367 / 267684, Red 12365 / 267683, Unpainted 12366 / 267688, Swift White 14552 / 276734,
--    Swift Yellow 14551 / 276735, Swift Gray Ram 14548 / 276737, Swift Brown Steed 14561 / 276891 + 276888,
--    Swift White Steed 14560 / 276892 + 276889.
-- 2. Awakened Fel Ash Slime at the Hyjal bone pile: live has 264302 there (capture 2026-12-03, it takes A Fitting End's bones,
--    2026_12_03_65); 2026_11_25_41 had also put a 264306 on the spot (2.3 yd). That one goes; its other 264306 stays.
-- Not touched: 47 Skyhopper pairs on Zephras Isle (251314 and 251727). Both entries come from the same live capture (70124) at the
--    same spots, so live itself sends both (likely one per phase); we have no capture to say otherwise.
-- 397 same-entry pairs (vanilla stacks) are a separate look. Safe to run again.

DELETE FROM `creature` WHERE `guid` IN (20000171,20000172,20001725,20000175,20095113,20095112,20095109,20095123,20095124,20095121,20095120)
    AND `id` IN (12363,12367,12365,12366,14552,14551,14548,14561,14560);
DELETE FROM `creature_addon` WHERE `guid` IN (20000171,20000172,20001725,20000175,20095113,20095112,20095109,20095123,20095124,20095121,20095120);
DELETE FROM `creature` WHERE `guid`=47620106 AND `id`=264306;
DELETE FROM `creature_addon` WHERE `guid`=47620106;
