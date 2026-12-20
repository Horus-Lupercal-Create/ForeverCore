// DealTalk - what a player whispers a bot about a deal it posted in Trade or General ("combien ?", "je te le prends 30 pa",
// "t'es où ?", "j'en ai 20"), in French or English, and how the bot haggles. Pure: no game types, tested offline
// (tests/game/ClassicDealTalk.cpp). Bot/ChannelDeals.cpp applies it to the live world.
//
// A line is folded first (lower case, French accents dropped, every sign but digits and letters a space), so "T'es où ?" reads
// "t es ou" and "Ça m'intéresse" reads "ca m interesse". Money keeps its own reading (ParseMoney): "1po50", "2 po 30 pa", "75s".
#pragma once

#include <algorithm>
#include <cctype>
#include <cstddef>
#include <cstdint>
#include <string>
#include <string_view>
#include <vector>

namespace Playerbot::V2::DealTalk
{

// Lower-case ASCII and the French letters with an accent as their plain letter (é è ê ë -> e, à â ä -> a, ç -> c, î ï -> i,
// ô ö -> o, ù û ü -> u, ÿ -> y, œ -> oe, æ -> ae), the typographic apostrophe as '. Every other byte is kept as it is.
inline std::string FoldFrench(std::string_view in)
{
    std::string out;
    out.reserve(in.size());
    for (std::size_t i = 0; i < in.size(); ++i)
    {
        unsigned char const c = static_cast<unsigned char>(in[i]);
        unsigned char const n = i + 1 < in.size() ? static_cast<unsigned char>(in[i + 1]) : 0;
        if (c == 0xC3 && n)
        {
            char rep = 0;
            char const* two = nullptr;
            switch (n)
            {
                case 0xA0: case 0xA1: case 0xA2: case 0xA3: case 0xA4: case 0xA5:
                case 0x80: case 0x81: case 0x82: case 0x83: case 0x84: case 0x85: rep = 'a'; break;
                case 0xA7: case 0x87: rep = 'c'; break;
                case 0xA8: case 0xA9: case 0xAA: case 0xAB:
                case 0x88: case 0x89: case 0x8A: case 0x8B: rep = 'e'; break;
                case 0xAC: case 0xAD: case 0xAE: case 0xAF:
                case 0x8C: case 0x8D: case 0x8E: case 0x8F: rep = 'i'; break;
                case 0xB2: case 0xB3: case 0xB4: case 0xB5: case 0xB6:
                case 0x92: case 0x93: case 0x94: case 0x95: case 0x96: rep = 'o'; break;
                case 0xB9: case 0xBA: case 0xBB: case 0xBC:
                case 0x99: case 0x9A: case 0x9B: case 0x9C: rep = 'u'; break;
                case 0xBF: rep = 'y'; break;
                case 0xB1: case 0x91: rep = 'n'; break;
                case 0xA6: case 0x86: two = "ae"; break;
                default: break;
            }
            if (rep || two)
            {
                if (two) out += two; else out += rep;
                ++i;
                continue;
            }
        }
        if (c == 0xC5 && (n == 0x93 || n == 0x92)) { out += "oe"; ++i; continue; }                          // œ Œ
        if (c == 0xE2 && n == 0x80 && i + 2 < in.size() && (static_cast<unsigned char>(in[i + 2]) == 0x99 ||
                                                           static_cast<unsigned char>(in[i + 2]) == 0x98))
        { out += '\''; i += 2; continue; }                                                                     // ’ ‘
        out += c < 0x80 ? char(std::tolower(c)) : char(c);
    }
    return out;
}

// The words of a line, folded, joined by one space: "T'es où ?" -> "t es ou". Digits and letters (and any byte of another
// alphabet) make words; everything else separates.
inline std::string Norm(std::string_view raw)
{
    std::string const f = FoldFrench(raw);
    std::string out;
    out.reserve(f.size());
    bool space = true;
    for (char ch : f)
    {
        unsigned char const c = static_cast<unsigned char>(ch);
        if (std::isalnum(c) || c >= 0x80)
        {
            out += ch;
            space = false;
        }
        else if (!space)
        {
            out += ' ';
            space = true;
        }
    }
    while (!out.empty() && out.back() == ' ')
        out.pop_back();
    return out;
}

// `phrase` (folded words) as whole words of `norm`.
inline bool Has(std::string const& norm, std::string_view phrase)
{
    std::string const h = " " + norm + " ";
    std::string const p = " " + std::string(phrase) + " ";
    return h.find(p) != std::string::npos;
}

inline bool HasAny(std::string const& norm, std::initializer_list<std::string_view> phrases)
{
    for (std::string_view p : phrases)
        if (Has(norm, p))
            return true;
    return false;
}

// ---- money ----

// 1 gold = 100 silver = 10000 copper.
constexpr std::uint64_t kSilver = 100;
constexpr std::uint64_t kGold = 10000;

// The unit a word stands for: 10000 gold, 100 silver, 1 copper, 0 none.
inline std::uint64_t UnitOf(std::string_view w)
{
    if (w == "po" || w == "g" || w == "gold" || w == "golds" || w == "or" || w == "pieces d or" || w == "piece d or" || w == "gp")
        return kGold;
    if (w == "pa" || w == "s" || w == "silver" || w == "argent" || w == "sp")
        return kSilver;
    if (w == "pc" || w == "c" || w == "copper" || w == "cuivre" || w == "cp")
        return 1;
    return 0;
}

// The amount of money a line names, in copper; 0 when none. "30 pa", "2po 50", "1po50pa", "1.5po", "2g 30s", "75s". A bare
// number ("30") counts only when `bare_unit` is not 0 and the line reads as a price ("pour 30", "je propose 30", "30 ?"): it is
// then in that unit (the bot's own price decides: gold when it asked for gold, else silver).
inline std::uint64_t ParseMoney(std::string_view raw, std::uint64_t bare_unit = 0)
{
    std::string const f = FoldFrench(raw);
    std::uint64_t total = 0;
    bool any_unit = false;
    std::uint64_t first_bare = 0;
    bool has_bare = false;
    std::size_t i = 0;
    while (i < f.size())
    {
        if (!std::isdigit(static_cast<unsigned char>(f[i])))
        {
            ++i;
            continue;
        }
        // a count written "x20" or "20x" is not money
        bool const x_before = i > 0 && f[i - 1] == 'x';
        std::uint64_t whole = 0;
        while (i < f.size() && std::isdigit(static_cast<unsigned char>(f[i])))
            whole = whole * 10 + std::uint64_t(f[i++] - '0');
        std::uint64_t frac = 0, frac_div = 1;
        if (i + 1 < f.size() && (f[i] == '.' || f[i] == ',') && std::isdigit(static_cast<unsigned char>(f[i + 1])))
        {
            ++i;
            while (i < f.size() && std::isdigit(static_cast<unsigned char>(f[i])) && frac_div < 100)
            {
                frac = frac * 10 + std::uint64_t(f[i++] - '0');
                frac_div *= 10;
            }
            while (i < f.size() && std::isdigit(static_cast<unsigned char>(f[i])))
                ++i;
        }
        std::size_t j = i;
        while (j < f.size() && f[j] == ' ')
            ++j;
        std::size_t k = j;
        while (k < f.size() && std::isalpha(static_cast<unsigned char>(f[k])))
            ++k;
        std::string word = f.substr(j, k - j);
        // "pieces d'or" / "piece d or"
        if ((word == "pieces" || word == "piece") && f.compare(k, 4, " d'o") == 0)
            word = "po";
        if (word == "x" || (word.empty() && k < f.size() && f[k] == 'x'))
        {
            i = k + 1;
            continue;
        }
        std::uint64_t const unit = UnitOf(word);
        if (unit && !x_before)
        {
            total += whole * unit + (frac * unit) / frac_div;
            any_unit = true;
            i = k;
            // "1po50": a number right after a gold unit, with no unit of its own, is silver
            if (unit == kGold && i < f.size() && std::isdigit(static_cast<unsigned char>(f[i])))
            {
                std::size_t m = i;
                std::uint64_t s = 0;
                while (m < f.size() && std::isdigit(static_cast<unsigned char>(f[m])))
                    s = s * 10 + std::uint64_t(f[m++] - '0');
                std::size_t n = m;
                while (n < f.size() && f[n] == ' ')
                    ++n;
                std::size_t e = n;
                while (e < f.size() && std::isalpha(static_cast<unsigned char>(f[e])))
                    ++e;
                if (UnitOf(f.substr(n, e - n)) == 0 && s < 100)
                {
                    total += s * kSilver;
                    i = m;
                }
            }
            continue;
        }
        if (!x_before && word.empty() && !has_bare && !any_unit)
        {
            first_bare = whole;
            has_bare = true;
        }
        i = k;
    }
    if (any_unit)
        return total;
    if (has_bare && bare_unit)
    {
        std::string const n = Norm(raw);
        bool const priced = HasAny(n, { "pour", "a", "propose", "proposition", "offre", "donne", "fais", "fait", "prix", "for", "offer",
                                        "pay", "paie", "paye", "je te donne", "je t en donne", "how about", "et pour" })
                            || raw.find('?') != std::string_view::npos || n.size() <= 6;
        if (priced)
            return first_bare * bare_unit;
    }
    return 0;
}

// The unit a bare number in a reply means, from the bot's own price.
inline std::uint64_t BareUnitFor(std::uint64_t price)
{
    return price >= kGold ? kGold : price >= kSilver ? kSilver : 1;
}

// A count in a line: "x20", "20x", "j'en ai 20", "20 pieces". 0 when none. A number that is money (with a unit) is not a count.
inline std::uint32_t ParseCount(std::string_view raw)
{
    std::string const f = FoldFrench(raw);
    std::size_t i = 0;
    while (i < f.size())
    {
        if (!std::isdigit(static_cast<unsigned char>(f[i])))
        {
            ++i;
            continue;
        }
        bool const x_before = i > 0 && f[i - 1] == 'x';
        std::uint64_t v = 0;
        while (i < f.size() && std::isdigit(static_cast<unsigned char>(f[i])))
            v = v * 10 + std::uint64_t(f[i++] - '0');
        if (i < f.size() && (f[i] == '.' || f[i] == ','))
            continue;   // 1.5: money
        std::size_t j = i;
        while (j < f.size() && f[j] == ' ')
            ++j;
        std::size_t k = j;
        while (k < f.size() && std::isalpha(static_cast<unsigned char>(f[k])))
            ++k;
        std::string const word = f.substr(j, k - j);
        if (UnitOf(word))
        {
            i = k;
            continue;
        }
        if (x_before || word == "x" || word.empty() || word == "pieces" || word == "unites" || word == "stacks" || word == "pcs")
            return v > 0 && v <= 1000 ? std::uint32_t(v) : 0;
        i = k;
    }
    return 0;
}

// A round price, as a player would ask: whole gold from 10g, tens of silver from 1g, whole silver from 10s.
inline std::uint64_t RoundPrice(std::uint64_t copper)
{
    if (copper >= 10 * kGold)
        return (copper + kGold / 2) / kGold * kGold;
    if (copper >= kGold)
        return (copper + 5 * kSilver) / (10 * kSilver) * (10 * kSilver);
    if (copper >= 10 * kSilver)
        return (copper + kSilver / 2) / kSilver * kSilver;
    return copper ? copper : 1;
}

// ---- what a whisper is about ----

enum Intent : std::uint32_t
{
    kInterest = 1u << 0,   // "combien ?", "toujours dispo ?", "je prends", "how much", "interested"
    kAccept   = 1u << 1,   // "ok", "d'accord", "deal", "vendu", "ça marche"
    kRefuse   = 1u << 2,   // "non merci", "trop cher", "laisse tomber", "no thanks"
    kWhere    = 1u << 3,   // "t'es où ?", "on se voit où ?", "rdv ?", "where are you"
    kComeHere = 1u << 4,   // "viens", "rejoins-moi", "je suis à la banque", "come to me"
    kOnMyWay  = 1u << 5,   // "j'arrive", "je viens", "omw"
    kHaveIt   = 1u << 6,   // "j'en ai", "j'ai ça", "i have some"
    kThanks   = 1u << 7,   // "merci", "ty", "thanks"
};

inline std::uint32_t Classify(std::string_view raw)
{
    std::string const n = Norm(raw);
    std::uint32_t r = 0;
    if (n.empty())
        return r;
    if (HasAny(n, { "combien", "c est combien", "quel prix", "ton prix", "le prix", "prix", "toujours dispo", "encore dispo",
                    "interesse", "interessee", "interessant", "ca m interesse", "je prends", "je le prends", "je la prends", "je les prends",
                    "je te le prends", "je te la prends", "je te les prends", "j achete", "je t achete", "je te l achete", "je le veux", "je la veux", "je les veux",
                    "je suis preneur", "preneur", "tu vends", "vends tu", "tu le vends", "tu les vends", "tu l as encore", "tu l as toujours",
                    "how much", "price", "still have", "still selling", "still got", "interested", "i ll take", "ill take", "i will take",
                    "i want", "i ll buy", "ill buy", "wts", "wtb", "i buy", "j en veux", "en vente" }))
        r |= kInterest;
    if (HasAny(n, { "ok", "oki", "okay", "okok", "d accord", "dac", "dacc", "deal", "vendu", "marche conclu", "affaire conclue", "ca marche",
                    "ca roule", "va pour", "parfait", "top", "yes", "oui", "ouais", "ouai", "yep", "sure", "done", "ca me va", "c est bon",
                    "banco", "go", "k", "kk", "accepte", "j accepte", "agreed", "sounds good", "nickel", "carrement" }))
        r |= kAccept;
    if (HasAny(n, { "non merci", "trop cher", "laisse tomber", "tant pis", "pas interesse", "plus interesse", "no thanks", "nah",
                    "too expensive", "too much", "forget it", "nope", "non", "no", "c est trop", "abuse", "arnaque", "laisse" }))
        r |= kRefuse;
    if (HasAny(n, { "t es ou", "tu es ou", "ou es tu", "ou t es", "ou tu es", "ou est tu", "on se voit ou", "on se retrouve ou",
                    "on se rejoint ou", "on se rejoint", "rdv", "rendez vous", "ou ca", "where are you", "where r u", "where u at",
                    "where", "meet", "tu es dans quel coin", "t es dans quel coin", "ou je te trouve", "ou te trouver" }))
        r |= kWhere;
    if (HasAny(n, { "viens", "vient", "rejoins moi", "rejoint moi", "tu peux venir", "tu viens", "come", "come to me", "je suis a",
                    "je suis au", "je suis aux", "je suis devant", "je suis pres", "je suis vers", "je t attends", "i m at", "im at",
                    "i am at", "come here", "viens me voir", "passe me voir" }))
        r |= kComeHere;
    if (HasAny(n, { "j arrive", "je viens", "je te rejoins", "j y vais", "omw", "on my way", "coming", "en route", "je me deplace",
                    "j y suis presque", "je suis en route", "je bouge" }))
        r |= kOnMyWay;
    if (HasAny(n, { "j en ai", "j ai ca", "j ai du", "j ai de la", "j ai des", "moi j en ai", "i have some", "i have it", "i got some",
                    "got some", "have some", "i have", "j peux t en vendre", "je peux t en vendre", "je t en vends", "je vends" })
        || n == "moi" || n == "me" || n == "moi oui" || n == "oui moi")
        r |= kHaveIt;
    if (HasAny(n, { "merci", "mci", "ty", "thx", "thanks", "thank you", "cimer", "merci bien" }))
        r |= kThanks;
    // "non" alone refuses; "ok non" or "non c'est bon" is unclear: the refusal wins only without an accept word, and the other way
    if ((r & kAccept) && (r & kRefuse))
    {
        bool const strong_refuse = HasAny(n, { "trop cher", "laisse tomber", "tant pis", "pas interesse", "no thanks", "too expensive",
                                               "forget it", "non merci", "c est trop" });
        r &= strong_refuse ? ~std::uint32_t(kAccept) : ~std::uint32_t(kRefuse);
    }
    return r;
}

// ---- haggling ----

// One side of a haggle. The seller starts at `quote` and never goes below `limit`; the buyer starts at `quote` and never goes
// above `limit`. `rounds` counts the counters already made.
struct Haggle
{
    std::uint64_t quote = 0;
    std::uint64_t limit = 0;
    std::uint8_t rounds = 0;
};

enum class Verdict : std::uint8_t
{
    Accept,    // the deal is made at `price`
    Counter,   // the bot answers with `price`
    Final,     // the bot's last word: `price`, not a copper more (or less)
    Insult,    // the offer is far off: the bot repeats `price`
};

struct Answer
{
    Verdict v = Verdict::Counter;
    std::uint64_t price = 0;
};

constexpr std::uint8_t kMaxRounds = 3;

// The bot sells: `offer` is what the player proposes.
inline Answer SellerAnswer(Haggle& h, std::uint64_t offer)
{
    if (offer >= h.quote)
        return { Verdict::Accept, h.quote };
    if (offer >= h.limit)
        return { Verdict::Accept, offer };
    if (offer * 100 < h.quote * 35)
        return { Verdict::Insult, h.quote };
    ++h.rounds;
    if (h.rounds >= kMaxRounds)
    {
        h.quote = h.limit;
        return { Verdict::Final, h.limit };
    }
    std::uint64_t counter = RoundPrice((h.quote + offer) / 2);
    counter = std::max(counter, h.limit);
    if (counter >= h.quote)
        counter = h.quote;
    h.quote = counter;
    return { counter == h.limit ? Verdict::Final : Verdict::Counter, counter };
}

// The bot buys: `asked` is what the player wants for it.
inline Answer BuyerAnswer(Haggle& h, std::uint64_t asked)
{
    if (asked <= h.quote)
        return { Verdict::Accept, asked };
    if (asked <= h.limit)
        return { Verdict::Accept, asked };
    if (asked > h.limit * 3)
        return { Verdict::Insult, h.quote };
    ++h.rounds;
    if (h.rounds >= kMaxRounds)
    {
        h.quote = h.limit;
        return { Verdict::Final, h.limit };
    }
    std::uint64_t counter = RoundPrice((h.quote + asked) / 2);
    counter = std::min(counter, h.limit);
    if (counter <= h.quote)
        counter = std::min(h.limit, h.quote + std::max<std::uint64_t>(1, h.quote / 10));
    h.quote = counter;
    return { counter == h.limit ? Verdict::Final : Verdict::Counter, counter };
}

// How far a seller goes down (or a buyer up), in percent of its first price, by bot: 72-89 % for a seller, 110-125 % for a buyer.
inline std::uint32_t SellerFloorPct(std::uint64_t bot_id) { return 72u + std::uint32_t((bot_id * 7u) % 18u); }
inline std::uint32_t BuyerCeilingPct(std::uint64_t bot_id) { return 110u + std::uint32_t((bot_id * 5u) % 16u); }

} // namespace Playerbot::V2::DealTalk
