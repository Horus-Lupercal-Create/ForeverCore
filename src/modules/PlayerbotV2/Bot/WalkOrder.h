// WalkOrder - the world spawner's request that a bot walk somewhere on its own legs: arrive from the edge of town to its spot, or leave
// toward an inn / out of sight before it logs out. Written by the spawner on the world thread, read by the bot's idle dispatch; plain
// atomics, no locks. The rule obeys while `active` and the spawner clears it (arrival clears itself).
#pragma once

#include <atomic>
#include <cstdint>

namespace Playerbot::V2
{

struct WalkOrder
{
    enum Kind : std::uint8_t { None = 0, Arrive = 1, Leave = 2 };
    std::atomic<bool> active{false};
    std::atomic<std::uint8_t> kind{None};
    std::atomic<float> x{0.0f}, y{0.0f}, z{0.0f};
    std::atomic<bool> ride{false};       // mount up first if the bot has a mount (Playerbot.World.RideLikeLive), get down on arrival
    // Progress watch (State_Idle): the best distance to the target so far and when it last shrank by 5 y. A walk that makes no
    // progress for 45 s is given up (playtest 2026-12-20: bots walking in at the Stormwind gate went back and forth against the
    // gate for many minutes, "[wedge] ... rule=idle:arrive_walk").
    std::atomic<float> best_dist{-1.0f};
    std::atomic<std::uint32_t> progress_ms{0};

    void Set(Kind k, float tx, float ty, float tz, bool mount = false)
    {
        x.store(tx); y.store(ty); z.store(tz); kind.store(k); ride.store(mount);
        best_dist.store(-1.0f); progress_ms.store(0);
        active.store(true, std::memory_order_release);
    }
    void Clear() { active.store(false, std::memory_order_release); kind.store(None); }
};

} // namespace Playerbot::V2
