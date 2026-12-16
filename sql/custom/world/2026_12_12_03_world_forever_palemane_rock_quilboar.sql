-- Palemane Rock (Mulgore), EN forum 12-13 (MalformedPacket): a Bristleback Nomad and a Bristleback Skullcrusher stood inside the gnoll
-- camp. Both belong to Bristleback Retreat in Shen'dralas (quest 93066; AllTheThings Forever data puts them at 57-58,15-20 Shen'dralas,
-- about -2150,840), where the other 143 spawns of the 11-20 import stand on the plateau at z 100-185. These two came in at one point
-- (-2412,493, z 64) among the Palemane gnolls. Remove them.
DELETE FROM `creature_addon` WHERE `guid` IN (920004560,920004643);
DELETE FROM `creature` WHERE `guid` IN (920004560,920004643) AND `id` IN (253524,253526);
