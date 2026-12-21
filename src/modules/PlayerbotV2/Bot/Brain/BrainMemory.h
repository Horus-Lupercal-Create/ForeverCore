// BrainMemory - what a bot remembers of its current fight: when it first saw the opponent's cast or arrival (for the
// reaction time), whether it rolled a miss on it, its own last reaction, and the opponent's big cooldowns it saw used.

#pragma once

#include "Define.h"
#include "ObjectGuid.h"

namespace Playerbot::Brain {

struct BrainMemory
{
    ObjectGuid foe;
    uint64 rng = 0;

    // The opponent's current cast, first seen at cast_seen_ms; cast_missed = this bot will not react to it.
    uint32 cast_spell = 0;
    uint32 cast_seen_ms = 0;
    bool   cast_missed = false;

    // The opponent in melee reach since melee_since_ms (0 = not in melee); melee_missed = no reaction to this arrival.
    uint32 melee_since_ms = 0;
    bool   melee_missed = false;

    uint32 last_react_ms = 0;   // last reactive action (pace cap)
    uint32 last_step_ms = 0;    // last placement move
    uint32 last_log_ms = 0;
    char const* last_choice = nullptr;

    // Opponent cooldowns seen used (ms of the sighting, 0 = not seen this fight).
    uint32 foe_iceblock_ms = 0;
    uint32 foe_shield_ms = 0;    // Divine Shield / Blessing of Protection
    uint32 foe_evasion_ms = 0;
    uint32 foe_blink_ms = 0;
    uint32 foe_nova_ms = 0;
};

BrainMemory MemoryGet(ObjectGuid bot);
void MemoryPut(ObjectGuid bot, BrainMemory const& m);

// A float in [0, 1) from the memory's own generator.
float Roll(BrainMemory& m);

} // namespace Playerbot::Brain
