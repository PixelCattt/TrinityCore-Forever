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

#ifndef REGISTER_PANEL_RULES_H
#define REGISTER_PANEL_RULES_H

/*
 * The Register Panel's rules, without any game or network state, so tests can check them one by one:
 * account name and password checks, the proof of work that makes mass sign-ups expensive, the sliding
 * window limits, form parsing and the launcher join code. Nothing here touches the database.
 */

#include "Define.h"
#include "Duration.h"
#include <array>
#include <deque>
#include <map>
#include <mutex>
#include <string>
#include <string_view>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace RegisterPanel::Rules
{
// ---------------------------------------------------------------------------------------------------------- names

enum class NameError
{
    None,
    TooShort,
    TooLong,
    BadCharacter,   // only A-Z a-z 0-9 . _ -
    BadEdge,        // must start and end with a letter or digit
    BadEmail,       // holds an @ but is no plausible e-mail address
};

// What the player types to sign up: a plain name (the panel adds @domain) or a whole e-mail address.
NameError CheckAccountName(std::string_view name, std::size_t minLength, std::size_t maxLength);

// "name@domain", the Battle.net login the core stores (it upper-cases it itself).
std::string MakeLogin(std::string_view name, std::string_view domain);

// What a player types to name an existing account: "name" (the panel's domain is added), "name@domain" or any
// other Battle.net e-mail. Returns it upper-cased the way the login database keeps it, or empty when it cannot be one.
std::string NormalizeLogin(std::string_view input, std::string_view domain);

// ------------------------------------------------------------------------------------------------------ passwords

enum class PasswordError
{
    None,
    TooShort,
    TooLong,
    BadCharacter,   // printable ASCII without space, the client keyboard can type it everywhere
    SameAsName,
};

PasswordError CheckPassword(std::string_view password, std::string_view name, std::size_t minLength, std::size_t maxLength);

// -------------------------------------------------------------------------------------------------- proof of work

// A challenge is "<issued, 16 hex><nonce, 32 hex><mac, 32 hex>". The mac binds issue time, nonce and difficulty to a
// key only this server process knows, so the server keeps no list of handed out challenges, only of used ones.
using ChallengeKey = std::array<uint8, 32>;

constexpr std::size_t CHALLENGE_LENGTH = 16 + 32 + 32;
constexpr std::size_t MAX_SOLUTION_LENGTH = 20;
constexpr uint32 MAX_DIFFICULTY = 28;

std::string MakeChallenge(ChallengeKey const& key, uint64 issuedAt, std::array<uint8, 16> const& nonce, uint32 difficulty);

enum class ChallengeError
{
    None,
    Malformed,
    BadMac,         // not made by this server (or made before a restart), or for another difficulty
    TooFresh,       // the form was sent faster than a person can fill it in
    Expired,
    NotSolved,      // the work does not have enough leading zero bits
};

// issuedAt is returned for the used-challenge list. now/issued are unix seconds.
ChallengeError CheckChallenge(ChallengeKey const& key, std::string_view challenge, std::string_view solution, uint32 difficulty,
    uint64 now, uint64 minAgeSeconds, uint64 maxAgeSeconds, uint64* issuedAt = nullptr);

// Number of leading zero bits of SHA-256("<challenge>:<solution>"). Exposed for the tests.
uint32 WorkBits(std::string_view challenge, std::string_view solution);

// Challenges that were already spent once, until they expire anyway. Thread safe.
class UsedChallenges
{
public:
    // false when the challenge was used before
    bool MarkUsed(std::string_view challenge, uint64 expiresAt, uint64 now);
    std::size_t Size() const;

private:
    mutable std::mutex _lock;
    std::unordered_map<std::string, uint64> _used;
};

// -------------------------------------------------------------------------------------------------- recovery code

// A recovery code replaces "forgot password" e-mails: the page shows it once after sign-up and after every password
// change. It is an HMAC of the account id and the account's current SRP salt under a key that stays on the server
// (RegisterPanel.Recovery.KeyFile), so nothing is stored for it, and every password change (new salt) makes the old
// code worthless. Shown as 4 groups of 5 Crockford base32 characters (100 bits).
using RecoveryKey = std::array<uint8, 32>;

constexpr std::size_t RECOVERY_CODE_CHARS = 20;

std::string MakeRecoveryCode(RecoveryKey const& key, uint32 accountId, uint8 const* salt, std::size_t saltLength);

// Upper-cases, drops spaces and dashes, reads O as 0 and I/L as 1, and groups it like MakeRecoveryCode.
// Empty when it is not 20 base32 characters.
std::string NormalizeRecoveryCode(std::string_view input);

// The limit key of a Discord bot call: "discord:" + the user's snowflake id (1 to 20 digits), or empty when the id
// is not one. Bot calls all come from one address, so they are limited per Discord user instead of per IP.
std::string DiscordCallerKey(std::string_view userId);

// "a, b,,c " -> {"a", "b", "c"}
std::vector<std::string> SplitList(std::string_view list);

// ------------------------------------------------------------------------------------------------------- limiting

using Clock = std::chrono::steady_clock;

// Decides whether one more event fits into a sliding window of `window` that may hold at most `max` events.
// hits holds the times of earlier events, oldest first; the function may drop old entries and must append `now`
// when it allows the event.
bool WindowAllows(std::deque<Clock::time_point>& hits, Clock::time_point now, Seconds window, uint32 max);

// One sliding window per key (an IP address, or "" for a global limit). Thread safe.
class SlidingWindowLimiter
{
public:
    SlidingWindowLimiter(Seconds window, uint32 max) : _window(window), _max(max) { }

    void Configure(Seconds window, uint32 max);

    // true = allowed (and counted). max 0 = no limit.
    bool Hit(std::string const& key, Clock::time_point now);

    // drops keys whose windows are empty, call now and then
    void Prune(Clock::time_point now);

    std::size_t KeyCount() const;

private:
    mutable std::mutex _lock;
    Seconds _window;
    uint32 _max;
    std::unordered_map<std::string, std::deque<Clock::time_point>> _hits;
};

// ---------------------------------------------------------------------------------------------------- web helpers

// application/x-www-form-urlencoded, "a=1&b=x%20y" -> { a: "1", b: "x y" }. Keys seen twice keep the first value.
std::map<std::string, std::string> ParseForm(std::string_view body);

// %xx and '+' decoding; false for a broken escape
bool UrlDecode(std::string_view in, std::string& out);

// value of "name=" in the query string of a request target, url-decoded, empty when missing
std::string QueryValue(std::string_view target, std::string_view name);

std::string JsonEscape(std::string_view in);

// constant time compare, so a secret can't be guessed one character at a time
bool SafeEquals(std::string_view a, std::string_view b);

std::string HexEncode(uint8 const* data, std::size_t length);
bool HexDecode(std::string_view hex, uint8* out, std::size_t length);

// ---------------------------------------------------------------------------------------------------- join code

// The launcher's join code: "WFB-" followed by Crockford base32 groups and dashes, with version and checksum.
bool IsJoinCode(std::string_view code);

// Reads a join code from the launcher's settings file ("code=WFB-..." line, as in friends-launcher.txt), or from a
// file that holds only the code. Empty when there is none or it is not a join code.
std::string ReadJoinCodeFile(std::string const& path);

// Join code forwarding: the code in use and the ones it replaced, newest first, each with the time it was replaced.
// Who still has an old code can ask the panel for the new one.
struct JoinHistory
{
    std::string Current;
    std::vector<std::pair<std::string, uint64>> Old;
};

// File format, one per line: "current <code>" and "old <unix time> <code>". Lines that are not that are skipped.
JoinHistory ParseJoinHistory(std::string_view text);
std::string FormatJoinHistory(JoinHistory const& history);

// The code in use is now `code`: the one before goes to Old (at most `keep` kept). False when nothing changed.
bool NoteJoinCode(JoinHistory& history, std::string const& code, uint64 now, uint32 keep);

enum class JoinState
{
    Current,    // the asked code is the one in use
    New,        // an old one, still forwarded: tell the new one
    Unknown     // never ours, too old, or forwarding is off
};

// forwardDays 0 = an old code is forwarded as long as it is kept
JoinState CheckJoinCode(JoinHistory const& history, std::string_view asked, uint64 now, bool forward, uint32 forwardDays);

// A join code read the way the launcher reads it (upper case, no separators, O = 0, I/L = 1): equal keys, same code.
std::string JoinCodeKey(std::string_view code);

// A Host header that may go into the join script: host name or address, optional port, nothing else.
bool IsSafeHost(std::string_view host);
}

#endif // REGISTER_PANEL_RULES_H
