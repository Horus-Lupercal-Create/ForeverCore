/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */
#include "tc_catch2.h"

#include "../../src/modules/PlayerbotV2/Bot/ChannelTalk.h"
#include "../../src/modules/PlayerbotV2/Bot/DealTalk.h"

using namespace Playerbot::V2::DealTalk;
namespace CT = Playerbot::V2::ChannelTalk;

TEST_CASE("French letters fold to plain ones", "[ClassicDealTalk]")
{
    REQUIRE(Norm("T'es où ?") == "t es ou");
    REQUIRE(Norm("Ça m'intéresse !") == "ca m interesse");
    REQUIRE(Norm("Je te le prends, d’accord") == "je te le prends d accord");
    REQUIRE(FoldFrench("ÉCARLATE") == "ecarlate");
}

TEST_CASE("Money as players write it", "[ClassicDealTalk]")
{
    REQUIRE(ParseMoney("30 pa") == 30 * kSilver);
    REQUIRE(ParseMoney("je te le prends 2po") == 2 * kGold);
    REQUIRE(ParseMoney("2 po 50 pa") == 2 * kGold + 50 * kSilver);
    REQUIRE(ParseMoney("1po50") == kGold + 50 * kSilver);
    REQUIRE(ParseMoney("1,5 po") == kGold + 50 * kSilver);
    REQUIRE(ParseMoney("2g 30s") == 2 * kGold + 30 * kSilver);
    REQUIRE(ParseMoney("75s") == 75 * kSilver);
    REQUIRE(ParseMoney("12 pièces d'or") == 12 * kGold);
    REQUIRE(ParseMoney("80 pc") == 80);
    // no unit: only when the line reads as a price, in the unit given
    REQUIRE(ParseMoney("je t'en donne 30", kSilver) == 30 * kSilver);
    REQUIRE(ParseMoney("30 ?", kGold) == 30 * kGold);
    REQUIRE(ParseMoney("j'en ai 20 dans mon sac", kSilver) == 0);
    REQUIRE(ParseMoney("x20 pour 3po") == 3 * kGold);
    REQUIRE(ParseMoney("combien ?") == 0);
}

TEST_CASE("Counts", "[ClassicDealTalk]")
{
    REQUIRE(ParseCount("j'en ai x20") == 20);
    REQUIRE(ParseCount("20x") == 20);
    REQUIRE(ParseCount("j'en ai 12") == 12);
    REQUIRE(ParseCount("3po") == 0);
    REQUIRE(ParseCount("j'ai 15 pieces") == 15);
}

TEST_CASE("What a whisper is about", "[ClassicDealTalk]")
{
    REQUIRE((Classify("combien ?") & kInterest));
    REQUIRE((Classify("toujours dispo ton truc ?") & kInterest));
    REQUIRE((Classify("Ça m'intéresse") & kInterest));
    REQUIRE((Classify("how much for it") & kInterest));
    REQUIRE((Classify("ok ça marche") & kAccept));
    REQUIRE((Classify("d'accord") & kAccept));
    REQUIRE((Classify("non merci, trop cher") & kRefuse));
    REQUIRE_FALSE((Classify("non merci, trop cher") & kAccept));
    REQUIRE((Classify("t'es où ?") & kWhere));
    REQUIRE((Classify("on se retrouve où") & kWhere));
    REQUIRE((Classify("viens à la banque") & kComeHere));
    REQUIRE((Classify("je suis devant l'hôtel des ventes") & kComeHere));
    REQUIRE((Classify("j'arrive") & kOnMyWay));
    REQUIRE((Classify("j'en ai 20") & kHaveIt));
    REQUIRE((Classify("moi") & kHaveIt));
    REQUIRE_FALSE((Classify("j'ai vu ton annonce") & kHaveIt));
    REQUIRE((Classify("merci !") & kThanks));
}

