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

#ifndef REGISTER_PANEL_SERVICE_H
#define REGISTER_PANEL_SERVICE_H

/*
 * The Register Panel: a web page served by the worldserver on its own port (RegisterPanel.Port), where a player
 * creates a normal (non GM) Battle.net account with its game account, the same way "bnetaccount create" does,
 * without console access, SOAP or a GM login. It starts with the world and stops with it.
 *
 * Threads: the page runs on its own io_context and thread, never on the world thread. Account creation goes through
 * Battlenet::AccountMgr (synchronous login database calls), one at a time under a mutex. The world thread only writes
 * a few numbers (players online, uptime) into atomics once per tick.
 *
 * Besides sign-up it can change the password of an existing account, with the old password or with the account's
 * recovery code (see Rules::MakeRecoveryCode); both can be switched off. GM accounts are left alone unless allowed.
 */

#include "HttpService.h"
#include "HttpSocket.h"
#include "HttpSslSocket.h"
#include "IoContext.h"
#include "RegisterPanelRules.h"
#include <atomic>
#include <memory>
#include <mutex>
#include <thread>
#include <vector>

namespace boost::asio::ssl
{
class context;
}

namespace RegisterPanel
{
class PlainSocket final : public Trinity::Net::Http::Socket
{
public:
    using Socket::Socket;
    Trinity::Net::Http::RequestHandlerResult RequestHandler(Trinity::Net::Http::RequestContext& context) override;

protected:
    // no cookies or login state: every request stands on its own
    std::shared_ptr<Trinity::Net::Http::SessionState> ObtainSessionState(Trinity::Net::Http::RequestContext& /*context*/) const override { return nullptr; }
};

class TlsSocket final : public Trinity::Net::Http::SslSocket
{
public:
    explicit TlsSocket(Trinity::Net::IoContextTcpSocket&& socket);
    Trinity::Net::Http::RequestHandlerResult RequestHandler(Trinity::Net::Http::RequestContext& context) override;

protected:
    std::shared_ptr<Trinity::Net::Http::SessionState> ObtainSessionState(Trinity::Net::Http::RequestContext& /*context*/) const override { return nullptr; }
};

class PlainService final : public Trinity::Net::Http::HttpService<PlainSocket>
{
public:
    PlainService() : HttpService("register") { }
};

class TlsService final : public Trinity::Net::Http::HttpService<TlsSocket>
{
public:
    TlsService() : HttpService("register") { }
};

// Everything RegisterPanel.* in the config; read again on ".reload config" (except where it listens).
struct Settings
{
    bool Enable = false;
    std::string BindIp;
    uint16 Port = 0;
    bool Tls = false;
    std::string TlsCertificateChain;
    std::string TlsPrivateKey;

    bool Open = true;
    std::string Title;
    std::string AccountDomain;
    uint32 NameMinLength = 3;
    uint32 NameMaxLength = 32;
    uint32 PasswordMinLength = 8;
    uint32 PasswordMaxLength = 64;
    std::string InviteCode;
    bool NameCheck = false;

    bool PasswordChange = false;    // page to change a password with the old one
    bool Recovery = false;          // recovery codes: shown after sign-up and change, reset a forgotten password
    std::string RecoveryKeyFile;
    bool AllowGmAccounts = false;   // password change / recovery for accounts with any GM level

    uint32 LimitPerIpPerDay = 3;
    uint32 LimitRequestsPerMinute = 30;
    uint32 LimitGlobalPerHour = 60;
    uint32 LimitAttemptsPerAccount = 5;     // per hour, password change and recovery tries for one account
    uint32 LimitAttemptsPerIp = 10;         // per hour, the same per IP
    uint32 Difficulty = 18;
    uint32 MinFormSeconds = 3;
    std::string TrustedProxy;

    std::string JoinCode;
    std::string JoinCodeFile;
    uint32 ShowJoinCode = 0;        // 0 never, 1 always, 2 after a successful sign-up
    std::string LauncherUrl;
    std::string DiscordUrl;
    std::string WebRoot;
    std::string PublicUrl;          // how players reach the panel, for the join script; empty = from the request
    std::string Background;         // background.(mp4|webm|jpg|webp) found in WebRoot at load, empty = built-in effect
    std::string Logo;               // logo.(svg|webp|png) found in WebRoot at load, empty = built-in crest

    bool JoinForward = false;       // tell holders of an old join code the new one
    uint32 JoinKeep = 5;            // old codes kept
    uint32 JoinForwardDays = 30;    // 0 = as long as kept
    std::string JoinHistoryFile;

    // RegisterPanel.Discord.*: the Discord bot's door (register_panel_discord.conf)
    bool Discord = false;
    std::string DiscordToken;
    std::vector<std::string> DiscordAllowedIps;
    bool DiscordRegister = false;
    bool DiscordPasswordChange = false;
    bool DiscordRecovery = false;
    uint32 DiscordAccountsPerUserPerDay = 1;
    uint32 DiscordPasswordTriesPerUser = 5;    // per hour
    uint32 DiscordRequestsPerMinute = 10;
};

// Who sent a request: a browser (limited per IP) or the Discord bot for one Discord user (limited per user).
struct Caller
{
    std::string Key;        // the IP, or "discord:<user id>"
    bool Discord = false;
};

class Panel
{
public:
    using RequestContext = Trinity::Net::Http::RequestContext;
    using RequestHandlerResult = Trinity::Net::Http::RequestHandlerResult;

