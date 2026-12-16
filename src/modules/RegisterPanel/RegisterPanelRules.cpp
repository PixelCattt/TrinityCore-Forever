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

#include "RegisterPanelRules.h"
#include "CryptoHash.h"
#include "HMAC.h"
#include "StringFormat.h"
#include <algorithm>
#include <fstream>
#include <vector>

namespace RegisterPanel::Rules
{
namespace
{
bool IsAsciiAlnum(char c)
{
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9');
}

int HexValue(char c)
{
    if (c >= '0' && c <= '9')
        return c - '0';
    if (c >= 'a' && c <= 'f')
        return c - 'a' + 10;
    if (c >= 'A' && c <= 'F')
        return c - 'A' + 10;
    return -1;
}

char ToUpperAscii(char c)
{
    return (c >= 'a' && c <= 'z') ? char(c - 'a' + 'A') : c;
}

// the bytes the challenge mac covers: issue time (big endian), nonce, difficulty
std::array<uint8, 8 + 16 + 4> ChallengeBody(uint64 issuedAt, uint8 const* nonce, uint32 difficulty)
{
    std::array<uint8, 8 + 16 + 4> body = { };
    for (int i = 0; i < 8; ++i)
        body[i] = uint8(issuedAt >> (56 - 8 * i));
    std::copy(nonce, nonce + 16, body.begin() + 8);
    for (int i = 0; i < 4; ++i)
        body[24 + i] = uint8(difficulty >> (24 - 8 * i));
    return body;
}

constexpr std::string_view JOIN_ALPHABET = "0123456789ABCDEFGHJKMNPQRSTVWXYZ";   // the launcher's Crockford base32
}

// ---------------------------------------------------------------------------------------------------------- names

// one @, local part 1-64 chars, a dotted domain, printable ASCII without quotes/separators, at most 320 (MAX_BNET_EMAIL_STR)
static bool IsPlausibleEmail(std::string_view email)
{
    std::size_t const at = email.find('@');
    if (email.size() > 320 || at == 0 || at > 64 || at + 1 >= email.size() || email.find('@', at + 1) != std::string_view::npos)
        return false;
    for (char c : email)
        if (uint8(c) < 0x21 || uint8(c) > 0x7E || c == '"' || c == '\\' || c == ',' || c == ';' || c == '<' || c == '>')
            return false;
    std::string_view const domain = email.substr(at + 1);
    std::size_t const dot = domain.rfind('.');
    return dot != std::string_view::npos && dot + 1 < domain.size() && IsAsciiAlnum(domain.front())
        && domain.find("..") == std::string_view::npos;
}

NameError CheckAccountName(std::string_view name, std::size_t minLength, std::size_t maxLength)
{
    if (name.find('@') != std::string_view::npos)
        return IsPlausibleEmail(name) ? NameError::None : NameError::BadEmail;

    if (name.size() < minLength)
        return NameError::TooShort;
    if (name.size() > maxLength)
        return NameError::TooLong;

    for (char c : name)
        if (!IsAsciiAlnum(c) && c != '.' && c != '_' && c != '-')
            return NameError::BadCharacter;

    if (!IsAsciiAlnum(name.front()) || !IsAsciiAlnum(name.back()))
        return NameError::BadEdge;

    return NameError::None;
}

std::string MakeLogin(std::string_view name, std::string_view domain)
{
    if (name.find('@') != std::string_view::npos)
        return std::string(name);   // an e-mail address already is the whole login

    std::string login;
    login.reserve(name.size() + 1 + domain.size());
    login.append(name).append(1, '@').append(domain);
    return login;
}

std::string NormalizeLogin(std::string_view input, std::string_view domain)
{
    while (!input.empty() && (input.front() == ' ' || input.front() == '\t'))
        input.remove_prefix(1);
    while (!input.empty() && (input.back() == ' ' || input.back() == '\t'))
        input.remove_suffix(1);

    std::string login(input);
    if (login.find('@') == std::string::npos)
        login.append(1, '@').append(domain);

    // what the core allows for a Battle.net login (MAX_BNET_EMAIL_STR), printable ASCII, one @ with text on both sides
    std::size_t const at = login.find('@');
    if (login.size() > 320 || at == 0 || at + 1 >= login.size() || login.find('@', at + 1) != std::string::npos)
        return {};
    for (char& c : login)
    {
        if (uint8(c) < 0x21 || uint8(c) > 0x7E)
            return {};
        c = ToUpperAscii(c);
    }
    return login;
}

// ------------------------------------------------------------------------------------------------------ passwords

PasswordError CheckPassword(std::string_view password, std::string_view name, std::size_t minLength, std::size_t maxLength)
{
    if (password.size() < minLength)
        return PasswordError::TooShort;
    if (password.size() > maxLength)
        return PasswordError::TooLong;

    for (char c : password)
        if (uint8(c) < 0x21 || uint8(c) > 0x7E)
            return PasswordError::BadCharacter;

    if (!name.empty() && password.size() == name.size()
        && std::equal(password.begin(), password.end(), name.begin(), [](char a, char b) { return ToUpperAscii(a) == ToUpperAscii(b); }))
        return PasswordError::SameAsName;

    return PasswordError::None;
}

// -------------------------------------------------------------------------------------------------- proof of work

std::string MakeChallenge(ChallengeKey const& key, uint64 issuedAt, std::array<uint8, 16> const& nonce, uint32 difficulty)
{
    auto body = ChallengeBody(issuedAt, nonce.data(), difficulty);
    auto mac = Trinity::Crypto::HMAC_SHA256::GetDigestOf(key, static_cast<uint8 const*>(body.data()), body.size());
    return HexEncode(body.data(), 8) + HexEncode(nonce.data(), nonce.size()) + HexEncode(mac.data(), 16);
}

uint32 WorkBits(std::string_view challenge, std::string_view solution)
{
    Trinity::Crypto::SHA256 hash;
    hash.UpdateData(challenge);
    hash.UpdateData(":");
    hash.UpdateData(solution);
    hash.Finalize();

    uint32 bits = 0;
    for (uint8 byte : hash.GetDigest())
    {
        if (byte == 0)
        {
            bits += 8;
            continue;
        }
        for (uint8 mask = 0x80; mask && !(byte & mask); mask >>= 1)
            ++bits;
        break;
    }
    return bits;
}

ChallengeError CheckChallenge(ChallengeKey const& key, std::string_view challenge, std::string_view solution, uint32 difficulty,
    uint64 now, uint64 minAgeSeconds, uint64 maxAgeSeconds, uint64* issuedAt /*= nullptr*/)
{
    if (challenge.size() != CHALLENGE_LENGTH || solution.empty() || solution.size() > MAX_SOLUTION_LENGTH)
        return ChallengeError::Malformed;
    if (!std::all_of(solution.begin(), solution.end(), [](char c) { return c >= '0' && c <= '9'; }))
        return ChallengeError::Malformed;

    std::array<uint8, 8> issuedBytes;
    std::array<uint8, 16> nonce;
    std::array<uint8, 16> mac;
    if (!HexDecode(challenge.substr(0, 16), issuedBytes.data(), issuedBytes.size())
        || !HexDecode(challenge.substr(16, 32), nonce.data(), nonce.size())
        || !HexDecode(challenge.substr(48, 32), mac.data(), mac.size()))
        return ChallengeError::Malformed;

    uint64 issued = 0;
    for (uint8 b : issuedBytes)
        issued = (issued << 8) | b;

    auto body = ChallengeBody(issued, nonce.data(), difficulty);
    auto expected = Trinity::Crypto::HMAC_SHA256::GetDigestOf(key, static_cast<uint8 const*>(body.data()), body.size());
    if (!SafeEquals(std::string_view(reinterpret_cast<char const*>(mac.data()), mac.size()),
        std::string_view(reinterpret_cast<char const*>(expected.data()), mac.size())))
        return ChallengeError::BadMac;

    if (now < issued + minAgeSeconds)
        return ChallengeError::TooFresh;
    if (now > issued + maxAgeSeconds)
        return ChallengeError::Expired;

    if (WorkBits(challenge, solution) < difficulty)
        return ChallengeError::NotSolved;

    if (issuedAt)
        *issuedAt = issued;
    return ChallengeError::None;
}

bool UsedChallenges::MarkUsed(std::string_view challenge, uint64 expiresAt, uint64 now)
{
    std::lock_guard<std::mutex> lock(_lock);

    // forget the expired ones first: they fail the age check anyway
    for (auto itr = _used.begin(); itr != _used.end();)
    {
        if (itr->second < now)
            itr = _used.erase(itr);
        else
            ++itr;
    }

    return _used.emplace(std::string(challenge), expiresAt).second;
}

std::size_t UsedChallenges::Size() const
{
    std::lock_guard<std::mutex> lock(_lock);
    return _used.size();
}

// -------------------------------------------------------------------------------------------------- recovery code

std::string MakeRecoveryCode(RecoveryKey const& key, uint32 accountId, uint8 const* salt, std::size_t saltLength)
{
    std::vector<uint8> body;
    body.reserve(8 + 4 + saltLength);
    body.insert(body.end(), { 'r', 'e', 'c', 'o', 'v', 'e', 'r', 'y' });
    for (int i = 0; i < 4; ++i)
        body.push_back(uint8(accountId >> (24 - 8 * i)));
    body.insert(body.end(), salt, salt + saltLength);
    auto mac = Trinity::Crypto::HMAC_SHA256::GetDigestOf(key, static_cast<uint8 const*>(body.data()), body.size());

    // the first 100 bits of the mac, 5 bits per character
    std::string code;
    for (std::size_t i = 0; i < RECOVERY_CODE_CHARS; ++i)
    {
        if (i && i % 5 == 0)
            code += '-';
        std::size_t const bit = i * 5;
        uint32 const window = (uint32(mac[bit / 8]) << 8) | mac[bit / 8 + 1];
        code += JOIN_ALPHABET[(window >> (11 - bit % 8)) & 0x1F];
    }
    return code;
}

JoinHistory ParseJoinHistory(std::string_view text)
{
    JoinHistory history;
    while (!text.empty())
    {
        std::size_t end = text.find('\n');
        std::string_view line = text.substr(0, end);
        text = end == std::string_view::npos ? std::string_view() : text.substr(end + 1);
        while (!line.empty() && (line.back() == '\r' || line.back() == ' '))
            line.remove_suffix(1);

        if (line.substr(0, 8) == "current " && IsJoinCode(line.substr(8)))
            history.Current = std::string(line.substr(8));
        else if (line.substr(0, 4) == "old ")
        {
            line.remove_prefix(4);
            std::size_t space = line.find(' ');
            if (space == std::string_view::npos || space == 0 || space > 20)
                continue;
            uint64 at = 0;
            bool number = true;
            for (char c : line.substr(0, space))
            {
                if (c < '0' || c > '9')
                    number = false;
                else
                    at = at * 10 + uint64(c - '0');
            }
            std::string_view code = line.substr(space + 1);
            if (number && IsJoinCode(code))
                history.Old.emplace_back(std::string(code), at);
        }
    }
    return history;
}

std::string FormatJoinHistory(JoinHistory const& history)
{
    std::string text;
    if (!history.Current.empty())
        text += "current " + history.Current + "\n";
    for (auto const& [code, at] : history.Old)
        text += "old " + std::to_string(at) + " " + code + "\n";
    return text;
}

bool NoteJoinCode(JoinHistory& history, std::string const& code, uint64 now, uint32 keep)
{
    if (code.empty() || JoinCodeKey(code) == JoinCodeKey(history.Current))
        return false;

    // a code that comes back (the address changed back) is the current one again, not an old one
    std::string const key = JoinCodeKey(code);
    history.Old.erase(std::remove_if(history.Old.begin(), history.Old.end(), [&key](auto const& old) { return JoinCodeKey(old.first) == key; }),
        history.Old.end());
    if (!history.Current.empty())
        history.Old.insert(history.Old.begin(), { history.Current, now });
    if (history.Old.size() > keep)
        history.Old.resize(keep);
    history.Current = code;
    return true;
}

JoinState CheckJoinCode(JoinHistory const& history, std::string_view asked, uint64 now, bool forward, uint32 forwardDays)
{
    if (asked.empty() || history.Current.empty())
        return JoinState::Unknown;
    std::string const key = JoinCodeKey(asked);
    if (key == JoinCodeKey(history.Current))
        return JoinState::Current;
    if (!forward)
        return JoinState::Unknown;
    for (auto const& [code, at] : history.Old)
        if (JoinCodeKey(code) == key)
            return (!forwardDays || now <= at + uint64(forwardDays) * 86400) ? JoinState::New : JoinState::Unknown;
    return JoinState::Unknown;
}

bool IsSafeHost(std::string_view host)
{
    if (host.empty() || host.size() > 255)
        return false;
    for (char c : host)
        if (!((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '.' || c == '-' || c == ':'
            || c == '[' || c == ']'))
            return false;
    return true;
}

std::string DiscordCallerKey(std::string_view userId)
{
    if (userId.empty() || userId.size() > 20)
        return {};
    for (char c : userId)
        if (c < '0' || c > '9')
            return {};
    return "discord:" + std::string(userId);
}

std::vector<std::string> SplitList(std::string_view list)
{
    std::vector<std::string> items;
    while (!list.empty())
    {
        std::size_t comma = list.find(',');
        std::string_view item = list.substr(0, comma);
        list = comma == std::string_view::npos ? std::string_view() : list.substr(comma + 1);
        while (!item.empty() && (item.front() == ' ' || item.front() == '\t'))
            item.remove_prefix(1);
        while (!item.empty() && (item.back() == ' ' || item.back() == '\t'))
            item.remove_suffix(1);
        if (!item.empty())
            items.emplace_back(item);
    }
    return items;
}

std::string NormalizeRecoveryCode(std::string_view input)
{
    std::string chars;
    for (char c : input)
    {
        if (c == ' ' || c == '-' || c == '\t')
            continue;
        c = ToUpperAscii(c);
        if (c == 'O')
            c = '0';
        else if (c == 'I' || c == 'L')
            c = '1';
        if (JOIN_ALPHABET.find(c) == std::string_view::npos || chars.size() >= RECOVERY_CODE_CHARS)
            return {};
        chars += c;
    }
    if (chars.size() != RECOVERY_CODE_CHARS)
        return {};

    std::string code;
    for (std::size_t i = 0; i < chars.size(); ++i)
    {
        if (i && i % 5 == 0)
            code += '-';
        code += chars[i];
    }
    return code;
}

// ------------------------------------------------------------------------------------------------------- limiting

bool WindowAllows(std::deque<Clock::time_point>& hits, Clock::time_point now, Seconds window, uint32 max)
{
    // forget the events that left the window (one exactly 'window' old is out, as in Prune)
    while (!hits.empty() && now - hits.front() >= window)
        hits.pop_front();

    // a refused event is not recorded: the deque never grows past 'max', and a caller that keeps knocking is let in again as
    // soon as its oldest counted event leaves the window
    if (hits.size() >= max)
        return false;

    hits.push_back(now);
    return true;
}

void SlidingWindowLimiter::Configure(Seconds window, uint32 max)
{
    std::lock_guard<std::mutex> lock(_lock);
    _window = window;
    _max = max;
}

bool SlidingWindowLimiter::Hit(std::string const& key, Clock::time_point now)
{
    std::lock_guard<std::mutex> lock(_lock);
    if (!_max)
        return true;
    return WindowAllows(_hits[key], now, _window, _max);
}

void SlidingWindowLimiter::Prune(Clock::time_point now)
{
    std::lock_guard<std::mutex> lock(_lock);
    for (auto itr = _hits.begin(); itr != _hits.end();)
    {
        std::deque<Clock::time_point>& hits = itr->second;
        while (!hits.empty() && now - hits.front() >= _window)
            hits.pop_front();
        if (hits.empty())
            itr = _hits.erase(itr);
        else
            ++itr;
    }
}

std::size_t SlidingWindowLimiter::KeyCount() const
{
    std::lock_guard<std::mutex> lock(_lock);
    return _hits.size();
}

// ---------------------------------------------------------------------------------------------------- web helpers

bool UrlDecode(std::string_view in, std::string& out)
{
    out.clear();
    out.reserve(in.size());
    for (std::size_t i = 0; i < in.size(); ++i)
    {
        char c = in[i];
        if (c == '+')
            out += ' ';
        else if (c == '%')
        {
            if (i + 2 >= in.size())
                return false;
            int hi = HexValue(in[i + 1]);
            int lo = HexValue(in[i + 2]);
            if (hi < 0 || lo < 0)
                return false;
            out += char(hi * 16 + lo);
            i += 2;
        }
        else
            out += c;
    }
    return true;
}

std::map<std::string, std::string> ParseForm(std::string_view body)
{
    std::map<std::string, std::string> fields;
    while (!body.empty())
    {
        std::size_t amp = body.find('&');
        std::string_view pair = body.substr(0, amp);
        std::size_t eq = pair.find('=');
        std::string key, value;
        if (UrlDecode(pair.substr(0, eq), key) && (eq == std::string_view::npos || UrlDecode(pair.substr(eq + 1), value)) && !key.empty())
            fields.emplace(std::move(key), std::move(value));
        if (amp == std::string_view::npos)
            break;
        body.remove_prefix(amp + 1);
    }
    return fields;
}

std::string QueryValue(std::string_view target, std::string_view name)
{
    std::size_t q = target.find('?');
    if (q == std::string_view::npos)
        return {};
    auto fields = ParseForm(target.substr(q + 1));
    auto itr = fields.find(std::string(name));
    return itr != fields.end() ? itr->second : std::string();
}

std::string JsonEscape(std::string_view in)
{
    std::string out;
    out.reserve(in.size() + 2);
    for (char c : in)
    {
        switch (c)
        {
            case '"': out += "\\\""; break;
            case '\\': out += "\\\\"; break;
            case '\n': out += "\\n"; break;
            case '\r': out += "\\r"; break;
            case '\t': out += "\\t"; break;
            case '<': out += "\\u003c"; break;   // never closes a script tag, wherever the JSON ends up
            case '>': out += "\\u003e"; break;
            case '&': out += "\\u0026"; break;
            default:
                if (uint8(c) < 0x20)
                    out += Trinity::StringFormat("\\u{:04x}", uint8(c));
                else
                    out += c;
                break;
        }
    }
    return out;
}

bool SafeEquals(std::string_view a, std::string_view b)
{
    std::size_t const length = std::max(a.size(), b.size());
    uint8 diff = a.size() == b.size() ? 0 : 1;
    for (std::size_t i = 0; i < length; ++i)
    {
        uint8 const ca = i < a.size() ? uint8(a[i]) : 0;
        uint8 const cb = i < b.size() ? uint8(b[i]) : 0;
        diff |= ca ^ cb;
    }
    return diff == 0;
}

std::string HexEncode(uint8 const* data, std::size_t length)
{
    static char const digits[] = "0123456789abcdef";
    std::string out;
    out.reserve(length * 2);
    for (std::size_t i = 0; i < length; ++i)
    {
        out += digits[data[i] >> 4];
        out += digits[data[i] & 0xF];
    }
    return out;
}

bool HexDecode(std::string_view hex, uint8* out, std::size_t length)
{
    if (hex.size() != length * 2)
        return false;
    for (std::size_t i = 0; i < length; ++i)
    {
        int hi = HexValue(hex[2 * i]);
        int lo = HexValue(hex[2 * i + 1]);
        if (hi < 0 || lo < 0)
            return false;
        out[i] = uint8(hi * 16 + lo);
    }
    return true;
}

// ---------------------------------------------------------------------------------------------------- join code

std::string JoinCodeKey(std::string_view code)
{
    // the launcher's own reading: upper case, separators dropped, O read as 0 and I/L as 1
    std::string s;
    for (char c : code)
    {
        c = ToUpperAscii(c);
        if (c == '-' || c == '_' || c == '.' || c == ' ')
            continue;
        if (c == 'O')
            c = '0';
        else if (c == 'I' || c == 'L')
            c = '1';
        s += c;
    }
    return s;
}

bool IsJoinCode(std::string_view code)
{
    if (code.size() < 20 || code.size() > 400)
        return false;

    std::string s = JoinCodeKey(code);
    if (!s.starts_with("WFB"))
        return false;
    s.erase(0, 3);

    std::vector<uint8> bytes;
    uint32 buffer = 0;
    int bits = 0;
    for (char c : s)
    {
        std::size_t value = JOIN_ALPHABET.find(c);
        if (value == std::string_view::npos)
            return false;
        buffer = ((buffer << 5) | uint32(value)) & 0xFFFF;
        bits += 5;
        if (bits >= 8)
        {
            bytes.push_back(uint8(buffer >> (bits - 8)));
            bits -= 8;
        }
    }

    // version, flags, 4 address bytes, 16 certificate bytes, name length, then two check bytes
    if (bytes.size() < 2 + 4 + 16 + 1 + 2)
        return false;
    if (bytes[0] != 1 && bytes[0] != 2)
        return false;

    std::size_t body = bytes.size() - 2;
    auto sum = Trinity::Crypto::SHA256::GetDigestOf(static_cast<uint8 const*>(bytes.data()), std::size_t(body));
    return sum[0] == bytes[body] && sum[1] == bytes[body + 1];
}

std::string ReadJoinCodeFile(std::string const& path)
{
    std::ifstream file(path, std::ios::binary);
    if (!file)
        return {};

    std::string line;
    std::string bare;
    for (int lines = 0; lines < 200 && std::getline(file, line); ++lines)
    {
        while (!line.empty() && (line.back() == '\r' || line.back() == ' ' || line.back() == '\t'))
            line.pop_back();
        std::size_t start = line.find_first_not_of(" \t\xEF\xBB\xBF");   // spaces and a UTF-8 byte order mark
        if (start == std::string::npos)
            continue;
        std::string_view view = std::string_view(line).substr(start);
        if (view.starts_with("code="))
        {
            std::string_view code = view.substr(5);
            return IsJoinCode(code) ? std::string(code) : std::string();
        }
        if (bare.empty() && IsJoinCode(view))
            bare = view;
    }
    return bare;
}
}
