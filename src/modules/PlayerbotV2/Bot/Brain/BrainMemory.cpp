#include "BrainMemory.h"
#include <mutex>
#include <unordered_map>

namespace Playerbot::Brain {

namespace {
std::mutex g_mu;
std::unordered_map<uint64, BrainMemory> g_mem;
}

BrainMemory MemoryGet(ObjectGuid bot)
{
    std::lock_guard<std::mutex> lock(g_mu);
    auto it = g_mem.find(bot.GetCounter());
    if (it != g_mem.end()) return it->second;
    BrainMemory m;
    m.rng = bot.GetCounter() * 0x9E3779B97F4A7C15ULL + 1;
    return m;
}

void MemoryPut(ObjectGuid bot, BrainMemory const& m)
{
    std::lock_guard<std::mutex> lock(g_mu);
    if (g_mem.size() > 8192) g_mem.clear();
    g_mem[bot.GetCounter()] = m;
}

float Roll(BrainMemory& m)
{
    // xorshift64*
    uint64 x = m.rng ? m.rng : 0x2545F4914F6CDD1DULL;
    x ^= x >> 12; x ^= x << 25; x ^= x >> 27;
    m.rng = x;
    return float((x * 0x2545F4914F6CDD1DULL) >> 40) / float(1u << 24);
}

} // namespace Playerbot::Brain
