#!/system/bin/sh
# toggle nfc to force computeAndSetRoutingParameters with new prefs
logcat -c
svc nfc disable
sleep 2
svc nfc enable
sleep 3
echo "=== computeAndSetRoutingParameters ==="
logcat -d -s NxpNfcService 2>/dev/null | grep computeAndSetRoutingParameters | tail -3
echo "=== prefs (should stay 313/315) ==="
grep PREF_ /data/user/0/com.android.nfc/shared_prefs/NfcServiceVendorPrefs.xml
echo "=== dumpRoutingTable ==="
dumpsys nfc | sed -n '/dumpRoutingTable/,/dumpRoutingTable:  end/p' 2>/dev/null | head -20
