# Brain: the scoring AI of the bots

Step 2 of the player-like AI plan: a utility ("score") brain on top of PlayerbotV2, duels first.

| File | Role |
|------|------|
| `BrainCore.h` | Option table type, score helpers, filler score (0.30) |
| `BrainProfile.*` | Human profile per bot: reaction time, error rate, pace, score noise, aggression |
| `BrainMemory.*` | Per-bot fight memory: reaction clocks, rolled misses, the opponent's cooldowns seen used |
| `DuelBrain.*` | Duel perception (`DuelView`), scoring, execution, `[brain_duel]` log |
| `Specs/Duel_Classic_<Class>.cpp` | One option table per class and game version |

Flow each duel tick (`State_InCombat.cpp` PvpReflexes, step 2a): build the view, update the memory, score every option,
add noise and personality, sort, run the best option whose action emits. Under the filler score the brain returns false
and the class rotation (`Combat/Apl`) plays: the rotation is the safety net.

Portability to retail (agatho's PlayerbotV2 on TrinityCore master): everything but `Specs/` uses only the snapshot and the
emitter that both trees share. A retail port adds `Specs/Duel_Retail_<Spec>.cpp` files and picks them in `TableFor`.

Config: `Playerbot.Brain.Duel.Enable`, `Playerbot.Brain.Level`, `Playerbot.Brain.LevelSpread`, `Playerbot.Brain.Log`.
