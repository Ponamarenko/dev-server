## Firmware v1.6.1-firmware

### Major changes
- **Register expansion from real board scan** (register_scan.json): added 12 new registers to RegisterMap and DeyeProtocol:
  - Battery: rated_voltage, rated_capacity, max_voltage, min_voltage, soh, cycles
  - PV: pv3_v, pv3_a, pv3_w, pv4_v, pv4_a, pv4_w
- **Expanded `/api/live.fields`**: pv3/pv4 voltage/current/power, battery soh/cycles/
  rated_voltage/rated_capacity/max_voltage/min_voltage added alongside existing fields.
- All new registers read per-register in includeSlow path; missing values stay `null`.
- Read-only policy preserved — no write registers added.

### Build
- Flash: **1.438 MB** (75.6% of 1.9 MB app partition)
- RAM: **1.8%** (149,744 B / 8 MB)
- All host tests pass; CI firmware build SUCCESS (run 51497980030); release publish SUCCESS (run 51497992884).

### Migration
- No breaking changes — new fields are additive, missing values stay `null`.
