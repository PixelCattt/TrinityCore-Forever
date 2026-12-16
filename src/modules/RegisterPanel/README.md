# Register Panel

A self-service sign-up page that runs **inside the worldserver**. When the server starts, the panel listens on `BindIP:Port` (default `0.0.0.0:8088`). Forward that port in your router and players can create their own game account in the browser. They need no console access, no GM account, no PHP, no SOAP and no separate web server.

After sign-up the page offers a small **join script** that opens the WoW Forever launcher, enters the server's join code and presses *Join*.

## Building

```
cmake ... -DBUILD_REGISTER_PANEL=1
```

The module is off by default (`BUILD_REGISTER_PANEL=0`). The web files in `web/` are embedded into the binary at build time (`cmake/EmbedWebFiles.cmake`), so nothing has to be copied next to the server.

## Setup

1. Copy `register_panel.conf.dist` to `register_panel.conf` (the config folder of your worldserver, or `modules/`) and set `RegisterPanel.Enable = 1`. That gives the plain sign-up page; **every extra is off by default** and switched on one by one: `NameCheck`, `PasswordChange.Enable`, `Recovery.Enable`, `ShowJoinCode`, `JoinCode.Forward`, and the Discord bot in `register_panel_discord.conf`.
2. Start the worldserver. The log shows `Register panel listening on ...`.
3. Open `http://<server-ip>:8088/` and create a test account.
4. To let players from outside sign up, forward TCP port 8088 in your router.
5. Keep `RegisterPanel.AccountDomain` the same as the bnetserver's `LoginREST.DefaultAccountDomain` (both `local` by default). Then players can log in with just their name; otherwise they have to type `name@domain`.
6. The panel logs sign-ups, password changes and refused or failed tries under `Logger.module.registerpanel` (in the .conf.dist, level 3). Without that line these messages are not shown.
7. Optional: set `RegisterPanel.JoinCodeFile` to the launcher's `friends-launcher.txt` (or `RegisterPanel.JoinCode`) so the page and the join script can offer the join code.

