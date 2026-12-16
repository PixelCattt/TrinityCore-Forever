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

#include "RegisterPanelService.h"
#include "AccountMgr.h"
#include "BattlenetAccountMgr.h"
#include "Common.h"
#include "Config.h"
#include "CryptoHash.h"
#include "CryptoRandom.h"
#include "DatabaseEnv.h"
#include "GameTime.h"
#include "HMAC.h"
#include "Log.h"
#include "Realm.h"
#include "RealmList.h"
#include "RegisterPanelWebFiles.h"
#include "SRP6.h"
#include "StringFormat.h"
#include "Timer.h"
#include "Util.h"
#include "World.h"
#include <boost/asio/ssl/context.hpp>
#include <algorithm>
#include <ctime>
#include <filesystem>
#include <fstream>
#include <iterator>
#include <sstream>

namespace http = boost::beast::http;

namespace RegisterPanel
{
namespace
{
constexpr char const* LOGGER = "module.registerpanel";
constexpr std::string_view PANEL_VERSION = "1.1.0";
constexpr std::size_t MAX_BODY = 8 * 1024;
constexpr uint64 CHALLENGE_MAX_AGE = 15 * MINUTE;
constexpr uint64 JOIN_TICKET_MAX_AGE = 2 * DAY;
constexpr uint32 PRUNE_INTERVAL_MS = 60 * IN_MILLISECONDS;
constexpr uint64 ACCOUNT_COUNT_CACHE = MINUTE;

// What a page served by the panel may do: only talk to the panel itself, no inline script, no frames.
constexpr std::string_view CONTENT_SECURITY_POLICY =
    "default-src 'none'; script-src 'self'; style-src 'self'; img-src 'self' data:; media-src 'self'; connect-src 'self'; "
    "base-uri 'none'; form-action 'self'; frame-ancestors 'none'";

uint64 UnixNow()
{
    return uint64(std::time(nullptr));
}

std::string_view ContentType(std::string_view name)
{
    if (name.ends_with(".html"))
        return "text/html; charset=utf-8";
    if (name.ends_with(".css"))
        return "text/css; charset=utf-8";
    if (name.ends_with(".js"))
        return "text/javascript; charset=utf-8";
    if (name.ends_with(".svg"))
        return "image/svg+xml";
    if (name.ends_with(".mp4"))
        return "video/mp4";
    if (name.ends_with(".webm"))
        return "video/webm";
    if (name.ends_with(".jpg"))
        return "image/jpeg";
    if (name.ends_with(".webp"))
        return "image/webp";
    if (name.ends_with(".png"))
        return "image/png";
    return "application/octet-stream";
}

Web::EmbeddedFile const* FindEmbedded(std::string_view name)
{
    for (Web::EmbeddedFile const& file : Web::Files)
        if (name == file.Name)
            return &file;
    return nullptr;
}

// the first of these file names that exists in the owner's web folder, or empty
std::string FirstOwnerFile(std::string const& webRoot, std::initializer_list<char const*> names)
{
    if (!webRoot.empty())
        for (char const* name : names)
            if (std::ifstream(webRoot + "/" + name, std::ios::binary))
                return name;
    return {};
}

std::string ConfigString(std::string_view name, std::string_view def)
{
    return sConfigMgr->GetStringDefault(name, def);
}

uint32 ConfigUInt(std::string_view name, int32 def, int32 min, int32 max)
{
    return uint32(std::clamp(sConfigMgr->GetIntDefault(name, def), min, max));
}

// Text put into the join script: only characters that are plain in cmd and PowerShell strings.
std::string ScriptSafe(std::string_view in, std::size_t maxLength)
{
    std::string out;
    for (char c : in)
    {
        if (out.size() >= maxLength)
            break;
        if ((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == ' ' || c == '.' || c == '-' || c == '_')
            out += c;
    }
    return out;
}

// An http(s) URL without characters that could leave a quoted string; empty when it is not one.
std::string SafeUrl(std::string_view url)
{
    if (!url.starts_with("https://") && !url.starts_with("http://"))
        return {};
    for (char c : url)
        if (uint8(c) <= 0x20 || uint8(c) >= 0x7F || c == '"' || c == '\'' || c == '`' || c == '$' || c == '%' || c == '^' || c == '&'
            || c == '<' || c == '>' || c == '|' || c == '\\')
            return {};
    return std::string(url);
}

void ReplaceAll(std::string& text, std::string_view what, std::string_view with)
{
    for (std::size_t at = text.find(what); at != std::string::npos; at = text.find(what, at + with.size()))
        text.replace(at, what.size(), with);
}

// The page's error codes, the keys of its texts in i18n.js.
std::string_view NameErrorCode(Rules::NameError error)
{
    switch (error)
    {
        case Rules::NameError::TooShort: return "name_short";
        case Rules::NameError::TooLong: return "name_long";
        case Rules::NameError::BadCharacter: return "name_chars";
        case Rules::NameError::BadEdge: return "name_edge";
        case Rules::NameError::BadEmail: return "name_email";
        default: return "";
    }
}

std::string_view PasswordErrorCode(Rules::PasswordError error)
{
    switch (error)
    {
        case Rules::PasswordError::TooShort: return "pw_short";
        case Rules::PasswordError::TooLong: return "pw_long";
        case Rules::PasswordError::BadCharacter: return "pw_chars";
        case Rules::PasswordError::SameAsName: return "pw_name";
        default: return "";
    }
}

std::string_view ChallengeErrorCode(Rules::ChallengeError error)
{
    switch (error)
    {
        case Rules::ChallengeError::TooFresh: return "too_fast";
        case Rules::ChallengeError::Expired: return "pow_expired";
        default: return "pow_invalid";
    }
}

void SetJson(Trinity::Net::Http::RequestContext& context, http::status status, std::string body)
{
    context.response.result(status);
    context.response.set(http::field::content_type, "application/json; charset=utf-8");
    context.response.set(http::field::cache_control, "no-store");
    context.response.body() = std::move(body);
}

void SetError(Trinity::Net::Http::RequestContext& context, http::status status, std::string_view code)
{
    SetJson(context, status, Trinity::StringFormat("{{\"ok\":false,\"error\":\"{}\"}}", code));
}

Trinity::Net::Http::RequestHandler const& NoLogHandler()
{
    // request bodies hold passwords: never let the http trace log print them
    static Trinity::Net::Http::RequestHandler const handler = []
    {
        Trinity::Net::Http::RequestHandler h;
        h.Flags = Trinity::Net::Http::RequestHandlerFlag::DoNotLogRequestContent;
        return h;
    }();
    return handler;
}
}

// ---------------------------------------------------------------------------------------------------------- sockets

Trinity::Net::Http::RequestHandlerResult PlainSocket::RequestHandler(Trinity::Net::Http::RequestContext& context)
{
    return sRegisterPanel.Handle(*this, context, false);
}

TlsSocket::TlsSocket(Trinity::Net::IoContextTcpSocket&& socket) : SslSocket(std::move(socket), *sRegisterPanel.GetSslContext())
{
}

Trinity::Net::Http::RequestHandlerResult TlsSocket::RequestHandler(Trinity::Net::Http::RequestContext& context)
{
    return sRegisterPanel.Handle(*this, context, true);
}

// ------------------------------------------------------------------------------------------------------------ panel

Panel::Panel() : _settings(std::make_shared<Settings>()), _running(false), _key(),
    _requests(Seconds(MINUTE), 30), _signUps(Seconds(DAY), 3), _globalSignUps(Seconds(HOUR), 60),
    _accountAttempts(Seconds(HOUR), 5), _ipAttempts(Seconds(HOUR), 10), _discordRequests(Seconds(MINUTE), 10),
    _discordSignUps(Seconds(DAY), 1), _discordAttempts(Seconds(HOUR), 5), _recoveryKey(), _recoveryReady(false),
    _accountCount(0), _accountCountAt(0), _players(0), _uptime(0), _ticked(false), _pruneTimer(0)
{
}

Panel::~Panel() = default;

Panel& Panel::Instance()
{
    static Panel instance;
    return instance;
}

std::shared_ptr<Settings const> Panel::GetSettings() const
{
    std::lock_guard<std::mutex> lock(_settingsLock);
    return _settings;
}

void Panel::LoadSettings(bool reload)
{
    auto s = std::make_shared<Settings>();
    s->Enable = sConfigMgr->GetBoolDefault("RegisterPanel.Enable", false);
    s->BindIp = ConfigString("RegisterPanel.BindIP", "0.0.0.0");
    s->Port = uint16(ConfigUInt("RegisterPanel.Port", 8088, 1, 0xFFFF));
    s->Tls = sConfigMgr->GetBoolDefault("RegisterPanel.TLS.Enable", false);
    s->TlsCertificateChain = ConfigString("RegisterPanel.TLS.CertificateChain", "");
    s->TlsPrivateKey = ConfigString("RegisterPanel.TLS.PrivateKey", "");

    s->Open = sConfigMgr->GetBoolDefault("RegisterPanel.Open", true);
    s->Title = ConfigString("RegisterPanel.Title", "");
    s->AccountDomain = ConfigString("RegisterPanel.AccountDomain", "local");
    s->NameMinLength = ConfigUInt("RegisterPanel.Name.MinLength", 3, 2, 32);
    s->NameMaxLength = std::max(s->NameMinLength, ConfigUInt("RegisterPanel.Name.MaxLength", 32, 2, 64));
    s->PasswordMinLength = ConfigUInt("RegisterPanel.Password.MinLength", 8, 6, 64);
    s->PasswordMaxLength = std::max(s->PasswordMinLength, ConfigUInt("RegisterPanel.Password.MaxLength", 64, 6, 128));
    s->InviteCode = ConfigString("RegisterPanel.InviteCode", "");
    s->NameCheck = sConfigMgr->GetBoolDefault("RegisterPanel.NameCheck", false);

    s->PasswordChange = sConfigMgr->GetBoolDefault("RegisterPanel.PasswordChange.Enable", false);
    s->Recovery = sConfigMgr->GetBoolDefault("RegisterPanel.Recovery.Enable", false);
    s->RecoveryKeyFile = ConfigString("RegisterPanel.Recovery.KeyFile", "register_panel.key");
    s->AllowGmAccounts = sConfigMgr->GetBoolDefault("RegisterPanel.AllowGMAccounts", false);

    s->LimitPerIpPerDay = ConfigUInt("RegisterPanel.Limit.AccountsPerIpPerDay", 3, 0, 1000);
    s->LimitRequestsPerMinute = ConfigUInt("RegisterPanel.Limit.RequestsPerMinute", 30, 0, 10000);
    s->LimitGlobalPerHour = ConfigUInt("RegisterPanel.Limit.AccountsPerHour", 60, 0, 100000);
    // 0 would mean "no limit" for guessing passwords: at least one try per hour stays the floor
    s->LimitAttemptsPerAccount = ConfigUInt("RegisterPanel.Limit.PasswordTriesPerAccount", 5, 1, 100);
    s->LimitAttemptsPerIp = ConfigUInt("RegisterPanel.Limit.PasswordTriesPerIp", 10, 1, 1000);
    s->Difficulty = ConfigUInt("RegisterPanel.ProofOfWork.Difficulty", 18, 0, int32(Rules::MAX_DIFFICULTY));
    s->MinFormSeconds = ConfigUInt("RegisterPanel.MinFormSeconds", 3, 0, 600);
    s->TrustedProxy = ConfigString("RegisterPanel.TrustedProxy", "");

    s->JoinCode = ConfigString("RegisterPanel.JoinCode", "");
    s->JoinCodeFile = ConfigString("RegisterPanel.JoinCodeFile", "");
    s->ShowJoinCode = ConfigUInt("RegisterPanel.ShowJoinCode", 0, 0, 2);
    s->LauncherUrl = SafeUrl(ConfigString("RegisterPanel.LauncherUrl",
        "https://github.com/Karrz1/Karrz-playerbots-wow-forever/releases/latest/download/WoWForeverLauncher.exe"));
    s->DiscordUrl = SafeUrl(ConfigString("RegisterPanel.DiscordUrl", ""));
    s->WebRoot = ConfigString("RegisterPanel.WebRoot", "");
    // an owner's own background (loop video or picture) and logo, looked up once per (re)load
    s->Background = FirstOwnerFile(s->WebRoot, { "background.mp4", "background.webm", "background.webp", "background.jpg" });
    s->Logo = FirstOwnerFile(s->WebRoot, { "logo.svg", "logo.webp", "logo.png" });
    s->PublicUrl = SafeUrl(ConfigString("RegisterPanel.PublicUrl", ""));
    while (!s->PublicUrl.empty() && s->PublicUrl.back() == '/')
        s->PublicUrl.pop_back();
    s->JoinForward = sConfigMgr->GetBoolDefault("RegisterPanel.JoinCode.Forward", false);
    s->JoinKeep = ConfigUInt("RegisterPanel.JoinCode.KeepOld", 5, 1, 50);
    s->JoinForwardDays = ConfigUInt("RegisterPanel.JoinCode.ForwardDays", 30, 0, 3650);
    s->JoinHistoryFile = ConfigString("RegisterPanel.JoinCode.HistoryFile", "register_panel_joincodes.txt");

    s->Discord = sConfigMgr->GetBoolDefault("RegisterPanel.Discord.Enable", false);
    s->DiscordToken = ConfigString("RegisterPanel.Discord.Token", "");
    s->DiscordAllowedIps = Rules::SplitList(ConfigString("RegisterPanel.Discord.AllowedIPs", "127.0.0.1,::1"));
    s->DiscordRegister = sConfigMgr->GetBoolDefault("RegisterPanel.Discord.Register.Enable", false);
    s->DiscordPasswordChange = sConfigMgr->GetBoolDefault("RegisterPanel.Discord.PasswordChange.Enable", false);
    s->DiscordRecovery = sConfigMgr->GetBoolDefault("RegisterPanel.Discord.Recovery.Enable", false);
    s->DiscordAccountsPerUserPerDay = ConfigUInt("RegisterPanel.Discord.Limit.AccountsPerUserPerDay", 1, 0, 100);
    s->DiscordPasswordTriesPerUser = ConfigUInt("RegisterPanel.Discord.Limit.PasswordTriesPerUser", 5, 1, 100);
    s->DiscordRequestsPerMinute = ConfigUInt("RegisterPanel.Discord.Limit.RequestsPerMinute", 10, 1, 1000);

    if (s->Discord && s->DiscordToken.size() < 32)
    {
        TC_LOG_ERROR(LOGGER, "RegisterPanel.Discord.Token must be at least 32 characters, the Discord bot stays locked out");
        s->Discord = false;
    }
    if (s->Discord && s->DiscordAllowedIps.empty())
    {
        TC_LOG_ERROR(LOGGER, "RegisterPanel.Discord.AllowedIPs is empty, the Discord bot stays locked out");
        s->Discord = false;
    }

    if (!s->JoinCode.empty() && !Rules::IsJoinCode(s->JoinCode))
    {
        TC_LOG_ERROR(LOGGER, "RegisterPanel.JoinCode is not a launcher join code (WFB-...), it is not shown");
        s->JoinCode.clear();
    }

    _requests.Configure(Seconds(MINUTE), s->LimitRequestsPerMinute);
    _signUps.Configure(Seconds(DAY), s->LimitPerIpPerDay);
    _globalSignUps.Configure(Seconds(HOUR), s->LimitGlobalPerHour);
    _accountAttempts.Configure(Seconds(HOUR), s->LimitAttemptsPerAccount);
    _ipAttempts.Configure(Seconds(HOUR), s->LimitAttemptsPerIp);
    _discordRequests.Configure(Seconds(MINUTE), s->DiscordRequestsPerMinute);
    _discordSignUps.Configure(Seconds(DAY), s->DiscordAccountsPerUserPerDay);
    _discordAttempts.Configure(Seconds(HOUR), s->DiscordPasswordTriesPerUser);

    if (s->Enable)
    {
        LoadRecoveryKey(*s);
        LoadJoinHistory(*s);
    }

    std::lock_guard<std::mutex> lock(_settingsLock);
    if (reload && _settings && _running)
    {
        // where it listens only changes with a restart
        s->BindIp = _settings->BindIp;
        s->Port = _settings->Port;
        s->Tls = _settings->Tls;
        s->TlsCertificateChain = _settings->TlsCertificateChain;
        s->TlsPrivateKey = _settings->TlsPrivateKey;
    }
    _settings = std::move(s);
}

void Panel::Start()
{
    std::shared_ptr<Settings const> settings = GetSettings();
    if (_running || !settings->Enable)
        return;

    if (std::shared_ptr<Realm const> realm = sRealmList->GetCurrentRealm())
        _realmName = realm->Name;

    Trinity::Crypto::GetRandomBytes(_key);
    _ioContext = std::make_unique<Trinity::Asio::IoContext>(1);

    bool listening = false;
    if (settings->Tls)
    {
        try
        {
            _sslContext = std::make_unique<boost::asio::ssl::context>(boost::asio::ssl::context::tls_server);
            _sslContext->set_options(boost::asio::ssl::context::default_workarounds | boost::asio::ssl::context::no_sslv2
                | boost::asio::ssl::context::no_sslv3 | boost::asio::ssl::context::no_tlsv1 | boost::asio::ssl::context::no_tlsv1_1);
            _sslContext->use_certificate_chain_file(settings->TlsCertificateChain);
            _sslContext->use_private_key_file(settings->TlsPrivateKey, boost::asio::ssl::context::pem);
        }
        catch (boost::system::system_error const& error)
        {
            TC_LOG_ERROR(LOGGER, "Register panel not started: the TLS certificate or key could not be loaded ({}). "
                "Check RegisterPanel.TLS.CertificateChain and RegisterPanel.TLS.PrivateKey.", error.what());
            _sslContext.reset();
            _ioContext.reset();
            return;
        }
        _tlsService = std::make_unique<TlsService>();
        listening = _tlsService->StartNetwork(*_ioContext, settings->BindIp, settings->Port, 1);
    }
    else
    {
        _plainService = std::make_unique<PlainService>();
        listening = _plainService->StartNetwork(*_ioContext, settings->BindIp, settings->Port, 1);
    }

    if (!listening)
    {
        TC_LOG_ERROR(LOGGER, "Register panel could not listen on {}:{} (port in use?), it stays off", settings->BindIp, settings->Port);
        _plainService.reset();
        _tlsService.reset();
        _sslContext.reset();
        _ioContext.reset();
        return;
    }

    _ioThread = std::thread([this] { _ioContext->run(); });
    _running = true;

    TC_LOG_INFO(LOGGER, "Register panel listening on {}://{}:{}{}", settings->Tls ? "https" : "http", settings->BindIp, settings->Port,
        settings->Open ? "" : " (closed for new accounts: RegisterPanel.Open = 0)");
    if (!settings->Tls && settings->BindIp != "127.0.0.1")
        TC_LOG_INFO(LOGGER, "Register panel: passwords travel unencrypted over plain http. For players outside your home network "
            "use RegisterPanel.TLS.* or a tunnel/reverse proxy that adds https.");
}

void Panel::Stop()
{
    if (!_running)
        return;
    _running = false;

    if (_plainService)
        _plainService->StopNetwork();
    if (_tlsService)
        _tlsService->StopNetwork();
    if (_ioContext)
        _ioContext->stop();
    if (_ioThread.joinable())
        _ioThread.join();

    _plainService.reset();
    _tlsService.reset();
    _sslContext.reset();
    _ioContext.reset();
    TC_LOG_INFO(LOGGER, "Register panel stopped");
}

void Panel::OnWorldTick(uint32 diff)
{
    if (!_running)
        return;

    _players.store(sWorld->GetPlayerCount(), std::memory_order_relaxed);
    _uptime.store(GameTime::GetUptime(), std::memory_order_relaxed);
    _ticked.store(true, std::memory_order_release);

    _pruneTimer += diff;
    if (_pruneTimer >= PRUNE_INTERVAL_MS)
    {
        _pruneTimer = 0;
        Rules::Clock::time_point now = Rules::Clock::now();
        _requests.Prune(now);
        _signUps.Prune(now);
        _globalSignUps.Prune(now);
        _accountAttempts.Prune(now);
        _ipAttempts.Prune(now);
        _discordRequests.Prune(now);
        // a new code is noticed even when nobody visits: holders of the old one can ask right away
        if (std::shared_ptr<Settings const> settings = GetSettings())
            CurrentJoinCode(*settings);
        _discordSignUps.Prune(now);
        _discordAttempts.Prune(now);
    }
}

std::string Panel::ClientIp(Trinity::Net::Http::AbstractSocket const& socket, RequestContext const& context, Settings const& settings) const
{
    std::string ip = socket.GetRemoteIpAddress().to_string();
    if (settings.TrustedProxy.empty() || ip != settings.TrustedProxy)
        return ip;

    // behind our own proxy or tunnel: the last address the proxy added is the player's
    auto header = context.request.find("X-Forwarded-For");
    if (header == context.request.end())
        return ip;
    std::string_view value = Trinity::Net::Http::ToStdStringView(header->value());
    std::size_t comma = value.rfind(',');
    if (comma != std::string_view::npos)
        value.remove_prefix(comma + 1);
    while (!value.empty() && value.front() == ' ')
        value.remove_prefix(1);
    while (!value.empty() && value.back() == ' ')
        value.remove_suffix(1);

    boost::system::error_code error;
    boost::asio::ip::address address = boost::asio::ip::make_address(std::string(value), error);
    return error ? ip : address.to_string();
}

std::string Panel::CurrentJoinCode(Settings const& settings)
{
    std::string code;
    if (!settings.JoinCode.empty())
        code = settings.JoinCode;
    else if (!settings.JoinCodeFile.empty())
        code = Rules::ReadJoinCodeFile(settings.JoinCodeFile);   // read each time: the launcher writes a new code when the address changes
    if (code.empty())
        return code;

    std::lock_guard<std::mutex> lock(_joinLock);
    if (Rules::NoteJoinCode(_joinHistory, code, UnixNow(), settings.JoinKeep))
    {
        if (_joinHistory.Old.empty())
            TC_LOG_INFO(LOGGER, "Register panel: join code noted");
        else
            TC_LOG_INFO(LOGGER, "Register panel: the join code changed; holders of the old one {}",
                settings.JoinForward ? "can get the new one" : "are not told (RegisterPanel.JoinCode.Forward = 0)");
        if (!settings.JoinHistoryFile.empty())
        {
            std::ofstream out(settings.JoinHistoryFile, std::ios::binary | std::ios::trunc);
            out << Rules::FormatJoinHistory(_joinHistory);
            if (!out)
                TC_LOG_ERROR(LOGGER, "Register panel: could not write {}", settings.JoinHistoryFile);
        }
    }
    return code;
}

void Panel::LoadJoinHistory(Settings const& settings)
{
    // read again on .reload config: deleting the file and reloading forgets every old code (nobody is forwarded)
    Rules::JoinHistory history;
    if (!settings.JoinHistoryFile.empty())
    {
        std::ifstream in(settings.JoinHistoryFile, std::ios::binary);
        if (in)
        {
            std::string text((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
            history = Rules::ParseJoinHistory(text);
        }
    }
    std::lock_guard<std::mutex> lock(_joinLock);
    _joinHistory = std::move(history);
}

uint32 Panel::AccountCount()
{
    std::lock_guard<std::mutex> lock(_countLock);
    uint64 now = UnixNow();
    if (_accountCountAt + ACCOUNT_COUNT_CACHE <= now)
    {
        if (QueryResult result = LoginDatabase.Query("SELECT COUNT(*) FROM battlenet_accounts"))
            _accountCount = uint32((*result)[0].GetUInt64());
        _accountCountAt = now;
    }
    return _accountCount;
}

bool Panel::IpBanned(std::string const& ip) const
{
    // the address comes from the socket (or was parsed as one), so it holds only digits, dots, colons and hex
    std::string const sql = Trinity::StringFormat(
        "SELECT 1 FROM ip_banned WHERE ip = '{}' AND (unbandate = bandate OR unbandate > UNIX_TIMESTAMP())", ip);
    QueryResult result = LoginDatabase.Query(sql.c_str());
    return bool(result);
}

std::string Panel::MakeJoinTicket(uint64 now) const
{
    std::array<uint8, 8 + 4> body = { };
    for (int i = 0; i < 8; ++i)
        body[i] = uint8(now >> (56 - 8 * i));
    std::copy_n("join", 4, body.begin() + 8);
    auto mac = Trinity::Crypto::HMAC_SHA256::GetDigestOf(_key, static_cast<uint8 const*>(body.data()), body.size());
    return Rules::HexEncode(body.data(), 8) + Rules::HexEncode(mac.data(), 16);
}

bool Panel::CheckJoinTicket(std::string_view ticket, uint64 now) const
{
    std::array<uint8, 8> issuedBytes;
    if (ticket.size() != 16 + 32 || !Rules::HexDecode(ticket.substr(0, 16), issuedBytes.data(), issuedBytes.size()))
        return false;
    uint64 issued = 0;
    for (uint8 b : issuedBytes)
        issued = (issued << 8) | b;
    if (issued > now || now - issued > JOIN_TICKET_MAX_AGE)
        return false;
    return Rules::SafeEquals(ticket, MakeJoinTicket(issued));
}

bool Panel::SameOrigin(RequestContext const& context) const
{
    // a page on another site can post here, but never read the challenge it needs; refuse it early anyway
    auto origin = context.request.find(http::field::origin);
    auto host = context.request.find(http::field::host);
    if (origin == context.request.end() || host == context.request.end())
        return true;
    std::string_view originValue = Trinity::Net::Http::ToStdStringView(origin->value());
    std::size_t scheme = originValue.find("://");
    return scheme != std::string_view::npos && originValue.substr(scheme + 3) == Trinity::Net::Http::ToStdStringView(host->value());
}

bool Panel::SpendWork(RequestContext& context, Settings const& settings, std::string const& challenge, std::string const& work, uint64 now)
{
    Rules::ChallengeError challengeError = Rules::CheckChallenge(_key, challenge, work, settings.Difficulty, now,
        settings.MinFormSeconds, CHALLENGE_MAX_AGE);
    if (challengeError != Rules::ChallengeError::None)
    {
        SetError(context, http::status::bad_request, ChallengeErrorCode(challengeError));
        return false;
    }
    if (!_usedChallenges.MarkUsed(challenge, now + CHALLENGE_MAX_AGE, now))
    {
        SetError(context, http::status::bad_request, "pow_used");
        return false;
    }
    return true;
}

// ---------------------------------------------------------------------------------------------------- recovery key

void Panel::LoadRecoveryKey(Settings const& settings)
{
    if (!settings.Recovery || _recoveryReady.load(std::memory_order_acquire))
        return;

    std::string const& path = settings.RecoveryKeyFile;
    if (path.empty())
    {
        TC_LOG_ERROR(LOGGER, "Register panel: RegisterPanel.Recovery.KeyFile is empty, recovery codes stay off");
        return;
    }

    std::error_code error;
    if (std::filesystem::exists(path, error))
    {
        std::ifstream in(path, std::ios::binary);
        std::string text((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
        while (!text.empty() && (text.back() == '\n' || text.back() == '\r' || text.back() == ' '))
            text.pop_back();
        if (!in.good() && !in.eof())
            text.clear();
        if (text.size() != 2 * _recoveryKey.size() || !Rules::HexDecode(text, _recoveryKey.data(), _recoveryKey.size()))
        {
            // never replace a broken key file: that would silently make every handed out recovery code worthless
            TC_LOG_ERROR(LOGGER, "Register panel: {} is not a recovery key (64 hex characters), recovery codes stay off. "
                "Restore it from a backup, or delete it to start over with new codes.", path);
            return;
        }
    }
    else
    {
        Trinity::Crypto::GetRandomBytes(_recoveryKey);
        std::ofstream out(path, std::ios::binary | std::ios::trunc);
        out << Rules::HexEncode(_recoveryKey.data(), _recoveryKey.size()) << '\n';
        out.close();
        if (!out)
        {
            TC_LOG_ERROR(LOGGER, "Register panel: could not write the recovery key to {}, recovery codes stay off", path);
            return;
        }
        TC_LOG_INFO(LOGGER, "Register panel: made a new recovery key in {}. Keep it secret (whoever has it can reset any "
            "player's password) and back it up together with the auth database.", path);
    }

    _recoveryReady.store(true, std::memory_order_release);
}

std::string Panel::RecoveryCodeFor(uint32 accountId) const
{
    if (!_recoveryReady.load(std::memory_order_acquire))
        return {};
    LoginDatabasePreparedStatement* stmt = LoginDatabase.GetPreparedStatement(LOGIN_SEL_BNET_CHECK_PASSWORD);
    stmt->setUInt32(0, accountId);
    PreparedQueryResult result = LoginDatabase.Query(stmt);
    if (!result)
        return {};
    Trinity::Crypto::SRP::Salt salt = (*result)[1].GetBinary<Trinity::Crypto::SRP::SALT_LENGTH>();
    return Rules::MakeRecoveryCode(_recoveryKey, accountId, salt.data(), salt.size());
}

// ---------------------------------------------------------------------------------------------------------- routing

Panel::RequestHandlerResult Panel::Handle(Trinity::Net::Http::AbstractSocket& socket, RequestContext& context, bool tls)
{
    context.handler = &NoLogHandler();
    context.response.keep_alive(context.request.keep_alive());
    context.response.set(http::field::server, "ForeverCore");
    context.response.set("X-Content-Type-Options", "nosniff");
    context.response.set("X-Frame-Options", "DENY");
    context.response.set("Referrer-Policy", "no-referrer");
    context.response.set("Content-Security-Policy", CONTENT_SECURITY_POLICY);
    context.response.set("Permissions-Policy", "camera=(), microphone=(), geolocation=()");
    if (tls)
        context.response.set(http::field::strict_transport_security, "max-age=15552000");

    std::shared_ptr<Settings const> settings = GetSettings();

    try
    {
        std::string_view target = Trinity::Net::Http::ToStdStringView(context.request.target());
        std::string_view path = target.substr(0, target.find('?'));
        http::verb method = context.request.method();
        bool const get = method == http::verb::get || method == http::verb::head;

        if (context.request.body().size() > MAX_BODY)
        {
            SetError(context, http::status::payload_too_large, "too_large");
            return RequestHandlerResult::Handled;
        }

        std::string ip = ClientIp(socket, context, *settings);

        if (get && (path == "/" || path == "/index.html"))
            ServeFile(context, "index.html", *settings);
        else if (get && (path == "/panel.css" || path == "/panel.js" || path == "/i18n.js" || path == "/favicon.svg"))
            ServeFile(context, path.substr(1), *settings);
        else if (get && !settings->Background.empty() && path.substr(1) == settings->Background)
            ServeFile(context, settings->Background, *settings);
        else if (get && !settings->Logo.empty() && path.substr(1) == settings->Logo)
            ServeFile(context, settings->Logo, *settings);
        else if (get && path == "/api/info")
            ServeInfo(context, *settings);
        else if (get && path == "/api/challenge")
            ServeChallenge(context, *settings, ip);
        else if (get && path == "/api/name")
            ServeNameCheck(context, *settings, ip);
        else if (method == http::verb::post && (path == "/api/register" || path == "/api/password" || path == "/api/recover"))
        {
            Caller caller{ ip, false };
            if (CheckDiscordCaller(socket, context, *settings, caller))
            {
                if (path == "/api/register")
                    ServeRegister(context, *settings, caller);
                else
                    ServePasswordChange(context, *settings, caller, path == "/api/recover");
            }
        }
        else if (get && path == "/join/WoWForever-Join.cmd")
            ServeJoinScript(context, *settings, tls);
        else if (method == http::verb::post && path == "/api/joincode")
            ServeJoinCode(context, *settings, ip);
        else if (path == "/api/register" || path == "/api/password" || path == "/api/recover" || path == "/api/info"
            || path == "/api/challenge" || path == "/api/name" || path == "/api/joincode")
        {
            bool const post = path == "/api/register" || path == "/api/password" || path == "/api/recover" || path == "/api/joincode";
            context.response.set(http::field::allow, post ? "POST" : "GET, HEAD");
            SetError(context, http::status::method_not_allowed, "method");
        }
        else
        {
            context.response.result(http::status::not_found);
            context.response.set(http::field::content_type, "text/plain; charset=utf-8");
            context.response.body() = "Not found";
        }

        if (method == http::verb::head)
            context.response.body().clear();
    }
    catch (std::exception const& error)
    {
        TC_LOG_ERROR(LOGGER, "Register panel request failed: {}", error.what());
        SetError(context, http::status::internal_server_error, "failed");
    }

    return RequestHandlerResult::Handled;
}

// ------------------------------------------------------------------------------------------------------- handlers

void Panel::ServeFile(RequestContext& context, std::string_view name, Settings const& settings) const
{
    std::string body;
    bool found = false;

    // an owner's edited copy wins; only the panel's own file names are ever looked up there
    if (!settings.WebRoot.empty())
    {
        std::ifstream file(settings.WebRoot + "/" + std::string(name), std::ios::binary);
        if (file)
        {
            std::ostringstream content;
            content << file.rdbuf();
            body = content.str();
            found = true;
        }
    }
    if (!found)
    {
        if (Web::EmbeddedFile const* file = FindEmbedded(name))
        {
            body.assign(reinterpret_cast<char const*>(file->Data), file->Size);
            found = true;
        }
    }
    if (!found)
    {
        context.response.result(http::status::not_found);
        return;
    }

    // revalidate every time, answer 304 when the browser has it already
    auto digest = Trinity::Crypto::SHA256::GetDigestOf(reinterpret_cast<uint8 const*>(body.data()), body.size());
    std::string etag = "\"" + Rules::HexEncode(digest.data(), 12) + "\"";
    context.response.set(http::field::etag, etag);
    context.response.set(http::field::cache_control, "no-cache");
    auto ifNoneMatch = context.request.find(http::field::if_none_match);
    if (ifNoneMatch != context.request.end() && Trinity::Net::Http::ToStdStringView(ifNoneMatch->value()) == etag)
    {
        context.response.result(http::status::not_modified);
        return;
    }

    context.response.result(http::status::ok);
    context.response.set(http::field::content_type, ContentType(name));
    context.response.body() = std::move(body);
}

void Panel::ServeInfo(RequestContext& context, Settings const& settings)
{
    std::string joinCode = settings.ShowJoinCode ? CurrentJoinCode(settings) : std::string();
    uint32 const joinMode = joinCode.empty() ? 0 : settings.ShowJoinCode;
    bool const ticked = _ticked.load(std::memory_order_acquire);
    std::string_view status = !ticked ? "starting" : World::IsStopped() ? "stopping" : "up";

    SetJson(context, http::status::ok, Trinity::StringFormat(
        "{{\"realm\":\"{}\",\"title\":\"{}\",\"status\":\"{}\",\"players\":{},\"uptime\":{},\"accounts\":{},"
        "\"open\":{},\"invite\":{},\"nameCheck\":{},\"domain\":\"{}\","
        "\"name\":{{\"min\":{},\"max\":{}}},\"password\":{{\"min\":{},\"max\":{}}},"
        "\"passwordChange\":{},\"recovery\":{},"
        "\"join\":{},\"joinCode\":\"{}\",\"launcherUrl\":\"{}\",\"discordUrl\":\"{}\",\"background\":\"{}\",\"logo\":\"{}\",\"version\":\"{}\"}}",
        Rules::JsonEscape(_realmName), Rules::JsonEscape(settings.Title), status,
        _players.load(std::memory_order_relaxed), _uptime.load(std::memory_order_relaxed), AccountCount(),
        settings.Open ? "true" : "false", settings.InviteCode.empty() ? "false" : "true", settings.NameCheck ? "true" : "false",
        Rules::JsonEscape(settings.AccountDomain),
        settings.NameMinLength, settings.NameMaxLength, settings.PasswordMinLength, settings.PasswordMaxLength,
        settings.PasswordChange ? "true" : "false", RecoveryOn(settings) ? "true" : "false",
        joinMode, joinMode == 1 ? Rules::JsonEscape(joinCode) : std::string(),
        Rules::JsonEscape(settings.LauncherUrl), Rules::JsonEscape(settings.DiscordUrl),
        Rules::JsonEscape(settings.Background), Rules::JsonEscape(settings.Logo), PANEL_VERSION));
}

void Panel::ServeChallenge(RequestContext& context, Settings const& settings, std::string const& ip)
{
    if (!_requests.Hit(ip, Rules::Clock::now()))
    {
        SetError(context, http::status::too_many_requests, "slow_down");
        return;
    }

    std::array<uint8, 16> nonce;
    Trinity::Crypto::GetRandomBytes(nonce);
    std::string challenge = Rules::MakeChallenge(_key, UnixNow(), nonce, settings.Difficulty);

    SetJson(context, http::status::ok, Trinity::StringFormat("{{\"challenge\":\"{}\",\"difficulty\":{},\"minSeconds\":{}}}",
        challenge, settings.Difficulty, settings.MinFormSeconds));
}

void Panel::ServeNameCheck(RequestContext& context, Settings const& settings, std::string const& ip)
{
    if (!settings.NameCheck)
    {
        SetError(context, http::status::not_found, "off");
        return;
    }
    if (!_requests.Hit(ip, Rules::Clock::now()))
    {
        SetError(context, http::status::too_many_requests, "slow_down");
        return;
    }

    std::string name = Rules::QueryValue(Trinity::Net::Http::ToStdStringView(context.request.target()), "n");
    Rules::NameError nameError = Rules::CheckAccountName(name, settings.NameMinLength, settings.NameMaxLength);
    if (nameError != Rules::NameError::None)
    {
        SetJson(context, http::status::ok, Trinity::StringFormat("{{\"ok\":true,\"state\":\"invalid\",\"error\":\"{}\"}}",
            NameErrorCode(nameError)));
        return;
    }

    std::string login = Rules::MakeLogin(name, settings.AccountDomain);
    Utf8ToUpperOnlyLatin(login);
    bool const taken = Battlenet::AccountMgr::GetId(login) != 0;
    SetJson(context, http::status::ok, Trinity::StringFormat("{{\"ok\":true,\"state\":\"{}\"}}", taken ? "taken" : "free"));
}

bool Panel::CheckDiscordCaller(Trinity::Net::Http::AbstractSocket const& socket, RequestContext& context, Settings const& settings,
    Caller& caller) const
{
    auto header = context.request.find(http::field::authorization);
    if (header == context.request.end())
        return true;    // a browser

    // the socket's own address, never X-Forwarded-For: a proxy must not turn strangers into the bot
    std::string const peer = socket.GetRemoteIpAddress().to_string();
    std::string_view value = Trinity::Net::Http::ToStdStringView(header->value());
    constexpr std::string_view bearer = "Bearer ";
    bool const allowedPeer = std::find(settings.DiscordAllowedIps.begin(), settings.DiscordAllowedIps.end(), peer)
        != settings.DiscordAllowedIps.end();
    bool const rightToken = value.size() > bearer.size() && value.substr(0, bearer.size()) == bearer
        && Rules::SafeEquals(value.substr(bearer.size()), settings.DiscordToken);
    if (!settings.Discord || !allowedPeer || !rightToken)
    {
        TC_LOG_INFO(LOGGER, "Register panel: {} sent a Discord bot call that was refused ({})", peer,
            !settings.Discord ? "RegisterPanel.Discord.Enable is off" : !allowedPeer ? "address not in RegisterPanel.Discord.AllowedIPs" : "wrong token");
        SetError(context, http::status::unauthorized, "bot_auth");
        return false;
    }

    std::map<std::string, std::string> form = Rules::ParseForm(context.request.body());
    auto itr = form.find("discord");
    std::string key = itr != form.end() ? Rules::DiscordCallerKey(itr->second) : std::string();
    if (key.empty())
    {
        SetError(context, http::status::bad_request, "discord_user");
        return false;
    }

    caller.Key = std::move(key);
    caller.Discord = true;
    return true;
}

void Panel::ServeRegister(RequestContext& context, Settings const& settings, Caller const& caller)
{
    Rules::Clock::time_point const steadyNow = Rules::Clock::now();
    uint64 const now = UnixNow();
    std::string const& ip = caller.Key;    // for a Discord call: "discord:<user id>", in the log lines too

    if (!settings.Open || (caller.Discord && !settings.DiscordRegister))
        return SetError(context, http::status::forbidden, "closed");

    // the bot is checked by its token instead; it has no page, no origin and does no proof of work
    if (!caller.Discord && !SameOrigin(context))
        return SetError(context, http::status::forbidden, "origin");

    if (!(caller.Discord ? _discordRequests : _requests).Hit(ip, steadyNow))
        return SetError(context, http::status::too_many_requests, "slow_down");

    std::map<std::string, std::string> form = Rules::ParseForm(context.request.body());
    auto field = [&form](char const* name) -> std::string const&
    {
        static std::string const empty;
        auto itr = form.find(name);
        return itr != form.end() ? itr->second : empty;
    };

    // a field people never see: only form-filling robots put something in it
    if (!field("website").empty())
    {
        TC_LOG_INFO(LOGGER, "Register panel: {} filled the hidden field, refused", ip);
        return SetError(context, http::status::bad_request, "rejected");
    }

    if (!caller.Discord && IpBanned(ip))
        return SetError(context, http::status::forbidden, "banned");

    // on Discord the bot decides who may (role, channel); the invite code is for the open web page
    if (!caller.Discord && !settings.InviteCode.empty() && !Rules::SafeEquals(field("invite"), settings.InviteCode))
        return SetError(context, http::status::forbidden, "invite");

    std::string const& name = field("name");
    Rules::NameError nameError = Rules::CheckAccountName(name, settings.NameMinLength, settings.NameMaxLength);
    if (nameError != Rules::NameError::None)
        return SetError(context, http::status::bad_request, NameErrorCode(nameError));

    std::string const& password = field("password");
    Rules::PasswordError passwordError = Rules::CheckPassword(password, name, settings.PasswordMinLength, settings.PasswordMaxLength);
    if (passwordError != Rules::PasswordError::None)
        return SetError(context, http::status::bad_request, PasswordErrorCode(passwordError));

    if (!caller.Discord && !SpendWork(context, settings, field("challenge"), field("work"), now))
        return;

    std::string login = Rules::MakeLogin(name, settings.AccountDomain);
    std::string upperLogin = login;
    Utf8ToUpperOnlyLatin(upperLogin);

    std::string recoveryCode;
    {
        std::lock_guard<std::mutex> lock(_createLock);

        // a taken name is told before the limits count, so a typo does not cost one of the day's accounts
        if (Battlenet::AccountMgr::GetId(upperLogin))
            return SetError(context, http::status::conflict, "name_taken");

        if (!(caller.Discord ? _discordSignUps : _signUps).Hit(ip, steadyNow))
            return SetError(context, http::status::too_many_requests, caller.Discord ? "user_limit" : "ip_limit");
        if (!_globalSignUps.Hit("", steadyNow))
            return SetError(context, http::status::service_unavailable, "busy");

        std::string gameAccount;
        AccountOpResult result = Battlenet::AccountMgr::CreateBattlenetAccount(login, password, true, &gameAccount);
        if (result == AccountOpResult::AOR_NAME_ALREADY_EXIST)
            return SetError(context, http::status::conflict, "name_taken");
        if (result != AccountOpResult::AOR_OK)
        {
            TC_LOG_ERROR(LOGGER, "Register panel: account {} for {} could not be created (result {})", login, ip, uint32(result));
            return SetError(context, http::status::internal_server_error, "failed");
        }

        TC_LOG_INFO(LOGGER, "Register panel: {} created account {} (game account {})", ip, login, gameAccount);
        if (RecoveryOn(settings))
            recoveryCode = RecoveryCodeFor(Battlenet::AccountMgr::GetId(upperLogin));
    }

    {
        std::lock_guard<std::mutex> lock(_countLock);
        _accountCountAt = 0;
    }

    std::string joinCode = settings.ShowJoinCode ? CurrentJoinCode(settings) : std::string();
    SetJson(context, http::status::ok, Trinity::StringFormat(
        "{{\"ok\":true,\"login\":\"{}\",\"fullLogin\":\"{}\",\"joinCode\":\"{}\",\"joinTicket\":\"{}\",\"recoveryCode\":\"{}\"}}",
        Rules::JsonEscape(name), Rules::JsonEscape(login), Rules::JsonEscape(joinCode),
        joinCode.empty() ? std::string() : MakeJoinTicket(now), recoveryCode));
}

void Panel::ServePasswordChange(RequestContext& context, Settings const& settings, Caller const& caller, bool withRecoveryCode)
{
    Rules::Clock::time_point const steadyNow = Rules::Clock::now();
    uint64 const now = UnixNow();
    std::string const& ip = caller.Key;

    if (withRecoveryCode ? !RecoveryOn(settings) : !settings.PasswordChange)
        return SetError(context, http::status::not_found, "off");
    if (caller.Discord && !(withRecoveryCode ? settings.DiscordRecovery : settings.DiscordPasswordChange))
        return SetError(context, http::status::not_found, "off");

    if (!caller.Discord && !SameOrigin(context))
        return SetError(context, http::status::forbidden, "origin");

    if (!(caller.Discord ? _discordRequests : _requests).Hit(ip, steadyNow))
        return SetError(context, http::status::too_many_requests, "slow_down");

    std::map<std::string, std::string> form = Rules::ParseForm(context.request.body());
    auto field = [&form](char const* name) -> std::string const&
    {
        static std::string const empty;
        auto itr = form.find(name);
        return itr != form.end() ? itr->second : empty;
    };

    if (!field("website").empty())
    {
        TC_LOG_INFO(LOGGER, "Register panel: {} filled the hidden field, refused", ip);
        return SetError(context, http::status::bad_request, "rejected");
    }

    if (!caller.Discord && IpBanned(ip))
        return SetError(context, http::status::forbidden, "banned");

    std::string const login = Rules::NormalizeLogin(field("login"), settings.AccountDomain);
    if (login.empty())
        return SetError(context, http::status::bad_request, "login");

    // checks that need no secret come first, so a typo costs neither work nor one of the tries
    std::string const& newPassword = field("password");
    std::string_view const namePart = std::string_view(login).substr(0, login.find('@'));
    Rules::PasswordError passwordError = Rules::CheckPassword(newPassword, namePart, settings.PasswordMinLength, settings.PasswordMaxLength);
    if (passwordError != Rules::PasswordError::None)
        return SetError(context, http::status::bad_request, PasswordErrorCode(passwordError));

    std::string const& oldPassword = field("old");
    std::string const code = withRecoveryCode ? Rules::NormalizeRecoveryCode(field("code")) : std::string();
    if (withRecoveryCode ? code.empty() : oldPassword.empty())
        return SetError(context, http::status::bad_request, withRecoveryCode ? "code_format" : "credentials");
    if (!withRecoveryCode && oldPassword == newPassword)
        return SetError(context, http::status::bad_request, "pw_same");

    if (!caller.Discord && !SpendWork(context, settings, field("challenge"), field("work"), now))
        return;

    // every try that reaches a secret counts, right or wrong: guessing stays slow from one IP or Discord user and
    // against one account (that limit is shared by the page and the bot)
    if (!(caller.Discord ? _discordAttempts : _ipAttempts).Hit(ip, steadyNow) || !_accountAttempts.Hit(login, steadyNow))
    {
        TC_LOG_INFO(LOGGER, "Register panel: {} reached the password try limit ({})", ip, login);
        return SetError(context, http::status::too_many_requests, "tries");
    }

    std::string recoveryCode;
    {
        std::lock_guard<std::mutex> lock(_createLock);

        // one answer for "no such account", "GM account" and "wrong secret": the page tells nothing about the account
        uint32 const accountId = Battlenet::AccountMgr::GetId(login);
        if (!accountId)
            return SetError(context, http::status::forbidden, "credentials");

        // never through Discord: GM accounts are looked after by hand
        if (!settings.AllowGmAccounts || caller.Discord)
        {
            std::string const sql = Trinity::StringFormat("SELECT MAX(aa.SecurityLevel) FROM account a JOIN account_access aa "
                "ON aa.AccountID = a.id WHERE a.battlenet_account = {}", accountId);
            QueryResult gm = LoginDatabase.Query(sql.c_str());
            if (gm && !(*gm)[0].IsNull() && (*gm)[0].GetUInt8() > 0)
            {
                TC_LOG_INFO(LOGGER, "Register panel: {} tried to change the password of GM account {}, refused ({})",
                    ip, login, caller.Discord ? "never through Discord" : "RegisterPanel.AllowGMAccounts");
                return SetError(context, http::status::forbidden, "credentials");
            }
        }

        bool const proven = withRecoveryCode
            ? Rules::SafeEquals(code, RecoveryCodeFor(accountId))
            : Battlenet::AccountMgr::CheckPassword(accountId, oldPassword);
        if (!proven)
        {
            TC_LOG_INFO(LOGGER, "Register panel: {} gave a wrong {} for account {}", ip, withRecoveryCode ? "recovery code" : "password", login);
            return SetError(context, http::status::forbidden, "credentials");
        }

        // Battlenet::AccountMgr::ChangePassword writes later on the async queue; written here directly, the new
        // recovery code below already belongs to the new salt
        std::string storedName;
        if (!Battlenet::AccountMgr::GetName(accountId, storedName))
            return SetError(context, http::status::forbidden, "credentials");
        auto [salt, verifier] = Trinity::Crypto::SRP::SRP6::MakeRegistrationData<Trinity::Crypto::SRP::BnetSRP6v2<Trinity::Crypto::SHA256>>(
            Battlenet::AccountMgr::GetSrpUsername(storedName), newPassword);
        std::string const update = Trinity::StringFormat("UPDATE battlenet_accounts SET srp_version = 2, salt = 0x{}, verifier = 0x{} WHERE id = {}",
            Rules::HexEncode(salt.data(), salt.size()), Rules::HexEncode(verifier.data(), verifier.size()), accountId);
        LoginDatabase.DirectExecute(update.c_str());

        TC_LOG_INFO(LOGGER, "Register panel: {} changed the password of account {} with {}", ip, login,
            withRecoveryCode ? "its recovery code" : "the old password");

        if (RecoveryOn(settings))
            recoveryCode = Rules::MakeRecoveryCode(_recoveryKey, accountId, salt.data(), salt.size());
    }

    std::string lowerLogin = login;
    std::transform(lowerLogin.begin(), lowerLogin.end(), lowerLogin.begin(), [](char c) { return (c >= 'A' && c <= 'Z') ? char(c - 'A' + 'a') : c; });
    SetJson(context, http::status::ok, Trinity::StringFormat("{{\"ok\":true,\"login\":\"{}\",\"recoveryCode\":\"{}\"}}",
        Rules::JsonEscape(lowerLogin), recoveryCode));
}

void Panel::ServeJoinCode(RequestContext& context, Settings const& settings, std::string const& ip)
{
    if (!settings.ShowJoinCode)
        return SetError(context, http::status::not_found, "off");
    if (!_requests.Hit(ip, Rules::Clock::now()))
        return SetError(context, http::status::too_many_requests, "slow_down");

    std::map<std::string, std::string> form = Rules::ParseForm(context.request.body());
    std::string asked = form["code"];
    while (!asked.empty() && (asked.back() == ' ' || asked.back() == '\r' || asked.back() == '\n'))
        asked.pop_back();
    while (!asked.empty() && asked.front() == ' ')
        asked.erase(asked.begin());
    if (!Rules::IsJoinCode(asked))
        return SetError(context, http::status::bad_request, "join_format");

    // only who already has one of our codes learns the current one: it tells the same address the old one did
    std::string const current = CurrentJoinCode(settings);
    Rules::JoinState state;
    {
        std::lock_guard<std::mutex> lock(_joinLock);
        state = Rules::CheckJoinCode(_joinHistory, asked, UnixNow(), settings.JoinForward, settings.JoinForwardDays);
    }
    if (state == Rules::JoinState::Unknown)
        return SetError(context, http::status::forbidden, "join_unknown");

    std::string const server = !settings.Title.empty() ? settings.Title : _realmName;
    if (state == Rules::JoinState::Current)
        return SetJson(context, http::status::ok, Trinity::StringFormat("{{\"ok\":true,\"state\":\"current\",\"server\":\"{}\"}}",
            Rules::JsonEscape(server)));

    TC_LOG_INFO(LOGGER, "Register panel: {} got the new join code for an old one", ip);
    SetJson(context, http::status::ok, Trinity::StringFormat("{{\"ok\":true,\"state\":\"new\",\"joinCode\":\"{}\",\"server\":\"{}\"}}",
        Rules::JsonEscape(current), Rules::JsonEscape(server)));
}

void Panel::ServeJoinScript(RequestContext& context, Settings const& settings, bool tls)
{
    std::string joinCode = settings.ShowJoinCode ? CurrentJoinCode(settings) : std::string();
    if (joinCode.empty())
        return SetError(context, http::status::not_found, "no_join_code");

    // after a sign-up only: the script carries the server's address, like the code itself
    if (settings.ShowJoinCode == 2
        && !CheckJoinTicket(Rules::QueryValue(Trinity::Net::Http::ToStdStringView(context.request.target()), "t"), UnixNow()))
        return SetError(context, http::status::forbidden, "join_ticket");

    Web::EmbeddedFile const* file = FindEmbedded("join.cmd");
    if (!file)
        return SetError(context, http::status::not_found, "no_join_code");

    std::string script(reinterpret_cast<char const*>(file->Data), file->Size);
    std::string serverName = ScriptSafe(!settings.Title.empty() ? settings.Title : _realmName, 60);
    ReplaceAll(script, "__JOIN_CODE__", ScriptSafe(joinCode, 400));
    ReplaceAll(script, "__SERVER_NAME__", serverName.empty() ? "WoW Forever" : serverName);
    ReplaceAll(script, "__LAUNCHER_URL__", settings.LauncherUrl);

    // where the script asks for a newer code next time; from the request when not set (only the downloader's own copy)
    std::string panelUrl = settings.PublicUrl;
    if (panelUrl.empty())
    {
        auto host = context.request.find(http::field::host);
        if (host != context.request.end() && Rules::IsSafeHost(Trinity::Net::Http::ToStdStringView(host->value())))
            panelUrl = (tls ? "https://" : "http://") + std::string(Trinity::Net::Http::ToStdStringView(host->value()));
    }
    ReplaceAll(script, "__PANEL_URL__", SafeUrl(panelUrl));    // ScriptSafe would drop the ":" and "/" of the URL

    // cmd wants CRLF line ends
    std::string crlf;
    crlf.reserve(script.size() + script.size() / 30);
    for (char c : script)
    {
        if (c == '\n' && (crlf.empty() || crlf.back() != '\r'))
            crlf += '\r';
        crlf += c;
    }

    context.response.result(http::status::ok);
    context.response.set(http::field::content_type, "application/octet-stream");
    context.response.set(http::field::content_disposition, "attachment; filename=\"WoWForever-Join.cmd\"");
    context.response.set(http::field::cache_control, "no-store");
    context.response.body() = std::move(crlf);
}
}
