-- Barrow Deeps, Coiled Gallows (r35 follow-up): the web spell 1292098 also makes the webbed player cast 1292100 (a vehicle ride,
-- target "nearby entry"). With no condition our core picked any nearby creature, and the r35 test found the ride aura on
-- Broodweaver Arrax with the player as caster. It may only target the web itself (264331). Safe to run again.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 1292100;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1292100,0,0,31,0,3,264331,0,0,0,0,'','Coiled Gallows ride - only the Coiled Gallows web');
