/* Register Panel page logic. No libraries; talks only to the panel's own /api. */
(function () {
  'use strict';

  var LANGS = ['en', 'de', 'fr', 'es', 'it', 'pt', 'ru', 'ko', 'zh-CN', 'zh-TW'];
  var TEXTS = window.RP_I18N || { en: {} };
  var lang = pickLanguage();
  var info = null;
  var pow = null;            // { challenge, difficulty, minSeconds, fetchedAt, work, solving }
  var nameTimer = 0;
  var nameSeq = 0;
  var busy = false;
  var view = 'register';     // register | password | recover

  function $(id) { return document.getElementById(id); }

  // ------------------------------------------------------------------------------------------------ language

  function pickLanguage() {
    var saved = null;
    try { saved = localStorage.getItem('rp-lang'); } catch (e) { }
    if (saved && LANGS.indexOf(saved) >= 0) return saved;
    var wanted = navigator.languages || [navigator.language || 'en'];
    for (var i = 0; i < wanted.length; i++) {
      var w = String(wanted[i] || '');
      if (/^zh/i.test(w)) return /(TW|HK|MO|Hant)/i.test(w) ? 'zh-TW' : 'zh-CN';
      var base = w.slice(0, 2).toLowerCase();
      if (LANGS.indexOf(base) >= 0) return base;
    }
    return 'en';
  }

  function t(key, vars) {
    var table = TEXTS[lang] || {};
    var s = table[key];
    if (s === undefined) s = (TEXTS.en || {})[key];
    if (s === undefined) s = key;
    if (vars) s = s.replace(/\{(\w+)\}/g, function (m, k) { return vars[k] !== undefined ? String(vars[k]) : m; });
    return s;
  }

  function applyTexts() {
    document.documentElement.lang = lang;
    var nodes = document.querySelectorAll('[data-i18n]');
    for (var i = 0; i < nodes.length; i++) nodes[i].textContent = t(nodes[i].getAttribute('data-i18n'));
    $('togglePw').textContent = $('password').type === 'password' ? t('pw_show') : t('pw_hide');
    $('togglePwNew').textContent = $('pwNew').type === 'password' ? t('pw_show') : t('pw_hide');
    renderView();
    renderHints();
    renderStatus();
    renderStrength();
    if (info) document.title = displayName() + ' \u00b7 ' + t('form_title');
  }

  function fillLanguageSelect() {
    var select = $('langSelect');
    for (var i = 0; i < LANGS.length; i++) {
      var o = document.createElement('option');
      o.value = LANGS[i];
      o.textContent = (TEXTS[LANGS[i]] || {}).lang_name || LANGS[i];
      select.appendChild(o);
    }
    select.value = lang;
    select.addEventListener('change', function () {
      lang = select.value;
      try { localStorage.setItem('rp-lang', lang); } catch (e) { }
      applyTexts();
    });
  }

  // ------------------------------------------------------------------------------------------------ SHA-256
  // Own implementation: crypto.subtle only exists on https pages, and the panel often runs on plain http.

  var K = [
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
    0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
    0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
    0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
    0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2
  ];
  var W = new Int32Array(64);

  // SHA-256 of an ASCII string, as 8 32-bit words
  function sha256Words(text) {
    var length = text.length;
    var blocks = ((length + 9 + 63) >> 6);
    var m = new Int32Array(blocks * 16);
    for (var i = 0; i < length; i++) m[i >> 2] |= (text.charCodeAt(i) & 0xff) << (24 - (i & 3) * 8);
    m[length >> 2] |= 0x80 << (24 - (length & 3) * 8);
    m[blocks * 16 - 1] = length * 8;

    var h0 = 0x6a09e667, h1 = 0xbb67ae85, h2 = 0x3c6ef372, h3 = 0xa54ff53a;
    var h4 = 0x510e527f, h5 = 0x9b05688c, h6 = 0x1f83d9ab, h7 = 0x5be0cd19;

    for (var b = 0; b < blocks; b++) {
      for (var j = 0; j < 16; j++) W[j] = m[b * 16 + j];
      for (j = 16; j < 64; j++) {
        var x = W[j - 15], y = W[j - 2];
        var s0 = ((x >>> 7) | (x << 25)) ^ ((x >>> 18) | (x << 14)) ^ (x >>> 3);
        var s1 = ((y >>> 17) | (y << 15)) ^ ((y >>> 19) | (y << 13)) ^ (y >>> 10);
        W[j] = (W[j - 16] + s0 + W[j - 7] + s1) | 0;
      }
      var a = h0, c = h2, d = h3, e = h4, f = h5, g = h6, h = h7, bb = h1;
      for (j = 0; j < 64; j++) {
        var S1 = ((e >>> 6) | (e << 26)) ^ ((e >>> 11) | (e << 21)) ^ ((e >>> 25) | (e << 7));
        var ch = (e & f) ^ (~e & g);
        var t1 = (h + S1 + ch + K[j] + W[j]) | 0;
        var S0 = ((a >>> 2) | (a << 30)) ^ ((a >>> 13) | (a << 19)) ^ ((a >>> 22) | (a << 10));
        var maj = (a & bb) ^ (a & c) ^ (bb & c);
        var t2 = (S0 + maj) | 0;
        h = g; g = f; f = e; e = (d + t1) | 0; d = c; c = bb; bb = a; a = (t1 + t2) | 0;
      }
      h0 = (h0 + a) | 0; h1 = (h1 + bb) | 0; h2 = (h2 + c) | 0; h3 = (h3 + d) | 0;
      h4 = (h4 + e) | 0; h5 = (h5 + f) | 0; h6 = (h6 + g) | 0; h7 = (h7 + h) | 0;
    }
    return [h0, h1, h2, h3, h4, h5, h6, h7];
  }

  function leadingZeroBits(words) {
    var bits = 0;
    for (var i = 0; i < words.length; i++) {
      if (words[i] === 0) { bits += 32; continue; }
      return bits + Math.clz32(words[i]);
    }
    return bits;
  }

  // self check against the server's numbers (tests/game/RegisterPanelRules.cpp)
  var shaOk = leadingZeroBits(sha256Words('forevercore:42')) === 12 && leadingZeroBits(sha256Words('abc:0')) === 1;

  // ------------------------------------------------------------------------------------------------ proof of work

  function fetchChallenge() {
    var mine = { solving: true, fetchedAt: Date.now() };
    pow = mine;
    return api('GET', '/api/challenge').then(function (r) {
      if (pow !== mine) return;
      if (!r.ok) { mine.solving = false; mine.error = r.body.error || 'failed'; return; }
      mine.challenge = r.body.challenge;
      mine.difficulty = r.body.difficulty;
      mine.minSeconds = r.body.minSeconds || 0;
      mine.fetchedAt = Date.now();
      solve(mine);
    }, function () { if (pow === mine) { mine.solving = false; mine.error = 'network'; } });
  }

  // counts up in small slices, so the page stays smooth while it works
  function solve(job) {
    var n = 0;
    var prefix = job.challenge + ':';
    (function slice() {
      if (pow !== job) return;
      var until = n + 3000;
      for (; n < until; n++) {
        if (leadingZeroBits(sha256Words(prefix + n)) >= job.difficulty) {
          job.work = String(n);
          job.solving = false;
          if (job.onSolved) job.onSolved();
          return;
        }
      }
      setTimeout(slice, 0);
    })();
  }

  // a solved challenge that is old enough for the server (MinFormSeconds) and not about to expire
  function readyWork() {
    return new Promise(function (resolve, reject) {
      function check() {
        if (!pow || pow.error || Date.now() - pow.fetchedAt > 13 * 60 * 1000) {
          fetchChallenge().then(function () { setTimeout(check, 50); });
          return;
        }
        if (pow.error) { reject(pow.error); return; }
        if (pow.solving || !pow.work) { pow.onSolved = check; if (!pow.challenge) setTimeout(check, 200); return; }
        var wait = pow.fetchedAt + (pow.minSeconds + 0.5) * 1000 - Date.now();
        if (wait > 0) { setTimeout(check, wait); return; }
        resolve({ challenge: pow.challenge, work: pow.work });
      }
      check();
    });
  }

  // ------------------------------------------------------------------------------------------------ api

  function api(method, url, form) {
    var opts = { method: method, credentials: 'same-origin', cache: 'no-store', headers: {} };
    if (form) {
      opts.body = new URLSearchParams(form).toString();
      opts.headers['Content-Type'] = 'application/x-www-form-urlencoded';
    }
    return fetch(url, opts).then(function (res) {
      return res.json().catch(function () { return {}; }).then(function (body) { return { ok: res.ok, status: res.status, body: body }; });
    });
  }

  // ------------------------------------------------------------------------------------------------ status

  function displayName() {
    return (info && (info.title || info.realm)) || 'WoW Forever';
  }

  function renderStatus() {
    var el = $('status');
    var state = info ? info.status : 'unknown';
    el.setAttribute('data-state', state);
    $('statusText').textContent = t('status_' + state);
    if (!info) return;
    $('players').textContent = String(info.players);
    $('accounts').textContent = String(info.accounts);
    var s = info.uptime, d = Math.floor(s / 86400), h = Math.floor(s % 86400 / 3600), m = Math.floor(s % 3600 / 60);
    $('uptime').textContent = d > 0 ? d + 'd ' + h + 'h' : h > 0 ? h + 'h ' + m + 'm' : m + 'm';
  }

  function loadInfo(first) {
    return api('GET', '/api/info').then(function (r) {
      if (!r.ok) throw new Error('info');
      info = r.body;
      if (first) setupFromInfo();
      renderStatus();
    }).catch(function () {
      if (info) info.status = 'down'; else info = null;
      $('status').setAttribute('data-state', 'down');
      $('statusText').textContent = t('status_down');
    });
  }

  function setupFromInfo() {
    $('realmName').textContent = displayName();
    document.title = displayName() + ' \u00b7 ' + t('form_title');

    if (!info.open) {
      $('closedNotice').hidden = false;
      $('submit').disabled = true;
    }
    $('inviteField').hidden = !info.invite;

    if (info.launcherUrl) $('launcherLink').href = info.launcherUrl;
    else $('launcherLink').hidden = true;

    if (info.discordUrl) { $('discordLink').href = info.discordUrl; $('discordLink').hidden = false; }

    if (info.join === 1 && info.joinCode) showJoin(info.joinCode, '');
    else if (info.join === 2) $('joinLater').hidden = false;
    else $('joinNone').hidden = false;

    $('tabPassword').hidden = !info.passwordChange;
    $('tabRecover').hidden = !info.recovery;
    $('tabs').hidden = !info.passwordChange && !info.recovery;
    $('pwNew').maxLength = info.password.max;
    $('pwNew2').maxLength = info.password.max;
    showView(viewFromHash(), false);

    $('name').maxLength = info.name.max;
    $('password').maxLength = info.password.max;
    $('password2').maxLength = info.password.max;
    renderHints();
  }

  function showJoin(code, ticket) {
    $('joinCode').textContent = code;
    $('joinScript').href = '/join/WoWForever-Join.cmd' + (ticket ? '?t=' + encodeURIComponent(ticket) : '');
    $('joinReady').hidden = false;
    $('joinLater').hidden = true;
    $('joinNone').hidden = true;
  }

  // ------------------------------------------------------------------------------------------------ form

  function renderHints() {
    if (!info) return;
    var nameHint = $('nameHint');
    if (!nameHint.classList.contains('bad'))
      nameHint.textContent = t('name_hint', { min: info.name.min, max: info.name.max });
    var pwHint = $('pwHint');
    if (!pwHint.classList.contains('bad'))
      pwHint.textContent = t('pw_hint', { min: info.password.min });
    var newHint = $('pwNewHint');
    if (!newHint.classList.contains('bad'))
      newHint.textContent = t('pw_hint', { min: info.password.min });
    $('pwLoginHint').textContent = t('login_hint', { domain: info.domain });
  }

  function setHint(id, text, bad) {
    var el = $(id);
    el.classList.toggle('bad', !!bad);
    if (bad) el.textContent = text; else { el.textContent = ''; renderHints(); }
  }

  function localNameError(name) {
    if (!info) return '';
    // an @ makes it an e-mail address: it becomes the login as it is, no @domain is added
    if (name.indexOf('@') >= 0)
      return /^[^\s@"\\,;<>]{1,64}@[A-Za-z0-9][^\s@"\\,;<>]*\.[^\s@"\\,;<>.]+$/.test(name) && name.length <= 320
        && name.indexOf('..') < 0 ? '' : 'name_email';
    if (name.length < info.name.min) return 'name_short';
    if (name.length > info.name.max) return 'name_long';
    if (!/^[A-Za-z0-9._-]+$/.test(name)) return 'name_chars';
    if (!/^[A-Za-z0-9]/.test(name) || !/[A-Za-z0-9]$/.test(name)) return 'name_edge';
    return '';
  }

  function localPasswordError(pw, name) {
    if (!info) return '';
    if (pw.length < info.password.min) return 'pw_short';
    if (pw.length > info.password.max) return 'pw_long';
    if (!/^[\x21-\x7e]+$/.test(pw)) return 'pw_chars';
    if (name && pw.toUpperCase() === name.toUpperCase()) return 'pw_name';
    return '';
  }

  function setBadge(state) {
    var badge = $('nameBadge');
    if (!state) { badge.hidden = true; return; }
    badge.hidden = false;
    badge.setAttribute('data-state', state);
    badge.textContent = t('name_' + state);
  }

  function onNameInput() {
    var name = $('name').value.trim();
    clearTimeout(nameTimer);
    var error = name ? localNameError(name) : '';
    $('name').setAttribute('aria-invalid', error ? 'true' : 'false');
    setHint('nameHint', error ? t('err_' + error) : '', !!error);
    $('name').setAttribute('inputmode', name.indexOf('@') >= 0 ? 'email' : 'latin');
    if (name && !error && info)
      $('nameHint').textContent = t('login_preview', { login: name.indexOf('@') >= 0 ? name : name + '@' + info.domain });
    if (!name || error || !info || !info.nameCheck) { setBadge(error ? 'invalid' : ''); return; }
    setBadge('checking');
    var seq = ++nameSeq;
    nameTimer = setTimeout(function () {
      api('GET', '/api/name?n=' + encodeURIComponent(name)).then(function (r) {
        if (seq !== nameSeq) return;
        if (r.ok && r.body.state) setBadge(r.body.state === 'invalid' ? 'invalid' : r.body.state);
        else setBadge('');
      }, function () { if (seq === nameSeq) setBadge(''); });
    }, 450);
  }

  // 0..4, a rough guess: length, kinds of characters, and no obvious patterns
  function strength(pw) {
    if (!pw) return -1;
    var kinds = 0;
    if (/[a-z]/.test(pw)) kinds++;
    if (/[A-Z]/.test(pw)) kinds++;
    if (/[0-9]/.test(pw)) kinds++;
    if (/[^A-Za-z0-9]/.test(pw)) kinds++;
    var score = 0;
    if (pw.length >= 8) score++;
    if (pw.length >= 12) score++;
    if (pw.length >= 16) score++;
    if (kinds >= 3) score++;
    if (kinds >= 4 && pw.length >= 10) score++;
    if (/^(.)\1+$/.test(pw) || /(password|passwort|qwert|azert|12345|abcde|letmein|wow|forever)/i.test(pw)) score = Math.min(score, 1);
    if (info && pw.length < info.password.min) score = 0;
    return Math.max(0, Math.min(4, score));
  }

  function renderStrength() {
    meter('password', 'meterBar', 'pwHint');
    meter('pwNew', 'pwMeterBar', 'pwNewHint');
  }

  function meter(inputId, barId, hintId) {
    var s = strength($(inputId).value);
    var bar = $(barId);
    if (s < 0) { bar.removeAttribute('data-score'); return; }
    bar.setAttribute('data-score', String(s));
    if (!$(hintId).classList.contains('bad') && info)
      $(hintId).textContent = t('strength_' + s) + ' \u00b7 ' + t('pw_hint', { min: info.password.min });
  }

  function onPasswordInput() {
    var pw = $('password').value;
    var error = pw ? localPasswordError(pw, $('name').value.trim()) : '';
    $('password').setAttribute('aria-invalid', error && error !== 'pw_short' ? 'true' : 'false');
    setHint('pwHint', error && error !== 'pw_short' ? t('err_' + error) : '', error && error !== 'pw_short');
    renderStrength();
  }

  function showError(code, boxId) {
    var box = $(boxId || 'formError');
    box.textContent = t('err_' + code) === 'err_' + code ? t('err_failed') : t('err_' + code);
    box.hidden = false;
  }

  function setBusy(on, textKey) {
    busy = on;
    var button = $('submit');
    button.disabled = on || (info && !info.open);
    button.classList.toggle('busy', on);
    $('submitText').textContent = t(textKey || 'submit');
  }

  function onSubmit(ev) {
    ev.preventDefault();
    if (busy || !info) return;
    $('formError').hidden = true;

    var name = $('name').value.trim();
    var pw = $('password').value;
    var error = localNameError(name) || localPasswordError(pw, name);
    if (!error && pw !== $('password2').value) error = 'pw_mismatch';
    if (!error && info.invite && !$('invite').value.trim()) error = 'invite';
    if (error) { showError(error); return; }

    setBusy(true, 'working');
    readyWork().then(function (work) {
      setBusy(true, 'sending');
      var form = {
        name: name,
        password: pw,
        invite: $('invite').value.trim(),
        website: $('website').value,
        challenge: work.challenge,
        work: work.work
      };
      pow = null;   // a challenge is good for one try
      return api('POST', '/api/register', form);
    }).then(function (r) {
      setBusy(false);
      fetchChallenge();
      if (r.ok && r.body.ok) { success(r.body); return; }
      showError(r.body.error || (r.status === 429 ? 'slow_down' : 'failed'));
      if (r.body.error === 'name_taken') setBadge('taken');
    }, function (e) {
      setBusy(false);
      fetchChallenge();
      showError(typeof e === 'string' ? e : 'network');
    });
  }

  function success(body) {
    $('formCard').hidden = true;
    $('successCard').hidden = false;
    $('successText').textContent = t('success_text', { name: body.login });
    $('loginName').textContent = body.login;
    if (body.joinCode) showJoin(body.joinCode, body.joinTicket);
    $('recoveryCode').textContent = body.recoveryCode || '';
    $('recoveryBox').hidden = !body.recoveryCode;
    $('password').value = '';
    $('password2').value = '';
    loadInfo(false);
    $('successCard').scrollIntoView({ behavior: 'smooth', block: 'start' });
  }

  function anotherAccount() {
    $('successCard').hidden = true;
    $('formCard').hidden = false;
    $('name').value = '';
    setBadge('');
    renderStrength();
    $('name').focus();
  }

  function copyText(codeId, buttonId) {
    var code = $(codeId).textContent;
    var done = function () {
      var b = $(buttonId);
      b.textContent = t('copied');
      setTimeout(function () { b.textContent = t('copy'); }, 1600);
    };
    if (navigator.clipboard && window.isSecureContext) {
      navigator.clipboard.writeText(code).then(done, fallback);
    } else fallback();
    function fallback() {
      // plain http pages have no clipboard API: select the text and use the old copy command
      var range = document.createRange();
      range.selectNodeContents($(codeId));
      var sel = window.getSelection();
      sel.removeAllRanges();
      sel.addRange(range);
      try { if (document.execCommand('copy')) done(); } catch (e) { }
    }
  }

  // ------------------------------------------------------------------------------------------------ password change / recovery

  function viewFromHash() {
    var h = location.hash.replace('#', '');
    if (h === 'password' && info && info.passwordChange) return 'password';
    if (h === 'recover' && info && info.recovery) return 'recover';
    return 'register';
  }

  function showView(next, setHash) {
    var wasRegister = view === 'register';
    view = next;
    if (setHash) history.replaceState(null, '', next === 'register' ? location.pathname : '#' + next);
    if (next === 'register') {
      // back on the sign-up tab: show the form again unless a fresh success is on screen
      if (!wasRegister) $('successCard').hidden = true;
      $('formCard').hidden = !$('successCard').hidden;
    } else {
      $('formCard').hidden = true;
      $('successCard').hidden = true;
    }
    $('pwCard').hidden = next === 'register';
    $('pwDoneCard').hidden = true;
    $('pwOldField').hidden = next !== 'password';
    $('pwCodeField').hidden = next !== 'recover';
    $('pwIngame').hidden = next !== 'password';
    $('pwError').hidden = true;
    renderView();
  }

  function renderView() {
    var tabs = document.querySelectorAll('.tab');
    for (var i = 0; i < tabs.length; i++)
      tabs[i].setAttribute('aria-selected', tabs[i].getAttribute('data-view') === view ? 'true' : 'false');
    $('pwTitle').textContent = t(view === 'recover' ? 'rec_title' : 'pwc_title');
    if (!busy) $('pwSubmitText').textContent = t(view === 'recover' ? 'rec_submit' : 'pwc_submit');
  }

  function onPwNewInput() {
    var pw = $('pwNew').value;
    var login = $('pwLogin').value.trim();
    var error = pw ? localPasswordError(pw, login.split('@')[0]) : '';
    var show = !!error && error !== 'pw_short';
    $('pwNew').setAttribute('aria-invalid', show ? 'true' : 'false');
    setHint('pwNewHint', show ? t('err_' + error) : '', show);
    renderStrength();
  }

  function onPwSubmit(ev) {
    ev.preventDefault();
    if (busy || !info) return;
    $('pwError').hidden = true;

    var recover = view === 'recover';
    var login = $('pwLogin').value.trim();
    var pw = $('pwNew').value;
    var code = $('pwCode').value.replace(/[\s-]/g, '');
    var error = '';
    if (!login) error = 'login';
    else if (recover && code.length !== 20) error = 'code_format';
    else if (!recover && !$('pwOld').value) error = 'credentials';
    if (!error) error = localPasswordError(pw, login.split('@')[0]);
    if (!error && pw !== $('pwNew2').value) error = 'pw_mismatch';
    if (!error && !recover && pw === $('pwOld').value) error = 'pw_same';
    if (error) { showError(error, 'pwError'); return; }

    setPwBusy(true, 'working');
    readyWork().then(function (work) {
      setPwBusy(true, 'sending');
      var form = {
        login: login,
        password: pw,
        website: $('pwWebsite').value,
        challenge: work.challenge,
        work: work.work
      };
      if (recover) form.code = $('pwCode').value; else form.old = $('pwOld').value;
      pow = null;   // a challenge is good for one try
      return api('POST', recover ? '/api/recover' : '/api/password', form);
    }).then(function (r) {
      setPwBusy(false);
      fetchChallenge();
      if (r.ok && r.body.ok) { pwSuccess(r.body); return; }
      showError(r.body.error || (r.status === 429 ? 'tries' : 'failed'), 'pwError');
    }, function (e) {
      setPwBusy(false);
      fetchChallenge();
      showError(typeof e === 'string' ? e : 'network', 'pwError');
    });
  }

  function setPwBusy(on, textKey) {
    busy = on;
    var button = $('pwSubmit');
    button.disabled = on;
    button.classList.toggle('busy', on);
    $('pwSubmitText').textContent = t(textKey || (view === 'recover' ? 'rec_submit' : 'pwc_submit'));
  }

  function pwSuccess(body) {
    $('pwOld').value = '';
    $('pwCode').value = '';
    $('pwNew').value = '';
    $('pwNew2').value = '';
    renderStrength();
    $('pwCard').hidden = true;
    $('pwDoneCard').hidden = false;
    $('pwDoneText').textContent = t('pwc_done_text', { name: body.login });
    $('pwRecoveryCode').textContent = body.recoveryCode || '';
    $('pwRecoveryBox').hidden = !body.recoveryCode;
    $('pwDoneCard').scrollIntoView({ behavior: 'smooth', block: 'start' });
  }

  // ------------------------------------------------------------------------------------------------ start

  function start() {
    fillLanguageSelect();
    applyTexts();

    var host = location.hostname;
    if (location.protocol === 'http:' && host !== 'localhost' && host !== '127.0.0.1' && host !== '[::1]') {
      $('httpNote').hidden = false;
      $('pwHttpNote').hidden = false;
    }

    $('name').addEventListener('input', onNameInput);
    $('password').addEventListener('input', onPasswordInput);
    $('togglePw').addEventListener('click', function () {
      var show = $('password').type === 'password';
      $('password').type = show ? 'text' : 'password';
      $('password2').type = show ? 'text' : 'password';
      $('togglePw').textContent = show ? t('pw_hide') : t('pw_show');
    });
    $('form').addEventListener('submit', onSubmit);
    $('another').addEventListener('click', anotherAccount);
    $('copyCode').addEventListener('click', function () { copyText('joinCode', 'copyCode'); });
    $('copyRecovery').addEventListener('click', function () { copyText('recoveryCode', 'copyRecovery'); });
    $('copyPwRecovery').addEventListener('click', function () { copyText('pwRecoveryCode', 'copyPwRecovery'); });

    var tabs = document.querySelectorAll('.tab');
    for (var i = 0; i < tabs.length; i++)
      tabs[i].addEventListener('click', function () { showView(this.getAttribute('data-view'), true); });
    window.addEventListener('hashchange', function () { if (info) showView(viewFromHash(), false); });
    $('pwForm').addEventListener('submit', onPwSubmit);
    $('pwNew').addEventListener('input', onPwNewInput);
    $('pwLogin').addEventListener('input', onPwNewInput);
    $('togglePwNew').addEventListener('click', function () {
      var show = $('pwNew').type === 'password';
      $('pwNew').type = show ? 'text' : 'password';
      $('pwNew2').type = show ? 'text' : 'password';
      $('togglePwNew').textContent = show ? t('pw_hide') : t('pw_show');
    });
    $('pwDone').addEventListener('click', function () { showView('register', true); });

    if (!shaOk) { showError('failed'); $('submit').disabled = true; return; }

    loadInfo(true).then(function () {
      if (info && (info.open || info.passwordChange || info.recovery)) fetchChallenge();
    });
    setInterval(function () { loadInfo(false); }, 30000);
  }

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', start);
  else start();
})();

/* Background: the owner's own loop video or picture (background.* in RegisterPanel.WebRoot, named by /api/info),
   or else a built-in ambient effect. Over either one a light layer of green energy glow, drifting mist and rising
   sparks. Pauses when the tab is hidden; with prefers-reduced-motion the video stops and nothing moves. */
(function () {
  'use strict';
  var still = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  function mountBackground(name) {
    if (!name || !/^background\.(mp4|webm|webp|jpg)$/.test(name)) return false;
    var el;
    if (/\.(mp4|webm)$/.test(name)) {
      el = document.createElement('video');
      // the owner chose a video, so it plays even with reduced motion (only the sparks stay off then);
      // where the browser blocks autoplay (energy saver, iOS low power) it starts on the first tap or key
      el.muted = true; el.loop = true; el.playsInline = true; el.autoplay = true;
      el.setAttribute('muted', ''); el.setAttribute('playsinline', ''); el.setAttribute('autoplay', ''); el.preload = 'auto';
      el.src = '/' + name;
      var start = function () { el.play().catch(function () {}); };
      el.addEventListener('canplay', start, { once: true });
      ['pointerdown', 'keydown', 'touchstart'].forEach(function (type) {
        document.addEventListener(type, function kick() {
          if (!el.paused) { document.removeEventListener(type, kick); return; }
          start();
        });
      });
      document.addEventListener('visibilitychange', function () {
        if (document.hidden) el.pause(); else start();
      });
    } else {
      el = document.createElement('img');
      el.alt = ''; el.src = '/' + name;
    }
    el.className = 'bg-media';
    el.setAttribute('aria-hidden', 'true');
    document.body.insertBefore(el, document.body.firstChild);
    document.body.classList.add('has-bg');
    return true;
  }

  // an owner's logo (logo.* in RegisterPanel.WebRoot) replaces the built-in crest
  function mountLogo(name) {
    var crest = document.querySelector('.crest');
    if (!crest || !name || !/^logo\.(svg|webp|png)$/.test(name)) return;
    var img = document.createElement('img');
    img.className = 'crest-art crest-own';
    img.alt = (document.getElementById('realmName') || {}).textContent || 'Logo';
    img.src = '/' + name;
    img.onload = function () { crest.textContent = ''; crest.appendChild(img); };
  }

  function ambient(withMedia) {
    var canvas = document.getElementById('portal');
    if (!canvas || !canvas.getContext || still) return;
    var ctx = canvas.getContext('2d'), w = 0, h = 0, dpr = 1, time = 0, last = 0, sparks = [], mist = [];
    function rnd(a, b) { return a + Math.random() * (b - a); }
    function resize() {
      dpr = Math.min(window.devicePixelRatio || 1, 2);
      w = window.innerWidth; h = window.innerHeight;
      canvas.width = Math.ceil(w * dpr); canvas.height = Math.ceil(h * dpr);
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
      mist = [];
      for (var i = 0; i < 7; i++) mist.push({ x: rnd(0, w), y: rnd(h * 0.4, h), r: rnd(0.25, 0.5) * Math.max(w, h), v: rnd(-12, 12), a: rnd(0.03, 0.07) });
    }
    function frame(now) {
      requestAnimationFrame(frame);
      if (document.hidden) { last = now; return; }
      var dt = Math.min(0.05, (now - last) / 1000 || 0); last = now; time += dt;
      ctx.clearRect(0, 0, w, h);
      ctx.globalCompositeOperation = 'lighter';
      if (!withMedia) {
        // a slow green aurora rising from below the cards
        var pulse = 0.75 + 0.25 * Math.sin(time * 0.9);
        for (var b = 0; b < 3; b++) {
          var bx = w * (0.3 + 0.2 * b) + Math.sin(time * 0.25 + b * 2) * w * 0.08;
          var gl = ctx.createRadialGradient(bx, h * 1.05, 0, bx, h * 1.05, h * (0.75 + 0.1 * b));
          gl.addColorStop(0, 'rgba(110, 255, 80,' + (0.16 * pulse) + ')');
          gl.addColorStop(0.5, 'rgba(40, 140, 60,' + (0.07 * pulse) + ')');
          gl.addColorStop(1, 'rgba(0, 0, 0, 0)');
          ctx.fillStyle = gl; ctx.fillRect(0, 0, w, h);
        }
        var top = ctx.createRadialGradient(w * 0.5, -h * 0.2, 0, w * 0.5, -h * 0.2, h * 0.9);
        top.addColorStop(0, 'rgba(226, 180, 92, 0.10)'); top.addColorStop(1, 'rgba(0, 0, 0, 0)');
        ctx.fillStyle = top; ctx.fillRect(0, 0, w, h);
      }
      for (var m = 0; m < mist.length; m++) {
        var mi = mist[m];
        mi.x += mi.v * dt; if (mi.x < -mi.r) mi.x = w + mi.r; if (mi.x > w + mi.r) mi.x = -mi.r;
        var mg = ctx.createRadialGradient(mi.x, mi.y, 0, mi.x, mi.y, mi.r);
        mg.addColorStop(0, 'rgba(150, 255, 170,' + mi.a + ')'); mg.addColorStop(1, 'rgba(0, 0, 0, 0)');
        ctx.fillStyle = mg; ctx.fillRect(mi.x - mi.r, mi.y - mi.r, mi.r * 2, mi.r * 2);
      }
      if (sparks.length < 160 && Math.random() < 0.6)
        sparks.push({ x: rnd(0, w), y: h + 5, vx: rnd(-12, 12), vy: rnd(-70, -25), life: 1, green: Math.random() < 0.6, s: rnd(1.2, 2.8) });
      for (var i = sparks.length - 1; i >= 0; i--) {
        var s = sparks[i];
        s.x += (s.vx + Math.sin(time * 1.5 + i) * 8) * dt; s.y += s.vy * dt; s.life -= dt * 0.18;
        if (s.life <= 0 || s.y < -10) { sparks.splice(i, 1); continue; }
        var r = s.s * 3, sg = ctx.createRadialGradient(s.x, s.y, 0, s.x, s.y, r);
        sg.addColorStop(0, s.green ? 'rgba(190, 255, 150,' + s.life + ')' : 'rgba(255, 200, 110,' + s.life + ')');
        sg.addColorStop(1, 'rgba(0, 0, 0, 0)');
        ctx.fillStyle = sg; ctx.fillRect(s.x - r, s.y - r, r * 2, r * 2);
      }
      ctx.globalCompositeOperation = 'source-over';
    }
    resize();
    window.addEventListener('resize', resize);
    requestAnimationFrame(frame);
  }

  function boot() {
    fetch('/api/info', { cache: 'no-store' }).then(function (r) { return r.json(); })
      .then(function (info) { mountLogo(info && info.logo); ambient(mountBackground(info && info.background)); })
      .catch(function () { ambient(false); });
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', boot);
  else boot();
})();
