// DuelBrain - the scoring brain in a duel (step 2 of the player-like AI plan).
//
// Perception: DuelView, built once a tick from the snapshot (the opponent, distances, casts, controls, resources).
// Memory: BrainMemory (reaction clocks, misses, the opponent's cooldowns seen used).
// Profile: HumanProfile (reaction time, mistakes, pace, personality).
// Decision: the option table of the bot's class and spec (Specs/), scored and sorted.
// Execution: the best option whose action emits; below the filler score the class rotation plays.

#pragma once

#include "BrainCore.h"
#include "BrainMemory.h"
#include "BrainProfile.h"
#include "ObjectGuid.h"
#include <span>

namespace Playerbot { class BotAI; class BotSnapshotView; class BotIntentEmitter; struct NearbyUnit; }

namespace Playerbot::Brain {

struct DuelView
{
    BotAI&                 ai;
    BotSnapshotView const& s;
    NearbyUnit const&      foe;
    HumanProfile           prof;
    BrainMemory&           mem;
    uint32 now = 0;

    // Me
    uint8  cls = 0;
    uint32 spec = 0;
    int32  hp = 100;           // %
    int32  mana = 100;         // % (100 without mana)
    int32  rage = 0;           // 0..100
    bool   in_combat = false;
    bool   rooted = false, stunned = false, snared = false;

    // The opponent
    uint8  foe_cls = 0;
    int32  foe_hp = 100;       // %
    float  dist = 0.f;         // yards, flat
    bool   foe_melee = false;  // fights in melee (warrior, rogue, paladin; druid/shaman when on us and not casting)
    bool   foe_in_melee = false; // in our melee reach now
    bool   foe_snared = false;
    bool   foe_held = false;   // under a control with more than 0.8 s left
    bool   foe_frozen = false; // Frost Nova / Frostbite on it
    bool   foe_immune = false; // Ice Block, Divine Shield (and Blessing of Protection against physical)
    bool   foe_casting = false;
    uint32 foe_cast_spell = 0;
    uint32 foe_cast_left = 0;  // ms
    bool   foe_heal_cast = false;
    bool   foe_cc_cast = false; // a cast that would control us (Polymorph, Fear, Hibernate, Roots, Mind Control)

    // Our breakable control on the opponent and how long it still holds (0 = none).
    uint32 my_cc_left = 0;
    uint32 my_cc_spell = 0;

    // Reaction clocks (already filtered by the human profile).
    bool   cast_reacted = false;  // the opponent's cast was seen long enough ago and this bot did not roll a miss on it
    bool   melee_reacted = false; // the same for the opponent arriving in melee

    bool ok(uint32 spell) const;              // known and ready
    bool has(uint32 spell) const;             // aura on me
    bool foe_has(uint32 spell) const;         // aura on the opponent (any caster)
    bool in_range(uint32 spell) const;        // the opponent within the spell's range
};

// Is the brain set to play this bot's duel (configured on, and a table exists for its class and spec)?
bool DuelBrainActive(BotSnapshotView const& s);

// One duel tick. true = the brain acted (or holds on purpose): the caller stops there. false = the class rotation plays.
bool DuelBrainTick(BotAI& ai, BotSnapshotView const& s, BotIntentEmitter& emit, ObjectGuid duel_foe);

// Spec tables (Specs/*.cpp). An empty span = no brain for that class / spec.
std::span<Option<DuelView> const> DuelOptionsClassicWarrior();
std::span<Option<DuelView> const> DuelOptionsClassicMage();

// Shared spell knowledge (Classic 1.12 rank-1 ids, rank-resolved by SpellFamily).
bool IsHealCast(uint32 spell);
bool IsControlCast(uint32 spell);

} // namespace Playerbot::Brain
