#include "DuelBrain.h"
#include "Bot/BotAI.h"
#include "Bot/BotIntentEmitter.h"
#include "Bot/BotSnapshotView.h"
#include "Bot/SpellFamily.h"
#include "Log.h"
#include "SharedDefines.h"
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <string>

namespace Playerbot::Brain {

namespace {

constexpr uint32 kIceBlock      = 11958;
constexpr uint32 kDivineShield  = 642;
constexpr uint32 kDivineProt    = 498;
constexpr uint32 kBoP           = 1022;
constexpr uint32 kEvasion       = 5277;
constexpr uint32 kFrostNova     = 122;
constexpr uint32 kFrostbite     = 12494;
constexpr uint32 kBlink         = 1953;

// Our controls that a hit breaks.
constexpr uint32 kBreakableCc[] = { 118 /*Polymorph*/, 1776 /*Gouge*/, 2094 /*Blind*/, 6770 /*Sap*/, 8122 /*Psychic Scream*/,
                                    5246 /*Intimidating Shout*/, 5782 /*Fear*/, 5484 /*Howl of Terror*/, 2637 /*Hibernate*/,
                                    19503 /*Scatter Shot*/ };

bool IsPhysical(uint8 cls) { return cls == CLASS_WARRIOR || cls == CLASS_ROGUE || cls == CLASS_HUNTER; }

std::span<Option<DuelView> const> TableFor(uint8 cls, uint32 /*spec*/)
{
    switch (cls)
    {
        case CLASS_WARRIOR: return DuelOptionsClassicWarrior();
        case CLASS_MAGE:    return DuelOptionsClassicMage();
        default:            return {};
    }
}

float KindTilt(Kind k, float aggression)
{
    switch (k)
    {
        case Kind::Offense: return 1.0f + 0.15f * aggression;
        case Kind::Defense: return 1.0f - 0.15f * aggression;
        default:            return 1.0f;
    }
}

} // namespace

bool IsHealCast(uint32 spell)
{
    if (!spell) return false;
    for (uint32 h : { 19750u /*Flash of Light*/, 635u /*Holy Light*/, 331u /*Healing Wave*/, 8004u /*Lesser Healing Wave*/, 1064u /*Chain Heal*/,
                      5185u /*Healing Touch*/, 8936u /*Regrowth*/, 2061u /*Flash Heal*/, 2050u /*Lesser Heal*/, 2054u /*Heal*/,
                      2060u /*Greater Heal*/, 596u /*Prayer of Healing*/, 740u /*Tranquility*/ })
        if (SpellFamily::Same(spell, h)) return true;
    return false;
}

bool IsControlCast(uint32 spell)
{
    if (!spell) return false;
    for (uint32 c : { 118u /*Polymorph*/, 5782u /*Fear*/, 2637u /*Hibernate*/, 339u /*Entangling Roots*/, 605u /*Mind Control*/,
                      710u /*Banishment*/, 1513u /*Scare Beast*/, 5484u /*Howl of Terror*/ })
        if (SpellFamily::Same(spell, c)) return true;
    return false;
}

bool DuelView::ok(uint32 spell) const { return s.knows_spell(spell) && s.is_ready(spell); }
bool DuelView::has(uint32 spell) const { return s.has_aura(spell); }
bool DuelView::foe_has(uint32 spell) const
{
    if (foe.guid == s.victim() || foe.guid == s.raw().combat.current_target)
        return s.find_aura_any_caster(spell, foe.guid) != nullptr;
    return foe.magic_buff_spell && SpellFamily::Same(foe.magic_buff_spell, spell);
}
bool DuelView::in_range(uint32 spell) const { return s.in_spell_range(spell, foe); }

bool DuelBrainActive(BotSnapshotView const& s)
{
    return Config().duel_enable && !TableFor(s.cls(), s.spec()).empty();
}

bool DuelBrainTick(BotAI& ai, BotSnapshotView const& s, BotIntentEmitter& emit, ObjectGuid duel_foe)
{
    NearbyUnit const* foe = nullptr;
    for (auto const& e : s.nearby_enemies())
        if (e.is_player && e.hp > 0 && e.guid == duel_foe) { foe = &e; break; }
    if (!foe)
        return false;   // out of sight (Vanish, stealth): the usual duel code reveals or waits

    auto const options = TableFor(s.cls(), s.spec());
    if (options.empty())
        return false;

    BrainMemory mem = MemoryGet(s.guid());
    if (mem.foe != foe->guid)
    {
        uint64 const rng = mem.rng;
        mem = BrainMemory{};
        mem.rng = rng ? rng : s.guid().GetCounter() * 0x9E3779B97F4A7C15ULL + 1;
        mem.foe = foe->guid;
    }

    DuelView v{ ai, s, *foe, ProfileFor(s.guid()), mem };
    v.now = s.published_at_ms();

    // ---- perception: me ----
    v.cls = s.cls();
    v.spec = s.spec();
    v.hp = s.hp_pct();
    v.mana = s.max_power(POWER_MANA) > 0 ? s.power_pct(POWER_MANA) : 100;
    v.rage = s.max_power(POWER_RAGE) >= 1000 ? s.power(POWER_RAGE) / 10 : s.power(POWER_RAGE);   // the core keeps rage x10
    v.in_combat = s.in_combat();
    v.rooted = s.is_rooted();
    v.stunned = s.is_stunned();
    for (AuraEntry const& a : s.raw().auras.own_auras)
        if (a.is_harmful && (a.mechanic == MECHANIC_SNARE || a.mechanic == MECHANIC_ROOT)) { v.snared = true; break; }

    // ---- perception: the opponent ----
    float bx, by, bz; s.position(bx, by, bz);
    v.foe_cls = foe->player_class;
    v.foe_hp = foe->hp_pct();
    v.dist = std::hypot(foe->x - bx, foe->y - by);
    v.foe_melee = foe->player_class == CLASS_WARRIOR || foe->player_class == CLASS_ROGUE || foe->player_class == CLASS_PALADIN
               || ((foe->player_class == CLASS_DRUID || foe->player_class == CLASS_SHAMAN) && v.dist < 6.f && !foe->is_casting);
    v.foe_in_melee = v.dist < 5.0f + foe->combat_reach;
    v.foe_snared = foe->snared;
    v.foe_held = foe->is_cc_locked && foe->cc_ms_left > 800;
    v.foe_frozen = v.foe_has(kFrostNova) || v.foe_has(kFrostbite);
    v.foe_immune = v.foe_has(kIceBlock) || v.foe_has(kDivineShield) || v.foe_has(kDivineProt)
                || ((IsPhysical(v.cls) || v.cls == CLASS_PALADIN) && v.foe_has(kBoP));
    v.foe_casting = foe->is_casting && foe->casting_spell_id;
    v.foe_cast_spell = v.foe_casting ? foe->casting_spell_id : 0;
    v.foe_cast_left = v.foe_casting ? uint32(std::max<int64>(0, foe->cast_remaining.count())) : 0;
    v.foe_heal_cast = IsHealCast(v.foe_cast_spell);
    v.foe_cc_cast = IsControlCast(v.foe_cast_spell);

    if (foe->guid == s.victim())
        for (uint32 cc : kBreakableCc)
            if (AuraEntry const* a = s.find_aura_any_caster(cc, foe->guid))
                if (a->caster == s.guid())
                {
                    uint32 const left = uint32(std::max<int64>(0, a->remaining.count()));
                    if (left > v.my_cc_left) { v.my_cc_left = left; v.my_cc_spell = cc; }
                }

    // ---- memory: reaction clocks and the opponent's cooldowns ----
    if (!v.foe_casting) { mem.cast_spell = 0; mem.cast_seen_ms = 0; mem.cast_missed = false; }
    else if (mem.cast_spell != v.foe_cast_spell || mem.cast_seen_ms == 0)
    {
        mem.cast_spell = v.foe_cast_spell;
        mem.cast_seen_ms = v.now;
        mem.cast_missed = Roll(mem) < v.prof.error_rate;
    }
    v.cast_reacted = v.foe_casting && !mem.cast_missed && v.now - mem.cast_seen_ms >= v.prof.reaction_ms;

    if (!(v.foe_melee && v.dist < 8.0f)) { mem.melee_since_ms = 0; mem.melee_missed = false; }
    else if (mem.melee_since_ms == 0)
    {
        mem.melee_since_ms = v.now;
        mem.melee_missed = Roll(mem) < v.prof.error_rate;
    }
    v.melee_reacted = mem.melee_since_ms && !mem.melee_missed && v.now - mem.melee_since_ms >= v.prof.reaction_ms;

    if (v.foe_has(kIceBlock) && !mem.foe_iceblock_ms) mem.foe_iceblock_ms = v.now;
    if ((v.foe_has(kDivineShield) || v.foe_has(kDivineProt) || v.foe_has(kBoP)) && !mem.foe_shield_ms) mem.foe_shield_ms = v.now;
    if (v.foe_has(kEvasion) && !mem.foe_evasion_ms) mem.foe_evasion_ms = v.now;
    if (v.foe_cls == CLASS_MAGE && v.has(kFrostNova) && !mem.foe_nova_ms) mem.foe_nova_ms = v.now;
    (void)kBlink;

    // ---- decision: score every option ----
    struct Scored { Option<DuelView> const* o; float score; };
    std::array<Scored, 48> scored{};
    size_t n = 0;
    bool const pace_ok = v.now - mem.last_react_ms >= v.prof.action_gap_ms;
    for (auto const& o : options)
    {
        if (n == scored.size()) break;
        if (o.reactive && !pace_ok) continue;
        float sc = o.score(v);
        if (sc <= 0.0f) continue;
        sc *= KindTilt(o.kind, v.prof.aggression);
        sc += (Roll(mem) * 2.0f - 1.0f) * v.prof.noise;
        if (sc < kFillerScore) continue;
        scored[n++] = { &o, sc };
    }
    std::sort(scored.begin(), scored.begin() + n, [](Scored const& a, Scored const& b) { return a.score > b.score; });

    // ---- execution: the best option that really emits ----
    Option<DuelView> const* chosen = nullptr;
    float chosen_score = 0.f;
    for (size_t i = 0; i < n; ++i)
    {
        uint32 const before = emit.emitted_count();
        bool const done = scored[i].o->act(v, emit);
        // An option may hold on purpose (waiting out an immunity, keeping its own control): done without an emit.
        if (done || emit.emitted_count() != before)
        {
            chosen = scored[i].o;
            chosen_score = scored[i].score;
            break;
        }
    }

    if (chosen && chosen->reactive)
        mem.last_react_ms = v.now;

    char const* const chosen_name = chosen ? chosen->name : nullptr;
    if (Config().log && (chosen_name != mem.last_choice || v.now - mem.last_log_ms >= 3000u))
    {
        std::string top;
        for (size_t i = 0; i < std::min<size_t>(n, 3); ++i)
        {
            char buf[96];
            std::snprintf(buf, sizeof(buf), "%s%s %.2f", i ? ", " : "", scored[i].o->name + 11 /* skip "brain_duel:" */, scored[i].score);
            top += buf;
        }
        TC_LOG_INFO("playerbot.v2", "[brain_duel] {} (lvl {}, react {} ms) vs {} cls {} hp {}%/{}% {:.0f} y: {} | top: {}",
                    s.name(), v.prof.level, v.prof.reaction_ms, foe->guid.GetCounter(), v.foe_cls, v.hp, v.foe_hp, v.dist,
                    chosen ? chosen->name + 11 : "rotation", top.empty() ? std::string("-") : top);
        mem.last_log_ms = v.now;
        mem.last_choice = chosen_name;
    }
    (void)chosen_score;

    MemoryPut(s.guid(), mem);
    if (!chosen)
        return false;
    ai.set_last_rule_fired(chosen->name);
    return true;
}

} // namespace Playerbot::Brain
