-- Open-world creatures: models, type, class and health multiplier as live Forever's creature data has them. Safe to run again.
-- Live: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf creature_details.
-- Changed: picked and converted to our tables. Only creatures whose every spawn is in the open world.

-- 1) Models: the live model list (ours had other models, or only some of live's).
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (3503,38,855,5894,14866,14868,253136,260525,260560,260561,260564,260568,260569,263120,264149,6201,6202,8479,32748,252357,11739,3083,3286,3502,4624,16096,259096,259233,269175,271698,275102,275662,4429,9460,14869,264096,272914,274978,253272,255890,255996,256749,256795,256798,256799,256952,257926,258686,259052,270667,274974,2585,9256,251343,255697,255759,257080,257915,260494,264663,270310,274935,275023,11190,243090,249053,249551,260422,272307,256714,263611,263614,265962,269691,274965,275174,253446,275035,275980);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(3503,0,138627,1,1,0), -- Silithid Protector: ours 1307
(38,0,129962,1,1,0),(38,1,129963,1,1,0), -- Defias Thug: ours 5035,5036
(855,0,138619,1,1,0), -- Young Stranglethorn Raptor: ours 180
(5894,0,525,1,1,0), -- Corrupt Minor Manifestation of Water: ours 5493
(14866,0,14936,1,1,0), -- Flik's Frog: ours 6295
(14868,0,14937,1,1,0), -- Hornsley: ours 1540
(253136,0,9433,0.85,1,0), -- Orgrul: ours 9430
(260525,0,148606,1,1,0), -- Tallow Sparksocket: ours 9259
(260560,0,148594,1,1,0), -- Krikshank: ours 15549
(260561,0,148596,1,1,0), -- Dina Mite: ours 7909
(260564,0,148599,1,1,0), -- Rex Hardwire: ours 10742
(260568,0,148598,1,1,0), -- Jazzle Cheapshot: ours 7128
(260569,0,149028,1,1,0),(260569,1,149030,1,1,0), -- Shady Smuggler: ours 7108
(263120,0,148604,1,1,0), -- Gray Dawnbright: ours 140480
(264149,0,149973,1,1,0), -- Unstable Mana Rift: ours 11686
(6201,0,2019,1,1,0), -- Legashi Rogue: ours 6743
(6202,0,2018,1,1,0), -- Legashi Hellcaller: ours 11338
(8479,0,4833,1,1,0), -- Velarok Windblade: ours 7820
(32748,0,149028,1,1,0), -- Bimble Sparkfingers: ours 28205
(252357,0,149203,1,1,0), -- Chicken: ours 5586
(11739,0,138641,1,1,0), -- Rock Stalker: ours 711
(3083,0,2140,1.1,1,0),(3083,1,147939,1.1,1,0), -- Honor Guard: ours 2140
(3286,0,7238,1,85,0),(3286,1,145714,1,74,0),(3286,2,3913,1,7,0),(3286,3,3915,1,8,0), -- Venture Co. Overseer: ours 3913,3915,7238
(3502,0,7059,1,1,0),(3502,1,7060,1,1,0),(3502,2,7061,1,1,0),(3502,3,146927,1,1,0),(3502,4,146928,1,1,0), -- Ratchet Bruiser: ours 7059,7060,7061
(4624,0,7102,1,1,0),(4624,1,7103,1,1,0),(4624,2,7104,1,1,0),(4624,3,142984,1,1,0),(4624,4,142986,1,1,0),(4624,5,142985,1,1,0), -- Booty Bay Bruiser: ours 7102,7103,7104
(16096,0,10747,1,1,0),(16096,1,11375,1,1,0),(16096,2,7102,1,1,0),(16096,3,142986,1,1,0),(16096,4,146926,1,1,0),(16096,5,143384,1,1,0), -- Steamwheedle Bruiser: ours 7102,10747,11375
(259096,0,11774,1,25,0),(259096,1,11775,1,25,0),(259096,2,11776,1,25,0),(259096,3,11777,1,25,0), -- Cenarion Warden: ours 11774
(259233,0,2281,1,1,0),(259233,1,892,1,1,0), -- Slumbering Druid: ours 2281
(269175,0,145823,1.35,1,0),(269175,1,145825,1.35,1,0), -- Carnivorous Weed: ours 145823
(271698,0,146727,1,1,0),(271698,1,146726,1,1,0),(271698,2,146728,1,1,0),(271698,3,146729,1,1,0), -- Restless Spirit: ours 146727
(275102,0,7115,1,25,0),(275102,1,7116,1,25,0),(275102,2,10152,1,25,0),(275102,3,10153,1,25,0), -- Mesa Brave: ours 7115
(275662,0,4762,1,1,0),(275662,1,4765,1,1,0), -- Spitelash Scout: ours 4762
(4429,0,7192,1,1,0),(4429,1,7193,1,1,0),(4429,2,7194,1,1,0),(4429,3,144917,1,1,0), -- Goblin Pit Crewman: ours 7192,7193,7194
(9460,0,11375,1,1,0),(9460,1,11376,1,1,0),(9460,2,11377,1,1,0),(9460,3,146925,1,1,0),(9460,4,146926,1,1,0), -- Gadgetzan Bruiser: ours 11375,11376,11377
(14869,0,14940,1,1,0),(14869,1,14941,1,1,0),(14869,2,14942,1,1,0), -- Pygmy Cockatrice: ours 14940,14941
(264096,0,143997,1,1,0),(264096,1,143994,1,1,0),(264096,2,143995,1,1,0),(264096,3,143996,1,1,0), -- Gnawed Corpse: ours 143997
(272914,0,5586,1,1,0),(272914,1,5555,1,1,0),(272914,2,11709,1,1,0), -- Cat: ours 5586
(274978,0,147983,1,1,0),(274978,1,147984,1,1,0),(274978,2,147985,1,1,0),(274978,3,147986,1,1,0), -- Vengeful Guard: ours 147983
(253272,0,9433,0.8,1,0),(253272,1,9429,1.2,1,0),(253272,2,9428,1.3,1,0), -- Magram Necromancer: ours 9433
(255890,0,142871,1,1,0),(255890,1,142874,1,1,0),(255890,2,142875,1,1,0), -- Powderfuse Bruiser: ours 142871
(255996,0,9802,1,1,0),(255996,1,9804,1,1,0),(255996,2,9803,1,1,0),(255996,3,9805,1,1,0), -- Rog'mar Grunt: ours 9802
(256749,0,139781,1,1,0),(256749,1,140468,1,1,0),(256749,2,140469,1,1,0),(256749,3,140470,1,1,0), -- Rog'mar Trainee: ours 139781
(256795,0,147688,1,1,0),(256795,1,147689,1,1,0),(256795,2,147690,1,1,0), -- Twilight Fanatic: ours 147688
(256798,0,147664,1,1,0),(256798,1,147663,1,1,0),(256798,2,147665,1,0.5,0), -- Twilight Neophyte: ours 147664
(256799,0,139889,1,1,0),(256799,1,139890,1,1,0),(256799,2,140335,1,0.75,0),(256799,3,140336,1,0.75,0), -- Twilight Champion: ours 139889
(256952,0,139999,1,1,0),(256952,1,140001,1,1,0),(256952,2,140341,1,0.75,0),(256952,3,140342,1,0.75,0), -- Twilight Raider: ours 139999
(257926,0,140474,1,1,0),(257926,1,140480,1,1,0),(257926,2,140488,1,1,0),(257926,3,140490,1,1,0), -- Farholde Scout: ours 140474
(258686,0,140907,1,1,0),(258686,1,140909,1,1,0), -- Farholde Lookout: ours 140907
(259052,0,141304,1,1,0),(259052,1,141305,1,1,0), -- Rog'mar Poacher: ours 141304
(270667,0,146437,1,1,0),(270667,1,146438,1,1,0),(270667,2,146439,1,1,0),(270667,3,146440,1,1,0), -- Farholde Priest: ours 146437
(274974,0,147978,1,1,0),(274974,1,147979,1,1,0),(274974,2,147980,1,1,0),(274974,3,147981,1,1,0), -- Enraged Orgrimmar Grunt: ours 147978
(2585,0,4143,1,1,0),(2585,1,4144,1,1,0),(2585,2,146132,1,1,0),(2585,3,146133,1,1,0), -- Stromgarde Vindicator: ours 4143,4144
(9256,0,304,1,1,0),(9256,1,5369,1,1,0),(9256,2,6193,1,1,0), -- Farm Chicken: ours 304
(251343,0,143402,1.15,1,0),(251343,1,143403,1.15,1,0),(251343,2,143404,1.15,1,0),(251343,3,143405,1.15,1,0),(251343,4,143406,1.15,1,0),(251343,5,143407,1.15,1,0), -- Shen'dralar Citizen: ours 143402
(255697,0,14408,1,25,0),(255697,1,14410,1,25,0),(255697,2,14409,1,25,0),(255697,3,14411,1,25,0),(255697,4,14397,1,25,0),(255697,5,14393,1,25,0),(255697,6,14398,1,25,0),(255697,7,14400,1,25,0), -- Shen'dralar Scholar: ours 14408
(255759,0,143409,1.15,1,0),(255759,1,143410,1.15,1,0), -- Shen'dralas Protector: ours 143409
(257080,0,139845,1,1,0),(257080,1,139846,1,1,0), -- Cavalry Guard: ours 139845
(257915,0,140459,1,1,0),(257915,1,140460,1,1,0), -- Eastsea Raider: ours 140459
(260494,0,140907,1,1,0),(260494,1,140909,1,1,0), -- Farholde Sentry: ours 140907
(264663,0,14361,1,1,0),(264663,1,14360,1,1,0),(264663,2,14363,1,1,0),(264663,3,14362,1,1,0), -- Dead Orc: ours 14361
(270310,0,229,1,1,0),(270310,1,238,1,1,0),(270310,2,2325,1,1,0), -- Farholde Steed: ours 229
(274935,0,147846,1,1,0),(274935,1,147847,1,1,0),(274935,2,147848,1,1,0),(274935,3,147850,1,1,0), -- Ironforge Protector: ours 147846,147850
(275023,0,148009,1,1,0),(275023,1,148010,1,1,0),(275023,2,148011,1,1,0),(275023,3,148012,1,1,0), -- Furious Auberdine Sentinel: ours 148009
(11190,0,10747,1,1,0),(11190,1,10748,1,1,0),(11190,2,143381,1,1,0),(11190,3,143382,1,1,0),(11190,4,143384,1,1,0),(11190,5,143385,1,1,0), -- Everlook Bruiser: ours 10747,10748
(243090,0,139881,1,1,0),(243090,1,139882,1,1,0),(243090,2,139883,1,1,0), -- Elfin Rabbit: ours 139881
(249053,0,10828,1.3,9,0),(249053,1,144559,1.5,1,0), -- Hyjal Owl: ours 10828
(249551,0,145457,1.1,1,0),(249551,1,145458,1.1,1,0), -- Blackthorne Cultist: ours 145457
(260422,0,142428,1,1,0),(260422,1,142427,1,1,0),(260422,2,142426,1,1,0),(260422,3,142425,1,1,0),(260422,4,142424,1,1,0),(260422,5,142423,1,1,0),(260422,6,142422,1,1,0),(260422,7,142420,1,1,0),(260422,8,142438,1,0.3,0),(260422,9,142437,1,0.3,0),(260422,10,142436,1,0.3,0),(260422,11,142435,1,0.3,0),(260422,12,142434,1,0.3,0),(260422,13,142433,1,0.3,0),(260422,14,142432,1,1,0),(260422,15,142431,1,1,0),(260422,16,142430,1,1,0),(260422,17,142429,1,1,0), -- Ashen Acolyte: ours 142428
(272307,0,2011,1,1,0),(272307,1,2010,1,1,0),(272307,2,2013,1,1,0),(272307,3,11346,0.75,1,0),(272307,4,467,1,1,0),(272307,5,2007,1,1,0),(272307,6,2875,1,1,0),(272307,7,6744,1,1,0), -- Legashi Satyr: ours 2011
(256714,0,7511,2,1,0),(256714,1,15468,2,1,0), -- Burrow Beetle: ours 7511
(263611,0,140907,1,1,0),(263611,1,140909,1,1,0), -- Diseased Soldier: ours 140907
(263614,0,140907,1,1,0),(263614,1,140909,1,1,0), -- Wounded Soldier: ours 140907
(265962,0,856,1,1,0),(265962,1,857,1,1,0),(265962,2,144679,1,1,0), -- Escaped Sheep: ours 856
(269691,0,2408,1,1,0),(269691,1,2404,1,1,0),(269691,2,2410,1,1,0),(269691,3,2402,1,1,0),(269691,4,2405,1,1,0),(269691,5,2409,1,1,0), -- Horse: ours 2408
(274965,0,147974,1,1,0),(274965,1,147975,1,1,0),(274965,2,147976,1,1,0),(274965,3,147977,1,1,0), -- Elderwild Alliance Defender: ours 147974
(275174,0,148137,1.3,1,0),(275174,1,148138,1.3,1,0), -- Blackthorne Priest: ours 148137
(253446,0,11398,1,1,0),(253446,1,11402,1,1,0), -- Haggard Bones: ours 11398
(275035,0,148029,1.05,1,0),(275035,1,148030,1,1,0),(275035,2,148031,1,1,0),(275035,3,148032,1,1,0), -- Booty Bay Enforcer: ours 148029
(275980,0,148441,1,1,0),(275980,1,148442,1,1,0); -- Farholde Miner: ours 148441
-- Forever's new models with no size row yet: the creature's old model size is kept (INFERRED, same creature).
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (138627,129962,129963,148606,148594,148596,148599,148598,149028,149030,148604,149973,149203,138641,147939,145714,146927,146928,142984,142986,142985,146926,143384,145825,146726,146728,146729,144917,146925,143994,143995,143996,147984,147985,147986,142874,142875,140468,140469,140470,147689,147690,147663,147665,139890,140335,140336,140341,140342,140488,140490,141305,146438,146439,146440,147979,147980,147981,146132,146133,143403,143404,143405,143406,143407,143410,139846,140460,147847,147848,148010,148011,148012,143381,143382,143385,139882,139883,142427,142426,142425,142424,142423,142422,142420,142438,142437,142436,142435,142434,142433,142432,142431,142430,142429,144679,147975,147976,147977,148138,148030,148031,148032,148442);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(138627,0.747458,0.934322,0,0), -- as 1307 (Silithid Protector)
(129962,0.306,1.5,0,0), -- as 5035 (Defias Thug)
(129963,0.306,1.5,0,0), -- as 5035 (Defias Thug)
(148606,0.306,1.5,0,0), -- as 9259 (Tallow Sparksocket)
(148594,0,0,0,0), -- as 15549 (Krikshank)
(148596,0.306,1.5,0,0), -- as 7909 (Dina Mite)
(148599,0.306,1.5,0,0), -- as 10742 (Rex Hardwire)
(148598,0.306,1.5,0,0), -- as 7128 (Jazzle Cheapshot)
(149028,0,0,0,0), -- as 7108 (Shady Smuggler)
(149030,0,0,0,0), -- as 7108 (Shady Smuggler)
(148604,0.306,1.5,0,0), -- as 140480 (Gray Dawnbright)
(149973,0.5,1,0,0), -- as 11686 (Unstable Mana Rift)
(149203,0.138685,0.5,0,0), -- as 5586 (Chicken)
(138641,1.10168,0.777551,0,0), -- as 711 (Rock Stalker)
(147939,0.722,3,0,0), -- as 2140 (Honor Guard)
(145714,0.306,1.5,0,0), -- as 7238 (Venture Co. Overseer)
(146927,0.306,1.5,0,0), -- as 7059 (Ratchet Bruiser)
(146928,0.306,1.5,0,0), -- as 7059 (Ratchet Bruiser)
(142984,0.3213,1.575,0,0), -- as 7102 (Booty Bay Bruiser)
(142986,0.3213,1.575,0,0), -- as 7102 (Booty Bay Bruiser)
(142985,0.3213,1.575,0,0), -- as 7102 (Booty Bay Bruiser)
(146926,0.306,1.5,0,0), -- as 10747 (Steamwheedle Bruiser)
(143384,0.306,1.5,0,0), -- as 10747 (Steamwheedle Bruiser)
(145825,0.35,1.5,0,0), -- as 145823 (Carnivorous Weed)
(146726,0.389,1.5,0,0), -- as 146727 (Restless Spirit)
(146728,0.389,1.5,0,0), -- as 146727 (Restless Spirit)
(146729,0.389,1.5,0,0), -- as 146727 (Restless Spirit)
(144917,0.306,1.5,0,0), -- as 7192 (Goblin Pit Crewman)
(146925,0.306,1.5,0,0), -- as 11375 (Gadgetzan Bruiser)
(143994,0.698,3,0,0), -- as 143997 (Gnawed Corpse)
(143995,0.698,3,0,0), -- as 143997 (Gnawed Corpse)
(143996,0.698,3,0,0), -- as 143997 (Gnawed Corpse)
(147984,0.372,1.5,0,0), -- as 147983 (Vengeful Guard)
(147985,0.372,1.5,0,0), -- as 147983 (Vengeful Guard)
(147986,0.372,1.5,0,0), -- as 147983 (Vengeful Guard)
(142874,0.306,1.5,0,0), -- as 142871 (Powderfuse Bruiser)
(142875,0.306,1.5,0,0), -- as 142871 (Powderfuse Bruiser)
(140468,0.372,1.5,0,0), -- as 139781 (Rog'mar Trainee)
(140469,0.372,1.5,0,0), -- as 139781 (Rog'mar Trainee)
(140470,0.372,1.5,0,0), -- as 139781 (Rog'mar Trainee)
(147689,0.372,1.5,0,0), -- as 147688 (Twilight Fanatic)
(147690,0.372,1.5,0,0), -- as 147688 (Twilight Fanatic)
(147663,0.236,1.5,0,0), -- as 147664 (Twilight Neophyte)
(147665,0.236,1.5,0,0), -- as 147664 (Twilight Neophyte)
(139890,0.372,1.5,0,0), -- as 139889 (Twilight Champion)
(140335,0.372,1.5,0,0), -- as 139889 (Twilight Champion)
(140336,0.372,1.5,0,0), -- as 139889 (Twilight Champion)
(140341,0.372,1.5,0,0), -- as 139999 (Twilight Raider)
(140342,0.372,1.5,0,0), -- as 139999 (Twilight Raider)
(140488,0.306,1.5,0,0), -- as 140474 (Farholde Scout)
(140490,0.306,1.5,0,0), -- as 140474 (Farholde Scout)
(141305,0.372,1.5,0,0), -- as 141304 (Rog'mar Poacher)
(146438,0.306,1.5,0,0), -- as 146437 (Farholde Priest)
(146439,0.306,1.5,0,0), -- as 146437 (Farholde Priest)
(146440,0.306,1.5,0,0), -- as 146437 (Farholde Priest)
(147979,0.372,1.5,0,0), -- as 147978 (Enraged Orgrimmar Grunt)
(147980,0.372,1.5,0,0), -- as 147978 (Enraged Orgrimmar Grunt)
(147981,0.372,1.5,0,0), -- as 147978 (Enraged Orgrimmar Grunt)
(146132,0.306,1.5,0,0), -- as 4143 (Stromgarde Vindicator)
(146133,0.306,1.5,0,0), -- as 4143 (Stromgarde Vindicator)
(143403,0.389,1.5,0,0), -- as 143402 (Shen'dralar Citizen)
(143404,0.389,1.5,0,0), -- as 143402 (Shen'dralar Citizen)
(143405,0.389,1.5,0,0), -- as 143402 (Shen'dralar Citizen)
(143406,0.389,1.5,0,0), -- as 143402 (Shen'dralar Citizen)
(143407,0.389,1.5,0,0), -- as 143402 (Shen'dralar Citizen)
(143410,0.389,1.5,0,0), -- as 143409 (Shen'dralas Protector)
(139846,0.306,1.5,0,0), -- as 139845 (Cavalry Guard)
(140460,0.306,1.5,0,0), -- as 140459 (Eastsea Raider)
(147847,0.347,1.5,0,0), -- as 147846 (Ironforge Protector)
(147848,0.347,1.5,0,0), -- as 147846 (Ironforge Protector)
(148010,0.306,1.5,0,0), -- as 148009 (Furious Auberdine Sentinel)
(148011,0.306,1.5,0,0), -- as 148009 (Furious Auberdine Sentinel)
(148012,0.306,1.5,0,0), -- as 148009 (Furious Auberdine Sentinel)
(143381,0.306,1.5,0,0), -- as 10747 (Everlook Bruiser)
(143382,0.306,1.5,0,0), -- as 10747 (Everlook Bruiser)
(143385,0.306,1.5,0,0), -- as 10747 (Everlook Bruiser)
(139882,0.235,1,0,0), -- as 139881 (Elfin Rabbit)
(139883,0.235,1,0,0), -- as 139881 (Elfin Rabbit)
(142427,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142426,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142425,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142424,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142423,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142422,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142420,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142438,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142437,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142436,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142435,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142434,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142433,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142432,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142431,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142430,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(142429,0.383,1.5,0,0), -- as 142428 (Ashen Acolyte)
(144679,0.384645,1,0,0), -- as 856 (Escaped Sheep)
(147975,0.306,1.5,0,0), -- as 147974 (Elderwild Alliance Defender)
(147976,0.306,1.5,0,0), -- as 147974 (Elderwild Alliance Defender)
(147977,0.306,1.5,0,0), -- as 147974 (Elderwild Alliance Defender)
(148138,0.389,1.5,0,0), -- as 148137 (Blackthorne Priest)
(148030,0.306,1.5,0,0), -- as 148029 (Booty Bay Enforcer)
(148031,0.306,1.5,0,0), -- as 148029 (Booty Bay Enforcer)
(148032,0.306,1.5,0,0), -- as 148029 (Booty Bay Enforcer)
(148442,0.306,1.5,0,0); -- as 148441 (Farholde Miner)

-- 2) Creature type as live (companion pets are non-combat pets; Lorax is a demon, Strashaz Hydra a beast ...).
UPDATE `creature_template` SET `type`=1 WHERE `entry` IN (4374); -- beast: Strashaz Hydra (was 10)
UPDATE `creature_template` SET `type`=3 WHERE `entry` IN (10918); -- demon: Lorax (was 7)
UPDATE `creature_template` SET `type`=6 WHERE `entry` IN (272260,272284,35826); -- undead: Lost Stalker (was 7), Lost Defender (was 7), Kaye Toogie (was 7)
UPDATE `creature_template` SET `type`=7 WHERE `entry` IN (258588); -- humanoid: Jumbo Crawfish (was 1)
UPDATE `creature_template` SET `type`=10 WHERE `entry` IN (256714); -- not specified: Burrow Beetle (was 7)
UPDATE `creature_template` SET `type`=12 WHERE `entry` IN (7395,7562,7565,7567,7390,7553); -- non-combat pet: Cockroach (was 1), Brown Snake (was 1), Black Kingsnake (was 1), Crimson Snake (was 1), Cockatiel (was 1), Great Horned Owl (was 1)

-- 3) Unit class as live (sets base health and mana).
UPDATE `creature_template` SET `unit_class`=4 WHERE `entry`=5683; -- Corma Villard: was 2
UPDATE `creature_template` SET `unit_class`=1 WHERE `entry`=259876; -- Deadwood Death Mystic: was 8

-- 4) Health multiplier as live (Forever creatures without a classic stats row).
UPDATE `creature_template_difficulty` SET `HealthModifier`=4.2 WHERE `Entry`=209797 AND `DifficultyID`=0; -- Bruuz: was 7.5
UPDATE `creature_template_difficulty` SET `HealthModifier`=2.6 WHERE `Entry`=268623 AND `DifficultyID`=0; -- Outraged Pillager: was 2.5
UPDATE `creature_template_difficulty` SET `HealthModifier`=1.05 WHERE `Entry`=251507 AND `DifficultyID`=0; -- Josephine Carson: was 1.35
UPDATE `creature_template_difficulty` SET `HealthModifier`=1.25 WHERE `Entry`=277645 AND `DifficultyID`=0; -- Gray Fox: was 1.02
UPDATE `creature_template_difficulty` SET `HealthModifier`=10 WHERE `Entry`=221269 AND `DifficultyID`=0; -- Maseara Autumnmoon: was 1.1
UPDATE `creature_template_difficulty` SET `HealthModifier`=40 WHERE `Entry`=212252 AND `DifficultyID`=0; -- Harvest Golem V000-A: was 50
UPDATE `creature_template_difficulty` SET `HealthModifier`=7 WHERE `Entry`=269213 AND `DifficultyID`=0; -- Hailspite: was 3
UPDATE `creature_template_difficulty` SET `HealthModifier`=1 WHERE `Entry`=20735 AND `DifficultyID`=0; -- Archmage Lan'dalock: was 10
UPDATE `creature_template_difficulty` SET `HealthModifier`=1 WHERE `Entry`=31439 AND `DifficultyID`=0; -- Archmage Timear: was 10
UPDATE `creature_template_difficulty` SET `HealthModifier`=1.6 WHERE `Entry`=249224 AND `DifficultyID`=0; -- Child of Tortolla: was 1
UPDATE `creature_template_difficulty` SET `HealthModifier`=1.25 WHERE `Entry`=249225 AND `DifficultyID`=0; -- Ghostfang Alpha: was 1
UPDATE `creature_template_difficulty` SET `HealthModifier`=3 WHERE `Entry`=255669 AND `DifficultyID`=0; -- Virulent Blood of Agamaggan: was 2
UPDATE `creature_template_difficulty` SET `HealthModifier`=1 WHERE `Entry`=236867 AND `DifficultyID`=0; -- Legashi Soulstealer: was 1.3
