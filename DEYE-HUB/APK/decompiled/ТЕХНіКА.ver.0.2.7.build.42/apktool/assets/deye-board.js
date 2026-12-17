/* Deye Hub · підключення плати в локальній мережі (лише UI + збереження адреси).
   Читання з плати (/api/live, /status) потребує нативного HTTP-клієнта,
   якого в цій збірці немає — тому тут лише налаштування адреси. */
(function () {
  'use strict';
  if (window.__deyeBoardLoaded) return;
  window.__deyeBoardLoaded = true;

  function $(id) { return document.getElementById(id); }

  // Relax nothing here; just UI.

  var style = document.createElement('style');
  style.textContent = [
    '.dh-board-fab{margin:8px 0;display:block;width:100%;padding:10px 12px;border:1px solid var(--line,#c4cebd);border-radius:12px;background:var(--surface,#f9fbf5);color:var(--ink,#21382b);font:inherit;font-weight:600;cursor:pointer}',
    '.dh-board-dlg{position:fixed;inset:0;z-index:10000;display:none;align-items:center;justify-content:center;background:rgba(8,18,11,.72)}',
    '.dh-board-card{background:var(--surface,#f9fbf5);color:var(--ink,#21382b);border:1px solid var(--edge,#c4cebd);border-radius:20px;padding:20px;width:min(420px,92vw);font:16px/1.45 system-ui,-apple-system,Arial,sans-serif}',
    '.dh-board-card h3{margin:0 0 8px;font-size:18px}',
    '.dh-board-card label{display:block;margin:10px 0 0;font-size:13px;font-weight:600;color:var(--muted,#5a6e60)}',
    '.dh-board-card input{display:block;width:100%;min-height:40px;margin-top:4px;padding:8px 10px;border:1px solid var(--edge,#c4cebd);border-radius:10px;background:var(--bg,#edf1e8);color:var(--ink,#21382b);font:inherit;font-size:15px;box-sizing:border-box}',
    '.dh-board-card .row{display:flex;gap:8px;margin-top:12px;flex-wrap:wrap}',
    '.dh-board-card button{min-height:40px;padding:8px 12px;border:1px solid var(--edge,#c4cebd);border-radius:10px;background:var(--surface,#f9fbf5);color:var(--ink,#21382b);cursor:pointer;font:inherit;font-weight:600}',
    '.dh-board-card button.primary{background:var(--accent,#4d773b);color:#fff;border-color:var(--accent,#4d773b)}',
    '.dh-board-card .status{margin-top:8px;font-size:13px;color:var(--muted,#5a6e60);min-height:16px}'
  ].join('');
  document.head.appendChild(style);

  var dlg = document.createElement('div');
  dlg.className = 'dh-board-dlg';
  dlg.innerHTML =
    '<div class="dh-board-card">' +
    '<h3>Плата Deye Hub · локальна мережа</h3>' +
    '<p class="status">Адреса плати (HTTP, порт 80). Лише читання.</p>' +
    '<label>IP плати<input id="dhb_host" placeholder="192.168.25.136"></label>' +
    '<label>Порт<input id="dhb_port" value="80"></label>' +
    '<div class="row">' +
    '<button id="dhb_save" class="primary">Зберегти</button>' +
    '<button id="dhb_close">Закрити</button>' +
    '</div>' +
    '<div id="dhb_status" class="status"></div>' +
    '</div>';
  document.body.appendChild(dlg);

  function open() {
    try {
      var h = localStorage.getItem('deye_board_host') || '';
      var p = localStorage.getItem('deye_board_port') || '80';
      var hi = dlg.querySelector('#dhb_host'); if (hi) hi.value = h;
      var pi = dlg.querySelector('#dhb_port'); if (pi) pi.value = p;
    } catch (e) {}
    dlg.style.display = 'flex';
  }
  function close() { dlg.style.display = 'none'; }

  dlg.querySelector('#dhb_close').onclick = close;
  dlg.addEventListener('click', function (e) { if (e.target === dlg) close(); });
  dlg.querySelector('#dhb_save').onclick = function () {
    var host = (dlg.querySelector('#dhb_host').value || '').trim();
    var port = (dlg.querySelector('#dhb_port').value || '80').trim();
    if (!host) { dlg.querySelector('#dhb_status').textContent = 'Введи IP плати.'; return; }
    try {
      localStorage.setItem('deye_board_host', host);
      localStorage.setItem('deye_board_port', port);
    } catch (e) {}
    dlg.querySelector('#dhb_status').textContent = 'Збережено: ' + host + ':' + port;
  };

  function inject() {
    var anchor = $('connectionModes') || $('connectionDialog');
    if (!anchor) { setTimeout(inject, 200); return; }
    if ($('dhBoardBtn')) return;
    var btn = document.createElement('button');
    btn.type = 'button';
    btn.id = 'dhBoardBtn';
    btn.className = 'dh-board-fab';
    btn.textContent = 'Плата Deye Hub · локальна мережа';
    btn.onclick = open;
    if (anchor.parentNode) anchor.parentNode.insertBefore(btn, anchor.nextSibling);
    else document.body.appendChild(btn);
  }

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', inject);
  else setTimeout(inject, 0);

  window.openDeyeBoard = open;
})();
