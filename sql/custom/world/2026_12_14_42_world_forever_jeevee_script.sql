-- J'eevee (14500), the imp in Gorzeeki Wildeyes' jar, gets his script (Discord 12-14, wings: in the Scholomance alchemy lab the
-- released imp stood there and never made the parchment for quest 7629 "Imp Delivery").
-- "Release Imp" (23180) fires event 8438, whose event_scripts row summons J'eevee in the lab; he had no AI, so no
-- "Parchment Created" credit. classic_npc_j_eevee (VMaNGOS npc_j_eevee) works the tables, gives the summoner the credit and
-- teleports away; in Dire Maul the same script walks the Dreadsteed ritual circle. Safe to run again.
UPDATE `creature_template` SET `ScriptName`='classic_npc_j_eevee' WHERE `entry`=14500;
