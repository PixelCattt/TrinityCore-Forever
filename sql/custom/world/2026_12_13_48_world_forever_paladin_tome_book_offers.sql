-- Paladin class books: Duthorian Rall (Stormwind) and Tiza Battleforge (Ironforge) hand out the Tome of Divinity (level 12) and the
-- Tome of Valor (level 20) through repeatable "gives the book" quests 1641/1645 and 1793/1794, so a paladin who lost the book can get
-- it again. Right-clicking the book starts the real quest (1642/1646 or 1649). Nothing hid the book quests once the book quest was taken
-- or done, so the trainers kept offering them for good (Discord bug forum 'Mount Hyjal', ysy0312, 2026-12-08; seen on dev 12-13).
-- Now they are offered only while the book quest is not taken and the player holds no copy of the book, as in classic.
-- Existing conditions on 1641/1645 (breadcrumbs 2997/2998/2999/3000/3681 not taken) stay. Safe to run again.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceGroup`=0 AND `SourceEntry` IN (1641,1645,1793,1794) AND `ConditionTypeOrReference` IN (2,47);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(19,0,1641,0,0,47,0,1642,1,0,'',0,0,0,'','The Tome of Divinity (Stormwind, gives the book) only while the book quest 1642 has not been taken'),
(19,0,1641,0,0,2,0,6775,1,1,'',1,0,0,'','The Tome of Divinity (Stormwind, gives the book) only while the player has no book 6775 (bags or bank)'),
(19,0,1645,0,0,47,0,1646,1,0,'',0,0,0,'','The Tome of Divinity (Ironforge, gives the book) only while the book quest 1646 has not been taken'),
(19,0,1645,0,0,2,0,6916,1,1,'',1,0,0,'','The Tome of Divinity (Ironforge, gives the book) only while the player has no book 6916 (bags or bank)'),
(19,0,1793,0,0,47,0,1649,1,0,'',0,0,0,'','The Tome of Valor (Stormwind, gives the book) only while the book quest 1649 has not been taken'),
(19,0,1793,0,0,2,0,6776,1,1,'',1,0,0,'','The Tome of Valor (Stormwind, gives the book) only while the player has no book 6776 (bags or bank)'),
(19,0,1794,0,0,47,0,1649,1,0,'',0,0,0,'','The Tome of Valor (Ironforge, gives the book) only while the book quest 1649 has not been taken'),
(19,0,1794,0,0,2,0,6776,1,1,'',1,0,0,'','The Tome of Valor (Ironforge, gives the book) only while the player has no book 6776 (bags or bank)');
