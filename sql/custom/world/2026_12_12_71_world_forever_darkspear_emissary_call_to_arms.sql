-- The Horde side of 2026_12_10_58 (Theramore Emissary): the Darkspear Emissaries (268048, live 1.60 spawns from the official beta
-- capture) stand on the exact spots of the Call to Arms emissaries (Frostwolf 15106, Warsong 15105, Defilers 14990) in Undercity,
-- Thunder Bluff and Orgrimmar, so during a Call to Arms two emissaries and their banners stood in one place (in Undercity next
-- to the lift). The Darkspear Emissary steps aside while a Call to Arms emissary uses its spot: event 121 ("any Call to Arms",
-- from 2026_12_10_58) where all three use it, event 18 where only Alterac Valley does. One negative event per creature (every
-- inactive event spawns its negative list again). Safe to run more than once.
DELETE FROM `game_event_creature` WHERE `guid` IN (21200352,21200356,21200618,21200620,21200625);
INSERT INTO `game_event_creature` (`eventEntry`,`guid`) VALUES
(-121,21200352), -- Undercity, by the lift
(-18,21200356),  -- Undercity: Frostwolf spot only
(-121,21200618), -- Thunder Bluff
(-121,21200620), -- Thunder Bluff
(-121,21200625); -- Orgrimmar