TEST_CASE("The seller haggles down to its floor, never below", "[ClassicDealTalk]")
{
    Haggle h{ 10 * kGold, 8 * kGold, 0 };
    Answer a = SellerAnswer(h, 12 * kGold);
    REQUIRE(a.v == Verdict::Accept);
    REQUIRE(a.price == 10 * kGold);

    h = Haggle{ 10 * kGold, 8 * kGold, 0 };
    a = SellerAnswer(h, 9 * kGold);
    REQUIRE(a.v == Verdict::Accept);
    REQUIRE(a.price == 9 * kGold);

    h = Haggle{ 10 * kGold, 8 * kGold, 0 };
    a = SellerAnswer(h, 6 * kGold);
    REQUIRE(a.v == Verdict::Final);   // (10 + 6) / 2 = 8 is already the floor: its last word
    REQUIRE(a.price == 8 * kGold);
    h = Haggle{ 10 * kGold, 7 * kGold, 0 };
    a = SellerAnswer(h, 6 * kGold);
    REQUIRE(a.v == Verdict::Counter);
    REQUIRE(a.price == 8 * kGold);
    a = SellerAnswer(h, 7 * kGold);   // at the floor: taken
    REQUIRE(a.v == Verdict::Accept);
    REQUIRE(a.price == 7 * kGold);

    h = Haggle{ 10 * kGold, 8 * kGold, 0 };
    a = SellerAnswer(h, 2 * kGold);
    REQUIRE(a.v == Verdict::Insult);
    REQUIRE(a.price == 10 * kGold);

    // three counters at most, then the floor as the last word
    h = Haggle{ 100 * kGold, 70 * kGold, 0 };
    SellerAnswer(h, 50 * kGold);
    SellerAnswer(h, 50 * kGold);
    a = SellerAnswer(h, 50 * kGold);
    REQUIRE(a.v == Verdict::Final);
    REQUIRE(a.price == 70 * kGold);
}

TEST_CASE("The buyer haggles up to its ceiling, never above", "[ClassicDealTalk]")
{
    Haggle h{ 2 * kGold, 3 * kGold, 0 };
    Answer a = BuyerAnswer(h, 2 * kGold + 50 * kSilver);
    REQUIRE(a.v == Verdict::Accept);
    REQUIRE(a.price == 2 * kGold + 50 * kSilver);
    h = Haggle{ 2 * kGold, 3 * kGold, 0 };
    a = BuyerAnswer(h, 5 * kGold);
    REQUIRE(a.v != Verdict::Accept);
    REQUIRE(a.price <= 3 * kGold);
    REQUIRE(a.price > 2 * kGold);
    a = BuyerAnswer(h, 20 * kGold);
    REQUIRE(a.v == Verdict::Insult);
}

TEST_CASE("Round prices", "[ClassicDealTalk]")
{
    REQUIRE(RoundPrice(12 * kGold + 4 * kSilver) == 12 * kGold);
    REQUIRE(RoundPrice(2 * kGold + 37 * kSilver) == 2 * kGold + 40 * kSilver);
    REQUIRE(RoundPrice(37 * kSilver + 60) == 38 * kSilver);
}

TEST_CASE("French channel lines", "[ClassicChannelTalk]")
{
    CT::Ask a = CT::Parse("ach |cnIQ1:|Hitem:2772::::::::41::::::::::|h[Minerai de fer]|h|r x20 mp");
    REQUIRE(a.kind == CT::Kind::WantToBuy);
    REQUIRE(a.item_entry == 2772);
    REQUIRE(a.item_name == "minerai de fer");

    a = CT::Parse("J'achète du minerai de fer, mp");
    REQUIRE(a.kind == CT::Kind::WantToBuy);
    REQUIRE(a.item_name == "minerai de fer");

    a = CT::Parse("vds [Étoffe de soie] x20 pour 3po");
    REQUIRE(a.kind == CT::Kind::WantToSell);
    REQUIRE(a.price == 3 * kGold);

    REQUIRE(CT::Parse("qui vend de l'étoffe de mage ?").kind == CT::Kind::WantToBuy);
    REQUIRE(CT::Parse("cherche une guilde sympa").kind != CT::Kind::WantToBuy);

    a = CT::Parse("cherche heal pour les Mortemines");
    REQUIRE(a.kind == CT::Kind::LookingForMore);
    REQUIRE(a.roles == CT::kHealer);
    REQUIRE(CT::kDungeons[a.dungeon].map == 36);

    a = CT::Parse("cherche groupe pour le Monastère Écarlate, tank");
    REQUIRE(a.kind == CT::Kind::LookingForGroup);
    REQUIRE(a.roles == CT::kTank);
    REQUIRE(CT::kDungeons[a.dungeon].map == 189);

    REQUIRE(CT::Parse("Ou est Bolvar ?").kind == CT::Kind::Question);
    REQUIRE(CT::Parse("où est le maître de vol").kind == CT::Kind::Question);
    REQUIRE(CT::Parse("quelqu'un sait où trouver l'entraîneur de chasseur").kind == CT::Kind::Question);
    REQUIRE(CT::Parse("salut tout le monde").kind == CT::Kind::Greeting);
}
