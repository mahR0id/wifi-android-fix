# WiFi Country Code Fix — Magisk Module

A Magisk module for Samsung devices in **Syria (MCC 417)** that lose all WiFi channels after inserting a Syrian SIM card.

---

## The Problem

When a Syrian SIM is inserted, Android pushes the SY country code (MCC 417) to the Samsung SLSI WiFi driver. The SLSI driver maps `SY` to regulatory domain **99**, which defines **zero allowed channels** — causing WiFi to appear broken or completely unavailable.

## The Fix

On every boot, the module:
1. Forces the WiFi regulatory domain to **US** via `cmd wifi force-country-code enabled US`
2. Toggles WiFi off then back on so the driver reloads with the new country code

This runs ~20 seconds after boot to ensure all system services are ready.

---

## Requirements

- Rooted device with **Magisk v20.4+**
- Samsung device (Exynos / SLSI WiFi driver)
- Affected by the Syria MCC 417 → domain 99 bug

## Installation

1. Download the latest `.zip` from [Releases](https://github.com/mahR0id/wifi-android-fix/releases)
2. Open **Magisk** → Modules → Install from storage
3. Select the `.zip` and flash
4. Reboot

WiFi will be restored approximately **20 seconds** after boot.

---

## File Structure

```
wifi-android-fix/
├── module.prop          # Module metadata
├── service.sh           # Boot script (applies the fix)
└── META-INF/
    └── com/google/android/
        ├── update-binary   # Magisk installer script
        └── updater-script  # Dummy (required by Magisk)
```

---

## How It Works

```sh
# Force US regulatory domain
cmd wifi force-country-code enabled US

# Reload the driver
svc wifi disable
sleep 3
svc wifi enable
```

The `service.sh` runs at the `late_start` stage so it executes after full system boot.

---

## License

MIT
