-- Stranglethorn Fishing Extravaganza: Riggle Bassbait 15077 announces the tournament (Mansen, Discord 12-13: "no announce").
-- He had no texts and no script, so the Sunday tournament (game_event 15, 14:00-16:00 by the server computer's clock; Riggle
-- himself is there 12:00-17:00 with game_event 40) started without a word, and a Master Angler turn-in did not end it.
-- Vanilla 1.12 lines and behaviour (VMaNGOS / TrinityCore classic): a zone yell when the tournament starts, a zone yell naming the
-- first player to turn in Master Angler 8193 (which ends the tournament), and a zone yell when the Tastyfish go at 16:00.
-- INFERRED: Forever's own wording (no live capture of these yells); BroadcastTextId 0 (plain text).
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 15077;
DELETE FROM `creature_text` WHERE `CreatureID` = 15077;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(15077,0,0,'Let the Fishing Tournament BEGIN!',14,0,100,0,0,0,0,0,2,'Riggle Bassbait - tournament start'),
(15077,1,0,'We have a winner! $n is the Master Angler!',14,0,100,0,0,0,0,0,2,'Riggle Bassbait - Master Angler turned in'),
(15077,2,0,'And the Tastyfish have gone for the week! I will remain for another hour to allow you to turn in your fish!',14,0,100,0,0,0,0,0,2,'Riggle Bassbait - tournament end');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 15077 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(15077,0,0,0,'',68,0,100,0,15,0,0,0,0,'',1,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Riggle Bassbait - On tournament start - Yell'),
(15077,0,1,2,'',20,0,100,0,8193,0,0,0,0,'',1,1,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Riggle Bassbait - On Master Angler rewarded - Yell the winner'),
(15077,0,2,0,'',61,0,100,0,0,0,0,0,0,'',111,15,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Riggle Bassbait - Linked - End the tournament'),
(15077,0,3,0,'',69,0,100,0,15,0,0,0,0,'',1,2,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Riggle Bassbait - On tournament end - Yell');
