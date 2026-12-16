-- BRD Ironhand Guardian 8982: the out-of-combat Gout of Flame (SmartAI id 0, from VMaNGOS EventAI 898201) fires only once the
-- Iron Hall encounter (instance data 5) has been pulled: IN_PROGRESS, FAIL or DONE. VMaNGOS keeps it behind condition 8982
-- ("instance data 5 >= 1"); the conversion dropped it, so the statues shot flames down the hall before anyone pulled Magmus.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry`=8982 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,8982,0,0,13,1,5,1,0,'',0,0,0,'','Ironhand Guardian - OOC Gout of Flame while Iron Hall is in progress'),
(22,1,8982,0,1,13,1,5,2,0,'',0,0,0,'','Ironhand Guardian - OOC Gout of Flame after Iron Hall failed'),
(22,1,8982,0,2,13,1,5,3,0,'',0,0,0,'','Ironhand Guardian - OOC Gout of Flame after Iron Hall is done');
