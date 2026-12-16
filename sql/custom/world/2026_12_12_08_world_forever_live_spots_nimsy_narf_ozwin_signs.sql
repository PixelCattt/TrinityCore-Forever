-- Spawns moved to where the live sniffs (1 and 12 Dec captures) have them (scourn and Aithien, Discord 14 Dec).
-- Nimsy 248464, Fargodeep Mine: live stands her on the steps at the Rumblers' spot; ours stood 75 yd away down the tunnel.
UPDATE `creature` SET `position_x`=-9788.549, `position_y`=91.139, `position_z`=28.396, `orientation`=2.1791 WHERE `guid`=24846400 AND `id`=248464;
-- Shinyfinder Narf 248362, Echo Ridge Mine side room.
UPDATE `creature` SET `position_x`=-8587.54, `position_y`=-172.807, `position_z`=91.168 WHERE `guid`=21200080 AND `id`=248362;
-- Ozwin Ironsprocket 253395, Westfall: inside the barn, facing its north opening.
UPDATE `creature` SET `position_x`=-10153.728, `position_y`=1213.309, `position_z`=36.46, `orientation`=5.8137 WHERE `guid`=25339500 AND `id`=253395;

-- Stormwind signs: the two new signs carried each other's names (live and our own ruRU text agree: 696228 by the Pig and Whistle
-- in Old Town is "Pig and Whistle Tavern", 696229 by The Blue Recluse in the Mage Quarter is "The Blue Recluse"), so the Mage
-- Quarter showed a Pig and Whistle sign. Both show their name floating, as live (Data0 1). The old Blue Recluse sign 2169
-- stood 8 yd from the new one; live has only the new one.
UPDATE `gameobject_template` SET `name`='Pig and Whistle Tavern', `Data0`=1 WHERE `entry`=696228;
UPDATE `gameobject_template` SET `name`='The Blue Recluse', `Data0`=1 WHERE `entry`=696229;
DELETE FROM `gameobject` WHERE `guid`=30393853 AND `id`=2169;
DELETE FROM `gameobject_addon` WHERE `guid`=30393853;
