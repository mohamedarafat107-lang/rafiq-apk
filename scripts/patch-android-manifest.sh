#!/bin/bash
# يضيف أذونات الأذان والـ GPS لملف AndroidManifest بعد إنشاء منصة أندرويد
set -e
MANIFEST="android/app/src/main/AndroidManifest.xml"
python3 - "$MANIFEST" <<'PY'
import sys
path = sys.argv[1]
s = open(path, encoding='utf-8').read()
perms = [
    "android.permission.ACCESS_FINE_LOCATION",
    "android.permission.ACCESS_COARSE_LOCATION",
    "android.permission.POST_NOTIFICATIONS",
    "android.permission.RECEIVE_BOOT_COMPLETED",
    "android.permission.WAKE_LOCK",
    "android.permission.FOREGROUND_SERVICE",
    "android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK",
    "android.permission.SCHEDULE_EXACT_ALARM",
    "android.permission.USE_EXACT_ALARM",
]
for p in perms:
    tag = f'    <uses-permission android:name="{p}" />'
    if p not in s:
        s = s.replace('    <application', tag + '\n    <application', 1)
open(path, 'w', encoding='utf-8').write(s)
print("permissions added to", path)
PY
