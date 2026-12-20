#pragma once
// Duels as good duellists fight them (State_InCombat.cpp PvpDuelPlay / DuelCountdownPrep).
namespace Playerbot { class BotSnapshotView; class BotIntentEmitter; }

namespace Playerbot::States {

// The three seconds of the countdown: stealth, a shield or armour, a trap at the feet, a stance. Emits at most one action a tick.
void DuelCountdownPrep(BotSnapshotView const& s, BotIntentEmitter& emit);

} // namespace Playerbot::States
