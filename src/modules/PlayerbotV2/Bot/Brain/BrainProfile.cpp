#include "BrainProfile.h"
#include "Config.h"
#include <algorithm>
#include <mutex>

namespace Playerbot::Brain {

BrainConfig const& Config()
{
    static BrainConfig cfg;
    static std::once_flag once;
    std::call_once(once, []
    {
        cfg.duel_enable = sConfigMgr->GetBoolDefault("Playerbot.Brain.Duel.Enable", true, true);
        cfg.level  = uint8(std::clamp<int32>(sConfigMgr->GetIntDefault("Playerbot.Brain.Level", 4, true), 1, 5));
        cfg.spread = uint8(std::clamp<int32>(sConfigMgr->GetIntDefault("Playerbot.Brain.LevelSpread", 1, true), 0, 2));
        cfg.log    = sConfigMgr->GetBoolDefault("Playerbot.Brain.Log", true, true);
    });
    return cfg;
}

namespace {
uint64 Mix(uint64 x)
{
    x ^= x >> 33; x *= 0xff51afd7ed558ccdULL;
    x ^= x >> 33; x *= 0xc4ceb9fe1a85ec53ULL;
    x ^= x >> 33;
    return x;
}
}

HumanProfile ProfileFor(ObjectGuid bot)
{
    BrainConfig const& cfg = Config();
    uint64 const h = Mix(bot.GetCounter() * 0x9E3779B97F4A7C15ULL + 0x5eed);
    int32 lvl = cfg.level;
    if (cfg.spread)
        lvl += int32(h % (2u * cfg.spread + 1u)) - int32(cfg.spread);
    lvl = std::clamp(lvl, 1, 5);

    //                               beginner .. expert
    static constexpr uint32 kReact[] = { 700, 500, 350, 250, 180 };
    static constexpr float  kError[] = { 0.25f, 0.15f, 0.08f, 0.04f, 0.02f };
    static constexpr uint32 kGap[]   = { 700, 500, 350, 250, 150 };
    static constexpr float  kNoise[] = { 0.10f, 0.07f, 0.05f, 0.03f, 0.02f };

    HumanProfile p;
    p.level = uint8(lvl);
    // +-15 % on the reaction so bots of one level do not all kick on the same frame.
    float const jitter = 0.85f + 0.30f * float((h >> 8) % 1000u) / 999.0f;
    p.reaction_ms   = uint32(float(kReact[lvl - 1]) * jitter);
    p.error_rate    = kError[lvl - 1];
    p.action_gap_ms = kGap[lvl - 1];
    p.noise         = kNoise[lvl - 1];
    p.aggression    = float(int32((h >> 24) % 2001u) - 1000) / 1000.0f;
    return p;
}

} // namespace Playerbot::Brain
