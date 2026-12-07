#!/system/bin/sh
# restart nfc process to re-inject module
logcat -c
PID=$(pidof com.android.nfc)
echo "old pid=$PID"
[ -n "$PID" ] && kill -9 $PID
sleep 5
echo "new pid=$(pidof com.android.nfc)"
echo "=== SYHX NfcPower logs ==="
logcat -d 2>/dev/null | grep -iE "SYHX-NfcPower|SYHX-NfcSak|SYHX-NfcFeature" | tail -20
echo "=== computeAndSetRoutingParameters ==="
logcat -d -s NxpNfcService 2>/dev/null | grep computeAndSetRoutingParameters | tail -5
echo "=== prefs now ==="
grep PREF_ /data/user/0/com.android.nfc/shared_prefs/NfcServiceVendorPrefs.xml
