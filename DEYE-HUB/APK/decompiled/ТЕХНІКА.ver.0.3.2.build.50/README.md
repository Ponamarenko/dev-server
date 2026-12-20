# Декомпиляция ТЕХНІКА.ver.0.3.2.build.50.apk

- `apktool/` — распакованный APK (AndroidManifest.xml, smali, res, assets) для правок и пересборки:
  - сборка: `apktool b apktool -o app-mod-unsigned.apk`
  - мод: пакет `ua.tehnika.monitor.test`, активность `ua.tehnika.monitor.MainActivity`,
    убраны метаданные split-пакетов, добавлен `assets/deye-board.js` (кнопка «Плата Deye Hub ·
    локальна мережа» в диалоге подключения), в `assets/index.html` подключён скрипт и
    расширен CSP `connect-src 'self' http: https:`.
  - подпись: тестовый ключ `test.keystore`, только схема v2.
- `jadx/` — не прикладывается; для чтения кода используется `apktool/smali`.

Пакет: `ua.tehnika.monitor`, версия 0.3.2 (build 50), minSdk 32, targetSdk 37.
Оригинал: `Ponamarenko/deye-hub` `mobile/test-apk/ТЕХНіКА.ver.0.3.2.build.50.apk`.
