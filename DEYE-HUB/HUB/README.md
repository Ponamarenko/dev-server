# DEYE-HUB — прошивка (HUB)

Исходники и релизы прошивки Deye Hub для ESP32-S3 SuperMini.
Основной репозиторий: https://github.com/Ponamarenko/deye-hub (ветка `fork/esp32-portal`).

**Текущая стабильная версия: v1.5.23** — подтверждена на железе владельцем.

## Структура

```
HUB/
├── firmware/                  # исходники v1.5.23 (стабильная)
│   ├── src/                   # C++ (main, protocol, transport, web, network, config, ...)
│   ├── include/version.h      # единственный источник версии
│   ├── data/web/index.html    # портал (исходник)
│   ├── src/web/PortalPage.h   # портал, сгенерированный в PROGMEM
│   ├── tools/build_portal.py  # пересборка PortalPage.h
│   ├── test/                  # host-тесты (g++)
│   ├── partitions.csv         # не менять: app0 0x20000, app1 0x1F0000
│   ├── platformio.ini         # env esp32-s3-supermini
│   ├── README.md              # описание прошивки
│   └── RELEASE_NOTES.md       # история версий
├── releases/v1.5.23/          # готовый образ
│   ├── firmware.bin
│   └── SHA256SUMS.txt
├── bootloader.bin             # для USB-прошивки (DIO/40 МГц), offset 0x0
├── partitions.bin             # offset 0x8000
├── FLASH_INSTRUCTIONS_RU.md   # инструкция USB-прошивки, offsets, режим флеша
├── modbus-registers/          # ВСЁ по регистрам Modbus
│   ├── data/                  # registers.csv/json, lp1_registers.csv, lp3_registers.csv,
│   │                          # entity_catalog.csv/json, app_field_mapping.json,
│   │                          # register-profiles.json, profiles/p1-*.csv, p3-*.csv
│   ├── docs/                  # MODBUS_MAP, PROTOCOLS, SCALING, REGISTER_MAP_LP1/LP3,
│   │                          # ENTITY_CATALOG
│   ├── deye_complete_guide_esp32_firmware.txt
│   ├── deye_modbus_esp32_reverse_guide.txt, ...-v2.txt
│   ├── examples/esp32_deye_modbus/  # пример на ESP32
│   └── scripts/               # parse_telemetry.py, write_setting.py, extract_entity_catalog.js
├── docs/                      # документация (полный набор)
│   ├── PROJECT_STATUS_AND_ROADMAP.md # карта проекта и дорожная карта (прошивка+приложение)
│   ├── PROJECT_HANDOFF.md     # журнал работ, состояние, решения
│   ├── mqtt-and-server-api.md # контракт MQTT и API
│   ├── deye-protocol-and-registers.md
│   ├── DEYE_MODEL_REGISTER_MATRIX.md
│   ├── DEYE_REGISTER_COMPATIBILITY.md
│   ├── stages/register-read-restore.md
│   ├── architecture.md, autoconfig.md, device-link.md, ota.md, ...
│   └── Deye_Modbus_protocol_V119_UA.pdf, Modbus...V119...docx
├── server/                    # референс бэкенда (FastAPI, API/MQTT/ingest, docker)
├── tools/                     # patch_bootloader.py, probe_logger.py, scan8899.py,
│                              # sign_command.py, test_autoconfig.cpp
├── .github/workflows/         # CI сборки/релизов
├── experimental/mqtt-bridge/  # НЕ проверено на железе
│   └── firmware/              # dual-topic MQTT (deye/... + deyehub/v1/...)
├── AGENTS.md, CONTRIBUTING.md, LICENSE
└── README.md
```

Android-приложение (`mobile/` в репозитории deye-hub) и `flasher/` в HUB не
дублируются — их место в `DEYE-HUB/APK`.

## Готовый образ v1.5.23

- `firmware.bin` — 1 454 240 байт
- SHA-256: `24b5b1506ad68e39a388a75850357a3bca3580f8429d3b6267723a4819dedaed`
- Релиз на GitHub: https://github.com/Ponamarenko/deye-hub/releases/tag/v1.5.23-firmware

Прошивка OTA: `http://<ip-платы>/update` (или `http://192.168.4.1/update` в режиме AP).
USB (esptool, ESP32-S3):
```
esptool.py --chip esp32s3 -p /dev/ttyUSB0 -b 460800 \
  write_flash 0x0 bootloader.bin 0x8000 partitions.bin 0x20000 firmware.bin
```
Bootloader пропатчен на DIO/40 МГц (`tools/patch_bootloader.py`).

## Что умеет (v1.5.23)

- Портал на плате: обзор с анимацией потоков энергии, инвертор, мост, система, живой лог, QR для приложения.
- Поиск логгера: UDP/48899 → TCP-скан (8899/502/80) → проверка через общий транспорт (Solarman V5 / raw Modbus), HTTP-identity (`status.html`) для SN/MAC/серийника инвертора.
- Профили инвертора: legacy, SG02LP1 family (SUN-12K-SG02LP1-EU-AM3), SG04LP3 read-only.
- Общий детектор шкалы мощности (×1/×10) с сохранением в NVS и ручным `power_scale`.
- Read-only: запись в инвертор заблокирована (`read_only=true`, `localLock`, WriteGuard); FC06/FC16 не используются.
- MQTT: legacy топики `deye/{device_id}/...` (status LWT, telemetry, settings, cmd, cmd_ack).
- HTTP ingest с дисковым спулом (альтернатива MQTT).
- OTA по URL с проверкой SHA-256, откат включён в bootloader.
- Стабильность: крупные аллокации (≥2 КБ) в PSRAM, поллер 16 КБ стека, heartbeat с heap, отключён строгий seq для медленного LSW5, таймаут транспорта 10 с.

## Сборка

Нужен PlatformIO (есть на `devos` в `/usr/local/bin/pio`):
```bash
cd firmware
pio run -e esp32-s3-supermini          # сборка
CXX=g++ bash test/host/run.sh          # host-тесты
python3 tools/build_portal.py          # пересобрать PortalPage.h после правок index.html
```
Результат: `firmware/.pio/build/esp32-s3-supermini/firmware.bin`.

## Экспериментальное: MQTT Bridge (dual-topic)

`experimental/mqtt-bridge/firmware/` — ветка `feature/mqtt-bridge`, PR #47.
Добавляет публикацию в оба набора топиков:
- legacy: `deye/{device_id}/telemetry|settings|status|cmd_ack`
- bridge: `deyehub/v1/{bridge_device_id}/telemetry|settings|status|cmd_ack`
Плюс подписка на `deyehub/v1/{id}/cmd` и `/config`, LWT на обоих status-топиках.
Настройки: `mqtt_bridge_enabled` (по умолчанию вкл), `mqtt_bridge_device_id`.
Сборка и host-тесты PASS, **на железе не проверялось**.

## Состояние

- Железо: ESP32-S3 SuperMini, инвертор SUN-12K-SG02LP1-EU-AM3, логгер LSW5 192.168.25.14 (SN 3576343262).
- v1.5.23 на железе: WiFi + MQTT подключены, телеметрия идёт, heap ~32 КБ, heartbeat ~900 мс, циклов «timeout after 0 bytes» нет.
- Не подтверждено на железе: точные масштабы grid/load/battery-amps (сверять с экраном инвертора и сканером регистров).
