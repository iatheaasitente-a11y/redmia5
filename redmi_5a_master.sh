#!/bin/bash
echo "============================================"
echo "  SCRIPT MAESTRO: Redmi 5A - MIUI 15/HyperOS"
echo "============================================"

# 1. DNS de Alta Velocidad
echo "[1/4] Aplicando DNS de Alta Velocidad..."
adb shell setprop net.dns1 8.8.8.8
adb shell setprop net.dns2 1.1.1.1
adb shell setprop net.dns3 9.9.9.9
adb shell setprop net.dns4 1.0.0.1
adb shell settings put global preferred_network_mode 9
echo "DNS configurados."

# 2. Desactivar Optimizaciones de MIUI 15
echo "[2/4] Desactivando fricción de MIUI 15..."
adb shell settings put global miui_optimization 0
adb shell am stop-service com.miui.miservice
adb shell cmd battery-saver disable-now
adb shell settings put global power_saving_mode 0
echo "Optimizaciones desactivadas."

# 3. Saltarse la Cuenta de Google
echo "[3/4] Preparando entorno sin cuenta de Google..."
adb shell pm uninstall -k --user 0 com.google.android.gms || true
adb shell pm uninstall -k --user 0 com.google.android.gsf || true
adb shell pm uninstall -k --user 0 com.google.android.syncadapters.contacts || true
adb shell am start -n com.google.android.gms/com.google.android.gms.setup.GoogleSetupActivity
sleep 2
adb shell input keyevent KEYCODE_BACK
echo "Cuenta de Google preparada."

# 4. Bloqueo de Interfaz (Kiosk Mode)
echo "[4/4] Bloqueando interfaz..."
adb shell cmd device_config put activity_manager/main_task_package com.android.chrome
adb shell cmd device_config put activity_manager/always_main_task true
adb shell am lock-task-mode start

echo "============================================"
echo "  ¡TODO LISTO!"
echo "============================================"
