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

#include "CryptoHash.h"
#include "RegisterPanelRules.h"
#include <filesystem>
#include <fstream>
#include <string>

using namespace RegisterPanel::Rules;

namespace
{
ChallengeKey TestKey(uint8 seed)
{
    ChallengeKey key;
    for (std::size_t i = 0; i < key.size(); ++i)
        key[i] = uint8(seed + i * 7);
    return key;
}

std::array<uint8, 16> TestNonce()
{
    std::array<uint8, 16> nonce;
    for (std::size_t i = 0; i < nonce.size(); ++i)
        nonce[i] = uint8(0xA0 + i);
    return nonce;
}

// the browser's job: count up until the hash has enough leading zero bits
std::string Solve(std::string const& challenge, uint32 difficulty)
{
    for (uint64 n = 0;; ++n)
    {
        std::string solution = std::to_string(n);
        if (WorkBits(challenge, solution) >= difficulty)
            return solution;
    }
}
}

namespace
{
std::string EncodeJoinCode(std::vector<uint8> bytes)
{
    auto sum = Trinity::Crypto::SHA256::GetDigestOf(static_cast<uint8 const*>(bytes.data()), bytes.size());
    bytes.push_back(sum[0]);
    bytes.push_back(sum[1]);

    static char const alphabet[] = "0123456789ABCDEFGHJKMNPQRSTVWXYZ";
    std::string s;
    uint32 buffer = 0;
    int bits = 0;
    for (uint8 x : bytes)
    {
        buffer = (buffer << 8) | x;
        bits += 8;
        while (bits >= 5)
        {
            s += alphabet[(buffer >> (bits - 5)) & 31];
            bits -= 5;
        }
    }
    if (bits > 0)
        s += alphabet[(buffer << (5 - bits)) & 31];

    std::string code = "WFB";
    for (std::size_t i = 0; i < s.size(); i += 5)
        code += "-" + s.substr(i, 5);
    return code;
}

std::string SampleJoinCode()
{
    std::vector<uint8> b = { 1, 0, 203, 0, 113, 7 };
    for (int i = 0; i < 16; ++i)
        b.push_back(uint8(i * 11));
    b.push_back(4);
    for (char c : std::string("Test"))
        b.push_back(uint8(c));
    return EncodeJoinCode(b);
}
}

TEST_CASE("RegisterPanel account names", "[RegisterPanel]")
{
    CHECK(CheckAccountName("Thrall", 3, 32) == NameError::None);
    CHECK(CheckAccountName("jaina.proud-moore_2", 3, 32) == NameError::None);
    CHECK(CheckAccountName("ab", 3, 32) == NameError::TooShort);
    CHECK(CheckAccountName(std::string(33, 'a'), 3, 32) == NameError::TooLong);
    CHECK(CheckAccountName("with space", 3, 32) == NameError::BadCharacter);
    // an @ makes it an e-mail address: checked as one, length limits of plain names do not apply
    CHECK(CheckAccountName("player@example.com", 3, 32) == NameError::None);
    CHECK(CheckAccountName("a@b.de", 8, 32) == NameError::None);
    CHECK(CheckAccountName("first.last+wow@mail.example.org", 3, 16) == NameError::None);
    CHECK(CheckAccountName("mail@host", 3, 32) == NameError::BadEmail);
    CHECK(CheckAccountName("@example.com", 3, 32) == NameError::BadEmail);
    CHECK(CheckAccountName("player@", 3, 32) == NameError::BadEmail);
    CHECK(CheckAccountName("a@b@example.com", 3, 32) == NameError::BadEmail);
    CHECK(CheckAccountName("with space@example.com", 3, 32) == NameError::BadEmail);
    CHECK(CheckAccountName("player@example..com", 3, 32) == NameError::BadEmail);
    CHECK(CheckAccountName("player@.example.com", 3, 32) == NameError::BadEmail);
    CHECK(CheckAccountName("player@example.", 3, 32) == NameError::BadEmail);
    CHECK(CheckAccountName(std::string(65, 'a') + "@example.com", 3, 32) == NameError::BadEmail);
    CHECK(CheckAccountName("Gr\xC3\xBCn@example.com", 3, 32) == NameError::BadEmail);
    CHECK(CheckAccountName("quote'name", 3, 32) == NameError::BadCharacter);
    CHECK(CheckAccountName("Gr\xC3\xBCn", 3, 32) == NameError::BadCharacter);
    CHECK(CheckAccountName(".hidden", 3, 32) == NameError::BadEdge);
    CHECK(CheckAccountName("trailing-", 3, 32) == NameError::BadEdge);

    CHECK(MakeLogin("Thrall", "local") == "Thrall@local");
    CHECK(MakeLogin("Player@Example.com", "local") == "Player@Example.com");
}

