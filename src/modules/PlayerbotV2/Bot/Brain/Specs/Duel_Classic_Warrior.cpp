// Warrior duel options, Classic 1.12 (WoW Forever). Scores in [0, 1]; under 0.30 the warrior rotation plays.
// Sources: the duel guides the existing PvpDuelPlay follows (Hamstring first, Pummel the heals, Intimidating Shout to reset or on a
// heal, Berserker Rage before a Fear, Overpower the dodges, save the burst until the mage's Ice Block is gone).

#include "../DuelBrain.h"
#include "Bot/BotAI.h"
#include "Bot/BotIntentEmitter.h"
#include "Bot/BotSnapshotView.h"
#include "Bot/SpellFamily.h"
#include "SharedDefines.h"

namespace Playerbot::Brain {

namespace {

constexpr uint32 kBattle       = 2457;
constexpr uint32 kDefensive    = 71;
constexpr uint32 kBerserker    = 2458;
constexpr uint32 kCharge       = 100;
constexpr uint32 kIntercept    = 20252;
constexpr uint32 kHamstring    = 1715;
constexpr uint32 kPiercingHowl = 12323;
constexpr uint32 kPummel       = 6552;
constexpr uint32 kMortalStrike = 12294;
constexpr uint32 kExecute      = 5308;
constexpr uint32 kOverpower    = 7384;
constexpr uint32 kIntimShout   = 5246;
constexpr uint32 kBerserkRage  = 18499;
constexpr uint32 kBloodrage    = 2687;
constexpr uint32 kRend         = 772;
constexpr uint32 kDisarm       = 676;
constexpr uint32 kRetaliation  = 20230;
constexpr uint32 kRecklessness = 1719;
constexpr uint32 kDeathWish    = 12328;
constexpr uint32 kSweeping     = 12292;
constexpr uint32 kFear         = 5782;   // warlock
constexpr uint32 kScream       = 8122;   // priest (instant: Berserker Rage ahead of it when the priest closes in)
constexpr uint32 kHowl         = 5484;
constexpr uint32 kSunder       = 7386;
constexpr uint32 kDemoShout    = 1160;

// A melee opponent's burst running now (worth a Disarm).
constexpr uint32 kFoeBurst[] = { 1719 /*Recklessness*/, 12328 /*Death Wish*/, 13877 /*Blade Flurry*/, 13750 /*Adrenaline Rush*/ };

bool Stance(DuelView const& v, uint32 stance) { return v.has(stance); }

// Casts `spell` on the opponent, first taking `stance` when the warrior is in another one (the swap is its own action:
// the spell follows on the next tick).
bool CastIn(DuelView& v, BotIntentEmitter& e, uint32 stance, uint32 spell, bool on_foe = true)
{
    if (stance && !v.has(stance))
        return v.ok(stance) && e.cast(stance);
    return on_foe ? e.cast(spell, v.foe.guid) : e.cast(spell);
}

// A stance swap costs the rage above 25 (5 per point of Tactical Mastery): weigh it.
float SwapCost(DuelView const& v, uint32 stance)
{
    if (!stance || v.has(stance)) return 0.0f;
    if (!v.ok(stance)) return 1.0f;           // swap not possible now
    return v.rage > 25 ? 0.10f + 0.002f * float(v.rage - 25) : 0.05f;
}

bool MeleeReady(DuelView const& v) { return v.foe_in_melee && !v.foe_immune; }

// ---- opener and gap closers ----
float S_Charge(DuelView const& v)
{
    if (v.in_combat || !v.s.knows_spell(kCharge) || !v.ok(kCharge)) return 0.f;
    return 0.92f * Within(v.dist, 8.f, 25.f) - SwapCost(v, kBattle);
}
bool A_Charge(DuelView& v, BotIntentEmitter& e) { return CastIn(v, e, kBattle, kCharge); }

float S_Intercept(DuelView const& v)
{
    if (!v.in_combat || v.rage < 10 || !v.ok(kIntercept) || v.foe_held || v.foe_immune) return 0.f;
    return 0.76f * Within(v.dist, 8.f, 25.f) - SwapCost(v, kBerserker);
}
bool A_Intercept(DuelView& v, BotIntentEmitter& e) { return CastIn(v, e, kBerserker, kIntercept); }

// ---- slows ----
float S_Hamstring(DuelView const& v)
{
    if (!MeleeReady(v) || v.foe_snared || v.foe_held || v.rage < 10 || !v.ok(kHamstring)) return 0.f;
    bool const kiter = v.foe_cls == CLASS_MAGE || v.foe_cls == CLASS_HUNTER || v.foe_cls == CLASS_PRIEST || v.foe_cls == CLASS_WARLOCK
                    || v.foe_cls == CLASS_DRUID || v.foe_cls == CLASS_SHAMAN;
    uint32 const stance = Stance(v, kBattle) || Stance(v, kBerserker) ? 0u : kBattle;
    // Guides: Hamstring stays on the target at all times, it is what keeps the warrior on it.
    return (kiter ? 0.80f : 0.64f) - SwapCost(v, stance);
}
bool A_Hamstring(DuelView& v, BotIntentEmitter& e)
{
    uint32 const stance = Stance(v, kBattle) || Stance(v, kBerserker) ? 0u : kBattle;
    return CastIn(v, e, stance, kHamstring);
}

float S_PiercingHowl(DuelView const& v)
{
    if (v.foe_snared || v.foe_held || v.dist > 10.f || v.rage < 10 || !v.ok(kPiercingHowl)) return 0.f;
    return v.ok(kHamstring) && v.foe_in_melee ? 0.40f : 0.62f;
}
bool A_PiercingHowl(DuelView&, BotIntentEmitter& e) { return e.cast(kPiercingHowl); }

// ---- interrupts and anti-control (reactive) ----
float S_Pummel(DuelView const& v)
{
    if (!v.cast_reacted || !MeleeReady(v) || v.foe_cast_left < 250 || v.rage < 10 || !v.ok(kPummel)) return 0.f;
    float const base = v.foe_heal_cast ? 0.97f : v.foe_cc_cast ? 0.88f : 0.70f;
    return base - SwapCost(v, kBerserker) * 0.5f;   // a heal is worth the rage
}
bool A_Pummel(DuelView& v, BotIntentEmitter& e) { return CastIn(v, e, kBerserker, kPummel); }

float S_BerserkerRage(DuelView const& v)
{
    if (!v.ok(kBerserkRage) || v.s.is_feared()) return 0.f;
    // A Fear or Howl being cast at us, or a priest walking in for its Psychic Scream.
    bool const fear_cast = v.cast_reacted && (v.foe_cast_spell == kFear || v.foe_cast_spell == kHowl
                                              || SpellFamily::Same(v.foe_cast_spell, kFear) || SpellFamily::Same(v.foe_cast_spell, kHowl));
    bool const scream_due = v.foe_cls == CLASS_PRIEST && v.dist < 9.f && v.s.knows_spell(kBerserkRage) && v.hp < 70;
    if (!fear_cast && !scream_due) return 0.f;
    return (fear_cast ? 0.93f : 0.55f) - SwapCost(v, kBerserker) * 0.3f;
}
bool A_BerserkerRage(DuelView& v, BotIntentEmitter& e) { return CastIn(v, e, kBerserker, kBerserkRage, false); }

// ---- control ----
float S_IntimShout(DuelView const& v)
{
    if (v.foe_held || v.dist > 9.f || !v.ok(kIntimShout) || v.rage < 25 || v.foe_immune) return 0.f;
    bool const heal_no_kick = v.cast_reacted && v.foe_heal_cast && !v.ok(kPummel);
    bool const on_evasion = v.foe_has(5277);
    bool const reset = v.hp < 30 && v.foe_hp > 40 && v.foe_melee;
    if (heal_no_kick) return 0.86f;
    if (on_evasion) return 0.74f;
    if (reset) return 0.72f;
    return 0.f;
}
bool A_IntimShout(DuelView& v, BotIntentEmitter& e) { return e.cast(kIntimShout, v.foe.guid); }

// Our own Intimidating Shout holds the opponent: no blow that breaks it. Rage up, then hit again just before it ends.
float S_HoldOwnFear(DuelView const& v)
{
    return v.my_cc_spell && v.my_cc_left > 700 ? 0.95f : 0.f;
}
bool A_HoldOwnFear(DuelView& v, BotIntentEmitter& e)
{
    v.ai.set_duel_hold_until_ms(v.now + v.my_cc_left - 400);
    if (v.s.victim() == v.foe.guid) e.stop_attack();
    if (v.rage < 40 && v.ok(kBloodrage) && v.hp > 40) e.cast(kBloodrage);
    return true;   // holding is the action
}

float S_Disarm(DuelView const& v)
{
    if (!MeleeReady(v) || v.rage < 20 || !v.ok(kDisarm)) return 0.f;
    if (v.foe_cls != CLASS_WARRIOR && v.foe_cls != CLASS_ROGUE && v.foe_cls != CLASS_PALADIN) return 0.f;
    bool burst = false;
    for (uint32 b : kFoeBurst) if (v.foe_has(b)) { burst = true; break; }
    if (!burst && v.hp > 55) return 0.f;
    return (burst ? 0.80f : 0.55f) - SwapCost(v, kDefensive);
}
bool A_Disarm(DuelView& v, BotIntentEmitter& e) { return CastIn(v, e, kDefensive, kDisarm); }

float S_Retaliation(DuelView const& v)
{
    if (!v.foe_melee || !v.foe_in_melee || v.hp > 50 || !v.ok(kRetaliation)) return 0.f;
    return 0.70f - SwapCost(v, kBattle);
}
bool A_Retaliation(DuelView& v, BotIntentEmitter& e) { return CastIn(v, e, kBattle, kRetaliation, false); }

// ---- damage ----
float S_Execute(DuelView const& v)
{
    if (!MeleeReady(v) || v.foe_hp > 20 || v.rage < 15 || !v.ok(kExecute)) return 0.f;
    return 0.88f - (Stance(v, kDefensive) ? SwapCost(v, kBattle) : 0.f);
}
bool A_Execute(DuelView& v, BotIntentEmitter& e) { return CastIn(v, e, Stance(v, kDefensive) ? kBattle : 0u, kExecute); }

float S_MortalStrike(DuelView const& v)
{
    if (!MeleeReady(v) || v.rage < 30 || !v.ok(kMortalStrike)) return 0.f;
    // The healing cut matters most against the classes that heal themselves.
    bool const healer = v.foe_cls == CLASS_PRIEST || v.foe_cls == CLASS_PALADIN || v.foe_cls == CLASS_DRUID || v.foe_cls == CLASS_SHAMAN;
    // Forever: Mortal Strike cuts healing by 50 % and hits at 150 % since the 15 December tuning: the warrior's main blow.
    return healer ? 0.82f : 0.72f;
}
bool A_MortalStrike(DuelView& v, BotIntentEmitter& e) { return e.cast(kMortalStrike, v.foe.guid); }

// Overpower on cooldown, with a swap to Battle Stance for it (the guides' stance macro).
float S_Overpower(DuelView const& v)
{
    if (!MeleeReady(v) || v.rage < 5 || !v.ok(kOverpower)) return 0.f;
    return 0.68f - SwapCost(v, kBattle);
}
bool A_Overpower(DuelView& v, BotIntentEmitter& e) { return CastIn(v, e, kBattle, kOverpower); }

// Filler: Sunder Armor to 3 stacks on plate and shield wearers.
float S_Sunder(DuelView const& v)
{
    if (!MeleeReady(v) || v.rage < 15 || !v.ok(kSunder)) return 0.f;
    if (v.foe_cls != CLASS_WARRIOR && v.foe_cls != CLASS_PALADIN && v.foe_cls != CLASS_SHAMAN) return 0.f;
    AuraEntry const* a = v.s.find_aura_any_caster(kSunder, v.foe.guid);
    return (!a || a->stacks < 3) ? 0.34f : 0.f;
}
bool A_Sunder(DuelView& v, BotIntentEmitter& e) { return e.cast(kSunder, v.foe.guid); }

// Demoralizing Shout against a melee: less damage taken, in any stance.
float S_DemoShout(DuelView const& v)
{
    if (!v.foe_melee || v.dist > 9.f || v.rage < 10 || v.foe.ap_debuff_ms > 3000 || !v.ok(kDemoShout)) return 0.f;
    return 0.40f;
}
bool A_DemoShout(DuelView&, BotIntentEmitter& e) { return e.cast(kDemoShout); }

float S_Rend(DuelView const& v)
{
    // On a rogue or a druid a bleed keeps it from stealthing again (Vanish, Prowl).
    if ((v.foe_cls != CLASS_ROGUE && v.foe_cls != CLASS_DRUID) || !MeleeReady(v) || v.rage < 10 || !v.ok(kRend) || v.foe_has(kRend) || v.foe.bleed_immune) return 0.f;
    if (Stance(v, kBerserker)) return 0.f;
    return 0.50f - SwapCost(v, kBattle);
}
bool A_Rend(DuelView& v, BotIntentEmitter& e) { return CastIn(v, e, Stance(v, kDefensive) ? kBattle : 0u, kRend); }

// Burst: not into a mage's unused Ice Block or a paladin's unused bubble (the memory of what the opponent spent).
float S_Burst(DuelView const& v)
{
    if (!MeleeReady(v) || v.foe_hp > 60 || v.hp < 40) return 0.f;
    bool const ready = v.ok(kDeathWish) || v.ok(kRecklessness) || v.ok(kSweeping);
    if (!ready) return 0.f;
    float sc = 0.58f;
    if (v.foe_cls == CLASS_MAGE && !v.mem.foe_iceblock_ms && v.foe_hp > 25) sc *= 0.5f;
    if (v.foe_cls == CLASS_PALADIN && !v.mem.foe_shield_ms && v.foe_hp > 25) sc *= 0.5f;
    return sc;
}
bool A_Burst(DuelView& v, BotIntentEmitter& e)
{
    if (v.ok(kDeathWish) && e.cast(kDeathWish)) return true;
    if (v.ok(kRecklessness) && Stance(v, kBerserker) && e.cast(kRecklessness)) return true;
    return false;
}

float S_Bloodrage(DuelView const& v)
{
    if (!v.in_combat || v.rage >= 20 || v.hp < 45 || !v.ok(kBloodrage)) return 0.f;
    return 0.42f;
}
bool A_Bloodrage(DuelView&, BotIntentEmitter& e) { return e.cast(kBloodrage); }

// The opponent is immune (Ice Block, Divine Shield): spend nothing, rage up, wait facing it.
float S_WaitImmune(DuelView const& v) { return v.foe_immune ? 0.90f : 0.f; }
bool A_WaitImmune(DuelView& v, BotIntentEmitter& e)
{
    if (v.rage < 30 && v.ok(kBloodrage)) e.cast(kBloodrage);
    return true;
}

Option<DuelView> const kWarrior[] = {
    { "brain_duel:wait_immune",    Kind::Utility,  false, S_WaitImmune,    A_WaitImmune },
    { "brain_duel:hold_own_fear",  Kind::Control,  false, S_HoldOwnFear,   A_HoldOwnFear },
    { "brain_duel:charge",         Kind::Mobility, false, S_Charge,        A_Charge },
    { "brain_duel:intercept",      Kind::Mobility, false, S_Intercept,     A_Intercept },
    { "brain_duel:pummel",         Kind::Control,  true,  S_Pummel,        A_Pummel },
    { "brain_duel:berserker_rage", Kind::Defense,  true,  S_BerserkerRage, A_BerserkerRage },
    { "brain_duel:intim_shout",    Kind::Control,  true,  S_IntimShout,    A_IntimShout },
    { "brain_duel:hamstring",      Kind::Control,  false, S_Hamstring,     A_Hamstring },
    { "brain_duel:piercing_howl",  Kind::Control,  false, S_PiercingHowl,  A_PiercingHowl },
    { "brain_duel:disarm",         Kind::Defense,  true,  S_Disarm,        A_Disarm },
    { "brain_duel:retaliation",    Kind::Defense,  false, S_Retaliation,   A_Retaliation },
    { "brain_duel:execute",        Kind::Offense,  false, S_Execute,       A_Execute },
    { "brain_duel:mortal_strike",  Kind::Offense,  false, S_MortalStrike,  A_MortalStrike },
    { "brain_duel:overpower",      Kind::Offense,  false, S_Overpower,     A_Overpower },
    { "brain_duel:rend_rogue",     Kind::Offense,  false, S_Rend,          A_Rend },
    { "brain_duel:burst",          Kind::Offense,  false, S_Burst,         A_Burst },
    { "brain_duel:bloodrage",      Kind::Utility,  false, S_Bloodrage,     A_Bloodrage },
    { "brain_duel:demo_shout",     Kind::Defense,  false, S_DemoShout,     A_DemoShout },
    { "brain_duel:sunder",         Kind::Offense,  false, S_Sunder,        A_Sunder },
};

} // namespace

std::span<Option<DuelView> const> DuelOptionsClassicWarrior() { return kWarrior; }

} // namespace Playerbot::Brain
