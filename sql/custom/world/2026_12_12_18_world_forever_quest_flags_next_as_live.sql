-- Quest flags and follow-up offer as live (live client's quest data, EG Link quests). Only these flag bits are set as live:
-- 0x8 shareable, 0x100 no money for XP at level 60, 0x100000/0x200000 reward spell cast by the player, 0x1000000 gossip after
-- hand-in, 0x2000000 take every objective item at hand-in. Craftsman's Writs are left alone (their daily flag is ours, held).
-- RewardNextQuest = the quest the giver offers straight after the hand-in. Safe to run again.
-- Data from EG Link (Efficient Games, https://efficient.games, CC BY 4.0), eg-link-output-wowf, all wowf builds up to 1.60.1.71346.
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1470; -- Piercing the Veil: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1471; -- The Binding: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1518; -- Call of Earth: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1599; -- Beginnings: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1665; -- Bartleby's Mug: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1683; -- Vorlus Vilehoof: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1689; -- The Binding: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1819; -- Ulag the Cleaver: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3083; -- Encrypted Tablet: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3084; -- Rune-Inscribed Tablet: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3086; -- Glyphic Tablet: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3090; -- Tainted Parchment: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3094; -- Verdant Note: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3095; -- Simple Scroll: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3100; -- Simple Letter: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3103; -- Hallowed Letter: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3110; -- Hallowed Rune: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3112; -- Simple Memorandum: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3115; -- Tainted Memorandum: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3116; -- Simple Sigil: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3118; -- Encrypted Sigil: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3119; -- Hallowed Sigil: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5637; -- Desperate Prayer: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=5921; -- Moonglade: 0x0 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=6081; -- Training the Beast: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=6088; -- Taming the Beast: 0x2 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=6089; -- Training the Beast: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=6103; -- Training the Beast: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=8902; -- Dearest Elenia,: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=76160; -- Stalk With The Earthmother: 0x0 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=86667; -- Snowbound: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=94912; -- Child of Nature: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=94914; -- Moonglade: 0x0 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=95805; -- Grace of An'she and Mu'sha: 0x0 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048584 WHERE `ID`=96605; -- The Great Outdoors: 0x8 -> bits 0x100008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048584 WHERE `ID`=96608; -- The Great Outdoors: 0x8 -> bits 0x100008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=96630; -- The Adventurer: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=96659; -- The Adventurer: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 8 WHERE `ID`=96874; -- This Is Spinal Axe: 0x0 -> bits 0x8
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145728 WHERE `ID`=97220; -- Philmor's Favor: 0x0 -> bits 0x300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145736 WHERE `ID`=97242; -- Yelmak's Medley: 0x300000 -> bits 0x300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=97263; -- Your Package Has Arrived: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98067; -- Eyes of the Sentinels: 0x8 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=98372; -- An Unfortunate End: 0x0 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=98391; -- The Sisterhood of Elune: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=98398; -- The Oracle Tree: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=99046; -- The Lost Runner: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=99047; -- Not Dead Yet: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=99049; -- Threat from Below: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=99073; -- Easing Suffering: 0x8 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=99123; -- Lost in the Shadows: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=99153; -- The One That Got Away: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=822; -- Chen's Empty Keg: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554440 WHERE `ID`=905; -- The Angry Scytheclaws: 0x8 -> bits 0x2000008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1485; -- Vile Familiars: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1498; -- Path of Defense: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1521; -- Call of Earth: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1598; -- The Stolen Tome: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=2383; -- Simple Parchment: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=2945; -- Grime-Encrusted Ring: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=2951; -- The Sparklematic 5200!: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3065; -- Simple Tablet: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3082; -- Etched Tablet: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3085; -- Hallowed Tablet: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3087; -- Etched Parchment: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3088; -- Encrypted Parchment: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3089; -- Rune-Inscribed Parchment: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3091; -- Simple Note: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3092; -- Etched Note: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3093; -- Rune-Inscribed Note: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3096; -- Encrypted Scroll: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3097; -- Hallowed Scroll: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3098; -- Glyphic Scroll: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3099; -- Tainted Scroll: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3101; -- Consecrated Letter: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3102; -- Encrypted Letter: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3104; -- Glyphic Letter: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3105; -- Tainted Letter: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3106; -- Simple Rune: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3107; -- Consecrated Rune: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3108; -- Etched Rune: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3109; -- Encrypted Rune: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3113; -- Encrypted Memorandum: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3114; -- Glyphic Memorandum: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3117; -- Etched Sigil: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=3120; -- Verdant Sigil: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5658; -- Touch of Weakness: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5679; -- Dark Sacrifice: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=6922; -- Baron Aquanis: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=8193; -- Master Angler: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=8900; -- Dearest Elenia,: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=8901; -- Dearest Elenia,: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=76156; -- Stalk With The Earthmother: 0x0 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=78150; -- Friend of the Library: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79091; -- Archmage Antonidas: The Unabridged Autobiography: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=79092; -- Archmage Theocritus' Research Journal: 0x0 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79094; -- The Lessons of Ta'zo: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79095; -- The Apothecary's Metaphysical Primer: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 34603008 WHERE `ID`=79976; -- This Must Be The Place: 0x0 -> bits 0x2100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 34603008 WHERE `ID`=79980; -- Scramble: 0x0 -> bits 0x2100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=87288; -- Soft Saber Pelts: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 8 WHERE `ID`=91751; -- Rough Wolf Pelts: 0x0 -> bits 0x8
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=92481; -- A Student of the Arcane: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=95508; -- Unwelcome Guests: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=95621; -- Trouble in the Valley: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=95883; -- The Tortured Soul: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=95884; -- The Offering Stone: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 34603264 WHERE `ID`=95885; -- The Offering of Blood: 0x0 -> bits 0x2100100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048584 WHERE `ID`=95998; -- The Great Outdoors: 0x8 -> bits 0x100008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=96130; -- Chakuyak: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048584 WHERE `ID`=96604; -- The Great Outdoors: 0x8 -> bits 0x100008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048584 WHERE `ID`=96606; -- The Great Outdoors: 0x8 -> bits 0x100008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048584 WHERE `ID`=96607; -- The Great Outdoors: 0x8 -> bits 0x100008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=96652; -- The Adventurer: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=96656; -- The Adventurer: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 8 WHERE `ID`=96873; -- A Pain in the Neck: 0x0 -> bits 0x8
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 8 WHERE `ID`=96875; -- Beasts of Thunder Ridge: 0x0 -> bits 0x8
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145728 WHERE `ID`=96984; -- Heart of Disruption: 0x0 -> bits 0x300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=96986; -- The Grave Knight: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=96987; -- Opportunistic Education: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=96988; -- Source of Power: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 8 WHERE `ID`=97003; -- Chol'aruk the Ravener: 0x108 -> bits 0x8
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145728 WHERE `ID`=97275; -- Whuut's the Rush: 0x0 -> bits 0x300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 35651840 WHERE `ID`=97286; -- Research Access: 0x0 -> bits 0x2200100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554440 WHERE `ID`=97538; -- Pigments for Paints: 0x8 -> bits 0x2000008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097408 WHERE `ID`=97583; -- WRIGGLE.: 0x0 -> bits 0x200100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=97979; -- The Goddess Provides: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98430; -- The Longwalkers: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=99051; -- Threat from Below: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=99053; -- Escaping Ban'ethil: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=99108; -- Sparring Match: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=99152; -- As Above, So Below: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=99411; -- Kyle's Gone Missing!: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=31; -- Aquatic Form: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=63; -- Call of Water: 0x0 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=96; -- Call of Water: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=100; -- Call of Water: 0x0 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=293; -- Cleansing the Eye: 0x0 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 8 WHERE `ID`=434; -- The Attack!: 0x2 -> bits 0x8
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=950; -- Return to Onu: 0x0 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=1046; -- Raene's Cleansing: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1474; -- The Binding: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1504; -- The Binding: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1527; -- Call of Fire: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1652; -- The Tome of Valor: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1678; -- Vejrek: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1719; -- The Affray: 0x5 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1739; -- The Binding: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1785; -- The Tome of Divinity: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1788; -- The Tome of Divinity: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 8 WHERE `ID`=2218; -- Road to Salvation: 0x0 -> bits 0x8
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=2359; -- Klaven's Tower: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=2948; -- Gnome Improvement: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=2950; -- Nogg's Ring Redo: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=4490; -- Summon Felsteed: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=5061; -- Aquatic Form: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5284; -- The Way of the Weaponsmith: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5628; -- Returning Home: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5629; -- Returning Home: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5630; -- Returning Home: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5631; -- Returning Home: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5632; -- Returning Home: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5634; -- Desperate Prayer: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5635; -- Desperate Prayer: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5636; -- Desperate Prayer: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5638; -- Desperate Prayer: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5639; -- Desperate Prayer: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5640; -- Desperate Prayer: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5641; -- Chastise: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5642; -- Shadowguard: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5647; -- Chastise: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5655; -- Hex of Weakness: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5656; -- Hex of Weakness: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5657; -- Hex of Weakness: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5662; -- Touch of Weakness: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5663; -- Touch of Weakness: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5672; -- Elune's Grace: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5674; -- Elune's Grace: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5676; -- Arcane Feedback: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5680; -- Shadowguard: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=5922; -- Moonglade: 0x0 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=6001; -- Body and Heart: 0x2 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=6082; -- Taming the Beast: 0x2 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=6085; -- Taming the Beast: 0x2 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=6125; -- Power over Poison: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=6130; -- Power over Poison: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=8897; -- Dearest Colara,: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=8899; -- Dearest Colara,: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=65597; -- The Binding: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=65603; -- The Binding: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=65604; -- The Binding: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=76240; -- Stalk With The Earthmother: 0x0 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=78091; -- Earning Your Salt: 0x0 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=78124; -- Nar'thalas Almanac: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=78127; -- The Dalaran Digest: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=78133; -- Dragonslayer's Shield: 0x0 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=78146; -- Goaz Scrolls: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=78148; -- Runes of the Sorcerer-Kings: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=78149; -- Fury of the Land: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=78699; -- The Eye of Bhossca: 0x2000100 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79093; -- Rumi of Gnomeregan: The Collected Works: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=79360; -- Elemental Aid: 0x0 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=79362; -- Grant's Shield: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=79363; -- Silvia's Sword: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145728 WHERE `ID`=79364; -- Eyes on the Sky: 0x0 -> bits 0x300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79535; -- Basilisks: Should Petrification be Feared?: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79536; -- Greater Friend of the Library: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79948; -- Defensive Magics 101: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79949; -- A Web of Lies: Debunking Myths and Legends: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79951; -- Mummies: A Guide to the Unsavory Undead: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79952; -- RwlRwlRwlRwl!: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 34603008 WHERE `ID`=79974; -- Wet Job: 0x0 -> bits 0x2100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=81947; -- Sanguine Sorcery: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=81952; -- Everyday Etiquette: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=81955; -- A Mind of Metal: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=81956; -- Conjurer's Codex: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=84395; -- Undead Potatoes: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=84398; -- A Study of the Light: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=84400; -- The Knight and the Lady: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=84401; -- Scourge: Undead Menace or Misunderstood?: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=84402; -- Necromancy 101: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=86585; -- Banner of the Fallen: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=86613; -- Excavation Tools: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=86757; -- Slowing the Orc Advance: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=86758; -- Twisting the Knife: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=87760; -- Holy Diver: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145736 WHERE `ID`=92109; -- My First Alchemy Set: 0x8 -> bits 0x300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145736 WHERE `ID`=92110; -- My First Real Potion: 0x8 -> bits 0x300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=92432; -- An Alarming Request: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=92434; -- Blood in the Streets: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554440 WHERE `ID`=92747; -- Moonbrook Espionage: 0x8 -> bits 0x2000008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145736 WHERE `ID`=93225; -- Carved Centaur Totems: 0x8 -> bits 0x300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=93227; -- Buying Friendship: Gelkis: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145736 WHERE `ID`=93680; -- Key to the City: 0x8 -> bits 0x300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=94007; -- Taming the Beast: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048584 WHERE `ID`=94493; -- A Sacrifice in Vain: 0x8 -> bits 0x100008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=94502; -- Call of Water: 0x0 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=94773; -- Divine Grace: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=94819; -- Contingency Plan: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=94821; -- Confounding Flash: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=94822; -- Confounding Flash: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=94872; -- Buying Friendship: Magram: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=94873; -- Buying Friendship: Gelkis: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=95059; -- Frazzlespark's Crate: 0x2300008 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145736 WHERE `ID`=95065; -- Fishin' Time: 0x8 -> bits 0x300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554440 WHERE `ID`=95156; -- Stuff 'Em and Stick 'Em: 0x2300008 -> bits 0x2000008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=95195; -- Bloodied Insignia: 0x8 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 8 WHERE `ID`=95217; -- The Quarry's Smith: 0x0 -> bits 0x8
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=95250; -- Abominable Creatures: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=96067; -- Rock 'em and Sock 'em: 0x103 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145728 WHERE `ID`=96138; -- Merrick's Bow: 0x0 -> bits 0x300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145736 WHERE `ID`=96139; -- The Valor Family: 0x8 -> bits 0x300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=96204; -- The Windshaper's Wrath: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 35651592 WHERE `ID`=96259; -- Defending the Dead: 0x8 -> bits 0x2200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 35651584 WHERE `ID`=96294; -- A Darker Truth: 0x0 -> bits 0x2200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=96877; -- Halikor's Hoof: 0x0 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145728 WHERE `ID`=97222; -- Gatehouse Goods: 0x0 -> bits 0x300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145728 WHERE `ID`=97237; -- Shelf Picked: 0x0 -> bits 0x300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=97284; -- Vahlarriel's Vengeance: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=97287; -- Shrewd Negotiations: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=97914; -- Expanding Horizons: 0x8 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554440 WHERE `ID`=97985; -- Thundering Hearts: 0x8 -> bits 0x2000008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98042; -- It's All Fun and Games Until...: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=98156; -- Packaged Pristine Pelts: 0x0 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98189; -- Return the Statuette: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98190; -- A Friend of the Family: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98191; -- A Friend of the Family: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=98197; -- Spoils of War: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98209; -- Bloom of the Heavens: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98240; -- Crimson Crate Delivery: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98293; -- Forced Disarmament: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=98297; -- Stopping the Cycle: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98300; -- Word to Ironforge: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98310; -- Gleaning Our Future: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98313; -- For Further Study: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=98393; -- The Great Cat Spirit: 0x0 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=98397; -- To Darnassus: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=98403; -- Twisted Hatred: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98459; -- A Lack of Virtue: 0x8 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=98461; -- Unrequited Love: 0x8 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145736 WHERE `ID`=99050; -- The Great Tree Provides: 0x8 -> bits 0x300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=292; -- The Eye of Paleth: 0x0 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1206; -- Jarl Needs Eyes: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1513; -- The Binding: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=1661; -- The Tome of Nobility: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=1795; -- The Binding: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=2480; -- Hinott's Assistance: 0x2 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=3382; -- A Crew Under Fire: 0x2 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=3861; -- CLUCK!: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5302; -- The Way of the Weaponsmith: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=5538; -- Mold Rhymes With...: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5627; -- Stars of Elune: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5633; -- Returning Home: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5643; -- Shadowguard: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5644; -- Dark Sacrifice: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5645; -- Chastise: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5646; -- Dark Sacrifice: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5652; -- Hex of Weakness: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5654; -- Hex of Weakness: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5660; -- Touch of Weakness: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5661; -- Touch of Weakness: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5673; -- Elune's Grace: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5675; -- Elune's Grace: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5677; -- Arcane Feedback: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5678; -- Arcane Feedback: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=6002; -- Body and Heart: 0x2 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=6086; -- Training the Beast: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=6102; -- Taming the Beast: 0x2 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=8898; -- Dearest Colara,: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554432 WHERE `ID`=78132; -- Dragonslayer's Helm: 0x0 -> bits 0x2000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=78142; -- Bewitchments and Glamours: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=78145; -- Arcanic Systems Manual: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=78147; -- Crimes Against Anatomy: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79947; -- Geomancy: The Stone-Cold Truth: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=79950; -- Demons and You: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 34603008 WHERE `ID`=79975; -- Eagle's Fist: 0x0 -> bits 0x2100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=81953; -- Stonewrought Design: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=81954; -- Venomous Journeys: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=84396; -- Magma or Lava?: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=84397; -- Northern Kalimdor - A Comprehensive Guide: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=84399; -- Ka-Boom!: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=86574; -- Stonetalon Supply Run: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=86614; -- Silver of the Waves: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=91900; -- A Sealed Crate: 0x0 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=92459; -- Friend of the Kirin Tor: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145736 WHERE `ID`=92818; -- Big, No, MASSIVE Iron Axes: 0x8 -> bits 0x300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=93034; -- Valley of Bones: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=93037; -- Outing Outcasts: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=93062; -- Bone Burying: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=93128; -- Khan Jehn: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145736 WHERE `ID`=93224; -- Carved Centaur Totems: 0x8 -> bits 0x300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=94613; -- My Kingdom for a Horse: 0x2300008 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=94824; -- Confounding Flash: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=95161; -- Remember That I Love You: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=96137; -- Ira's Dagger: 0x0 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145728 WHERE `ID`=97234; -- Reading Room: 0x0 -> bits 0x300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=97265; -- Hate the Hatefury: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700160 WHERE `ID`=97926; -- Making Do: 0x8 -> bits 0x2300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 16777216 WHERE `ID`=98028; -- Baron Marinous: 0x0 -> bits 0x1000000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=98208; -- Bloom of the Heavens: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=98245; -- Razormaw Needling: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=98283; -- Carnage: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 36700168 WHERE `ID`=98392; -- Darkness in the Glade: 0x8 -> bits 0x2300008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=98888; -- Conflict at Darkspear Islands: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=2771; -- A Good Head On Your Shoulders: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=2772; -- The World At Your Feet: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=2773; -- The Mithril Kid: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 1048576 WHERE `ID`=4322; -- Jail Break!: 0x2 -> bits 0x100000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5283; -- The Art of the Armorsmith: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=5301; -- The Art of the Armorsmith: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=5514; -- Mold Rhymes With...: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=7603; -- Kroshius' Infernal Core: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=7637; -- Emphasis on Sacrifice: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=7642; -- Collection of Goods: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=7645; -- Manna-Enriched Horse Feed: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=7647; -- Judgment and Redemption: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 8 WHERE `ID`=8123; -- Cut Arathor Supply Lines: 0x40 -> bits 0x8
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=8258; -- The Darkreaver Menace: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=8309; -- Glyph Chasing: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=8313; -- Sharing the Knowledge: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=8921; -- The Ectoplasmic Distiller: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=9295; -- Letter from the Front: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=9364; -- Fragmented Magic: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 33554688 WHERE `ID`=81949; -- Legends of the Tidesages: 0x0 -> bits 0x2000100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=91899; -- A Sealed Crate: 0x0 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=91902; -- A Sealed Crate: 0x0 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145728 WHERE `ID`=92811; -- Economic Warfare: 0x0 -> bits 0x300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145728 WHERE `ID`=92812; -- Economic Warfare: 0x0 -> bits 0x300000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=97185; -- Justice and Retribution: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=996; -- Corrupted Windblossom: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=998; -- Corrupted Windblossom: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=1442; -- Seeking the Kor Gem: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=1514; -- Corrupted Windblossom: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=1655; -- Bailor's Ore Shipment: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=1878; -- Water Pouch Bounty: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=2523; -- Corrupted Songflower: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=2878; -- Corrupted Songflower: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=2881; -- Troll Necklace Bounty: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=3363; -- Corrupted Songflower: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=3792; -- Morrowgrain to Feathermoon Stronghold: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=3803; -- Morrowgrain to Darnassus: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=3804; -- Morrowgrain to Thunder Bluff: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4113; -- Corrupted Songflower: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4114; -- Corrupted Songflower: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4115; -- Corrupted Windblossom: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4116; -- Corrupted Songflower: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4117; -- Corrupted Whipper Root: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4118; -- Corrupted Songflower: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4119; -- Corrupted Night Dragon: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4221; -- Corrupted Windblossom: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4222; -- Corrupted Windblossom: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4343; -- Corrupted Windblossom: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4401; -- Corrupted Songflower: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4403; -- Corrupted Windblossom: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4443; -- Corrupted Whipper Root: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4444; -- Corrupted Whipper Root: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=4445; -- Corrupted Whipper Root: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4446; -- Corrupted Whipper Root: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4447; -- Corrupted Night Dragon: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4448; -- Corrupted Night Dragon: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4461; -- Corrupted Whipper Root: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4462; -- Corrupted Night Dragon: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4464; -- Corrupted Songflower: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4465; -- Corrupted Songflower: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4466; -- Corrupted Windblossom: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=4973; -- Counting Out Time: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5218; -- Felstone Field Cauldron: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5221; -- Dalson's Tears Cauldron: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5224; -- Writhing Haunt Cauldron: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5402; -- Minion's Scourgestones: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5403; -- Invader's Scourgestones: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5404; -- Corruptor's Scourgestones: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5406; -- Corruptor's Scourgestones: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5407; -- Invader's Scourgestones: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5408; -- Minion's Scourgestones: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5508; -- Corruptor's Scourgestones: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5509; -- Invader's Scourgestones: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5510; -- Minion's Scourgestones: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=6032; -- Sacred Cloth: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=7631; -- Dreadsteed of Xoroth: 0x0 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=7725; -- Again With the Zapped Giants: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=7726; -- Refuel for the Zapping: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=7738; -- Perfect Yeti Hide: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8383; -- Remember Alterac Valley!: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8384; -- Claiming Arathi Basin: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8385; -- Concerted Efforts: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8386; -- Fight for Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8387; -- Invaders of Alterac Valley: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8389; -- Battle of Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8390; -- Conquering Arathi Basin: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8391; -- Claiming Arathi Basin: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8392; -- Claiming Arathi Basin: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8397; -- Claiming Arathi Basin: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8398; -- Claiming Arathi Basin: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8404; -- Fight for Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8405; -- Fight for Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8406; -- Fight for Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8407; -- Fight for Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8408; -- Fight for Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8431; -- Battle of Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8432; -- Battle of Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8433; -- Battle of Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8434; -- Battle of Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8435; -- Battle of Warsong Gulch: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8440; -- Conquering Arathi Basin: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8441; -- Conquering Arathi Basin: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8442; -- Conquering Arathi Basin: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8443; -- Conquering Arathi Basin: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=8466; -- Feathers for Grazle: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=8467; -- Feathers for Nafien: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=8469; -- Beads for Salfa: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8893; -- The Super Egg-O-Matic: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8906; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8909; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8911; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8913; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=80001; -- Rekindle: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=91901; -- A Sealed Crate: 0x0 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=91904; -- A Sealed Crate: 0x0 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=91905; -- A Sealed Crate: 0x0 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=91906; -- A Sealed Crate: 0x0 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=91907; -- A Sealed Crate: 0x0 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 3145984 WHERE `ID`=93862; -- Crate Return: 0x0 -> bits 0x300100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=95042; -- Seeking the Kor Gem: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=98896; -- Darkspear Islands Clash: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097152 WHERE `ID`=7583; -- Suppression: 0x40 -> bits 0x200000
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8905; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8907; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8908; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8910; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8912; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8914; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8915; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8917; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8919; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=5506; -- <UNUSED>: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=7483; -- Libram of Rapidity: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=7484; -- Libram of Focus: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=7485; -- Libram of Protection: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=8239; -- Sandfury, Skullsplitter, and Bloodscalp Coins: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8388; -- For Great Honor: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8916; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=8918; -- An Earnest Proposition: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=1036; -- Avast Ye, Scallywag: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=4621; -- Avast Ye, Admiral!: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=8856; -- Desert Survival Kits: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 256 WHERE `ID`=7938; -- Your Fortune Awaits You...: 0x0 -> bits 0x100
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 264 WHERE `ID`=9259; -- Traitor to the Bloodsail: 0x8 -> bits 0x108
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 0 WHERE `ID`=9272; -- Dressing the Part: 0x8 -> bits 0x0
UPDATE `quest_template` SET `Flags`=(`Flags` & ~53477640) | 2097160 WHERE `ID`=7493; -- The Journey Has Just Begun: 0x8 -> bits 0x200008
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=315; -- The Perfect Stout: was 413
UPDATE `quest_template` SET `RewardNextQuest`=1639 WHERE `ID`=1638; -- A Warrior's Training: was 0
UPDATE `quest_template` SET `RewardNextQuest`=92682 WHERE `ID`=92679; -- Blood Tithe: was 0
UPDATE `quest_template` SET `RewardNextQuest`=92834 WHERE `ID`=92840; -- Catching Wind: was 0
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=93172; -- Free the Hollows: was 93161
UPDATE `quest_template` SET `RewardNextQuest`=92517 WHERE `ID`=93461; -- Welcome to Shen'dar Village: was 0
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=235; -- The Ashenvale Hunt: was 6383
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=742; -- The Ashenvale Hunt: was 6383
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=6382; -- The Ashenvale Hunt: was 6383
UPDATE `quest_template` SET `RewardNextQuest`=92517 WHERE `ID`=92514; -- Welcome to Shen'dar Village: was 0
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=93160; -- The Forest's Bounty: was 93161
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=93958; -- The Inner Sanctum: was 92646
UPDATE `quest_template` SET `RewardNextQuest`=98342 WHERE `ID`=98341; -- The Great Windborne Cat Spirit: was 98404
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=36; -- Westfall Stew: was 38
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=125; -- The Lost Tools: was 89
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=163; -- Raven Hill: was 5
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=164; -- Deliveries to Sven: was 95
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=994; -- Escape Through Force: was 990
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1076; -- Devils in Westfall: was 1077
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1097; -- Elmore's Task: was 353
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1266; -- The Missing Diplomat: was 1324
UPDATE `quest_template` SET `RewardNextQuest`=92743 WHERE `ID`=1369; -- Broken Tears: was 1371
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1383; -- Nothing But The Truth: was 1388
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1465; -- Vahlarriel's Search: was 1438
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1507; -- Devourer of Souls: was 1508
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1532; -- Call of Air: was 79360
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1681; -- Ironband's Compound: was 1682
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1715; -- The Slaughtered Lamb: was 1688
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1716; -- Devourer of Souls: was 1738
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=2298; -- Kingly Shakedown: was 2281
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=2926; -- Gnogaine: was 2962
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=2927; -- The Day After: was 2926
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=2970; -- Doling Justice: was 2972
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=2972; -- Doling Justice: was 3841
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=2996; -- Seeking Strahad: was 1801
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=3001; -- Seeking Strahad: was 1801
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=4129; -- The Knife Revealed: was 4130
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=4486; -- The Tome of Nobility: was 1661
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=4581; -- Kayneth Stillwind: was 1011
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=4841; -- Pacify the Centaur: was 5064
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=6611; -- To Gadgetzan You Go!: was 6610
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=6625; -- Alliance Trauma: was 6624
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=79236; -- Cherry for Your Thoughts?: was 79242
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=94842; -- Unsavory Plant Food: was 94843
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=94877; -- Saving Sunnyglade: was 95329
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=95156; -- Stuff 'Em and Stick 'Em: was 95184
UPDATE `quest_template` SET `RewardNextQuest`=95986 WHERE `ID`=95984; -- Song of the Strider: was 0
UPDATE `quest_template` SET `RewardNextQuest`=79939 WHERE `ID`=96438; -- Battle at the Mannoroc Coven: was 0
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=98219; -- The Shamed Lieutenant: was 536
UPDATE `quest_template` SET `RewardNextQuest`=98252 WHERE `ID`=98251; -- Never Coming Back: was 0
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=98291; -- Death to the Dragonmaw: was 98297
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=98297; -- Stopping the Cycle: was 98300
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=98461; -- Unrequited Love: was 305
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=165; -- The Hermit: was 148
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=762; -- An Ambassador of Evil: was 1139
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=995; -- Escape Through Stealth: was 990
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1056; -- Journey to Stonetalon Peak: was 1057
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1206; -- Jarl Needs Eyes: was 1203
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1472; -- Devourer of Souls: was 1476
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1531; -- Call of Air: was 79360
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=2260; -- Erion's Behest: was 2281
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=3701; -- The Smoldering Ruins of Thaurissan: was 4341
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=3842; -- A Short Incubation: was 3843
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=3908; -- It's a Secret to Everybody: was 3909
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=6612; -- I Know A Guy...: was 6610
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=6623; -- Horde Trauma: was 6622
UPDATE `quest_template` SET `RewardNextQuest`=78089 WHERE `ID`=78088; -- A Strange Artifact: was 0
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=79235; -- On the Lam: was 79236
UPDATE `quest_template` SET `RewardNextQuest`=93041 WHERE `ID`=93035; -- Ravaging Ravagers: was 0
UPDATE `quest_template` SET `RewardNextQuest`=93041 WHERE `ID`=93037; -- Outing Outcasts: was 0
UPDATE `quest_template` SET `RewardNextQuest`=93188 WHERE `ID`=93129; -- Threat of Starvation: was 0
UPDATE `quest_template` SET `RewardNextQuest`=94615 WHERE `ID`=94613; -- My Kingdom for a Horse: was 0
UPDATE `quest_template` SET `RewardNextQuest`=94981 WHERE `ID`=94980; -- Krol'dok Moulding: was 0
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=95293; -- Smuggler's Special: was 95294
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=95943; -- Foreman's Plight: was 96009
UPDATE `quest_template` SET `RewardNextQuest`=92519 WHERE `ID`=97539; -- Silky Sutures: was 0
UPDATE `quest_template` SET `RewardNextQuest`=1159 WHERE `ID`=1156; -- <NYI> <TXT> speak to alchemist pestlezugg: was 0
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=1427; -- Threat From the Sea: was 1428
UPDATE `quest_template` SET `RewardNextQuest`=91497 WHERE `ID`=3505; -- Betrayed: was 3506
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=3941; -- A Gnome's Assistance: was 3942
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=4005; -- Aquementas: was 3961
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=4341; -- Kharan Mighthammer: was 4342
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=4485; -- The Tome of Nobility: was 1661
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=4734; -- Egg Freezing: was 4735
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=5241; -- Uncle Carlin: was 5211
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=6604; -- Enraged Wildkin: was 4861
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=6606; -- A Little Luck: was 969
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=6608; -- You Too Good.: was 6607
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=6609; -- I Got Nothin' Left!: was 6607
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=7507; -- Nostro's Compendium: was 7508
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=7581; -- The Prison's Bindings: was 7583
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=7621; -- A Warning: was 7622
UPDATE `quest_template` SET `RewardNextQuest`=97883 WHERE `ID`=84377; -- End of the Dark Horde: was 0
UPDATE `quest_template` SET `RewardNextQuest`=86804 WHERE `ID`=86799; -- Encroaching Corruption: was 0
UPDATE `quest_template` SET `RewardNextQuest`=92702 WHERE `ID`=92094; -- Rocket Gnomes: was 0
UPDATE `quest_template` SET `RewardNextQuest`=93773 WHERE `ID`=95006; -- Stolen Power: was 0
UPDATE `quest_template` SET `RewardNextQuest`=97182 WHERE `ID`=97176; -- Exorcising Terrordale: was 0
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=97182; -- An Offering of Vengeance: was 97183
UPDATE `quest_template` SET `RewardNextQuest`=97987 WHERE `ID`=98109; -- Bleeding Edge: was 0
UPDATE `quest_template` SET `RewardNextQuest`=96996 WHERE `ID`=99203; -- Swift as the Wind: was 0
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=7582; -- The Prison's Casing: was 7583
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=8114; -- Control Four Bases: was 8115
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=8121; -- Take Four Bases: was 8122
UPDATE `quest_template` SET `RewardNextQuest`=8929 WHERE `ID`=97448; -- Just Compensation: was 0
UPDATE `quest_template` SET `RewardNextQuest`=8960 WHERE `ID`=9017; -- Anthion's Parting Words: was 9032
UPDATE `quest_template` SET `RewardNextQuest`=8960 WHERE `ID`=9022; -- Anthion's Parting Words: was 9032
UPDATE `quest_template` SET `RewardNextQuest`=8960 WHERE `ID`=97413; -- Anthion's Parting Words: was 0
UPDATE `quest_template` SET `RewardNextQuest`=8960 WHERE `ID`=97449; -- Anthion's Parting Words: was 0
UPDATE `quest_template` SET `RewardNextQuest`=8960 WHERE `ID`=9016; -- Anthion's Parting Words: was 9032
UPDATE `quest_template` SET `RewardNextQuest`=8960 WHERE `ID`=9018; -- Anthion's Parting Words: was 9032
UPDATE `quest_template` SET `RewardNextQuest`=8960 WHERE `ID`=9019; -- Anthion's Parting Words: was 9032
UPDATE `quest_template` SET `RewardNextQuest`=8960 WHERE `ID`=9020; -- Anthion's Parting Words: was 9032
UPDATE `quest_template` SET `RewardNextQuest`=8960 WHERE `ID`=9021; -- Anthion's Parting Words: was 9032
UPDATE `quest_template` SET `RewardNextQuest`=8960 WHERE `ID`=8957; -- Anthion's Parting Words: was 9032