TEST_CASE("RegisterPanel passwords", "[RegisterPanel]")
{
    CHECK(CheckPassword("Secret!42", "Thrall", 8, 64) == PasswordError::None);
    CHECK(CheckPassword("short1", "Thrall", 8, 64) == PasswordError::TooShort);
    CHECK(CheckPassword(std::string(65, 'x'), "Thrall", 8, 64) == PasswordError::TooLong);
    CHECK(CheckPassword("has space1", "Thrall", 8, 64) == PasswordError::BadCharacter);
    CHECK(CheckPassword("tab\there12", "Thrall", 8, 64) == PasswordError::BadCharacter);
    CHECK(CheckPassword("Gr\xC3\xBCnGr\xC3\xBCn", "Thrall", 8, 64) == PasswordError::BadCharacter);
    CHECK(CheckPassword("THRALLOFORC", "thralloforc", 8, 64) == PasswordError::SameAsName);
}

TEST_CASE("RegisterPanel proof of work", "[RegisterPanel]")
{
    ChallengeKey const key = TestKey(3);
    uint64 const issued = 1'800'000'000;
    uint32 const difficulty = 10;
    std::string const challenge = MakeChallenge(key, issued, TestNonce(), difficulty);
    REQUIRE(challenge.size() == CHALLENGE_LENGTH);

    std::string const solution = Solve(challenge, difficulty);
    REQUIRE(WorkBits(challenge, solution) >= difficulty);

    SECTION("a solved, well timed challenge passes")
    {
        uint64 seen = 0;
        CHECK(CheckChallenge(key, challenge, solution, difficulty, issued + 30, 3, 900, &seen) == ChallengeError::None);
        CHECK(seen == issued);
    }

    SECTION("timing")
    {
        CHECK(CheckChallenge(key, challenge, solution, difficulty, issued + 1, 3, 900) == ChallengeError::TooFresh);
        CHECK(CheckChallenge(key, challenge, solution, difficulty, issued + 901, 3, 900) == ChallengeError::Expired);
    }

    SECTION("a challenge from another key or for another difficulty is refused")
    {
        CHECK(CheckChallenge(TestKey(4), challenge, solution, difficulty, issued + 30, 3, 900) == ChallengeError::BadMac);
        CHECK(CheckChallenge(key, challenge, solution, difficulty - 1, issued + 30, 3, 900) == ChallengeError::BadMac);

        std::string changed = challenge;
        changed[3] = changed[3] == '0' ? '1' : '0';   // a different issue time
        CHECK(CheckChallenge(key, changed, solution, difficulty, issued + 30, 3, 900) == ChallengeError::BadMac);
    }

    SECTION("broken input")
    {
        CHECK(CheckChallenge(key, challenge.substr(1), solution, difficulty, issued + 30, 3, 900) == ChallengeError::Malformed);
        CHECK(CheckChallenge(key, challenge, "", difficulty, issued + 30, 3, 900) == ChallengeError::Malformed);
        CHECK(CheckChallenge(key, challenge, "12a", difficulty, issued + 30, 3, 900) == ChallengeError::Malformed);
        CHECK(CheckChallenge(key, challenge, std::string(21, '1'), difficulty, issued + 30, 3, 900) == ChallengeError::Malformed);
    }

    SECTION("unsolved")
    {
        // find a number that is not a solution
        std::string wrong;
        for (uint64 n = 0; wrong.empty(); ++n)
            if (WorkBits(challenge, std::to_string(n)) < difficulty)
                wrong = std::to_string(n);
        CHECK(CheckChallenge(key, challenge, wrong, difficulty, issued + 30, 3, 900) == ChallengeError::NotSolved);
    }

    SECTION("difficulty 0 needs no work")
    {
        std::string const easy = MakeChallenge(key, issued, TestNonce(), 0);
        CHECK(CheckChallenge(key, easy, "0", 0, issued + 30, 3, 900) == ChallengeError::None);
    }
}

