#!/system/bin/sh
# ============================================================
# WiFi Country Code Fix - Magisk Module Service Script
# Runs at late_start service stage (after boot is complete)
# ============================================================
MODDIR=${0%/*}

# Wait for system and WiFi services to fully initialize
sleep 20

# Force US regulatory domain via WiFi framework
# Overrides the SY (Syria MCC 417) country code pushed by telephony
# which the Samsung SLSI driver maps to domain 99 = zero channels
cmd wifi force-country-code enabled US

# Toggle WiFi off/on so the driver picks up the new country code
svc wifi disable
sleep 3
svc wifi enable
