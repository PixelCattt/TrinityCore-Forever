-- Deliana stood twice by the Hall of Thanes stairs in the Ironforge throne room (Discord 12-14, Aithien, with screenshot).
-- 2026_10_28_81 already removed the Forever twin 230319 standing inside our Deliana 16013 (the 10-27 Azeroth import), but the
-- live sniff import 2026_11_15_56 added her again (guid 46110000): its "skip a spawn already within 5 yards" check only looks
-- at the same entry, and ours is 16013. Live sends 230319 there and no 16013; ours keeps 16013 as decided on 10-28, because
-- 16013 carries the dungeon set quests, their quest-end scripts, gossip and locales. Same name, same model (15965).
-- So the sniffed spawn goes, and ours takes its live spot (0.4 yd away, same facing). Checked on dev 12-14: these two are the
-- only Delianas there (guids 20302422 and 46110000). Safe to run again.

DELETE FROM `creature` WHERE `guid`=46110000 AND `id`=230319;
DELETE FROM `creature_addon` WHERE `guid`=46110000;
UPDATE `creature` SET `position_x`=-4846.557, `position_y`=-1057.771, `position_z`=502.194, `orientation`=1.2915
    WHERE `guid`=20302422 AND `id`=16013;
