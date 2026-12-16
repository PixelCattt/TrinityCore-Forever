-- Vampiric Embrace 15286 / 15290 must run only our Classic scripts. The retail ones turn it into the retail self-buff, and
-- spell_pri_vampiric_embrace_target takes the priest out of 15290's targets (unitList.remove(GetCaster())), so the priest was
-- never healed: on dev ".cast self 15290" healed nobody (openrows-1212 / openbugs3-1212-r2b, line 48), with the retail
-- condition already gone (2026_12_12_51). 2026_10_11_10 dropped these two rows, but dev still ran the retail target filter,
-- so the rows came back after it on at least that database. Classic and Forever heal the priest too: the live tooltip says
-- "You receive 100% increased healing on yourself from this effect" (classic_spell_pri_vampiric_embrace_heal adds that).
-- Here they go again, and our two scripts are bound again. Safe to run again.
DELETE FROM `spell_script_names` WHERE (`spell_id`, `ScriptName`) IN ((15286,'spell_pri_vampiric_embrace'),(15290,'spell_pri_vampiric_embrace_target'));
DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('classic_spell_pri_vampiric_embrace','classic_spell_pri_vampiric_embrace_heal');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(15286,'classic_spell_pri_vampiric_embrace'),
(15290,'classic_spell_pri_vampiric_embrace_heal');
