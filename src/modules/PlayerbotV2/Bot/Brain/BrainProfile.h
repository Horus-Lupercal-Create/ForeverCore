// BrainProfile - the human side of a bot: reaction time, mistakes, pace and personality.
// Per bot, derived from the configured level and the bot's guid, so two bots of one level still differ.

#pragma once

#include "Define.h"
#include "ObjectGuid.h"

namespace Playerbot::Brain {

struct HumanProfile
{
    uint8  level       = 4;      // 1 beginner .. 5 expert
    uint32 reaction_ms = 250;    // delay before reacting to a cast or an opponent arriving
    float  error_rate  = 0.04f;  // chance to miss a reaction (late kick, no Nova, no Blink)
    uint32 action_gap_ms = 250;  // the fastest two reactions follow each other
    float  noise       = 0.03f;  // random spread on scores: the same situation does not always give the same choice
    float  aggression  = 0.0f;   // -1 careful .. +1 aggressive
};

struct BrainConfig
{
    bool  duel_enable = true;
    uint8 level       = 4;
    uint8 spread      = 1;
    bool  log         = true;
};

BrainConfig const& Config();
HumanProfile ProfileFor(ObjectGuid bot);

} // namespace Playerbot::Brain