TEST_CASE("RegisterPanel proof of work matches the page's SHA-256", "[RegisterPanel]")
{
    // panel.js has its own SHA-256 (crypto.subtle needs https); both sides must count the same bits.
    // SHA-256("forevercore:42") = 0008cdf2... : 12 leading zero bits. SHA-256("abc:0") = 5f36... : 1.
    CHECK(WorkBits("forevercore", "42") == 12);
    CHECK(WorkBits("abc", "0") == 1);
}

TEST_CASE("RegisterPanel used challenges", "[RegisterPanel]")
{
    UsedChallenges used;
    CHECK(used.MarkUsed("a", 100, 10));
    CHECK_FALSE(used.MarkUsed("a", 100, 20));
    CHECK(used.MarkUsed("b", 100, 20));
    CHECK(used.Size() == 2);
    // expired ones are forgotten
    CHECK(used.MarkUsed("c", 300, 150));
    CHECK(used.Size() == 1);
}

TEST_CASE("RegisterPanel sliding window", "[RegisterPanel]")
{
    using namespace std::chrono_literals;
    Clock::time_point const t0 = Clock::time_point() + 1000h;
    std::deque<Clock::time_point> hits;

    CHECK(WindowAllows(hits, t0, Seconds(60), 3));
    CHECK(WindowAllows(hits, t0 + 10s, Seconds(60), 3));
    CHECK(WindowAllows(hits, t0 + 20s, Seconds(60), 3));
    CHECK_FALSE(WindowAllows(hits, t0 + 30s, Seconds(60), 3));    // fourth in one minute
    CHECK_FALSE(WindowAllows(hits, t0 + 59s, Seconds(60), 3));
    CHECK(WindowAllows(hits, t0 + 60s, Seconds(60), 3));           // the first one left the window
    CHECK_FALSE(WindowAllows(hits, t0 + 61s, Seconds(60), 3));
    CHECK(WindowAllows(hits, t0 + 200s, Seconds(60), 3));          // all old ones gone
    CHECK(hits.size() <= 3);

    SlidingWindowLimiter limiter(Seconds(60), 2);
    CHECK(limiter.Hit("1.2.3.4", t0));
    CHECK(limiter.Hit("1.2.3.4", t0 + 1s));
    CHECK_FALSE(limiter.Hit("1.2.3.4", t0 + 2s));
    CHECK(limiter.Hit("5.6.7.8", t0 + 2s));                        // another address has its own window
    limiter.Prune(t0 + 120s);
    CHECK(limiter.KeyCount() == 0);

    SlidingWindowLimiter unlimited(Seconds(60), 0);
    for (int i = 0; i < 100; ++i)
        CHECK(unlimited.Hit("x", t0));
}

