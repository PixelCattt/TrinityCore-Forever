#include "tc_catch2.h"
#include "ByteBuffer.h"
#include "LossOfControl.h"
#include "ObjectGuid.h"
#include "SpellPackets.h"
#include "Util.h"
#include "WorldPacket.h"

// The loss-of-control alert messages as live sends them (sniffs of 1.60.1.71139 .. 71346, 2026-12-01..12). Every one of the 412 aura
// updates and 12 school lockouts in those sniffs reads to the last byte with these layouts; the cases below are real packets, and our
// writer must give back the same bytes.
namespace
{
std::vector<uint8> Bytes(WorldPacket const& data)
{
    return std::vector<uint8>(data.data(), data.data() + data.size());
}
}

TEST_CASE("LOSS_OF_CONTROL_AURA_UPDATE is written byte for byte like live", "[LossOfControlLayout]")
{
    // a root (Frost Nova style: effect 1, type 7, mechanic 7) of 8 s in aura slot 18
    std::vector<uint8> const live = HexStrToByteVector("0fe0a98f15026c6c0801000000401f00001200010707");
    ByteBuffer reader;
    reader.append(live.data(), live.size());
    ObjectGuid affected;
    reader >> affected;

    WorldPackets::Spells::LossOfControlAuraUpdate packet;
    packet.AffectedGUID = affected;
    WorldPackets::Spells::LossOfControlInfo& info = packet.Infos.emplace_back();
    info.Duration = 8000;
    info.AuraSlot = 18;
    info.EffectIndex = 1;
    info.Type = LossOfControl::TYPE_ROOT;
    info.Mechanic = MECHANIC_ROOT;

    CHECK(Bytes(*packet.Write()) == live);
}

TEST_CASE("ADD_LOSS_OF_CONTROL is written byte for byte like live", "[LossOfControlLayout]")
{
    // Counterspell 2139 on a player casting holy (school mask 2): 10 s lockout, type 11, mechanic 26 (interrupt)
    std::vector<uint8> const live = HexStrToByteVector("0fe0a0780f01906c085b08000007e0967236906c081027000010270000020000000b1a");
    ByteBuffer reader;
    reader.append(live.data(), live.size());
    ObjectGuid victim, caster;
    int32 spellId = 0;
    reader >> victim >> spellId >> caster;
    REQUIRE(spellId == 2139);

    WorldPackets::Spells::AddLossOfControl packet;
    packet.Victim = victim;
    packet.SpellID = spellId;
    packet.Caster = caster;
    packet.Duration = 10000;
    packet.DurationRemaining = 10000;
    packet.LockoutSchoolMask = SPELL_SCHOOL_MASK_HOLY;
    packet.LocType = LossOfControl::TYPE_SCHOOL_INTERRUPT;
    packet.Mechanic = MECHANIC_INTERRUPT;

    CHECK(Bytes(*packet.Write()) == live);
}

TEST_CASE("Crowd-control auras get the alert type live gives them", "[LossOfControlLayout]")
{
    using namespace LossOfControl;
    // type / mechanic pairs seen in the sniffs
    CHECK(TypeForAura(SPELL_AURA_MOD_STUN, MECHANIC_STUN) == TYPE_STUN_MECHANIC);       // 12/12
    CHECK(TypeForAura(SPELL_AURA_MOD_STUN, MECHANIC_SAPPED) == TYPE_STUN);              // 5/30
    CHECK(TypeForAura(SPELL_AURA_MOD_STUN, MECHANIC_FEAR) == TYPE_STUN);                // 5/5 (a stun with the fear mechanic)
    CHECK(TypeForAura(SPELL_AURA_MOD_STUN, MECHANIC_FREEZE) == TYPE_STUN);              // 5/13
    CHECK(TypeForAura(SPELL_AURA_MOD_FEAR, MECHANIC_FEAR) == TYPE_FEAR_MECHANIC);       // 13/5
    CHECK(TypeForAura(SPELL_AURA_MOD_FEAR, MECHANIC_HORROR) == TYPE_FEAR);              // 4/24
    CHECK(TypeForAura(SPELL_AURA_MOD_ROOT, MECHANIC_ROOT) == TYPE_ROOT);                // 7/7
    CHECK(TypeForAura(SPELL_AURA_MOD_SILENCE, MECHANIC_SILENCE) == TYPE_SILENCE);       // 8/9
    CHECK(TypeForAura(SPELL_AURA_MOD_DISARM, MECHANIC_DISARM) == TYPE_DISARM);          // 10/3
    CHECK(TypeForAura(SPELL_AURA_MOD_CONFUSE, MECHANIC_POLYMORPH) == TYPE_CONFUSE);     // 2/17
    CHECK(TypeForAura(SPELL_AURA_MOD_CHARM, MECHANIC_CHARM) == TYPE_CHARM);             // 3/1
    CHECK(TypeForAura(SPELL_AURA_MOD_POSSESS, MECHANIC_CHARM) == TYPE_POSSESS);         // 1/1
    CHECK(TypeForAura(SPELL_AURA_MOD_PACIFY, MECHANIC_BANISH) == TYPE_PACIFY);          // 6/25
    // not crowd control: no alert
    CHECK(TypeForAura(SPELL_AURA_MOD_DECREASE_SPEED, MECHANIC_SNARE) == TYPE_NONE);
    CHECK(TypeForAura(SPELL_AURA_PERIODIC_DAMAGE, MECHANIC_NONE) == TYPE_NONE);
}
