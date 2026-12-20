#include "ChannelDeals.h"

#include "BotAI.h"
#include "BotIntent.h"
#include "BotIntentEmitter.h"
#include "BotRegistry.h"
#include "ChannelTalk.h"
#include "DealTalk.h"
#include "../Api/BotTrade.h"
#include "../Api/BotTradeShop.h"
#include "../Fleet/BotPool.h"
#include "../Fleet/OwnerRegistry.h"
#include "../Services.h"
#include "../Threading/IntentQueue.h"

#include "Creature.h"
#include "DB2Stores.h"
#include "GameTime.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "Random.h"
#include "StringFormat.h"
#include "TradeData.h"
#include "TradePackets.h"
#include "World.h"
#include "WorldSession.h"

#include <algorithm>
#include <cmath>
#include <map>
#include <mutex>
#include <unordered_map>
#include <vector>

namespace Playerbot::V2::ChannelDeals
{

namespace
{

namespace DT = DealTalk;
namespace CT = ChannelTalk;

constexpr uint32 kListingLifeMs = 30u * 60000u;   // a post is good for half an hour
constexpr uint32 kDealIdleMs = 6u * 60000u;       // a deal nobody speaks to for 6 min is over (agreed: 10 min)
constexpr uint32 kAgreedLifeMs = 10u * 60000u;
constexpr uint32 kSoldMemoryMs = 2u * 3600000u;   // a stack sold to another bot is not posted again for two hours
constexpr float kWalkReach = 450.0f;              // the bot walks over to a buyer this close (a capital end to end)
constexpr float kTradeReach = 8.0f;

// ---- posts (any thread) ----

struct Listing
{
    bool selling = true;
    uint32 entry = 0;
    uint32 count = 0;
    uint64 price = 0;   // selling: for the whole stack; buying: for one
    uint8 channel = 2;
    uint32 ms = 0;
};

std::mutex g_list_mtx;
std::unordered_map<BotId, Listing> g_listings;
std::unordered_map<uint64, uint32> g_sold;   // (bot << 32 | entry) -> when

// A bot-to-bot answer to a post, due at `due_ms` (step 0: someone answers; step 1: the poster closes it).
struct Exchange
{
    BotId poster = 0;
    BotId other = 0;
    Listing l;
    uint8 step = 0;
    uint32 due_ms = 0;
    uint64 unit = 0;     // WTB: the price the other bot asks for one
    uint32 have = 0;     // WTB: how many it has
};
std::vector<Exchange> g_exchanges;   // g_list_mtx

bool Elapsed(uint32 now, uint32 then, uint32 gap) { return then == 0 || now - then >= gap; }

// ---- deals with real players (world thread) ----

enum class Meet : uint8 { None, BotComes, PlayerComes };

struct Deal
{
    BotId bot = 0;
    ObjectGuid player;
    bool bot_sells = true;
    uint32 entry = 0;
    uint32 count = 0;
    DT::Haggle h;
    bool quoted = false;
    bool per_unit = false;   // buying before the count is known: h is for one
    uint64 agreed = 0;
    uint32 last_ms = 0;
    Meet meet = Meet::None;
    uint32 meet_ms = 0, move_ms = 0, trade_ms = 0;
    uint8 trade_tries = 0;
    uint32 had = 0;           // the bot's count of the item when the deal was made
    float tx = 0, ty = 0;     // where the bot last walked to
};

std::map<std::pair<BotId, uint64>, Deal> g_deals;

uint64 PlayerKey(Player const* p) { return p->GetGUID().GetCounter(); }

Player* FindPlayer(ObjectGuid g) { return ObjectAccessor::FindConnectedPlayer(g); }
Player* FindBot(BotId id) { return ObjectAccessor::FindConnectedPlayer(ObjectGuid::Create<HighGuid::Player>(uint64(id))); }

// A free world bot: on the registry, no owner, no group, out of instances and battlegrounds, not a test character.
bool FreeWorldBot(Player* p)
{
    if (!p || !p->IsInWorld() || !p->IsAlive() || p->GetGroup() || p->InBattleground() || p->InArena() || p->IsBeingTeleported())
        return false;
    BotId const id = p->GetGUID().GetCounter();
    if (!Services::Registry().has(id) || Services::Owners().GetOwner(id).account_id || ::Playerbot::Pool::IsScenarioBot(id))
        return false;
    Map const* m = p->GetMap();
    return m && !m->Instanceable();
}

bool RealPlayer(Player const* p)
{
    return p && p->GetSession() && !p->GetSession()->IsBot();
}

LocaleConstant LocaleOf(Player const* p)
{
    return p && p->GetSession() ? p->GetSession()->GetSessionDbcLocale() : sWorld->GetDefaultDbcLocale();
}

std::string ItemName(uint32 entry, LocaleConstant loc)
{
    ItemTemplate const* t = sObjectMgr->GetItemTemplate(entry);
    return t ? std::string(t->GetName(loc)) : std::string("?");
}

std::string Link(uint32 entry, LocaleConstant loc, uint32 level)
{
    ItemTemplate const* t = sObjectMgr->GetItemTemplate(entry);
    if (!t)
        return "?";
    uint32 const quality = std::min<uint32>(t->GetQuality(), MAX_ITEM_QUALITY - 1);
    return Trinity::StringFormat("|cnIQ{}:|Hitem:{}::::::::{}::::::::::|h[{}]|h|r", quality, entry, level, t->GetName(loc));
}

std::string Money(uint64 copper) { return ::Playerbot::BotTrade::FormatMoney(copper); }

uint32 TypingMs(std::string const& text) { return 1500u + std::min<uint32>(uint32(text.size()) * 45u, 4500u) + urand(0, 1500); }

void Tell(BotId bot, Player* to, std::string english, uint32 extra_ms = 0)
{
    if (!to || english.empty())
        return;
    TC_LOG_INFO("playerbot.v2", "[deal] bot {} -> {}: {}", uint64(bot), to->GetName(), english);
    Intent it{};
    it.bot_id = bot;
    uint32 const when = GameTime::GetGameTimeMS() + TypingMs(english) + extra_ms;
    it.body = ChatIntent{ WhisperIntent{ to->GetName(), std::move(english) } };
    it.defer_until_ms = when ? when : 1u;
    Services::Intents(bot).push(std::move(it));
}

void PostLine(BotId bot, uint8 channel, std::string text, uint32 extra_ms = 0)
{
    if (text.empty())
        return;
    TC_LOG_INFO("playerbot.v2", "[deal] bot {} posts in {}: {}", uint64(bot), channel == 2 ? "Trade" : "General", text);
    Intent it{};
    it.bot_id = bot;
    uint32 const when = GameTime::GetGameTimeMS() + TypingMs(text) + extra_ms;
    it.body = ChatIntent{ ChannelChatIntent{ channel, std::move(text) } };
    it.defer_until_ms = when ? when : 1u;
    Services::Intents(bot).push(std::move(it));
}

template <class... Lines>
std::string Pick(Lines&&... lines)
{
    std::string const all[] = { std::string(std::forward<Lines>(lines))... };
    return all[urand(0, uint32(sizeof...(Lines)) - 1)];
}

std::string AreaNameOf(uint32 area_id, LocaleConstant loc)
{
    AreaTableEntry const* a = sAreaTableStore.LookupEntry(area_id);
    if (!a)
        return {};
    char const* n = a->AreaName[loc];
    if (!n || !*n)
        n = a->AreaName[LOCALE_enUS];
    return n ? std::string(n) : std::string();
}

uint32 ZoneOfArea(uint32 area_id)
{
    AreaTableEntry const* a = sAreaTableStore.LookupEntry(area_id);
    for (int depth = 0; a && a->ParentAreaID && depth < 4; ++depth)
        if (AreaTableEntry const* up = sAreaTableStore.LookupEntry(a->ParentAreaID))
            a = up;
        else
            break;
    return a ? a->ID : area_id;
}

// "i'm at Trade District in Stormwind City" in English, the place names in the reader's language.
std::string WhereLine(Player* bot, Player* reader)
{
    LocaleConstant const loc = LocaleOf(reader);
    std::string const area = AreaNameOf(bot->GetAreaId(), loc);
    std::string const zone = AreaNameOf(bot->GetZoneId(), loc);
    if (!area.empty() && !zone.empty() && area != zone)
        return Trinity::StringFormat("i'm at {} in {}", area, zone);
    return Trinity::StringFormat("i'm in {}", zone.empty() ? area : zone);
}

bool CanWalkTo(Player* bot, Player* to)
{
    return bot->GetMap() == to->GetMap() && bot->GetDistance(to) <= kWalkReach && !bot->IsInCombat() && !bot->IsInFlight()
        && !bot->GetTransport();
}

BotAI* AiOf(BotId id) { return Services::Registry().ai(id); }

// A movement order through the bot's own emitter (as the Bridge's actions do), so it is numbered like the bot's own intents.
template <class T>
bool PushMove(BotId id, T body)
{
    IntentQueue* q = Services::Registry().intents(id);
    IntentId* next = Services::Registry().next_intent_id(id);
    if (!q || !next)
        return false;
    BotIntentEmitter emit(q, id, /*source*/ 0, next);
    return emit.emit(std::move(body));
}

void HoldStill(BotId id, uint32 now_ms, uint32 ttl_ms)
{
    if (BotAI* ai = AiOf(id))
        ai->enter_manual(BotAI::OwnerCommand::Stay, ObjectGuid::Empty, now_ms, ttl_ms);
}

void Release(BotId id)
{
    if (BotAI* ai = AiOf(id))
        if (ai->owner_command() == BotAI::OwnerCommand::Stay)
            ai->exit_manual();
}

// Walks `bot` to a spot 2.5 yd from `to`, on his side.
void WalkTo(Deal& d, Player* bot, Player* to, uint32 now_ms)
{
    float const ang = to->GetAbsoluteAngle(bot);
    float const x = to->GetPositionX() + std::cos(ang) * 2.5f;
    float const y = to->GetPositionY() + std::sin(ang) * 2.5f;
    float const z = to->GetPositionZ();
    PushMove(d.bot, MoveToIntent{ x, y, z, true });
    HoldStill(d.bot, now_ms, 120000);
    d.tx = x;
    d.ty = y;
    d.move_ms = now_ms;
}

bool OpenTrade(Player* bot, Player* with)
{
    if (bot->GetTradeData() || with->GetTradeData() || !bot->GetSession())
        return false;
    WorldPacket packet(CMSG_INITIATE_TRADE);
    WorldPackets::Trade::InitiateTrade init(std::move(packet));
    init.Guid = with->GetGUID();
    bot->GetSession()->HandleInitiateTradeOpcode(init);
    return bot->GetTradeData() != nullptr;
}

// The stack the bot sells: one of `entry` in its bags it may trade, `count` of them when it has that stack, else its biggest.
Item* StackOf(Player* bot, uint32 entry, uint32 count)
{
    Item* best = nullptr;
    for (Item* it : bot->GetItemListByEntry(entry, false))
    {
        if (!it || it->IsNotEmptyBag() || !it->CanBeTraded(false, true))
            continue;
        if (it->GetCount() == count)
            return it;
        if (!best || it->GetCount() > best->GetCount())
            best = it;
    }
    return best;
}

uint64 FairUnit(Player* viewer, uint32 entry)
{
    std::vector<uint64> const p = ::Playerbot::TradeShop::UnitPrices(viewer, { entry });
    return p.empty() ? 0 : p.front();
}

// The deal is made: the trade code learns the price, the bot says where it is and comes over (or waits).
void Agree(Deal& d, Player* bot, Player* player, uint64 price, uint32 now_ms)
{
    d.agreed = price;
    d.last_ms = now_ms;
    d.had = bot->GetItemCount(d.entry);
    if (d.bot_sells)
    {
        Item* stack = StackOf(bot, d.entry, d.count);
        if (!stack)
        {
            Tell(d.bot, player, "sorry, i no longer have that one");
            d.agreed = 0;
            return;
        }
        ::Playerbot::TradeShop::Offer o;
        o.entry = d.entry;
        o.count = stack->GetCount();
        o.price = price;
        o.item = stack->GetGUID();
        o.name = ItemName(d.entry, DEFAULT_LOCALE);
        d.count = o.count;
        ::Playerbot::TradeShop::StoreList(bot, player, { o });
        ::Playerbot::TradeShop::Offer placed;
        ::Playerbot::TradeShop::PlaceOrder(bot, player, 0, placed);
    }
    else
        ::Playerbot::TradeShop::StoreWanted(bot, player, d.entry, d.count, price);

    if (CanWalkTo(bot, player))
    {
        d.meet = Meet::BotComes;
        d.meet_ms = now_ms;
        Tell(d.bot, player, Trinity::StringFormat("deal, {}. {}, i'm coming to you", Money(price), WhereLine(bot, player)));
        WalkTo(d, bot, player, now_ms);
    }
    else
    {
        d.meet = Meet::PlayerComes;
        d.meet_ms = now_ms;
        HoldStill(d.bot, now_ms, kAgreedLifeMs);
        Tell(d.bot, player, Trinity::StringFormat("deal, {}. {}, come find me and i'll open the trade", Money(price), WhereLine(bot, player)));
    }
    TC_LOG_INFO("playerbot.v2", "[deal] {} and {} agree: {} {} x{} for {}", bot->GetName(), player->GetName(), d.bot_sells ? "sells" : "buys",
                d.entry, d.count, price);
}

void QuoteSale(Deal& d, Player* bot, Player* player)
{
    std::string const link = Link(d.entry, LocaleOf(player), bot->GetLevel());
    d.quoted = true;
    if (d.count > 1)
        Tell(d.bot, player, Pick(Trinity::StringFormat("still have {} x{}, {} for the lot. interested?", link, d.count, Money(d.h.quote)),
                                 Trinity::StringFormat("yep, {} x{} for {}. want it?", link, d.count, Money(d.h.quote))));
    else
        Tell(d.bot, player, Pick(Trinity::StringFormat("still have {}, {}. interested?", link, Money(d.h.quote)),
                                 Trinity::StringFormat("yep, {} for {}. want it?", link, Money(d.h.quote))));
}

void AskCount(Deal& d, Player* bot, Player* player)
{
    d.quoted = true;
    Tell(d.bot, player, Pick(Trinity::StringFormat("nice, how many do you have? i pay {} each", Money(d.h.quote)),
                             Trinity::StringFormat("cool, how many? {} each from me", Money(d.h.quote))));
    (void)bot;
}

// The bot answers the player's price.
void Haggle(Deal& d, Player* bot, Player* player, uint64 offer, uint32 now_ms)
{
    DT::Answer const a = d.bot_sells ? DT::SellerAnswer(d.h, offer) : DT::BuyerAnswer(d.h, offer);
    switch (a.v)
    {
        case DT::Verdict::Accept:
            Agree(d, bot, player, a.price, now_ms);
            return;
        case DT::Verdict::Counter:
            Tell(d.bot, player, d.bot_sells
                ? Pick(Trinity::StringFormat("{} is too low. i can do {}", Money(offer), Money(a.price)),
                       Trinity::StringFormat("meet me halfway, {}?", Money(a.price)))
                : Pick(Trinity::StringFormat("{} is too much for me. {}?", Money(offer), Money(a.price)),
                       Trinity::StringFormat("meet me halfway, {}?", Money(a.price))));
            break;
        case DT::Verdict::Final:
            Tell(d.bot, player, d.bot_sells ? Trinity::StringFormat("{} is my last price", Money(a.price))
                                            : Trinity::StringFormat("{}, i can't go higher", Money(a.price)));
            break;
        case DT::Verdict::Insult:
            Tell(d.bot, player, d.bot_sells ? Trinity::StringFormat("lol no. {}, not less", Money(a.price))
                                            : Trinity::StringFormat("lol, {}? way too much for me", Money(offer)));
            break;
    }
    d.quoted = true;
}

// Whether the line names a price for one ("2pa l'unité", "each").
bool PerUnitWords(std::string const& norm)
{
    return DT::HasAny(norm, { "l unite", "unite", "la piece", "piece", "chacun", "chacune", "chaque", "each", "ea", "per", "pc" });
}

Deal* FindDeal(BotId bot, Player const* player)
{
    auto it = g_deals.find({ bot, PlayerKey(player) });
    return it == g_deals.end() ? nullptr : &it->second;
}

void EndDeal(BotId bot, uint64 player)
{
    auto it = g_deals.find({ bot, player });
    if (it == g_deals.end())
        return;
    Release(bot);
    g_deals.erase(it);
}

// A sell deal from what the bot has: the listing's stack at the listing's price, or any stack of `entry` at its fair price.
bool NewSale(Deal& d, Player* bot, uint32 entry, uint32 count, uint64 price)
{
    Item* stack = StackOf(bot, entry, count);
    if (!stack)
        return false;
    uint32 const have = stack->GetCount();
    if (!price || !count)
    {
        uint64 const unit = FairUnit(bot, entry);
        if (!unit)
            return false;
        price = DT::RoundPrice(unit * have);
    }
    else if (have != count)
        price = DT::RoundPrice(price * have / std::max<uint32>(count, 1));
    d.bot_sells = true;
    d.entry = entry;
    d.count = have;
    d.h = DT::Haggle{ price, DT::RoundPrice(price * DT::SellerFloorPct(d.bot) / 100), 0 };
    d.h.limit = std::min(d.h.limit, price);
    return true;
}

bool NewPurchase(Deal& d, Player* bot, uint32 entry, uint64 unit_offer)
{
    uint64 const fair = FairUnit(bot, entry);
    if (!fair)
        return false;
    uint64 const open = unit_offer ? unit_offer : std::max<uint64>(1, DT::RoundPrice(fair * 85 / 100));
    uint64 const ceiling = std::max<uint64>(open, fair * DT::BuyerCeilingPct(d.bot) / 100);
    d.bot_sells = false;
    d.entry = entry;
    d.count = 0;
    d.per_unit = true;
    d.h = DT::Haggle{ open, ceiling, 0 };
    return true;
}

// Buying, the count is now known: the haggle moves from one to the whole lot (never above what the bot can pay).
void SetCount(Deal& d, Player* bot, uint32 count)
{
    if (!count || !d.per_unit)
        return;
    d.count = count;
    d.per_unit = false;
    uint64 const purse = bot->GetMoney();
    d.h.quote = std::min<uint64>(d.h.quote * count, purse);
    d.h.limit = std::min<uint64>(d.h.limit * count, purse);
    d.h.rounds = 0;
}

void Location(Deal& d, Player* bot, Player* player, uint32 intents, uint32 now_ms)
{
    if (intents & DT::kOnMyWay)
    {
        d.meet = Meet::PlayerComes;
        d.meet_ms = now_ms;
        HoldStill(d.bot, now_ms, kAgreedLifeMs);
        Tell(d.bot, player, Pick(std::string("ok, i'll wait here"), std::string("ok, i'm not moving")));
        return;
    }
    if (CanWalkTo(bot, player))
    {
        d.meet = Meet::BotComes;
        d.meet_ms = now_ms;
        Tell(d.bot, player, WhereLine(bot, player) + ", i'm coming to you");
        WalkTo(d, bot, player, now_ms);
        return;
    }
    d.meet = Meet::PlayerComes;
    d.meet_ms = now_ms;
    HoldStill(d.bot, now_ms, kAgreedLifeMs);
    Tell(d.bot, player, WhereLine(bot, player) + ", come find me there");
}

// One whisper inside a deal.
void Converse(Deal& d, Player* bot, Player* player, std::string const& msg, uint32 now_ms)
{
    d.last_ms = now_ms;
    std::string const norm = DT::Norm(msg);
    uint32 const intents = DT::Classify(msg);
    uint64 const money = DT::ParseMoney(msg, DT::BareUnitFor(d.h.quote));

    if ((intents & DT::kRefuse) && !money)
    {
        Tell(d.bot, player, Pick(std::string("no worries, have fun"), std::string("ok, too bad. see you around")));
        EndDeal(d.bot, PlayerKey(player));
        return;
    }

    if (d.agreed)
    {
        if (intents & (DT::kWhere | DT::kComeHere | DT::kOnMyWay))
            Location(d, bot, player, intents, now_ms);
        else if (intents & DT::kThanks)
            Tell(d.bot, player, "you're welcome");
        else if (money && money != d.agreed)
            Tell(d.bot, player, Trinity::StringFormat("we said {}, open the trade when you're here", Money(d.agreed)));
        else
            Tell(d.bot, player, Trinity::StringFormat("we said {}. {}", Money(d.agreed), WhereLine(bot, player)));
        return;
    }

    if (!d.bot_sells && d.per_unit)
    {
        uint32 const count = DT::ParseCount(msg);
        if (count)
        {
            SetCount(d, bot, count);
            if (money)
            {
                uint64 const total = PerUnitWords(norm) ? money * count : money;
                Haggle(d, bot, player, total, now_ms);
                return;
            }
            Tell(d.bot, player, Trinity::StringFormat("{} for {} then, ok?", count, Money(d.h.quote)));
            d.quoted = true;
            return;
        }
        if (money)
        {
            // a price for one before the count: haggle on one, the count comes later
            DT::Answer const a = DT::BuyerAnswer(d.h, money);
            if (a.v == DT::Verdict::Accept)
            {
                d.h.quote = a.price;
                Tell(d.bot, player, Trinity::StringFormat("ok, {} each. how many do you have?", Money(a.price)));
            }
            else
                Tell(d.bot, player, Trinity::StringFormat("{} each is too much, {} each?", Money(money), Money(a.price)));
            return;
        }
        AskCount(d, bot, player);
        return;
    }

    if (money)
    {
        Haggle(d, bot, player, d.bot_sells || !PerUnitWords(norm) ? money : money * std::max<uint32>(d.count, 1), now_ms);
        return;
    }
    if ((intents & DT::kAccept) && d.quoted)
    {
        Agree(d, bot, player, d.h.quote, now_ms);
        return;
    }
    if (intents & (DT::kWhere | DT::kComeHere | DT::kOnMyWay))
    {
        if (!d.quoted && d.bot_sells)
            QuoteSale(d, bot, player);
        Location(d, bot, player, intents, now_ms);
        return;
    }
    if (d.bot_sells)
        QuoteSale(d, bot, player);
    else
        Tell(d.bot, player, Trinity::StringFormat("{} for {}, ok?", Link(d.entry, LocaleOf(player), bot->GetLevel()), Money(d.h.quote)));
}

// ---- the bots' own posts answered by other bots ----

// A free world bot of `team` that reads `channel` where the poster is: in a city for Trade, in the poster's zone for General.
template <class Fits>
Player* PickReader(BotId poster, uint32 team, uint8 channel, uint32 zone, uint32 max_checked, Fits fits)
{
    std::vector<BotId> ids;
    Services::Registry().for_each([&](BotId id, BotRegistryEntry const&) { if (id != poster) ids.push_back(id); });
    for (std::size_t i = ids.size(); i > 1; --i)
        std::swap(ids[i - 1], ids[urand(0, uint32(i - 1))]);
    uint32 checked = 0;
    for (BotId id : ids)
    {
        Player* p = FindBot(id);
        if (!FreeWorldBot(p) || p->IsInCombat() || uint32(p->GetTeam()) != team)
            continue;
        AreaTableEntry const* z = sAreaTableStore.LookupEntry(p->GetZoneId());
        if (!z || z->GetFlags().HasFlag(AreaFlags::NoChatChannels))
            continue;
        if (channel == 2 ? !z->GetFlags().HasFlag(AreaFlags::AllowTradeChannel) : p->GetZoneId() != zone)
            continue;
        if (++checked > max_checked)
            break;
        if (fits(p))
            return p;
    }
    return nullptr;
}

void RunExchanges(uint32 now_ms)
{
    std::vector<Exchange> due;
    {
        std::lock_guard<std::mutex> lk(g_list_mtx);
        for (auto it = g_exchanges.begin(); it != g_exchanges.end();)
        {
            if (int32(now_ms - it->due_ms) >= 0)
            {
                due.push_back(*it);
                it = g_exchanges.erase(it);
            }
            else
                ++it;
        }
    }
    std::vector<Exchange> next;
    for (Exchange& e : due)
    {
        Player* poster = FindBot(e.poster);
        if (!FreeWorldBot(poster) || now_ms - e.due_ms > 60000)
            continue;
        LocaleConstant const loc = sWorld->GetDefaultDbcLocale();
        std::string const link = Link(e.l.entry, loc, poster->GetLevel());
        std::string const name = poster->GetName();
        if (e.step == 0)
        {
            if (e.l.selling)
            {
                if (poster->GetItemCount(e.l.entry) == 0)
                    continue;
                Player* other = PickReader(e.poster, uint32(poster->GetTeam()), e.l.channel, poster->GetZoneId(), 12,
                                           [](Player* p) { return p->GetMoney() > 0; });
                if (!other)
                    continue;
                PostLine(other->GetGUID().GetCounter(), e.l.channel, Pick(Trinity::StringFormat("{} pst", name),
                                                                          Trinity::StringFormat("{}, still have it? pst", name),
                                                                          Trinity::StringFormat("i'll take it {}, pst", name)));
                e.other = other->GetGUID().GetCounter();
                e.step = 1;
                e.due_ms = now_ms + urand(25000, 45000);
                next.push_back(e);
            }
            else
            {
                Player* other = PickReader(e.poster, uint32(poster->GetTeam()), e.l.channel, poster->GetZoneId(), 30,
                                           [&](Player* p) { return p->GetItemCount(e.l.entry) > 0 && !RecentlySold(p->GetGUID().GetCounter(), e.l.entry); });
                if (!other)
                    continue;   // nobody has it: nobody answers
                uint32 const have = other->GetItemCount(e.l.entry);
                uint64 const fair = std::max<uint64>(1, FairUnit(other, e.l.entry));
                uint64 const unit = DT::RoundPrice(fair * urand(85, 135) / 100);
                PostLine(other->GetGUID().GetCounter(), e.l.channel,
                         Pick(Trinity::StringFormat("{}, i have {}, {} each, pst", name, have, Money(unit)),
                              Trinity::StringFormat("got {} {}, {} each if you want, {}", have, link, Money(unit), name)));
                e.other = other->GetGUID().GetCounter();
                e.unit = unit;
                e.have = have;
                e.step = 1;
                e.due_ms = now_ms + urand(15000, 30000);
                next.push_back(e);
            }
            continue;
        }
        // step 1: the poster closes it
        Player* other = FindBot(e.other);
        std::string const other_name = other ? other->GetName() : std::string();
        if (e.l.selling)
        {
            PostLine(e.poster, e.l.channel, Pick(std::string("sold, ty"), std::string("sold, thanks all"),
                                                 Trinity::StringFormat("sold to {}, ty", other_name.empty() ? std::string("someone") : other_name)));
            std::lock_guard<std::mutex> lk(g_list_mtx);
            g_sold[(uint64(e.poster) << 32) | e.l.entry] = now_ms ? now_ms : 1u;
            g_listings.erase(e.poster);
        }
        else if (!other_name.empty())
        {
            uint64 const fair = std::max<uint64>(1, FairUnit(poster, e.l.entry));
            if (e.unit <= fair * 120 / 100)
                PostLine(e.poster, e.l.channel, Pick(Trinity::StringFormat("ok {}, pst", other_name),
                                                     Trinity::StringFormat("deal {}, coming", other_name)));
            else
                PostLine(e.poster, e.l.channel, Pick(Trinity::StringFormat("too pricey {}, thanks anyway", other_name),
                                                     Trinity::StringFormat("{} each? no thanks {}", Money(e.unit), other_name)));
        }
    }
    if (!next.empty())
    {
        std::lock_guard<std::mutex> lk(g_list_mtx);
        for (Exchange& e : next)
            g_exchanges.push_back(std::move(e));
    }
}

// ---- where is ----

struct ServiceWords { std::vector<std::string_view> words; uint64 flag; };

uint64 ServiceFlagOf(std::string const& norm)
{
    static ServiceWords const kServices[] = {
        { { "maitre de vol", "maitre des vols", "maitre de vols", "maitre des griffons", "maitre griffon", "griffon", "griffons",
            "hippogriffe", "hippogriffes", "vol", "vols", "flight master", "flight", "fm", "chauve souris", "coursier du vent",
            "wyverne", "wyvern", "maitre des transports", "transports", "taxi" }, UNIT_NPC_FLAG_FLIGHTMASTER },
        { { "banque", "banquier", "banquiere", "bank", "banker" }, UNIT_NPC_FLAG_BANKER },
        { { "hotel des ventes", "hv", "commissaire priseur", "commissaire", "ah", "auction", "auction house", "encheres" }, UNIT_NPC_FLAG_AUCTIONEER },
        { { "auberge", "aubergiste", "taverne", "inn", "innkeeper", "pierre de foyer" }, UNIT_NPC_FLAG_INNKEEPER },
        { { "reparer", "reparation", "reparations", "repair", "armurier", "forgeron" }, UNIT_NPC_FLAG_REPAIR },
        { { "ecurie", "ecuries", "maitre des ecuries", "stable", "stable master" }, UNIT_NPC_FLAG_STABLEMASTER },
        { { "entraineur", "entraineuse", "trainer", "maitre", "formateur", "apprendre" }, UNIT_NPC_FLAG_TRAINER },
        { { "vendeur", "marchand", "marchande", "vendor", "boutique", "magasin" }, UNIT_NPC_FLAG_VENDOR },
    };
    for (ServiceWords const& s : kServices)
        for (std::string_view w : s.words)
            if (DT::Has(norm, w))
                return s.flag;
    return 0;
}

bool StopWord(std::string const& w)
{
    static std::string_view const kStop[] = {
        "ou", "est", "sont", "trouve", "trouver", "comment", "aller", "quelqu", "sait", "savez", "vous", "les", "des", "dans", "pour",
        "avec", "trouver", "where", "is", "the", "find", "can", "anyone", "know", "how", "get", "to", "qui", "quel", "quelle", "cette",
        "ville", "zone", "ici", "here", "this", "that", "around", "near", "pres", "cherche", "recherche", "svp", "merci", "please",
        "aide", "help", "entraineur", "entraineuse", "trainer", "maitre", "vendeur", "marchand", "pnj", "npc", "qqn", "personne",
        "aussi", "encore", "bien", "tout", "toute", "plus", "moins", "faut", "peut", "veux", "dois", "suis",
    };
    for (std::string_view s : kStop)
        if (w == s)
            return true;
    return false;
}

std::vector<std::string> SplitWords(std::string const& norm)
{
    std::vector<std::string> out;
    std::string cur;
    for (char c : norm + " ")
    {
        if (c == ' ')
        {
            if (!cur.empty())
                out.push_back(cur);
            cur.clear();
        }
        else
            cur += c;
    }
    return out;
}

} // namespace

// ---- public ----

void NoteListing(BotId bot, bool selling, uint32 entry, uint32 count, uint64 price, uint8 channel_id)
{
    if (!bot || !entry)
        return;
    uint32 const now = GameTime::GetGameTimeMS();
    std::lock_guard<std::mutex> lk(g_list_mtx);
    if (g_listings.size() > 4096)
        g_listings.clear();
    Listing l{ selling, entry, std::max<uint32>(count, 1), price, uint8(channel_id == 2 ? 2 : 1), now ? now : 1u };
    g_listings[bot] = l;
    // another bot answers now and then: a WTS gets a "pst" two times in five, a WTB an offer from a bot that has it three in five
    if (g_exchanges.size() < 24 && urand(0, 99) < (selling ? 40u : 60u))
        g_exchanges.push_back(Exchange{ bot, 0, l, 0, now + urand(15000, 45000) });
}

bool RecentlySold(BotId bot, uint32 entry)
{
    uint32 const now = GameTime::GetGameTimeMS();
    std::lock_guard<std::mutex> lk(g_list_mtx);
    auto it = g_sold.find((uint64(bot) << 32) | entry);
    if (it == g_sold.end())
        return false;
    if (now - it->second > kSoldMemoryMs)
    {
        g_sold.erase(it);
        return false;
    }
    return true;
}

std::string SellLine(std::string const& link, uint32 count, uint64 price, uint32 seed)
{
    std::string const m = Money(price);
    if (count > 1)
    {
        switch (seed % 4)
        {
            case 0: return Trinity::StringFormat("WTS {} x{}, {} the lot, pst", link, count, m);
            case 1: return Trinity::StringFormat("selling {} x{} for {}, whisper me", link, count, m);
            case 2: return Trinity::StringFormat("WTS {} x{} {}, cheaper than the AH", link, count, m);
            default: return Trinity::StringFormat("{} x{} for {}, pst if you want it", link, count, m);
        }
    }
    switch (seed % 3)
    {
        case 0: return Trinity::StringFormat("WTS {}, {}, pst", link, m);
        case 1: return Trinity::StringFormat("selling {} for {}, whisper me", link, m);
        default: return Trinity::StringFormat("{} for {}, pst if you want it", link, m);
    }
}

std::string BuyLine(std::string const& link, uint64 unit_price, uint32 seed)
{
    switch (seed % 4)
    {
        case 0: return Trinity::StringFormat("WTB {}, pst", link);
        case 1: return Trinity::StringFormat("buying {}, paying {} each, pst", link, Money(unit_price));
        case 2: return Trinity::StringFormat("anyone selling {}? pst", link);
        default: return Trinity::StringFormat("WTB {}, {} each, whisper me", link, Money(unit_price));
    }
}

bool OnWhisper(Player* sender, Player* bot, std::string const& msg)
{
    if (!RealPlayer(sender) || !bot || msg.empty() || !FreeWorldBot(bot))
        return false;
    uint32 const now = GameTime::GetGameTimeMS();
    BotId const id = bot->GetGUID().GetCounter();

    if (Deal* d = FindDeal(id, sender))
    {
        if (!Elapsed(now, d->last_ms, d->agreed ? kAgreedLifeMs : kDealIdleMs))
        {
            Converse(*d, bot, sender, msg, now);
            return true;
        }
        EndDeal(id, PlayerKey(sender));
    }

    uint32 const intents = DT::Classify(msg);
    uint32 link_entry = 0;
    std::string link_name;
    CT::StripLinks(msg, link_entry, link_name);

    Listing l;
    bool has_listing = false;
    {
        std::lock_guard<std::mutex> lk(g_list_mtx);
        auto it = g_listings.find(id);
        if (it != g_listings.end() && !Elapsed(now, it->second.ms, kListingLifeMs))
        {
            l = it->second;
            has_listing = true;
        }
    }

    Deal d;
    d.bot = id;
    d.player = sender->GetGUID();
    d.last_ms = now;
    bool started = false;
    bool const about_listing = has_listing && (!link_entry || link_entry == l.entry);
    // a deal starts on a word about buying or selling, a price or the item's link; "ok", "t'es où ?" or "viens" alone start
    // none (a player chatting with a bot that posted a WTS an hour ago got its sales pitch)
    uint32 const deal_words = l.selling ? uint32(DT::kInterest) : uint32(DT::kInterest | DT::kHaveIt);
    if (about_listing && ((intents & deal_words) || DT::ParseMoney(msg, DT::BareUnitFor(l.price)) || link_entry))
    {
        if (l.selling)
        {
            if (RecentlySold(id, l.entry) || !NewSale(d, bot, l.entry, l.count, l.price))
            {
                Tell(id, sender, "sorry, already sold it");
                return true;
            }
        }
        else if (!NewPurchase(d, bot, l.entry, l.price))
            return false;
        started = true;
    }
    else if (link_entry && (intents & (DT::kInterest | DT::kAccept)) && bot->GetItemCount(link_entry) > 0)
        started = NewSale(d, bot, link_entry, 0, 0);   // he asks about something the bot has, without a post
    if (!started)
        return false;

    auto [it, fresh] = g_deals.emplace(std::make_pair(id, PlayerKey(sender)), d);
    if (!fresh)
        it->second = d;
    Deal& deal = it->second;
    TC_LOG_INFO("playerbot.v2", "[deal] {} whispers {} about {} {}: \"{}\"", sender->GetName(), bot->GetName(),
                deal.bot_sells ? "its sale of" : "its want of", deal.entry, msg);
    if (!deal.bot_sells)
    {
        // "j'en ai 20", "j'en ai 20 pour 3po": the count and the price may come at once
        uint32 const count = DT::ParseCount(msg);
        uint64 const money = DT::ParseMoney(msg, DT::BareUnitFor(deal.h.quote));
        if (count)
        {
            SetCount(deal, bot, count);
            if (money)
                Haggle(deal, bot, sender, PerUnitWords(DT::Norm(msg)) ? money * count : money, now);
            else
            {
                deal.quoted = true;
                Tell(id, sender, Trinity::StringFormat("{} {} for {}, ok?", count, Link(deal.entry, LocaleOf(sender), bot->GetLevel()),
                                                       Money(deal.h.quote)));
            }
            return true;
        }
        AskCount(deal, bot, sender);
        return true;
    }
    Converse(deal, bot, sender, msg, now);
    return true;
}

bool OnPlayerWantsToBuy(Player* sender, uint32 zone, bool trade_channel, uint32 entry, std::string const& name)
{
    if (!RealPlayer(sender))
        return false;
    uint32 const now = GameTime::GetGameTimeMS();
    std::string const want = DT::FoldFrench(name);
    ::Playerbot::TradeShop::Offer found;
    Player* seller = PickReader(0, uint32(sender->GetTeam()), trade_channel ? 2 : 1, zone, 30, [&](Player* p)
    {
        if (p == sender)
            return false;
        for (::Playerbot::TradeShop::Offer const& o : ::Playerbot::TradeShop::BuildOffers(p, 30))
        {
            bool const match = entry ? o.entry == entry
                                     : (want.size() >= 3 && (DT::FoldFrench(CT::Lower(o.name)).find(want) != std::string::npos
                                                            || DT::FoldFrench(CT::Lower(ItemName(o.entry, LocaleOf(sender)))).find(want) != std::string::npos));
            if (match)
            {
                found = o;
                return true;
            }
        }
        return false;
    });
    if (!seller)
        return false;
    BotId const id = seller->GetGUID().GetCounter();
    Deal d;
    d.bot = id;
    d.player = sender->GetGUID();
    d.last_ms = now;
    if (!NewSale(d, seller, found.entry, found.count, found.price))
        return false;
    auto [it, fresh] = g_deals.emplace(std::make_pair(id, PlayerKey(sender)), d);
    if (!fresh)
        it->second = d;
    Deal& deal = it->second;
    deal.quoted = true;
    std::string const link = Link(deal.entry, LocaleOf(sender), seller->GetLevel());
    Tell(id, sender, deal.count > 1 ? Trinity::StringFormat("i have {} x{} for {}, interested?", link, deal.count, Money(deal.h.quote))
                                    : Trinity::StringFormat("i have {} for {}, interested?", link, Money(deal.h.quote)),
         3000u + urand(0, 8000));
    TC_LOG_INFO("playerbot.v2", "[deal] {} answers {}'s WTB of {}", seller->GetName(), sender->GetName(), deal.entry);
    return true;
}

bool OnPlayerSells(Player* sender, uint32 zone, bool trade_channel, uint32 entry, std::string const& name, uint64 price)
{
    if (!RealPlayer(sender) || !entry)
        return false;   // only a linked item: the bot must know exactly what it would buy
    (void)name;
    uint32 const now = GameTime::GetGameTimeMS();
    ItemTemplate const* t = sObjectMgr->GetItemTemplate(entry);
    if (!t)
        return false;
    Player* buyer = PickReader(0, uint32(sender->GetTeam()), trade_channel ? 2 : 1, zone, 30, [&](Player* p)
    {
        if (p == sender || p->GetMoney() < std::max<uint64>(price, 1))
            return false;
        // gear it would wear, or a trade good (cloth, ore, herbs, leather) any crafter buys
        return ::Playerbot::TradeShop::IsUpgrade(p, t) || t->GetClass() == ITEM_CLASS_TRADE_GOODS;
    });
    if (!buyer)
        return false;
    BotId const id = buyer->GetGUID().GetCounter();
    Deal d;
    d.bot = id;
    d.player = sender->GetGUID();
    d.last_ms = now;
    if (!NewPurchase(d, buyer, entry, 0))
        return false;
    // the whole lot as one: a player's WTS names one stack
    SetCount(d, buyer, 1);
    if (::Playerbot::TradeShop::IsUpgrade(buyer, t))
        d.h.limit = std::max<uint64>(d.h.limit, FairUnit(buyer, entry) * 13 / 10);
    auto [it, fresh] = g_deals.emplace(std::make_pair(id, PlayerKey(sender)), d);
    if (!fresh)
        it->second = d;
    Deal& deal = it->second;
    deal.quoted = true;
    std::string const link = Link(entry, LocaleOf(sender), buyer->GetLevel());
    if (price)
    {
        DT::Haggle probe = deal.h;
        DT::Answer const a = DT::BuyerAnswer(probe, price);
        if (a.v == DT::Verdict::Accept)
            Tell(id, sender, Trinity::StringFormat("i'll take {} for {}, still available?", link, Money(price)), 3000u + urand(0, 8000));
        else
            Tell(id, sender, Trinity::StringFormat("would you take {} for {}?", Money(deal.h.quote), link), 3000u + urand(0, 8000));
    }
    else
        Tell(id, sender, Trinity::StringFormat("how much for {}?", link), 3000u + urand(0, 8000));
    TC_LOG_INFO("playerbot.v2", "[deal] {} answers {}'s WTS of {}", buyer->GetName(), sender->GetName(), entry);
    return true;
}

std::string WhereIs(Player* asker, std::string const& question)
{
    if (!asker || !asker->GetMap())
        return {};
    std::string const norm = DT::Norm(question);
    uint64 const flag = ServiceFlagOf(norm);
    std::vector<std::string> words;
    for (std::string const& w : SplitWords(norm))
        if (w.size() >= 4 && !StopWord(w) && !std::all_of(w.begin(), w.end(), [](char c) { return std::isdigit(static_cast<unsigned char>(c)); }))
            words.push_back(w);
    if (!flag && words.empty())
        return {};
    LocaleConstant const loc = LocaleOf(asker);
    uint32 const map_id = asker->GetMapId();

    // The score of each creature template the question could mean (cached for this question only).
    std::unordered_map<uint32, int> score_of;
    auto score = [&](uint32 entry) -> int
    {
        auto it = score_of.find(entry);
        if (it != score_of.end())
            return it->second;
        int s = 0;
        int name_hits = 0;
        bool flag_hit = false;
        CreatureTemplate const* t = sObjectMgr->GetCreatureTemplate(entry);
        if (t)
        {
            std::string name = t->Name, title = t->SubName;
            if (CreatureLocale const* cl = sObjectMgr->GetCreatureLocale(entry))
            {
                if (cl->Name.size() > size_t(loc) && !cl->Name[loc].empty())
                    name = cl->Name[loc];
                if (cl->Title.size() > size_t(loc) && !cl->Title[loc].empty())
                    title = cl->Title[loc];
            }
            std::string const n = DT::Norm(name), ti = DT::Norm(title);
            std::string const en = DT::Norm(t->Name);
            for (std::string const& w : words)
            {
                if (DT::Has(n, w) || DT::Has(en, w))
                {
                    s += 4;
                    ++name_hits;
                }
                else if (w.size() >= 5 && (ti.find(w) != std::string::npos || DT::Norm(t->SubName).find(w) != std::string::npos))
                    s += 2;
            }
            flag_hit = flag && (t->npcflag & flag);
            if (flag_hit)
                s += 3;
            // a name word, or the service the question names ("entraîneur de chasseur": the service, then the title word decides);
            // a title word alone is not enough
            if (!name_hits && !flag_hit)
                s = 0;
        }
        score_of[entry] = s;
        return s;
    };

    CreatureData const* best = nullptr;
    int best_score = 0;
    float best_dist = 0.f;
    for (auto const& [guid, data] : sObjectMgr->GetAllCreatureData())
    {
        if (data.mapId != map_id)
            continue;
        int const s = score(data.id);
        if (s < 3)
            continue;
        float const dist = asker->GetExactDist2d(data.spawnPoint.GetPositionX(), data.spawnPoint.GetPositionY());
        if (flag && !words.empty() && dist > 3000.f)
            continue;
        if (!best || s > best_score || (s == best_score && dist < best_dist))
        {
            best = &data;
            best_score = s;
            best_dist = dist;
        }
    }
    if (!best)
        return {};
    CreatureTemplate const* t = sObjectMgr->GetCreatureTemplate(best->id);
    std::string name = t ? t->Name : std::string("?");
    if (CreatureLocale const* cl = sObjectMgr->GetCreatureLocale(best->id))
        if (cl->Name.size() > size_t(loc) && !cl->Name[loc].empty())
            name = cl->Name[loc];
    uint32 const area_id = asker->GetMap()->GetAreaId(asker->GetPhaseShift(), best->spawnPoint);
    std::string const area = AreaNameOf(area_id, loc);
    std::string const zone = AreaNameOf(ZoneOfArea(area_id), loc);
    TC_LOG_INFO("playerbot.v2", "[where] {} asked \"{}\": {} (entry {}, score {}) at {} / {}, {:.0f} yd", asker->GetName(), question, name,
                best->id, best_score, area, zone, best_dist);
    if (best_dist < 60.f)
        return Trinity::StringFormat("{} is right near you, at {}", name, area.empty() ? zone : area);
    if (!area.empty() && !zone.empty() && area != zone)
        return Trinity::StringFormat("{} is at {} in {}", name, area, zone);
    return Trinity::StringFormat("{} is in {}", name, zone.empty() ? area : zone);
}

void Update(uint32 now_ms)
{
    static uint32 s_last = 0;
    if (!Elapsed(now_ms, s_last, 1000))
        return;
    s_last = now_ms ? now_ms : 1u;

    RunExchanges(now_ms);

    for (auto it = g_deals.begin(); it != g_deals.end();)
    {
        Deal& d = it->second;
        Player* bot = FindBot(d.bot);
        Player* player = FindPlayer(d.player);
        bool const over = !bot || !player || !bot->IsInWorld() || !player->IsInWorld()
                          || Elapsed(now_ms, d.last_ms, d.agreed ? kAgreedLifeMs : kDealIdleMs);
        if (over)
        {
            if (bot && player && d.agreed)
                Tell(d.bot, player, "i have to go, maybe another time");
            Release(d.bot);
            it = g_deals.erase(it);
            continue;
        }
        if (!d.agreed)
        {
            ++it;
            continue;
        }
        // done: the stack left the bot's bags (it sold) or came in (it bought), and no window is open
        uint32 const have = bot->GetItemCount(d.entry);
        if (!bot->GetTradeData() && (d.bot_sells ? have < d.had : have > d.had))
        {
            Tell(d.bot, player, Pick(std::string("thanks, pleasure doing business"), std::string("ty, have fun with it"),
                                     std::string("thanks, see you around")));
            if (d.bot_sells)
            {
                std::lock_guard<std::mutex> lk(g_list_mtx);
                g_listings.erase(d.bot);
            }
            TC_LOG_INFO("playerbot.v2", "[deal] {} and {}: done", bot->GetName(), player->GetName());
            Release(d.bot);
            it = g_deals.erase(it);
            continue;
        }
        if (bot->GetTradeData())
        {
            ++it;
            continue;
        }
        bool const same_map = bot->GetMap() == player->GetMap();
        float const dist = same_map ? bot->GetDistance(player) : 1e9f;
        if (dist <= kTradeReach)
        {
            // close enough: the bot opens the window (again after 25 s if he closed it, three times at most)
            if (d.trade_tries < 3 && Elapsed(now_ms, d.trade_ms, 25000))
            {
                PushMove(d.bot, StopMovementIntent{ true });
                HoldStill(d.bot, now_ms, 120000);
                if (OpenTrade(bot, player))
                {
                    if (d.trade_tries == 0)
                        Tell(d.bot, player, d.bot_sells ? Trinity::StringFormat("here, put {} in the trade", Money(d.agreed))
                                                        : std::string("here, put them in the trade"), 0);
                    TC_LOG_INFO("playerbot.v2", "[deal] {} opens the trade with {}", bot->GetName(), player->GetName());
                }
                d.trade_ms = now_ms ? now_ms : 1u;
                ++d.trade_tries;
            }
        }
        else if (d.meet == Meet::BotComes)
        {
            if (!CanWalkTo(bot, player) || now_ms - d.meet_ms > 240000u)
            {
                d.meet = Meet::PlayerComes;
                d.meet_ms = now_ms;
                HoldStill(d.bot, now_ms, kAgreedLifeMs);
                Tell(d.bot, player, "can't get to you, " + WhereLine(bot, player) + ", come to me");
            }
            else if (Elapsed(now_ms, d.move_ms, 3000))
            {
                float const moved = std::hypot(player->GetPositionX() - d.tx, player->GetPositionY() - d.ty);
                if (moved > 4.0f || Elapsed(now_ms, d.move_ms, 12000))
                    WalkTo(d, bot, player, now_ms);
            }
        }
        ++it;
    }
}

} // namespace Playerbot::V2::ChannelDeals
