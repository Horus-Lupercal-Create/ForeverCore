// Brain - the scoring core of the player-like AI ("cerveau a score").
//
// Every tick the brain asks each option of the bot's (class, spec, mode) table for a score in [0, 1], adds the bot's human
// noise and personality, sorts, and runs the best option whose action really emits something. Below the filler score the
// brain steps aside and the bot's usual pipeline (reflexes, then its class rotation) plays: the rotation is the safety net.
//
// Portability: this file and BrainProfile / BrainMemory only use the PlayerbotV2 snapshot and emitter, which agatho's retail
// branch shares. Game-version knowledge (spell ids, class tactics) lives in Specs/, one file per class and game version.

#pragma once

#include "Define.h"
#include <algorithm>
#include <span>

namespace Playerbot { class BotIntentEmitter; }

namespace Playerbot::Brain {

// What an option is for. The personality tilts the scores by kind (an aggressive bot favours Offense, a careful one Defense).
enum class Kind : uint8 { Offense, Defense, Control, Mobility, Utility };

// Score shaping helpers: all return a value in [0, 1].
inline float Clamp01(float v) { return std::clamp(v, 0.0f, 1.0f); }
// 0 at a, 1 at b (a may be greater than b for a falling ramp).
inline float Ramp(float v, float a, float b)
{
    if (a == b) return v >= b ? 1.0f : 0.0f;
    return Clamp01((v - a) / (b - a));
}
// 1 inside [lo, hi], 0 outside.
inline float Within(float v, float lo, float hi) { return v >= lo && v <= hi ? 1.0f : 0.0f; }

// Below this score the brain lets the class rotation play.
constexpr float kFillerScore = 0.30f;

template <class View>
struct Option
{
    char const* name;       // "brain_duel:<what>", a literal: it becomes the bot's last fired rule
    Kind        kind;
    // A reaction to something the opponent just did (a cast, arriving in melee): waits for the bot's reaction time,
    // can be missed (error rate) and is paced (actions per second cap).
    bool        reactive;
    float     (*score)(View const&);
    bool      (*act)(View&, BotIntentEmitter&);
};

} // namespace Playerbot::Brain
