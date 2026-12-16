-- Classic 1.60 (WoW Forever): Embrace of the Viper 5-piece (Dream Venom 1291807) turns Cat Form into a serpent. The display is picked in
-- Unit::GetModelForForm; this script changes the look at once when the set is completed or broken while in Cat Form.
DELETE FROM `spell_script_names` WHERE `spell_id`=1291807 AND `ScriptName`='spell_dru_classic_dream_venom';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1291807,'spell_dru_classic_dream_venom');
