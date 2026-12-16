/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "tc_catch2.h"

#include "../../src/modules/LazyKey/LazyKeyRules.h"

using namespace LazyKey;

namespace
{
// A level 60 character of the class with every spell of its rules known and ready, in combat with a fresh target in melee and in range,
// full mana and energy, 50 rage, no combo points, nobody hurt.
Input Fresh(uint8_t cls, Role role = Role::Dps)
{
    Input in;
    in.cls = cls;
    in.role = role;
    in.known = Spells(cls);
    in.ready = Spells(cls);
    in.in_combat = true;
    in.has_target = true;
    in.target_in_melee = true;
    in.target_in_range = true;
    in.target_on_me = true;
    in.target_attacking = true;
    in.rage = 50;
    in.has_healee = true;
    in.healee_is_self = true;
    in.healee_hp_pct = 100;
    return in;
}

void Drop(std::vector<uint32_t>& v, uint32_t id) { v.erase(std::remove(v.begin(), v.end(), id), v.end()); }
}

TEST_CASE("LazyKey module: Nothing happens while a cast is going", "[LazyKey]")
{
    Input in = Fresh(kMage);
    in.casting = true;
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey module: A warrior tank goes into Defensive Stance, then taunts a target that hits someone else", "[LazyKey]")
{
    Input in = Fresh(kWarrior, Role::Tank);
    in.form = Form::Battle;
    CHECK(Pick(in).spell == Id::DefensiveStance);
    in.form = Form::Defensive;
    in.target_on_me = false;
    CHECK(Pick(in).spell == Id::Taunt);
    in.target_on_me = true;
    CHECK(Pick(in).spell == Id::ShieldBlock);
    Drop(in.ready, Id::ShieldBlock);
    CHECK(Pick(in).spell == Id::Revenge);
}

TEST_CASE("LazyKey module: An Arms warrior strikes, uses procs, executes, and dumps rage into Heroic Strike", "[LazyKey]")
{
    // The Arms raid build (LazyKeyWarriorRules.cpp has every build): Mortal Strike, Overpower, Execute woven in, Heroic Strike above 40.
    Input in = Fresh(kWarrior);
    for (uint32_t id : { Id::Bloodthirst, Id::DeathWish, Id::Flurry, Id::RecklessSwings, Id::ImprovedWhirlwind, Id::DualWieldSpecialization,
                         Id::GoreDrinker, Id::ImprovedHamstring })
        Drop(in.known, id);
    in.form = Form::Battle;
    in.on_self.push_back(Id::BattleShout);
    in.on_target.push_back(Id::Rend);
    in.usable = { Id::Overpower };                    // the target dodged
    CHECK(Pick(in).spell == Id::MortalStrike);
    Drop(in.ready, Id::MortalStrike);
    CHECK(Pick(in).spell == Id::Overpower);
    in.usable.clear();                                // no dodge to overpower
    in.target_hp_pct = 15;
    CHECK(Pick(in).spell == Id::Execute);
    in.target_hp_pct = 80;
    Drop(in.ready, Id::Slam);
    Drop(in.ready, Id::SpearingStrike);
    in.rage = 70;
    CHECK(Pick(in).spell == Id::HeroicStrike);
    CHECK(OffGlobalCooldown(Id::HeroicStrike));
}

TEST_CASE("LazyKey module: A low level warrior keeps Rend up and spends rage on Heroic Strike", "[LazyKey]")
{
    Input in = Fresh(kWarrior);
    in.known = { Id::HeroicStrike, Id::Rend, Id::BattleShout, Id::Charge };
    in.ready = in.known;
    in.form = Form::Battle;
    in.on_self.push_back(Id::BattleShout);
    in.rage = 20;
    CHECK(Pick(in).spell == Id::Rend);
    in.on_target.push_back(Id::Rend);
    CHECK(Pick(in).spell == Id::HeroicStrike);
}

TEST_CASE("LazyKey module: A paladin seals, judges, Holy Strikes, and fills gaps with Exorcism on undead and demons", "[LazyKey]")
{
    Input in = Fresh(kPaladin);
    Drop(in.known, Id::SealOfCommand);
    CHECK(Pick(in).spell == Id::SealOfRighteousness);
    in.on_self.push_back(Id::SealOfRighteousness);
    CHECK(Pick(in).spell == Id::Judgement);
    Drop(in.ready, Id::Judgement);
    CHECK(Pick(in).spell == Id::HolyStrike);
    in.target_undead_or_demon = true;
    CHECK(Pick(in).spell == Id::HolyStrike);
    Drop(in.ready, Id::HolyStrike);
    CHECK(Pick(in).spell == Id::Exorcism);
    Drop(in.ready, Id::Exorcism);
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey module: A paladin opens on a lasting target with a judged Seal of the Crusader, then Command", "[LazyKey]")
{
    Input in = Fresh(kPaladin);
    in.target_elite = true;
    CHECK(Pick(in).spell == Id::SealOfTheCrusader);
    in.on_self.push_back(Id::SealOfTheCrusader);
    CHECK(Pick(in).spell == Id::Judgement);
    Drop(in.ready, Id::Judgement);
    CHECK(Pick(in).spell == Id::HolyStrike);       // Crusader kept until it is judged
    in.ready = in.known;
    in.crusader_judged = true;
    CHECK(Pick(in).spell == Id::SealOfCommand);
    in.target_elite = false;                       // an ordinary mob: straight to Command, no opener
    in.crusader_judged = false;
    Drop(in.on_self, Id::SealOfTheCrusader);
    CHECK(Pick(in).spell == Id::SealOfCommand);
}

TEST_CASE("LazyKey module: A paladin never spends Hammer of Justice, not even on a casting target", "[LazyKey]")
{
    Input in = Fresh(kPaladin);
    in.on_self.push_back(Id::SealOfCommand);
    in.target_casting = true;
    CHECK(Pick(in).spell == Id::Judgement);
    in.ready = { Id::HammerOfJustice };
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey module: A paladin with Unsealed Wrath spends three Echoes of Command with one Righteousness swing", "[LazyKey]")
{
    Input in = Fresh(kPaladin);
    in.on_self.push_back(Id::SealOfCommand);
    in.echo_stacks = 2;
    CHECK(Pick(in).spell == Id::Judgement);
    in.echo_stacks = 3;
    CHECK(Pick(in).spell == Id::Judgement);        // guide order: Judgement (of Command) and Holy Strike before the swap
    Drop(in.ready, Id::Judgement);
    CHECK(Pick(in).spell == Id::HolyStrike);
    Drop(in.ready, Id::HolyStrike);
    CHECK(Pick(in).spell == Id::SealOfRighteousness);
    in.ready = in.known;
    Drop(in.on_self, Id::SealOfCommand);
    in.on_self.push_back(Id::SealOfRighteousness);
    CHECK(Pick(in).spell == Id::Judgement);        // the swing spends them; keep going meanwhile
    in.echo_stacks = 0;
    CHECK(Pick(in).spell == Id::SealOfCommand);    // spent: back to Command
    Drop(in.known, Id::UnsealedWrath);
    for (uint32_t id : { Id::HolyShock, Id::DivineFavor, Id::ConsecratedGround, Id::OathOfLight })
        Drop(in.known, id);                         // a Retribution build without its capstone yet (no Shockadin talents)
    in.echo_stacks = 3;
    Drop(in.on_self, Id::SealOfRighteousness);
    in.on_self.push_back(Id::SealOfCommand);
    CHECK(Pick(in).spell == Id::Judgement);        // without the talent the stacks mean nothing
}

TEST_CASE("LazyKey module: A hunter starts Auto Shot, marks, stings, and goes to melee strikes up close", "[LazyKey]")
{
    Input in = Fresh(kHunter);
    // A Beast Mastery hunter (the Survival markers unknown), its target 30 yards off; Summon Hawk on cooldown.
    Drop(in.known, Id::LaceratingStrikes);
    Drop(in.known, Id::StriderKick);
    Drop(in.ready, Id::SummonHawk);
    in.on_self.push_back(Id::AspectOfTheHawk);
    in.target_in_melee = false;
    in.target_distance = 30;
    in.target_boss = true;
    Drop(in.ready, Id::BestialWrath);
    Drop(in.ready, Id::RapidFire);
    CHECK(Pick(in).spell == Id::AutoShot);
    in.auto_shooting = true;
    CHECK(Pick(in).spell == Id::HuntersMark);
    in.on_target.push_back(Id::HuntersMark);
    CHECK(Pick(in).spell == Id::SerpentSting);
    in.target_in_melee = true;
    in.usable.push_back(Id::MongooseBite);              // after a dodge
    CHECK(Pick(in).spell == Id::MongooseBite);
}

TEST_CASE("LazyKey module: A rogue keeps Slice and Dice and spends five points on Eviscerate", "[LazyKey]")
{
    Input in = Fresh(kRogue);
    Drop(in.ready, Id::Riposte);
    Drop(in.ready, Id::AdrenalineRush);
    Drop(in.known, Id::GhostlyStrike);
    Drop(in.known, Id::Hemorrhage);
    Drop(in.ready, Id::ColdBlood);
    // A Combat Sinister Strike rogue (none of the other builds' markers), Shank on cooldown, no Flawless Execution (Eviscerate 35).
    Drop(in.ready, Id::Shank);
    for (uint32_t id : { Id::DeathMark, Id::BootKnife, Id::Mutilate, Id::PuncturingWounds, Id::Opportunity,
                         Id::FlawlessExecution })
        Drop(in.known, id);
    CHECK(Pick(in).spell == Id::SinisterStrike);
    in.combo = 2;
    CHECK(Pick(in).spell == Id::SliceAndDice);
    in.on_self.push_back(Id::SliceAndDice);
    in.combo = 5;
    CHECK(Pick(in).spell == Id::Eviscerate);
    in.energy = 20;
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey module: A healer priest shields a dying member, then heals past Weakened Soul, and fights when nobody is hurt", "[LazyKey]")
{
    Input in = Fresh(kPriest, Role::Heal);
    in.healee_is_self = false;
    in.healee_hp_pct = 30;
    Choice c = Pick(in);
    CHECK(c.spell == Id::PowerWordShield);
    CHECK(c.at == At::Healee);
    in.on_healee.push_back(Id::WeakenedSoul);
    CHECK(Pick(in).spell == Id::FlashHeal);
    in.healee_hp_pct = 80;
    CHECK(Pick(in).spell == Id::Renew);
    in.hurt_count = 3;
    CHECK(Pick(in).spell == Id::PrayerOfHealing);
    in.hurt_count = 0;
    in.healee_hp_pct = 100;
    in.form = Form::None;
    Drop(in.known, Id::Shadowform);
    CHECK(Pick(in).spell == Id::ShadowWordPain);        // nobody hurt: the healer fights (the Shadow list: Shadow Word: Pain first)
}

TEST_CASE("LazyKey module: A shaman healer uses Chain Heal on three hurt and Nature's Swiftness in an emergency", "[LazyKey]")
{
    Input in = Fresh(kShaman, Role::Heal);
    in.healee_is_self = false;
    in.healee_hp_pct = 60;
    in.hurt_count = 3;
    CHECK(Pick(in).spell == Id::ChainHeal);
    in.hurt_count = 1;
    in.healee_hp_pct = 30;
    CHECK(Pick(in).spell == Id::ShamanSwiftness);
    CHECK(OffGlobalCooldown(Id::ShamanSwiftness));
}

TEST_CASE("LazyKey module: A mage novas an enemy in melee, then casts its tree's filler and wands when dry", "[LazyKey]")
{
    Input in = Fresh(kMage);
    // Levelling, no build talent known yet: the deepest tree picks the list.
    in.known = { Id::Shoot, Id::Fireball, Id::Frostbolt, Id::FireBlast, Id::FrostNova, Id::ArcaneIntellect, Id::IceArmor };
    in.on_self = { Id::ArcaneIntellect, Id::IceArmor };
    CHECK(Pick(in).spell == Id::FrostNova);
    in.target_on_me = false;
    in.target_in_melee = false;
    Drop(in.ready, Id::FireBlast);
    in.tree = 3;
    CHECK(Pick(in).spell == Id::Frostbolt);
    in.tree = 2;
    CHECK(Pick(in).spell == Id::Fireball);
    in.mana_pct = 5;
    in.wand = true;
    CHECK(Pick(in).spell == Id::Shoot);
}

TEST_CASE("LazyKey module: A druid tank goes into Bear Form and growls; a druid healer leaves Cat Form to heal", "[LazyKey]")
{
    Input in = Fresh(kDruid, Role::Tank);
    CHECK(Pick(in).spell == Id::DireBearForm);
    in.form = Form::Bear;
    in.target_on_me = false;
    CHECK(Pick(in).spell == Id::Growl);

    Input heal = Fresh(kDruid, Role::Heal);
    heal.form = Form::Cat;
    heal.healee_is_self = false;
    heal.healee_hp_pct = 50;
    CHECK(Pick(heal).cancel_form);
    heal.form = Form::None;
    CHECK(Pick(heal).spell == Id::Rejuvenation);
}

TEST_CASE("LazyKey module: Out of combat with no target the press keeps the buffs up", "[LazyKey]")
{
    Input in = Fresh(kShaman);
    // An Enhancement shaman: the Elemental markers unknown.
    Drop(in.known, Id::LightningMastery);
    Drop(in.known, Id::LightningOverload);
    Drop(in.known, Id::CallOfThunder);
    in.in_combat = false;
    in.has_target = false;
    CHECK(Pick(in).spell == Id::LightningShield);
    in.on_self.push_back(Id::LightningShield);
    CHECK(Pick(in).spell == Id::WindfuryWeapon);
    in.weapon_imbued = true;
    CHECK(Pick(in).spell == 0);
}

TEST_CASE("LazyKey module: Specs map onto the three trees, Guardian onto Feral", "[LazyKey]")
{
    CHECK(TreeOfSpec(kWarrior, 73) == 3);
    CHECK(TreeOfSpec(kMage, 62) == 1);
    CHECK(TreeOfSpec(kDruid, 104) == 2);
    CHECK(TreeOfSpec(kDruid, 105) == 3);
    CHECK(TreeOfSpec(kPriest, 999) == 0);
    CHECK(Spells(9).empty());                           // the warlock has its own rotation
}

TEST_CASE("LazyKey module: The wand ends the press, Auto Shot does not", "[LazyKey]")
{
    // Any spell cast after the wand's Shoot stops it: the press that starts the wand ends there.
    CHECK_FALSE(OffGlobalCooldown(Id::Shoot));
    // Auto Shot runs beside the shots: the press goes on to the next one.
    CHECK(OffGlobalCooldown(Id::AutoShot));
}

TEST_CASE("LazyKey module: A paladin Consecrates with three fighting enemies around it, whoever they hit; a tank with one", "[LazyKey]")
{
    Input in = Fresh(kPaladin);
    in.on_self.push_back(Id::SealOfCommand);
    Drop(in.ready, Id::Judgement);
    in.target_on_me = false;                       // a bot tank holds the pack: nothing attacks the player
    in.enemies_close = 2;
    CHECK(Pick(in).spell == Id::HolyStrike);
    in.enemies_close = 3;
    CHECK(Pick(in).spell == Id::Consecration);
    in.mana_pct = 20;
    CHECK(Pick(in).spell == Id::HolyStrike);       // saving mana

    Input tank = Fresh(kPaladin, Role::Tank);
    tank.on_self = { Id::SealOfRighteousness, Id::RighteousFury, Id::HolyShield, Id::BlessingOfWisdom };
    Drop(tank.ready, Id::Judgement);
    CHECK(Pick(tank).spell == Id::HolyStrike);
    tank.enemies_close = 1;
    CHECK(Pick(tank).spell == Id::Consecration);
}

TEST_CASE("LazyKey: the press starts the swing where it makes sense", "[LazyKey]")
{
    Input rogue = Fresh(kRogue);
    REQUIRE(WantsAutoAttack(rogue));
    rogue.stealthed = true;            // the swing would break stealth before the opener
    REQUIRE_FALSE(WantsAutoAttack(rogue));

    Input cat = Fresh(kDruid);
    cat.form = Form::Cat;
    REQUIRE(WantsAutoAttack(cat));
    cat.stealthed = true;              // Prowl
    REQUIRE_FALSE(WantsAutoAttack(cat));

    Input young = Fresh(kDruid);       // no Cat Form yet: swings between Wraths at an enemy in reach
    young.form = Form::None;
    young.known.erase(std::remove(young.known.begin(), young.known.end(), Id::CatForm), young.known.end());
    young.target_in_melee = true;
    REQUIRE(WantsAutoAttack(young));
    young.target_in_melee = false;
    REQUIRE_FALSE(WantsAutoAttack(young));

    Input caster = Fresh(kDruid);      // a druid with Cat Form standing in caster form (Balance) does not swing
    caster.form = Form::None;
    caster.target_in_melee = true;
    REQUIRE_FALSE(WantsAutoAttack(caster));

    Input warrior = Fresh(kWarrior);
    warrior.target_in_melee = false;   // armed at any range, like /startattack
    REQUIRE(WantsAutoAttack(warrior));

    REQUIRE_FALSE(WantsAutoAttack(Fresh(kMage)));
}