TEST_CASE("RegisterPanel form and query parsing", "[RegisterPanel]")
{
    auto form = ParseForm("name=Thrall&password=a%26b%3Dc+d&empty=&name=second&broken=%zz");
    CHECK(form["name"] == "Thrall");
    CHECK(form["password"] == "a&b=c d");
    CHECK(form.count("empty") == 1);
    CHECK(form.count("broken") == 0);

    std::string out;
    CHECK_FALSE(UrlDecode("%4", out));
    CHECK(UrlDecode("%41%62", out));
    CHECK(out == "Ab");

    CHECK(QueryValue("/api/name?n=Jaina&x=1", "n") == "Jaina");
    CHECK(QueryValue("/api/name", "n").empty());

    CHECK(JsonEscape("a\"b\\c</script>") == "a\\\"b\\\\c\\u003c/script\\u003e");

    CHECK(SafeEquals("secret", "secret"));
    CHECK_FALSE(SafeEquals("secret", "secreT"));
    CHECK_FALSE(SafeEquals("secret", "secret2"));

    uint8 bytes[3];
    CHECK(HexDecode(HexEncode(reinterpret_cast<uint8 const*>("\x01\xAB\xFF"), 3), bytes, 3));
    CHECK(bytes[1] == 0xAB);
    CHECK_FALSE(HexDecode("0g", bytes, 1));
}

TEST_CASE("RegisterPanel join code", "[RegisterPanel]")
{
    std::string const code = SampleJoinCode();
    REQUIRE(code.starts_with("WFB-"));
    CHECK(IsJoinCode(code));

    std::string lower = code;
    for (char& c : lower)
        c = char(std::tolower(uint8(c)));
    CHECK(IsJoinCode(lower));                       // the launcher reads it in any case

    std::string typo = code;
    typo[6] = typo[6] == 'A' ? 'B' : 'A';
    CHECK_FALSE(IsJoinCode(typo));                  // the check bytes catch a mistyped code
    CHECK_FALSE(IsJoinCode("WFB-HELLO-WORLD-12345"));
    CHECK_FALSE(IsJoinCode("203.0.113.7"));
    CHECK_FALSE(IsJoinCode(""));

    std::filesystem::path file = std::filesystem::temp_directory_path() / "register_panel_join_test.txt";
    {
        std::ofstream out(file, std::ios::binary);
        out << "name=Test\r\npublic=203.0.113.7\r\ncode=" << code << "\r\nmode=auto\r\n";
    }
    CHECK(ReadJoinCodeFile(file.string()) == code);
    {
        std::ofstream out(file, std::ios::binary);
        out << "\xEF\xBB\xBF" << code << "\n";
    }
    CHECK(ReadJoinCodeFile(file.string()) == code);
    {
        std::ofstream out(file, std::ios::binary);
        out << "code=\n";
    }
    CHECK(ReadJoinCodeFile(file.string()).empty());
    std::filesystem::remove(file);
    CHECK(ReadJoinCodeFile(file.string()).empty());
}

TEST_CASE("RegisterPanel login of an existing account", "[RegisterPanel]")
{
    CHECK(NormalizeLogin("Lichtbringer", "local") == "LICHTBRINGER@LOCAL");
    CHECK(NormalizeLogin("  lichtbringer@local ", "local") == "LICHTBRINGER@LOCAL");
    CHECK(NormalizeLogin("Spieler@Example.de", "local") == "SPIELER@EXAMPLE.DE");   // an e-mail made by a GM
    CHECK(NormalizeLogin("", "local").empty());
    CHECK(NormalizeLogin("   ", "local").empty());
    CHECK(NormalizeLogin("@local", "local").empty());
    CHECK(NormalizeLogin("name@", "local").empty());
    CHECK(NormalizeLogin("a@b@c", "local").empty());
    CHECK(NormalizeLogin("two words", "local").empty());
    CHECK(NormalizeLogin("caf\xc3\xa9", "local").empty());
    CHECK(NormalizeLogin(std::string(400, 'a'), "local").empty());
}

