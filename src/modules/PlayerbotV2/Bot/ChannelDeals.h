// ChannelDeals - what the bots sell and buy in Trade and General, followed through to the end.
//
//   A post.      A world bot's WTS / WTB line names a real stack of its bags (or the thing it really wants) and a real price. The
//                post is remembered (NoteListing) so whoever answers it gets that thing at that price.
//   A whisper.   A real player who whispers the bot about it ("combien ?", "je te le prends 30 pa", "t'es où ?", "j'en ai 20")
//                gets a deal: the bot quotes, haggles (DealTalk: three counters at most, never past its own limit), says where it
//                is, walks over to him (same map, within reach) or waits for him, and opens the trade window at the agreed price.
//                The trade itself is BotTradeShop's: the bot puts the item in once he puts the gold in, or pays what was agreed for
//                his items.
//   Bot to bot.  Another bot answers a bot's WTS ("pst") or WTB (only a bot that has the thing, with its price), and the poster
//                closes it ("vendu, merci", "ok mp"). A sold stack is not posted again.
//   Where is.    A player who asks in General where someone is ("Où est Bolvar ?", "où est le maître de vol ?") gets the true
//                answer from the spawns of his map (WhereIs).
//
// Lines are written in English and reach each reader in his language through the catalog (Util/BotLocaleFr.cpp ...).
// NoteListing / NoteBotPost may be called from any thread; everything else runs on the world thread.
#pragma once

#include "Define.h"
#include "Bot/BotTypes.h"

#include <string>

class Player;

namespace Playerbot::V2::ChannelDeals
{

// A world bot posted that it sells `count` of `entry` for `price` copper in all (selling), or wants `entry` (buying, price = what it
// pays for one). Any thread.
void NoteListing(BotId bot, bool selling, uint32 entry, uint32 count, uint64 price, uint8 channel_id);

// The bot still has a stack of `entry` it posted and sold to another bot: not posted again for a while. Any thread.
bool RecentlySold(BotId bot, uint32 entry);

// The fixed post of a world bot's WTS (`count` of `entry` for `price` in all) or WTB (`entry`, `price` for one), with the item's link.
std::string SellLine(std::string const& link, uint32 count, uint64 price, uint32 seed);
std::string BuyLine(std::string const& link, uint64 unit_price, uint32 seed);

// A real player whispered a free world bot. True when the line was about a deal (a post of the bot's, or a deal already under
// way with him) and has been answered.
bool OnWhisper(Player* sender, Player* bot, std::string const& msg);

// A real player's channel line: he wants to buy `entry` (`name` when no link) or sells it (`price` the one he named, 0 none).
// A bot within the channel's reach that has it (buying) or wants it (selling) whispers him and the deal starts. True when a bot
// took it.
bool OnPlayerWantsToBuy(Player* sender, uint32 channel_reach_zone, bool trade_channel, uint32 entry, std::string const& name);
bool OnPlayerSells(Player* sender, uint32 channel_reach_zone, bool trade_channel, uint32 entry, std::string const& name, uint64 price);

// The true answer to "where is X?" for `asker` (an NPC of his map by name or title, or the nearest flight master, banker,
// auctioneer, innkeeper, trainer ... by the words of the question), in English for the catalog; empty when nothing fits.
std::string WhereIs(Player* asker, std::string const& question);

// Deals under way (walking over, opening the window, thanks when done) and bot-to-bot answers that are due. World thread.
void Update(uint32 now_ms);

} // namespace Playerbot::V2::ChannelDeals
