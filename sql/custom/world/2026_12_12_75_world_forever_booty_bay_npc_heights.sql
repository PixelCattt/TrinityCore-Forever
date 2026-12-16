-- Booty Bay: NPCs from the restore import of 2026_11_05_99 stood under the piers or in the water (Mansen, Discord 12-12). Their
-- x/y were pin style and their z guessed. Live x/y (EG Link) where we have it; the height is the walkable floor at that spot
-- (a dev .gps probe from several heights, kit bbheights-1212), on the level of the NPCs around it.
UPDATE `creature` SET `position_x`=-14412.4, `position_y`=411.9, `position_z`=20.51 WHERE `guid`=26087300 AND `id`=260873; -- Dudd Fizzlescroll, deck by Oglethorpe (was -1.6)
UPDATE `creature` SET `position_x`=-14439.9, `position_y`=453.1, `position_z`=3.76  WHERE `guid`=26780600 AND `id`=267806; -- "Flipfin", lower dock by Kresky (was -11.5)
UPDATE `creature` SET `position_x`=-14352.7, `position_y`=412.9, `position_z`=6.63  WHERE `guid`=26557500 AND `id`=265575; -- Gezzy Gunkgear, by Haren Kanmae (was 0.3)
UPDATE `creature` SET `position_x`=-14394.5, `position_y`=403.2, `position_z`=6.50  WHERE `guid`=22785300 AND `id`=227853; -- Pix Xizzix, by the auctioneers (was 9.1 in the air)
UPDATE `creature` SET `position_x`=-14451.3, `position_y`=448.3, `position_z`=14.92 WHERE `guid`=24880900 AND `id`=248809; -- Jenna, live x/y, same level
UPDATE `creature` SET `position_z`=16.86 WHERE `guid`=27493100 AND `id`=274931; -- Elril Everlight, floor at her spot (was 13.4, under it)
