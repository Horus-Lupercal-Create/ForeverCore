// Mage duel options, Classic 1.12 (WoW Forever). Scores in [0, 1]; under 0.30 the mage rotation plays (Frostbolt and co).
// The frost mage's duel: Nova the melee that arrives, step out while it is frozen, Shatter with Fire Blast, Blink out of a stun,
// Counterspell the heals, Polymorph to reset, Ice Block as the last word, Cold Snap to have Nova and Block twice.

#include "../DuelBrain.h"
#include "Bot/BotAI.h"
#include "Bot/BotIntentEmitter.h"
#include "Bot/BotSnapshotView.h"
#include "SharedDefines.h"
#include <cmath>

namespace Playerbot::Brain {

namespace {

constexpr uint32 kFrostNova    = 122;
constexpr uint32 kBlink        = 1953;
constexpr uint32 kIceBlock     = 11958;
constexpr uint32 kIceBarrier   = 11426;
constexpr uint32 kConeOfCold   = 120;
constexpr uint32 kCounterspell = 2139;
constexpr uint32 kPolymorph    = 118;
constexpr uint32 kFireBlast    = 2136;
constexpr uint32 kColdSnap     = 12472;
constexpr uint32 kEvocation    = 12051;
constexpr uint32 kManaShield   = 1463;
// Forever spells (LazyKeyMage.h ids): Ice Lance, instant, 8 s cooldown shared with Fire Blast, x3 damage on a frozen target;
// Fingers of Frost, two charges that make the target count as frozen (a priest or shaman dispels them: spend them at once);
// Winter's Chill, five stacks on the target that empower Cone of Cold.
constexpr uint32 kIceLance     = 1312002;
constexpr uint32 kFingers      = 400670;
constexpr uint32 kFingersAlt   = 400669;
constexpr uint32 kWintersChill = 12579;

bool HasFingers(DuelView const& v) { return v.has(kFingers) || v.has(kFingersAlt); }
// The shatter spell: Ice Lance where the mage has it, else Fire Blast (they share the cooldown).
uint32 ShatterSpell(DuelView const& v) { return v.ok(kIceLance) ? kIceLance : (v.ok(kFireBlast) ? kFireBlast : 0u); }

// A step straight away from the opponent to `range` yards, at most once every 1.2 s.
bool StepAway(DuelView& v, BotIntentEmitter& e, float range)
{
    if (v.rooted || v.stunned || v.now - v.mem.last_step_ms < 1200u) return false;
    float bx, by, bz; v.s.position(bx, by, bz);
    float dx = bx - v.foe.x, dy = by - v.foe.y;
    float len = std::hypot(dx, dy);
    if (len < 0.5f) { dx = 1.f; dy = 0.f; len = 1.f; }
    float const tx = v.foe.x + dx / len * range, ty = v.foe.y + dy / len * range;
    if (!e.move_to(tx, ty, bz, /*run*/ true, /*direct*/ false, /*drop*/ false, /*follow_drop*/ false, 2.0f * std::hypot(tx - bx, ty - by) + 6.f))
        return false;
    v.mem.last_step_ms = v.now;
    return true;
}

// ---- last word ----
float S_IceBlock(DuelView const& v)
{
    if (v.has(kIceBlock) || !v.ok(kIceBlock) || v.foe_hp < 15) return 0.f;
    return Ramp(float(v.hp), 25.f, 12.f) * 0.96f;
}
bool A_IceBlock(DuelView&, BotIntentEmitter& e) { return e.cast(kIceBlock); }

// Inside the Block nothing goes out; it ends by itself.
float S_InBlock(DuelView const& v) { return v.has(kIceBlock) ? 0.99f : 0.f; }
bool A_InBlock(DuelView&, BotIntentEmitter&) { return true; }

// ---- reactions to the melee ----
float S_FrostNova(DuelView const& v)
{
    if (!v.foe_melee || !v.melee_reacted || v.dist > 9.f || v.foe_frozen || v.foe_held || v.foe_immune || !v.ok(kFrostNova)) return 0.f;
    return 0.86f;
}
bool A_FrostNova(DuelView&, BotIntentEmitter& e) { return e.cast(kFrostNova); }

float S_Blink(DuelView const& v)
{
    if (!v.ok(kBlink) || !v.foe_melee || v.dist > 8.f) return 0.f;
    // Blink breaks stuns and roots, not slows (a slowed mage who blinks is still slowed): kept for the Intercept or Charge stun.
    if (v.stunned || v.rooted) return v.melee_reacted ? 0.88f : 0.f;
    return 0.f;
}
bool A_Blink(DuelView&, BotIntentEmitter& e) { return e.cast(kBlink); }

// The opponent is frozen or held in melee range: walk out to Frostbolt range.
float S_StepOut(DuelView const& v)
{
    if (!v.foe_melee || v.dist > 14.f) return 0.f;
    if (v.foe_frozen) return 0.80f;
    if (v.foe_held && v.foe.cc_ms_left > 1500) return 0.74f;
    return 0.f;
}
bool A_StepOut(DuelView& v, BotIntentEmitter& e) { return StepAway(v, e, 22.f); }

// Shatter: Ice Lance (or Fire Blast) into a frozen target or with a Fingers of Frost charge; never Ice Lance into an unfrozen one.
float S_Shatter(DuelView const& v)
{
    uint32 const sp = ShatterSpell(v);
    if (!sp || v.foe_immune || !v.in_range(sp)) return 0.f;
    if (HasFingers(v)) return 0.70f;   // charges get dispelled: spend them promptly
    if (!v.foe_frozen) return 0.f;
    return v.dist < 14.f ? 0.60f : 0.68f;   // out of reach first, then the shatter
}
bool A_Shatter(DuelView& v, BotIntentEmitter& e) { return e.cast(ShatterSpell(v), v.foe.guid); }

float S_ConeOfCold(DuelView const& v)
{
    if (v.dist > 10.f || v.foe_held || v.foe_immune || !v.ok(kConeOfCold)) return 0.f;
    // A built-up Winter's Chill (+20 % a stack) or a frozen target makes the cone a finisher; else it is the slow for a melee.
    AuraEntry const* wc = v.s.find_aura_any_caster(kWintersChill, v.foe.guid);
    uint8 const stacks = wc ? wc->stacks : 0;
    if (stacks >= 4 || v.foe_frozen) return 0.67f;
    if (v.foe_melee && !v.foe_snared) return 0.64f;
    return 0.f;
}
bool A_ConeOfCold(DuelView& v, BotIntentEmitter& e)
{
    e.face_target(v.foe.guid);
    return e.cast(kConeOfCold);
}

float S_IceBarrier(DuelView const& v)
{
    if (v.has(kIceBarrier) || !v.ok(kIceBarrier)) return 0.f;
    if (v.foe_held || v.foe_frozen) return 0.62f;   // a free moment
    if (v.foe_melee && v.dist < 15.f) return 0.58f;
    return v.hp < 90 ? 0.45f : 0.f;
}
bool A_IceBarrier(DuelView&, BotIntentEmitter& e) { return e.cast(kIceBarrier); }

float S_ManaShield(DuelView const& v)
{
    if (v.has(kManaShield) || v.has(kIceBarrier) || !v.ok(kManaShield) || v.mana < 40 || v.hp > 45) return 0.f;
    return 0.48f;
}
bool A_ManaShield(DuelView&, BotIntentEmitter& e) { return e.cast(kManaShield); }

float S_ColdSnap(DuelView const& v)
{
    if (!v.ok(kColdSnap)) return 0.f;
    bool const nova_down = v.s.knows_spell(kFrostNova) && !v.ok(kFrostNova);
    bool const block_down = v.s.knows_spell(kIceBlock) && !v.ok(kIceBlock) && !v.has(kIceBlock);
    if (block_down && v.hp < 35) return 0.78f;
    if (nova_down && v.foe_melee && v.dist < 9.f && !v.foe_frozen) return 0.70f;
    return 0.f;
}
bool A_ColdSnap(DuelView&, BotIntentEmitter& e) { return e.cast(kColdSnap); }

// ---- interrupts and control ----
float S_Counterspell(DuelView const& v)
{
    if (!v.cast_reacted || v.foe_cast_left < 300 || !v.ok(kCounterspell) || !v.in_range(kCounterspell)) return 0.f;
    if (v.foe_heal_cast) return 0.97f;
    if (v.foe_cc_cast) return 0.90f;
    // Against a class that heals, keep Counterspell for the heal that matters instead of the first cast.
    bool const healer = v.foe_cls == CLASS_PRIEST || v.foe_cls == CLASS_PALADIN || v.foe_cls == CLASS_SHAMAN || v.foe_cls == CLASS_DRUID;
    return healer ? 0.40f : 0.72f;
}
bool A_Counterspell(DuelView& v, BotIntentEmitter& e) { return e.cast(kCounterspell, v.foe.guid); }

float S_PolyReset(DuelView const& v)
{
    if (v.foe_held || v.foe_immune || !v.ok(kPolymorph) || !v.in_range(kPolymorph) || v.dist < 8.f) return 0.f;
    // A melee kept at range while the mage is hurt, or a caster about to heal at low health with Counterspell down.
    if (v.foe_melee && v.hp < 55 && v.foe_snared) return 0.74f;
    if (!v.foe_melee && v.foe_hp < 35 && v.foe_heal_cast && v.cast_reacted && !v.ok(kCounterspell)) return 0.70f;
    return 0.f;
}
bool A_PolyReset(DuelView& v, BotIntentEmitter& e) { return e.cast(kPolymorph, v.foe.guid); }

// Our Polymorph holds: barrier, mana, distance; reopen with a Frostbolt just before it ends (lead for the cast time).
float S_HoldOwnPoly(DuelView const& v) { return v.my_cc_spell && v.my_cc_left > 2900 ? 0.95f : 0.f; }
bool A_HoldOwnPoly(DuelView& v, BotIntentEmitter& e)
{
    // No melee swing either (the duel start re-arms the attack otherwise): the hold ends with the cast-time lead.
    v.ai.set_duel_hold_until_ms(v.now + v.my_cc_left - 2600);
    if (v.s.victim() == v.foe.guid) e.stop_attack();
    if (v.s.is_casting()) return true;
    if (!v.has(kIceBarrier) && v.ok(kIceBarrier) && e.cast(kIceBarrier)) return true;
    if (v.foe_melee && v.dist < 24.f && StepAway(v, e, 28.f)) return true;
    if (v.mana < 25 && v.my_cc_left > 8000 && v.ok(kEvocation) && e.cast(kEvocation)) return true;
    return true;   // wait: any damage would break it
}

float S_Evocation(DuelView const& v)
{
    if (v.mana > 12 || !v.ok(kEvocation)) return 0.f;
    if (v.foe_held && v.foe.cc_ms_left > 4000) return 0.60f;
    if (v.dist > 32.f && !v.foe_casting) return 0.52f;
    return 0.f;
}
bool A_Evocation(DuelView&, BotIntentEmitter& e) { return e.cast(kEvocation); }

float S_FinishFireBlast(DuelView const& v)
{
    if (v.foe_hp > 8 || v.foe_immune || !v.ok(kFireBlast) || !v.in_range(kFireBlast)) return 0.f;
    return 0.75f;
}
bool A_FinishFireBlast(DuelView& v, BotIntentEmitter& e) { return e.cast(kFireBlast, v.foe.guid); }

// The opponent is immune: no mana thrown away, barrier up and distance.
float S_WaitImmune(DuelView const& v) { return v.foe_immune ? 0.90f : 0.f; }
bool A_WaitImmune(DuelView& v, BotIntentEmitter& e)
{
    if (!v.has(kIceBarrier) && v.ok(kIceBarrier) && e.cast(kIceBarrier)) return true;
    if (v.dist < 20.f) StepAway(v, e, 26.f);
    return true;
}

Option<DuelView> const kMage[] = {
    { "brain_duel:in_ice_block",   Kind::Utility,  false, S_InBlock,         A_InBlock },
    { "brain_duel:ice_block",      Kind::Defense,  false, S_IceBlock,        A_IceBlock },
    { "brain_duel:wait_immune",    Kind::Utility,  false, S_WaitImmune,      A_WaitImmune },
    { "brain_duel:hold_own_poly",  Kind::Control,  false, S_HoldOwnPoly,     A_HoldOwnPoly },
    { "brain_duel:counterspell",   Kind::Control,  true,  S_Counterspell,    A_Counterspell },
    { "brain_duel:frost_nova",     Kind::Control,  true,  S_FrostNova,       A_FrostNova },
    { "brain_duel:blink",          Kind::Mobility, true,  S_Blink,           A_Blink },
    { "brain_duel:cold_snap",      Kind::Defense,  false, S_ColdSnap,        A_ColdSnap },
    { "brain_duel:step_out",       Kind::Mobility, false, S_StepOut,         A_StepOut },
    { "brain_duel:finish_fire_blast", Kind::Offense, false, S_FinishFireBlast, A_FinishFireBlast },
    { "brain_duel:polymorph_reset", Kind::Control, true,  S_PolyReset,       A_PolyReset },
    { "brain_duel:shatter",        Kind::Offense,  false, S_Shatter,         A_Shatter },
    { "brain_duel:cone_of_cold",   Kind::Control,  false, S_ConeOfCold,      A_ConeOfCold },
    { "brain_duel:ice_barrier",    Kind::Defense,  false, S_IceBarrier,      A_IceBarrier },
    { "brain_duel:mana_shield",    Kind::Defense,  false, S_ManaShield,      A_ManaShield },
    { "brain_duel:evocation",      Kind::Utility,  false, S_Evocation,       A_Evocation },
};

} // namespace

std::span<Option<DuelView> const> DuelOptionsClassicMage() { return kMage; }

} // namespace Playerbot::Brain