TEST_CASE("RegisterPanel recovery code", "[RegisterPanel]")
{
    RecoveryKey const key = TestKey(1);
    std::array<uint8, 32> salt;
    for (std::size_t i = 0; i < salt.size(); ++i)
        salt[i] = uint8(i * 3);

    // reference value from Python's hmac/hashlib, so the bit packing is checked from outside
    std::string const code = MakeRecoveryCode(key, 42, salt.data(), salt.size());
    CHECK(code == "CDA32-AY13R-DCFZE-A2BZC");
    CHECK(code.size() == RECOVERY_CODE_CHARS + 3);

    SECTION("it belongs to one account and one password")
    {
        CHECK(MakeRecoveryCode(key, 43, salt.data(), salt.size()) != code);
        std::array<uint8, 32> newSalt = salt;
        newSalt[31] ^= 1;
        CHECK(MakeRecoveryCode(key, 42, newSalt.data(), newSalt.size()) != code);
        CHECK(MakeRecoveryCode(TestKey(2), 42, salt.data(), salt.size()) != code);
    }

    SECTION("typed back the way people type")
    {
        CHECK(NormalizeRecoveryCode(code) == code);
        CHECK(NormalizeRecoveryCode("cda32 ay13r dcfze a2bzc") == code);
        CHECK(NormalizeRecoveryCode("CDA32AY13RDCFZEA2BZC") == code);
        CHECK(NormalizeRecoveryCode("CDA32-AYl3R-DCFZE-A2BZC") == code);   // l for 1
        CHECK(NormalizeRecoveryCode("0O0O0-00000-00000-00000") == "00000-00000-00000-00000");
    }

    SECTION("anything else is no code")
    {
        CHECK(NormalizeRecoveryCode("").empty());
        CHECK(NormalizeRecoveryCode("CDA32-AY13R-DCFZE-A2BZ").empty());     // 19
        CHECK(NormalizeRecoveryCode("CDA32-AY13R-DCFZE-A2BZCC").empty());   // 21
        CHECK(NormalizeRecoveryCode("CDA32-AY13R-DCFZE-A2BZU").empty());    // U is not in the alphabet
        CHECK(NormalizeRecoveryCode("CDA32_AY13R_DCFZE_A2BZC").empty());
    }
}

