#!/bin/bash
# Installs the app on the emulator, plays a little, and fails when it does not install or crashes.
echo "--- old APK"; adb install old.apk; adb uninstall com.sajid.bubbleshooter
set -e
echo "--- new APK"; adb install BubbleShooter.apk
adb logcat -c
adb shell am start -W -n com.sajid.bubbleshooter/.MainActivity
sleep 12; adb exec-out screencap -p > phone-1.png
read W H < <(adb shell wm size | grep -oE '[0-9]+x[0-9]+' | tail -1 | tr x ' ')
adb shell input tap $((W/2)) $((H*47/100)); sleep 2; adb exec-out screencap -p > phone-2.png
for x in 30 45 60 75 50 35 65 40 55 70; do adb shell input tap $((W*x/100)) $((H*35/100)); sleep 1; done
adb exec-out screencap -p > phone-3.png
adb shell pidof com.sajid.bubbleshooter
if adb logcat -d | grep -E 'FATAL EXCEPTION|chromium.*Uncaught'; then exit 1; fi
echo "app installed and running"
