-- Expert Campfire 1307237 (Discord 12-01, mitsukaze / Sagiroth camp post): the spell summons gameobjects 650137 (the fire, spell
-- focus 4 "Campfire"), 650136 (its trap) and 706994 (small focus 2341), and none of the three had a template, so the cast left only
-- the Campfire Marker and every camp feature then failed with "requires a campfire" (reason 123 for all 20 features in kit
-- campsweep-1212). No capture has the Expert objects (EG Link 71346 neither); INFERRED from the captured Journeyman set
-- (630660 / 630674 / 706993, build 70862), which has the same layout one tier lower: same model and data, own names and links.
-- VerifiedBuild 0 marks them as not captured. Safe to run more than once.
DELETE FROM `gameobject_template` WHERE `entry` IN (650136,650137,706994);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`AIName`,`ScriptName`,`VerifiedBuild`) VALUES
(650137,8,133684,'Expert Campfire','','','',1.2,4,15,650136,0,'','',0),
(650136,6,0,'Expert Campfire','','','',1,0,1,10,1229736,'','',0),
(706994,8,1287,'Expert Campfire','','','',0.1,2341,15,0,0,'','',0);