    static Panel& Instance();

    void LoadSettings(bool reload);
    void Start();
    void Stop();
    bool IsRunning() const { return _running; }

    // world thread, once per world update
    void OnWorldTick(uint32 diff);

    RequestHandlerResult Handle(Trinity::Net::Http::AbstractSocket& socket, RequestContext& context, bool tls);

    boost::asio::ssl::context* GetSslContext() const { return _sslContext.get(); }

private:
    Panel();
    ~Panel();

    std::shared_ptr<Settings const> GetSettings() const;
    std::string ClientIp(Trinity::Net::Http::AbstractSocket const& socket, RequestContext const& context, Settings const& settings) const;
    // the join code in use; notes a change in the join code history (and its file)
    std::string CurrentJoinCode(Settings const& settings);
    void LoadJoinHistory(Settings const& settings);
    uint32 AccountCount();

    // handlers, all on the panel's network thread
    void ServeFile(RequestContext& context, std::string_view name, Settings const& settings) const;
    void ServeInfo(RequestContext& context, Settings const& settings);
    void ServeChallenge(RequestContext& context, Settings const& settings, std::string const& ip);
    void ServeNameCheck(RequestContext& context, Settings const& settings, std::string const& ip);
    void ServeRegister(RequestContext& context, Settings const& settings, Caller const& caller);
    void ServePasswordChange(RequestContext& context, Settings const& settings, Caller const& caller, bool withRecoveryCode);

    // a request with an Authorization header must be the Discord bot: right token, allowed address, a Discord user id.
    // Sets caller for it; sets the error answer and returns false when the header is there but wrong.
    bool CheckDiscordCaller(Trinity::Net::Http::AbstractSocket const& socket, RequestContext& context, Settings const& settings,
        Caller& caller) const;
    void ServeJoinScript(RequestContext& context, Settings const& settings, bool tls);
    void ServeJoinCode(RequestContext& context, Settings const& settings, std::string const& ip);

    bool IpBanned(std::string const& ip) const;
    bool SameOrigin(RequestContext const& context) const;
    // checks the proof of work fields and spends the challenge; sets the error answer and returns false when not
    bool SpendWork(RequestContext& context, Settings const& settings, std::string const& challenge, std::string const& work, uint64 now);

    // recovery codes
    void LoadRecoveryKey(Settings const& settings);
    bool RecoveryOn(Settings const& settings) const { return settings.Recovery && _recoveryReady.load(std::memory_order_acquire); }
    std::string RecoveryCodeFor(uint32 accountId) const;   // empty when recovery is off or the account is gone
    std::string MakeJoinTicket(uint64 now) const;
    bool CheckJoinTicket(std::string_view ticket, uint64 now) const;

    mutable std::mutex _settingsLock;
    std::shared_ptr<Settings const> _settings;

    std::unique_ptr<Trinity::Asio::IoContext> _ioContext;
    std::thread _ioThread;
    std::unique_ptr<boost::asio::ssl::context> _sslContext;
    std::unique_ptr<PlainService> _plainService;
    std::unique_ptr<TlsService> _tlsService;
    bool _running;
    std::string _realmName;

    Rules::ChallengeKey _key;           // new every start: challenges and join tickets end with the process
    Rules::UsedChallenges _usedChallenges;
    Rules::SlidingWindowLimiter _requests;      // per IP, per minute, every API call
    Rules::SlidingWindowLimiter _signUps;       // per IP, per day, accounts made
    Rules::SlidingWindowLimiter _globalSignUps; // all IPs, per hour
    Rules::SlidingWindowLimiter _accountAttempts;   // per account, per hour, password change and recovery tries
    Rules::SlidingWindowLimiter _ipAttempts;        // per IP, per hour, the same
    Rules::SlidingWindowLimiter _discordRequests;   // per Discord user, per minute
    Rules::SlidingWindowLimiter _discordSignUps;    // per Discord user, per day
    Rules::SlidingWindowLimiter _discordAttempts;   // per Discord user, per hour, password change and recovery tries
    Rules::RecoveryKey _recoveryKey;    // from RegisterPanel.Recovery.KeyFile, the same across restarts
    std::atomic<bool> _recoveryReady;
    std::mutex _createLock;

    std::mutex _joinLock;
    Rules::JoinHistory _joinHistory;

    std::mutex _countLock;
    uint32 _accountCount;
    uint64 _accountCountAt;

    // written by the world thread, read by the network thread
    std::atomic<uint32> _players;
    std::atomic<uint32> _uptime;
    std::atomic<bool> _ticked;
    uint32 _pruneTimer;                 // world thread only
};
}

#define sRegisterPanel RegisterPanel::Panel::Instance()

#endif // REGISTER_PANEL_SERVICE_H