TEST_CASE("RegisterPanel join code forwarding", "[RegisterPanel]")
{
    // three valid codes: built like the join code test above, so IsJoinCode accepts them
    auto make = [](uint8 n)
    {
        std::vector<uint8> v = { 1, 0, 10, 0, 0, n };
        for (int i = 0; i < 16; ++i)
            v.push_back(uint8(i + n));
        v.push_back(4);
        for (char ch : std::string("Test"))
            v.push_back(uint8(ch));
        return EncodeJoinCode(v);
    };
    std::string const a = make(1), b = make(2), c = make(3);
    REQUIRE(IsJoinCode(a));
    REQUIRE(IsJoinCode(b));
    REQUIRE(IsJoinCode(c));
    REQUIRE(a != b);

    JoinHistory h;
    CHECK(CheckJoinCode(h, a, 1000, true, 30) == JoinState::Unknown);   // nothing known yet
    CHECK(NoteJoinCode(h, a, 1000, 5));
    CHECK_FALSE(NoteJoinCode(h, a, 1001, 5));
    CHECK(h.Old.empty());
    CHECK(CheckJoinCode(h, a, 1000, true, 30) == JoinState::Current);
    std::string lower = a;
    for (char& ch : lower)
        ch = char(std::tolower(uint8(ch)));
    CHECK(CheckJoinCode(h, lower, 1000, true, 30) == JoinState::Current);    // read like the launcher does
    CHECK_FALSE(NoteJoinCode(h, lower, 1001, 5));

    CHECK(NoteJoinCode(h, b, 2000, 5));
    REQUIRE(h.Old.size() == 1);
    CHECK(h.Old[0].first == a);
    CHECK(h.Old[0].second == 2000);
    CHECK(CheckJoinCode(h, a, 2000, true, 30) == JoinState::New);
    CHECK(CheckJoinCode(h, b, 2000, true, 30) == JoinState::Current);
    CHECK(CheckJoinCode(h, c, 2000, true, 30) == JoinState::Unknown);
    CHECK(CheckJoinCode(h, a, 2000, false, 30) == JoinState::Unknown);   // forwarding off
    CHECK(CheckJoinCode(h, b, 2000, false, 30) == JoinState::Current);
    CHECK(CheckJoinCode(h, a, 2000 + 30 * 86400, true, 30) == JoinState::New);
    CHECK(CheckJoinCode(h, a, 2001 + 30 * 86400, true, 30) == JoinState::Unknown);  // too old
    CHECK(CheckJoinCode(h, a, 2001 + 3000 * 86400, true, 0) == JoinState::New);    // 0 = while kept

    // the address changes back: a is current again and no longer an old one
    CHECK(NoteJoinCode(h, a, 3000, 5));
    REQUIRE(h.Old.size() == 1);
    CHECK(h.Old[0].first == b);
    CHECK(CheckJoinCode(h, a, 3000, true, 30) == JoinState::Current);

    // keep
    CHECK(NoteJoinCode(h, c, 4000, 1));
    REQUIRE(h.Old.size() == 1);
    CHECK(h.Old[0].first == a);
    CHECK(CheckJoinCode(h, b, 4000, true, 30) == JoinState::Unknown);

    SECTION("file")
    {
        JoinHistory back = ParseJoinHistory(FormatJoinHistory(h));
        CHECK(back.Current == h.Current);
        CHECK(back.Old == h.Old);
        JoinHistory messy = ParseJoinHistory("current " + c + "\r\nold x " + a + "\nold 12 nonsense\nhello\nold 77 " + b + "\n");
        CHECK(messy.Current == c);
        REQUIRE(messy.Old.size() == 1);
        CHECK(messy.Old[0] == std::pair<std::string, uint64>(b, 77));
        CHECK(ParseJoinHistory("").Current.empty());
    }

    SECTION("host header")
    {
        CHECK(IsSafeHost("play.example.org:8088"));
        CHECK(IsSafeHost("192.168.1.20:8088"));
        CHECK(IsSafeHost("[::1]:8088"));
        CHECK_FALSE(IsSafeHost(""));
        CHECK_FALSE(IsSafeHost("a'b"));
        CHECK_FALSE(IsSafeHost("a b"));
        CHECK_FALSE(IsSafeHost("evil.com/x"));
        CHECK_FALSE(IsSafeHost("a$(calc)"));
    }
}

TEST_CASE("RegisterPanel Discord caller", "[RegisterPanel]")
{
    SECTION("user ids")
    {
        CHECK(DiscordCallerKey("80351110224678912") == "discord:80351110224678912");
        CHECK(DiscordCallerKey("1") == "discord:1");
        CHECK(DiscordCallerKey("12345678901234567890") == "discord:12345678901234567890");
        CHECK(DiscordCallerKey("").empty());
        CHECK(DiscordCallerKey("123456789012345678901").empty());
        CHECK(DiscordCallerKey("12a4").empty());
        CHECK(DiscordCallerKey("-1").empty());
        CHECK(DiscordCallerKey(" 1").empty());
        CHECK(DiscordCallerKey("127.0.0.1").empty());
    }

    SECTION("address lists")
    {
        CHECK(SplitList("127.0.0.1,::1") == std::vector<std::string>{ "127.0.0.1", "::1" });
        CHECK(SplitList(" 10.0.0.2 ,, 10.0.0.3\t") == std::vector<std::string>{ "10.0.0.2", "10.0.0.3" });
        CHECK(SplitList("").empty());
        CHECK(SplitList(" , ").empty());
    }
}
