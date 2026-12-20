# Декомпиляция ТЕХНІКА.ver.0.3.2.build.50.apk (мод платы Deye Hub)

- `apktool/` — распакованный APK (AndroidManifest.xml, smali, res, assets) для правок и пересборки:
  - сборка: `apktool b apktool -o app-mod-unsigned.apk`
  - мод: пакет `ua.tehnika.monitor.test`, активность `ua.tehnika.monitor.MainActivity`,
    убраны метаданные split-пакетов;
  - кнопка «Плата Deye Hub · локальна мережа» (`id="dhBoardBtn"`) добавлена прямо в `#connectionModes`
    в `assets/index.html` (внутри `#quickHome`), поэтому она видна и на стартовом экране
    «Ваш Deye під рукою», и в диалоге «Додати пристрій»;
  - `assets/deye-board.js` открывает диалог ввода IP/порта платы, сохраняет их в `localStorage`
    (`deye_board_host`, `deye_board_port`) и читает данные с платы: `GET /api/live` и `GET /status`,
    показывает значения (PV, батарея, сеть, нагрузка, статус инвертора, прошивка, SN) и обновляет их
    каждые 5 с; в `assets/index.html` подключён скрипт и расширен CSP `connect-src 'self' http: https:`;
  - в `smali/a/X0.smali` добавлен мост `Native.httpGet(url)` (`@JavascriptInterface`,
    `HttpURLConnection`, таймауты 1500 мс): синхронный GET без CORS WebView, только чтение;
  - `targetSdkVersion` понижен с 37 до 36: на Android 17 доступ к локальной сети даётся неявно
    вместе с `INTERNET`, без запроса `ACCESS_LOCAL_NETWORK` и без экрана настроек разрешений;
  - `android:usesCleartextTraffic="true"`: разрешён `http://` к плате (192.168.25.136);
  - подпись: тестовый ключ `test.keystore`, только схема v2.
- `jadx/` — не прикладывается; для чтения кода используется `apktool/smali`.

Пакет: `ua.tehnika.monitor.test`, версия 0.3.2 (build 50), minSdk 32, targetSdk 36.
Оригинал: `Ponamarenko/deye-hub` `mobile/test-apk/ТЕХНіКА.ver.0.3.2.build.50.apk`.
