/* Deye Hub · підключення плати в локальній мережі (лише читання).
   Дані читаються з плати: GET http://<ip>:<port>/api/live та /status.
   HTTP-запит виконує нативний міст Native.httpGet (обхід CORS у WebView). */
(function () {
  'use strict';
  if (window.__deyeBoardLoaded) return;
  window.__deyeBoardLoaded = true;

  function $(id) { return document.getElementById(id); }

  var style = document.createElement('style');
  style.textContent = [
    '.dh-board-fab{grid-column:1/-1;margin:6px 0 2px;display:block;width:100%;box-sizing:border-box;padding:10px 12px;border:1px solid var(--edge,#c4cebd);border-radius:12px;background:var(--surface,#f9fbf5);color:var(--ink,#21382b);font:inherit;font-weight:600;cursor:pointer;min-height:46px}',
    '.dh-board-fab:focus-visible{outline:3px solid #82ad59;outline-offset:3px}',
    '.dh-board-dlg{border:none;background:transparent;padding:0;margin:auto;max-width:92vw;max-height:92vh;overflow:visible;color:var(--ink,#21382b)}',
    '.dh-board-dlg::backdrop{background:rgba(8,18,11,.72)}',
    '.dh-board-card{background:var(--surface,#f9fbf5);color:var(--ink,#21382b);border:1px solid var(--edge,#c4cebd);border-radius:20px;padding:20px;width:min(420px,92vw);max-height:86vh;overflow:auto;font:16px/1.45 system-ui,-apple-system,Arial,sans-serif;box-sizing:border-box}',
    '.dh-board-card h3{margin:0 0 8px;font-size:18px}',
    '.dh-board-card label{display:block;margin:10px 0 0;font-size:13px;font-weight:600;color:var(--muted,#5a6e60)}',
    '.dh-board-card input{display:block;width:100%;min-height:40px;margin-top:4px;padding:8px 10px;border:1px solid var(--edge,#c4cebd);border-radius:10px;background:var(--bg,#edf1e8);color:var(--ink,#21382b);font:inherit;font-size:15px;box-sizing:border-box}',
    '.dh-board-card .row{display:flex;gap:8px;margin-top:12px;flex-wrap:wrap}',
    '.dh-board-card button{min-height:40px;padding:8px 12px;border:1px solid var(--edge,#c4cebd);border-radius:10px;background:var(--surface,#f9fbf5);color:var(--ink,#21382b);cursor:pointer;font:inherit;font-weight:600}',
    '.dh-board-card button.primary{background:var(--accent,#4d773b);color:#fff;border-color:var(--accent,#4d773b)}',
    '.dh-board-card button:disabled{opacity:.55;cursor:default}',
    '.dh-board-card .status{margin-top:8px;font-size:13px;color:var(--muted,#5a6e60);min-height:16px}',
    '.dh-board-card .status.err{color:#b23b2e}',
    '.dh-board-card .status.ok{color:#2f6b23}',
    '.dh-board-card .vals{display:grid;grid-template-columns:1fr auto;gap:4px 12px;margin:12px 0 0;font-size:14px}',
    '.dh-board-card .vals dt{color:var(--muted,#5a6e60);margin:0}',
    '.dh-board-card .vals dd{margin:0;font-weight:600;text-align:right;font-variant-numeric:tabular-nums}',
    '.dh-board-card .meta{margin-top:8px;font-size:12px;color:var(--muted,#5a6e60);word-break:break-word}'
  ].join('');
  document.head.appendChild(style);

  var dlg = document.createElement('dialog');
  dlg.className = 'dh-board-dlg';
  dlg.setAttribute('aria-label', 'Плата Deye Hub · локальна мережа');
  dlg.innerHTML =
    '<div class="dh-board-card">' +
    '<h3>Плата Deye Hub · локальна мережа</h3>' +
    '<p class="status">Адреса плати (HTTP, типово порт 80). Лише читання.</p>' +
    '<label>IP плати<input id="dhb_host" inputmode="url" autocomplete="off" placeholder="192.168.25.136"></label>' +
    '<label>Порт<input id="dhb_port" inputmode="numeric" value="80"></label>' +
    '<div class="row">' +
    '<button id="dhb_save" class="primary">Підключитися</button>' +
    '<button id="dhb_close">Закрити</button>' +
    '</div>' +
    '<div id="dhb_status" class="status" role="status"></div>' +
    '<dl id="dhb_vals" class="vals" hidden>' +
    '<dt>Сонячні панелі, всього</dt><dd id="dhb_pv">—</dd>' +
    '<dt>PV1 потужність</dt><dd id="dhb_pv1p">—</dd>' +
    '<dt>PV1 напруга</dt><dd id="dhb_pv1v">—</dd>' +
    '<dt>PV1 струм</dt><dd id="dhb_pv1a">—</dd>' +
    '<dt>PV2 потужність</dt><dd id="dhb_pv2p">—</dd>' +
    '<dt>PV2 напруга</dt><dd id="dhb_pv2v">—</dd>' +
    '<dt>PV2 струм</dt><dd id="dhb_pv2a">—</dd>' +
    '<dt>PV3 потужність</dt><dd id="dhb_pv3p">—</dd>' +
    '<dt>PV3 напруга</dt><dd id="dhb_pv3v">—</dd>' +
    '<dt>PV3 струм</dt><dd id="dhb_pv3a">—</dd>' +
    '<dt>PV вироблено сьогодні</dt><dd id="dhb_pe">—</dd>' +
    '<dt>PV вироблено загалом</dt><dd id="dhb_pet">—</dd>' +
    '<dt>Заряд батареї</dt><dd id="dhb_soc">—</dd>' +
    '<dt>Напруга батареї</dt><dd id="dhb_bv">—</dd>' +
    '<dt>Струм батареї</dt><dd id="dhb_ba">—</dd>' +
    '<dt>Потужність батареї</dt><dd id="dhb_bp">—</dd>' +
    '<dt>Температура батареї</dt><dd id="dhb_bt">—</dd>' +
    '<dt>Стан батареї</dt><dd id="dhb_bs">—</dd>' +
    '<dt>Мережа, потужність</dt><dd id="dhb_grid">—</dd>' +
    '<dt>Напруга мережі</dt><dd id="dhb_gv">—</dd>' +
    '<dt>Частота мережі</dt><dd id="dhb_gf">—</dd>' +
    '<dt>Мережа підключена</dt><dd id="dhb_gc">—</dd>' +
    '<dt>Імпортовано сьогодні</dt><dd id="dhb_gi">—</dd>' +
    '<dt>Споживання</dt><dd id="dhb_load">—</dd>' +
    '<dt>Напруга навантаження</dt><dd id="dhb_lv">—</dd>' +
    '<dt>Спожито сьогодні</dt><dd id="dhb_le">—</dd>' +
    '<dt>Генератор</dt><dd id="dhb_gen">—</dd>' +
    '<dt>Стан інвертора</dt><dd id="dhb_st">—</dd>' +
    '<dt>Серійний номер</dt><dd id="dhb_sn">—</dd>' +
    '</dl>' +
    '<div id="dhb_meta" class="meta"></div>' +
    '</div>';
  document.body.appendChild(dlg);

  var dhbHost = dlg.querySelector('#dhb_host');
  var dhbPort = dlg.querySelector('#dhb_port');
  var dhbStatus = dlg.querySelector('#dhb_status');
  var dhbVals = dlg.querySelector('#dhb_vals');
  var dhbMeta = dlg.querySelector('#dhb_meta');
  var dhbSave = dlg.querySelector('#dhb_save');

  var timer = null;
  var busy = false;
  var lastOk = 0;

  function setStatus(text, kind) {
    dhbStatus.textContent = text || '';
    dhbStatus.className = 'status' + (kind ? ' ' + kind : '');
  }

  function num(v, unit, div) {
    if (v === null || v === undefined || v === '' || typeof v === 'object') return '—';
    var n = Number(v);
    if (!isFinite(n)) return String(v);
    if (div) n = n / div;
    var text = Math.abs(n) >= 100 ? String(Math.round(n)) : (Math.round(n * 10) / 10).toString();
    return text + (unit ? ' ' + unit : '');
  }

  function txt(v) {
    if (v === null || v === undefined || v === '') return '—';
    return String(v);
  }

  function setVal(id, value) {
    var el = dlg.querySelector('#' + id);
    if (el) el.textContent = value;
  }

  function getBridge() {
    if (window.Native && typeof window.Native.httpGet === 'function') return window.Native;
    return null;
  }

  function normalizeHost(raw) {
    var s = String(raw || '').trim();
    s = s.replace(/^[a-zA-Z]+:\/\//, '');
    s = s.split('/')[0];
    var port = '';
    if (s.charAt(0) !== '[' && s.indexOf(':') >= 0) {
      var parts = s.split(':');
      s = parts[0];
      port = parts[1] || '';
    }
    return { host: s, port: port };
  }

  function baseUrl(host, port) {
    return 'http://' + host + (port && port !== '80' ? ':' + port : '');
  }

  function readAll() {
    var host = (dhbHost.value || '').trim();
    var port = (dhbPort.value || '').trim();
    var bridge = getBridge();
    if (!host) { setStatus('Введи IP плати.', 'err'); return; }
    var norm = normalizeHost(host);
    host = norm.host;
    if (norm.port && (!port || port === '80')) port = norm.port;
    if (!port) port = '80';
    if (!/^\d+$/.test(port) || Number(port) < 1 || Number(port) > 65535) {
      setStatus('Порт має бути від 1 до 65535.', 'err');
      return;
    }
    if (!bridge) {
      setStatus('У цій збірці немає нативного доступу до мережі.', 'err');
      return;
    }
    if (busy) return;
    busy = true;
    dhbSave.disabled = true;
    setStatus('З’єднуюсь із платою…');
    var base = baseUrl(host, port);
    var liveRaw = '';
    var statusRaw = '';
    try {
      liveRaw = bridge.httpGet(base + '/api/live') || '';
      if (liveRaw) statusRaw = bridge.httpGet(base + '/status') || '';
    } catch (e) {
      liveRaw = '';
      statusRaw = '';
    }
    busy = false;
    dhbSave.disabled = false;

    var status = null;
    try { status = statusRaw ? JSON.parse(statusRaw) : null; } catch (e) { status = null; }
    var live = null;
    try { live = liveRaw ? JSON.parse(liveRaw) : null; } catch (e) { live = null; }

    if (!live && !status) {
      dhbVals.hidden = true;
      dhbMeta.textContent = '';
      setStatus('Немає відповіді від ' + base + '. Перевір IP, порт (типово 80) і що телефон у тій самій Wi‑Fi мережі.', 'err');
      return;
    }
    if (!live) {
      dhbVals.hidden = true;
      dhbMeta.textContent = '';
      setStatus('Плата відповіла, але /api/live недоступний. Перевір прошивку плати.', 'err');
      return;
    }

    var fields = live.fields || {};
    var stale = live.stale === true;
    var age = Number(live.age_ms);
    dhbVals.hidden = false;

        setVal('dhb_pv', num(fields.pv_power, 'Вт'));
    setVal('dhb_pv1p', num(fields.pv1_power, 'Вт'));
    setVal('dhb_pv1v', num(fields.pv1_voltage, 'В'));
    setVal('dhb_pv1a', num(fields.pv1_current, 'А'));
    setVal('dhb_pv2p', num(fields.pv2_power, 'Вт'));
    setVal('dhb_pv2v', num(fields.pv2_voltage, 'В'));
    setVal('dhb_pv2a', num(fields.pv2_current, 'А'));
    setVal('dhb_pv3p', num(fields.pv3_power, 'Вт'));
    setVal('dhb_pv3v', num(fields.pv3_voltage, 'В'));
    setVal('dhb_pv3a', num(fields.pv3_current, 'А'));
    setVal('dhb_pe', num(fields.pv_energy_today, 'кВт·год'));
    setVal('dhb_pet', num(fields.pv_energy_total, 'кВт·год'));
    setVal('dhb_soc', num(fields.battery_soc, '%'));
    setVal('dhb_bv', num(fields.battery_voltage, 'В'));
    setVal('dhb_ba', num(fields.battery_current, 'А'));
    setVal('dhb_bp', num(fields.battery_power, 'Вт'));
    setVal('dhb_bt', num(fields.battery_temperature, '°C'));
    setVal('dhb_bs', txt(fields.battery_state));
    setVal('dhb_grid', num(fields.grid_power, 'Вт'));
    setVal('dhb_gv', num(fields.grid_voltage, 'В'));
    setVal('dhb_gf', num(fields.grid_frequency, 'Гц'));
    setVal('dhb_gc', fields.grid_connected === null || fields.grid_connected === undefined ? '—' : (fields.grid_connected ? 'так' : 'ні'));
    setVal('dhb_gi', num(fields.grid_energy_today, 'кВт·год'));
    setVal('dhb_load', num(fields.load_power, 'Вт'));
    setVal('dhb_lv', num(fields.load_voltage, 'В'));
    setVal('dhb_le', num(fields.load_energy_today, 'кВт·год'));
    setVal('dhb_gen', num(fields.generator_power, 'Вт'));
    setVal('dhb_st', txt(fields.inverter_status));
    setVal('dhb_sn', txt(fields.serial_number));


    var metaParts = [];
    if (status) {
      if (status.fw_version) metaParts.push('Прошивка: ' + status.fw_version);
      if (status.logger_sn) metaParts.push('SN: ' + status.logger_sn);
      var err = String(status.transport_error || '').trim();
      if (err) metaParts.push('Помилка зв’язку з інвертором: ' + err);
      if (status.wifi_connected === false) metaParts.push('Wi‑Fi плати не підключено');
    }
    if (isFinite(age)) {
      metaParts.push(age < 0 ? 'Даних з інвертора ще немає' : ('Дані віком ' + Math.round(age / 1000) + ' с'));
    }
    dhbMeta.textContent = metaParts.join(' · ');

    var t = new Date();
    var hh = String(t.getHours()).padStart(2, '0');
    var mm = String(t.getMinutes()).padStart(2, '0');
    var ss = String(t.getSeconds()).padStart(2, '0');

    if (live.fields === null || age < 0) {
      setStatus('Плата на зв’язку, але даних з інвертора ще немає.', 'err');
    } else if (stale) {
      setStatus('Плата на зв’язку, дані застарілі (оновлено ' + hh + ':' + mm + ':' + ss + ').', 'err');
    } else if (status && status.poll && status.poll.last_ok === false) {
      setStatus('Плата на зв’язку, але інвертор не відповідає (перевірено ' + hh + ':' + mm + ':' + ss + ').', 'err');
    } else {
      lastOk = Date.now();
      setStatus('Підключено · дані з плати (оновлено ' + hh + ':' + mm + ':' + ss + ').', 'ok');
    }
  }

  function stopPoll() {
    if (timer) { clearInterval(timer); timer = null; }
  }
  function startPoll() {
    stopPoll();
    timer = setInterval(function () {
      if (dlg.open && !busy) readAll();
      else if (!dlg.open) stopPoll();
    }, 5000);
  }

  function open() {
    stopPoll();
    try {
      dhbHost.value = localStorage.getItem('deye_board_host') || '';
      dhbPort.value = localStorage.getItem('deye_board_port') || '80';
    } catch (e) {}
    if (typeof dlg.showModal === 'function') {
      try { dlg.showModal(); } catch (e) { dlg.setAttribute('open', ''); }
    } else {
      dlg.setAttribute('open', '');
    }
    if ((dhbHost.value || '').trim()) {
      readAll();
      startPoll();
    }
  }
  function close() {
    stopPoll();
    if (typeof dlg.close === 'function' && dlg.open) { try { dlg.close(); return; } catch (e) {} }
    dlg.removeAttribute('open');
  }

  dlg.querySelector('#dhb_close').onclick = close;
  dlg.addEventListener('close', stopPoll);
  dlg.addEventListener('click', function (e) { if (e.target === dlg) close(); });
  dhbSave.onclick = function () {
    var host = (dhbHost.value || '').trim();
    var port = (dhbPort.value || '80').trim();
    if (!host) { setStatus('Введи IP плати.', 'err'); return; }
    var norm = normalizeHost(host);
    host = norm.host;
    if (norm.port && (!port || port === '80')) port = norm.port;
    if (!port) port = '80';
    dhbHost.value = host;
    dhbPort.value = port;
    try {
      localStorage.setItem('deye_board_host', host);
      localStorage.setItem('deye_board_port', port);
    } catch (e) {}
    readAll();
    if (lastOk || true) startPoll();
  };
  dhbHost.addEventListener('keydown', function (e) { if (e.key === 'Enter') dhbSave.click(); });
  dhbPort.addEventListener('keydown', function (e) { if (e.key === 'Enter') dhbSave.click(); });

  function bind(btn) {
    if (btn && !btn.onclick) btn.onclick = open;
  }
  function inject() {
    var btn = $('dhBoardBtn');
    if (!btn) {
      var anchor = $('connectionModes');
      if (!anchor) { setTimeout(inject, 200); return; }
      btn = document.createElement('button');
      btn.type = 'button';
      btn.id = 'dhBoardBtn';
      btn.className = 'dh-board-fab';
      btn.textContent = 'Плата Deye Hub · локальна мережа';
      anchor.appendChild(btn);
    }
    bind(btn);
  }

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', inject);
  else setTimeout(inject, 0);

  window.openDeyeBoard = open;
})();

/* Deye Hub · читання телеметрії плати (HTTP /api/live) і показ на екрані.
   Лише читання: жодних записів у плату звідси не надсилається. */
(function () {
  'use strict';
  var timer = 0;
  var panel = null;

  function num(v) { return (typeof v === 'number' && isFinite(v)) ? v : null; }
  function fmt(v) { var n = num(v); return n === null ? '—' : String(Math.round(n)); }

  function ensurePanel() {
    if (panel) return panel;
    // Welcome mode hides everything in #mainPanel except #empty, so the panel
    // must live inside #empty to stay visible before the first good poll.
    var hostBox = document.getElementById('empty') || document.getElementById('lcd');
    if (!hostBox || !hostBox.parentNode) return null;
    panel = document.createElement('div');
    panel.id = 'dhBoardPanel';
    panel.setAttribute('style', 'margin:8px 0;padding:10px 12px;border-radius:12px;background:#f9fbf5;border:1px solid #c4cebd;color:#21382b;font:14px/1.5 system-ui,Arial,sans-serif');
    hostBox.insertBefore(panel, hostBox.firstChild);
    return panel;
  }

  function showStatus(text) {
    var p = ensurePanel();
    if (p) p.textContent = text;
    var ds = document.getElementById('dhb_status');
    if (ds) ds.textContent = text;
  }

  function stateCodeOf(text) {
    if (!text) return undefined;
    var s = String(text).toLowerCase();
    if (/fault|error/.test(s)) return 4;
    if (/alarm/.test(s)) return 3;
    if (/normal|on|run/.test(s)) return 2;
    if (/check|wait/.test(s)) return 1;
    return undefined;
  }

var dhTarget = { host: '', port: '80' };

  function registerBoard(f, simple, at, age) {
    try {
      if (typeof window.onTelemetry !== 'function') return;
      var conn = {
        transport: 'board-http', host: dhTarget.host, port: Number(dhTarget.port) || 80,
        serial: String(f.serial_number || dhTarget.host), unit: 1, profile: 'p1-0'
      };
      var snapshot = {
        __dhBoard: true, connection: conn, attempt: '', at: Date.now(), ageMs: age,
        values: simple, nominal: 12000, profile: 'p1-0',
        profileLabel: 'Deye Hub · 1 фаза', mppts: 2, requiresConfirmation: false
      };
      if (typeof window.onSavedConnections === 'function') window.onSavedConnections([conn]);
      window.onTelemetry(snapshot);
      // Tile indicators from the same poll.
      if (typeof window.onIndicators === 'function') {
        var vals = {}, t = at;
        function put(id, v, u) { if (typeof v === 'number' && isFinite(v)) vals[id] = { value: v, unit: u, at: t }; }
        put('pv1_power_sensor', f.pv1_power, 'W'); put('pv1_voltage_sensor', f.pv1_voltage, 'V'); put('pv1_current_sensor', f.pv1_current, 'A');
        put('pv2_power_sensor', f.pv2_power, 'W'); put('pv2_voltage_sensor', f.pv2_voltage, 'V'); put('pv2_current_sensor', f.pv2_current, 'A');
        put('pv3_power_sensor', f.pv3_power, 'W'); put('pv3_voltage_sensor', f.pv3_voltage, 'V'); put('pv3_current_sensor', f.pv3_current, 'A');
        put('pv_power_sensor', f.pv_power, 'W');
        put('grid_power_sensor', f.grid_power, 'W'); put('grid_voltage_sensor', f.grid_voltage, 'V'); put('grid_frequency_sensor', f.grid_frequency, 'Hz');
        put('battery_power_sensor', f.battery_power, 'W'); put('battery_sensor', f.battery_soc, '%');
        put('battery_voltage_sensor', f.battery_voltage, 'V'); put('battery_current_sensor', f.battery_current, 'A');
        put('battery_temperature_sensor', f.battery_temperature, '°C');
        put('load_power_sensor', f.load_power, 'W');
        put('today_production_sensor', f.pv_energy_today, 'kWh'); put('total_production_sensor', f.pv_energy_total, 'kWh');
                put('today_load_consumption_sensor', f.load_energy_today, 'kWh'); put('today_energy_import_sensor', f.grid_energy_today, 'kWh');
        put('generator_power_sensor', f.generator_power, 'W');
        var sc = stateCodeOf(f.inverter_status); if (sc !== undefined) vals['device_state_sensor'] = { value: sc, unit: '', at: t };
        window.onIndicators({ connection: conn, profile: 'p1-0', values: vals, pinAttempt: '' });

      }
    } catch (e) { /* registration is best-effort; dialog panel already shows data */ }
  }

  function applyLive(data) {
    var f = (data && data.fields) || {};
    var simple = {
      pv: num(f.pv_power),
      grid: num(f.grid_power),
      load: num(f.load_power),
      battery: num(f.battery_power),
      soc: num(f.battery_soc),
      gridVoltage: num(f.grid_voltage)
    };
    if (f.grid_connected !== null && f.grid_connected !== undefined) simple.gridConnected = f.grid_connected ? 1 : 0;
    var sc = stateCodeOf(f.inverter_status);
    if (sc !== undefined) simple.stateCode = sc;
    var age = (data && typeof data.age_ms === 'number' && data.age_ms >= 0) ? data.age_ms : 0;
    var at = Date.now() - age;
    var lcd = document.getElementById('lcd');
    if (lcd && typeof lcd.setTelemetry === 'function') {
      try { lcd.setTelemetry(simple, 12000, at); } catch (e) {}
    }
    var empty = document.getElementById('empty');
    if (empty) empty.hidden = true;
    registerBoard(f, simple, at, age);
    showStatus(
      'Плата Deye Hub · PV ' + fmt(f.pv_power) + ' Вт · Мережа ' + fmt(f.grid_power) +
      ' Вт · Навантаження ' + fmt(f.load_power) + ' Вт · АКБ ' +
      (num(f.battery_soc) === null ? '—' : fmt(f.battery_soc) + '%') +
      ' (' + fmt(f.battery_voltage) + ' В, ' + fmt(f.battery_current) + ' А)' +
      ' · ' + new Date(at).toLocaleTimeString()
    );
  }

  function parseTarget(rawHost, rawPort) {
    var host = String(rawHost || '').trim();
    host = host.replace(/^https?:\/\//i, '').split('/')[0];
    var port = String(rawPort || '80').trim() || '80';
    var colon = host.indexOf(':');
    if (colon >= 0) {
      var embedded = host.substring(colon + 1).trim();
      host = host.substring(0, colon).trim();
      if (/^\d+$/.test(embedded)) port = embedded;
    }
    return { host: host, port: port };
  }

  function pollViaNative(url) {
    try {
      if (window.Native && typeof Native.httpGet === 'function') {
        var body = Native.httpGet(url);
        if (body && String(body).trim()) {
          applyLive(JSON.parse(body));
          return true;
        }
      }
    } catch (e) { /* fall through to fetch diagnostics */ }
    return false;
  }

  function pollOnce(host, port) {
    var url = 'http://' + host + ':' + port + '/api/live';
    // Native HTTP first: it bypasses WebView CORS/mixed-content limits.
    // It is synchronous, so it runs on the JS bridge thread, not the UI thread.
    if (pollViaNative(url)) return Promise.resolve();
    return fetch(url, { cache: 'no-store' }).then(function (r) {
      if (!r.ok) throw new Error('HTTP ' + r.status + ' від ' + url);
      return r.json();
    }).then(function (data) {
      applyLive(data);
    }).catch(function (err) {
      // Distinguish "board unreachable" from "reachable but CORS blocked"
      // (old firmware without Access-Control-Allow-Origin).
      return fetch(url, { cache: 'no-store', mode: 'no-cors' }).then(function () {
        throw new Error('плата відповідає на ' + url + ', але WebView не читає відповідь — через нативний HTTP теж не вийшло; потрібна прошивка v1.5.51+ (CORS)');
      }, function () {
        throw new Error('немає зв’язку з ' + url + ' (' + (err && err.message ? err.message : err) + '). Перевір IP саме плати, порт 80, одну Wi-Fi мережу і дозвіл застосунку на локальну мережу в налаштуваннях Android');
      });
    });
  }

  function startPoll() {
    var host = '', port = '80';
    try {
      host = (localStorage.getItem('deye_board_host') || '').trim();
      port = (localStorage.getItem('deye_board_port') || '80').trim() || '80';
    } catch (e) {}
    if (timer) { clearInterval(timer); timer = 0; }
    if (!host) return;
    // Android may require the local-network permission before the app can
    // reach LAN addresses; ask through the app's own bridge (user gesture).
    try {
      if (window.Native && typeof Native.grantLocalNetwork === 'function') Native.grantLocalNetwork();
    } catch (e) {}
    var target = parseTarget(host, port);
    host = target.host; port = target.port;
    dhTarget = { host: host, port: port };
    showStatus('Плата Deye Hub · підключення ' + host + ':' + port + '…');
    var tick = function () {
      pollOnce(host, port).catch(function (err) {
        showStatus('Плата Deye Hub · недоступна ' + host + ':' + port + ' (' + err.message + '). Перевір: телефон і плата в одній Wi-Fi мережі, порт 80, прошивка плати v1.5.51+.');
      });
    };
    tick();
    timer = setInterval(tick, 5000);
  }

  document.addEventListener('click', function (e) {
    if (e.target && e.target.id === 'dhb_save') setTimeout(startPoll, 50);
  });
  document.addEventListener('visibilitychange', function () { if (!document.hidden) startPoll(); });

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', startPoll);
  else setTimeout(startPoll, 0);
})();
