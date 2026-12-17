# Deye Hub — модифицированное приложение ТЕХНІКА с MQTT

Здесь собрано всё, что мы добавили в приложение ТЕХНІКА, чтобы оно подключалось
к MQTT-брокеру и показывало телеметрию платы.

## Что за основа

- Интерфейс: `ТЕХНІКА.ver.0.2.4.build.39` (ассеты перенесены без изменений).
- Пакет: `com.deyehub.monitor`, namespace `ua.tehnika.monitor`.
- Название: `Deye Hub`.
- Версия: `0.2.4-mqtt`, versionCode `40`.
- Подпись: debug-ключ (если заданы переменные окружения для release-ключа,
  используется он).

## Что добавлено

### 1. MQTT-клиент на Kotlin (`MainActivity.kt`)

- Написан вручную, без сторонних библиотек: TLS, CONNECT, SUBSCRIBE, PUBLISH,
  QoS 0/1, PINGREQ каждые 30 секунд, разбор пакетов.
- TLS работает через CA-сертификат из настроек. Без сертификата MQTT TLS
  не работает.
- Брокер: `j177d124.aka.eu-central-1.emqxsl.com:8883`.
- Топики: `deye/{device}/telemetry`, `deye/{device}/status`,
  `deye/{device}/cmd_ack`, отправка команд в `deye/{device}/cmd`.
- Автоподключение при запуске, если в настройках уже сохранены хост и
  устройство.
- Если `status` пришёл с `online: false`, показывается статус «Плата офлайн».

### 2. Мост Kotlin ↔ JS (`overlay/assets/native-shim.js`)

- Заменяет `window.Native` для WebView-интерфейса.
- `__dh_emitReady` создаёт подключение `{host, port, serial, unit:1,
  transport:'mqtt', profile:'auto'}`.
- `__dh_emitStatus` обновляет `onConnectionStatus` и `onMqttStatus`.
- `__dh_emitTelemetry` разбирает JSON телеметрии прошивки (вложенный формат
  `pv`, `battery`, `grid`, `load`, `temp` и плоский формат), заполняет
  скаляры `pv/grid/load/battery/soc/stateCode/gridConnected/gridVoltage`
  и sensor-записи `*_sensor` с `{value, unit, at}`, затем вызывает
  `window.onTelemetry(evt)` и `window.onIndicators(evt)`.

### 3. Надстройка настроек и команд (`overlay/assets/deye-hub-mqtt.js`)

- Меню настроек MQTT: хост, порт, устройство, пользователь, пароль, TLS.
- CA-сертификат: вставка PEM текстом или загрузка файла.
- Разбор QR-кода с настройками. Поддерживаются форматы:
  - JSON конфигурации прошивки (`/api/cloud/qr-config`):
    `{"v":1,"h":host,"p":port,"tls":true,"u":user,"pw":pass,"d":device,"t":"deye"}`
  - обычный JSON, URL, `key=value`, `host:port/device`.
- Отправка команд в `deye/{device}/cmd` с обязательным `cmd_id`
  (повтор `cmd_id` в течение 60 секунд прошивка отклоняет).

### 4. QR-сканер (`QrScanActivity.kt`)

- Камера через CameraX, распознавание через ML Kit Barcode Scanning.
- Результат возвращается в `MainActivity` через Intent extra `qr`.
- Добавлено разрешение `android.permission.CAMERA`.

### 5. Сборка

- `module/` — полный модуль Gradle `tehnika-023` без `build/` и `.gradle/`.
  Собирается командой `./gradlew assembleDebug` (JDK 17, Android SDK 34+).
- `overlay/` — только наши изменённые и добавленные файлы, для быстрого
  сравнения с родными.

## APK

- `apk/tehnika-0.2.4-mqtt-debug.apk` — debug-сборка 0.2.4-mqtt.
- SHA256: `2707f8cbddc66765e94edfc41de350b60a5821fb8a47562220bb0a16567a0da6`
- GitHub Release:
  https://github.com/Ponamarenko/deye-hub/releases/tag/tehnika-0.2.4-mqtt

## Проверки

Проверено:
- `node --check native-shim.js deye-hub-mqtt.js` — без ошибок.
- Симуляция на Node с примером телеметрии прошивки — значения и sensor-записи
  заполняются.
- `./gradlew assembleDebug` — успешно.
- `aapt2 dump badging` — пакет `com.deyehub.monitor`, версия `0.2.4-mqtt`,
  versionCode `40`, label `Deye Hub`.

Не проверено на реальном устройстве:
- подключение к брокеру, приём телеметрии, обновление экрана;
- отправка команд и приём `cmd_ack`;
- QR-сканирование и загрузка CA-сертификата.

## Известные моменты

- Ошибка `subscription rejected (ACL)` значит, что у MQTT-пользователя нет прав
  на чтение топиков `deye/{device}/telemetry|status|cmd_ack`.
- Секреты (пароли, сертификаты) в репозиторий не добавлять.

## Следующий шаг

На сервере уже лежит новая родная версия `0.2.5 build 40` и её распаковка.
План — перенести наши доработки на 0.2.5.