The page itself is plain http unless you set `RegisterPanel.TLS.Enable = 1` with a certificate (for example from Let's Encrypt). Over plain http the page warns players to use a password they use nowhere else.

## Password change and recovery codes

Two more tabs on the page, each with its own switch:

- **Change password** (`RegisterPanel.PasswordChange.Enable`): account (`name`, `name@domain` or the account's e-mail), current password, new password. It works for every Battle.net account, also ones not made with the panel. In game the same works with `.bnetaccount password`.
- **Forgot password** (`RegisterPanel.Recovery.Enable`): account, recovery code, new password. No e-mails are sent. After sign-up and after every password change the page shows a **recovery code** once (`XXXXX-XXXXX-XXXXX-XXXXX`). Players should write it down.

How the code works: it is an HMAC of the account id and the account's current SRP salt under a secret key in `RegisterPanel.Recovery.KeyFile`. The panel creates that file on first start. Nothing is stored per account, and because every password change makes a new salt, each code works once and the old one stops working.

- **Keep the key file secret.** Whoever has it can reset the password of any account the panel may touch. Back it up with the auth database. If it is lost, all codes stop working, and players get new ones with their next password change.
- A broken key file is never overwritten. Recovery just stays off and the log says why.
- Accounts made before recovery was switched on have no code until their next password change.
- GM accounts (any GM level on any linked game account) are refused unless `RegisterPanel.AllowGMAccounts = 1`.

Against guessing:

- Proof of work on every try.
- At most `Limit.PasswordTriesPerAccount` (5) tries per hour for one account and `Limit.PasswordTriesPerIp` (10) per IP. Every try counts, right or wrong.
- The same answer for "no such account", "GM account" and "wrong password or code".
- The panel sets the new password itself, synchronously, the same way `Battlenet::AccountMgr::ChangePassword` does. Only the linked game accounts keep their old password, as with `.bnetaccount password`.

Someone who spams tries can block the web page for one account for up to an hour. Logging in to the game is never blocked.

## Discord bot

The Forever Discord bot (`contrib/discord_bot`) offers `/bnetregister`, `/bnetpassword` and `/bnetrecover` through the panel and sends the login, recovery code and join code by DM. Settings for it are in their own file, `register_panel_discord.conf` (from `conf/register_panel_discord.conf.dist`, installed with the module):

- `RegisterPanel.Discord.Enable`, `.Token` (at least 32 characters, the same as `panel_token` in `discord_bot.json`), `.AllowedIPs` (default `127.0.0.1,::1`, checked against the connection, never `X-Forwarded-For`).
- A switch per command: `.Register.Enable`, `.PasswordChange.Enable`, `.Recovery.Enable`.
- Hard limits per Discord user: `.Limit.AccountsPerUserPerDay` (1), `.Limit.PasswordTriesPerUser` (5 per hour), `.Limit.RequestsPerMinute` (10).

A bot call skips what only fits a browser (origin check, proof of work, `ip_banned`, invite code) and is limited per Discord user instead of per IP. `RegisterPanel.Limit.PasswordTriesPerAccount` counts page and bot tries together. GM accounts are always refused through Discord, whatever `AllowGMAccounts` says. Log lines name the caller as `discord:<user id>`. Who may use the commands at all (role, channel, age of the Discord account, accounts per user in total) is set in the bot's `discord_bot.json`.

## What players get

- Live check whether a name is free, a password strength meter, and a "show password" toggle.
- 10 languages (en, de, fr, es, it, pt, ru, ko, zh-CN, zh-TW), picked from the browser and switchable.
- Live server status, players online, number of accounts, uptime.
- A three-step "how to play" guide: launcher download, join script or join code, play.

The new account is a Battle.net account `<name>@<AccountDomain>`, or exactly the e-mail address the player typed when the name holds an `@` (checked: one `@`, local part up to 64, a dotted domain, printable ASCII, at most 320 characters; the plain-name length limits do not apply to it), with a linked game account (`<id>#1`), created through `Battlenet::AccountMgr::CreateBattlenetAccount`, the same call as `.bnetaccount create`. The account has no GM rights. The password is never stored or logged, only the SRP6 verifier.

## Protection

| Measure | Setting |
|---|---|
| Proof of work instead of a captcha: the browser solves a SHA-256 puzzle; challenges are HMAC-signed, expire and can be used once | `ProofOfWork.Difficulty`, `MinFormSeconds` |
| Accounts per IP per day, accounts per hour for everyone, requests per minute per IP | `Limit.*` |
| `ip_banned` entries block sign-up | (always) |
| Invite code | `InviteCode` |
| Honeypot field, form size limit (8 KB), same-origin check | (always) |
| Strict security headers (CSP without inline code, no framing, no referrer) | (always) |
| Real client IP behind a tunnel or reverse proxy | `TrustedProxy` |
| Close sign-up without stopping the panel (`.reload config`) | `Open` |

## Join code and join script

`RegisterPanel.ShowJoinCode`:

- `0` (default) never shows the join code.
- `1` shows it on the page to everyone.
- `2` (recommended when you use it) shows it, together with the join script, only after a successful sign-up. The download link carries a signed ticket that is valid for two days.

The join script (`WoWForever-Join.cmd`) is a cmd/PowerShell hybrid without dependencies. It:

1. copies the join code to the clipboard,
2. finds the launcher (running process, script folder, desktop, downloads, usual install folders, shortcuts) or offers to download it,
3. starts it and uses Windows UI Automation to open *Multiplayer*, then *Join a friend*, enters the code and presses *Join*,
4. watches the launcher until it has joined, and otherwise prints the manual steps.

The launcher (0.1.42) has no command-line option for joining, which is why the script drives its window.

### When the join code changes

After an update or a new address the launcher makes a new join code. The panel notices it (it reads `JoinCodeFile` on every request and once a minute) and keeps the old codes in `RegisterPanel.JoinCode.HistoryFile`. Whoever still has an old code gets the new one:

- **Join script:** it remembers the code it used (`%LOCALAPPDATA%\WoWForever\join-*.txt`). On the next run it asks the panel (`RegisterPanel.PublicUrl`, or the address it was downloaded from) and shows "new join code, use it? [Y/N]".
- **Discord bot:** players who signed up with `/bnetregister` get a DM with a **Show the new join code** button; `/bnetjoincode` shows it too.

Only codes this server handed out are answered, for `RegisterPanel.JoinCode.ForwardDays` (30) and the last `KeepOld` (5) codes. To change the code without telling old holders (to keep someone out), set `RegisterPanel.JoinCode.Forward = 0`, or delete the history file and run `.reload config`.

## Endpoints

| Method and path | Purpose |
|---|---|
| `GET /` and `/panel.css`, `/panel.js`, `/i18n.js`, `/favicon.svg` | Page (ETag, `WebRoot` can override any file) |
| `GET /api/info` | Realm name, status, players, uptime, accounts, rules |
| `GET /api/challenge` | New proof-of-work challenge |
| `GET /api/name?n=` | `free`, `taken` or `invalid` (if `NameCheck = 1`) |
| `POST /api/register` | Form fields `name`, `password`, `invite`, `challenge`, `work`, `website` (honeypot) |
| `POST /api/password` | `login`, `old`, `password`, `challenge`, `work`, `website` |
| `POST /api/recover` | `login`, `code`, `password`, `challenge`, `work`, `website` |
| `POST` the three above with `Authorization: Bearer <RegisterPanel.Discord.Token>` | Discord bot call: field `discord` (user id) instead of `challenge`, `work`, `website`, `invite`; errors `bot_auth` (401), `discord_user`, `user_limit` |
| `POST /api/joincode` | `code` (a join code) -> `{"state":"current"}`, or `{"state":"new","joinCode":"..."}` for a forwarded old one; `join_unknown` (403), `join_format` (400) |
| `GET /join/WoWForever-Join.cmd?t=` | Join script with the code filled in |

Errors come back as `{"ok":false,"error":"<code>"}` with a fitting HTTP status. The codes match the `err_<code>` texts in `web/i18n.js`.

## Customizing the page

Set `RegisterPanel.WebRoot` to a folder. Any of `index.html`, `panel.css`, `panel.js`, `i18n.js`, `favicon.svg` found there replaces the built-in copy, and the rest stays built-in. The join script is always the built-in one. Keep in mind the Content-Security-Policy: no inline scripts or styles, and no external hosts. A background of your own goes there too: `background.mp4`, `background.webm`, `background.webp` or `background.jpg` (the first one found, checked at start and on `.reload config`) fills the page behind the forms, a video plays muted in a loop; without one the page shows its built-in glow. The panel sends the file whole (no range requests), so keep a video small (about 15 MB) or older Safari may not play it. Likewise `logo.svg`, `logo.webp` or `logo.png` there replaces the built-in crest above the forms (use art you have the rights to).

## Tests

`tests/game/RegisterPanelRules.cpp` (tag `[RegisterPanel]`) covers name and password rules, login normalization, recovery codes (with a reference value computed outside C++), proof of work, one-time challenges, the sliding-window limiter, form/URL/JSON helpers and join code checking. It is compiled only in a build with `BUILD_REGISTER_PANEL=1`.
