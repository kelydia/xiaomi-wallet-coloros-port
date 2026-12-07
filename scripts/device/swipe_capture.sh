#!/system/bin/sh
# One-shot full NFC diagnostic capture after a card-swipe test
OUT=/data/local/tmp/swipe_capture_$(date +%Y%m%d-%H%M%S).txt
{
echo "===== TIME ====="; date
echo
echo "===== NFC STATE ====="
dumpsys nfc | grep -E "mState|nfc_multise_active|sak20|SECURE_ELEMENT_LIST|eSE1" | head -20
echo
echo "===== ROUTING TABLE ====="
dumpsys nfc | sed -n '/dumpRoutingTable/,/dumpRoutingTable:  end/p'
echo
echo "===== PREFS (route/power) ====="
grep PREF_ /data/user/0/com.android.nfc/shared_prefs/NfcServiceVendorPrefs.xml
echo
echo "===== computeAndSetRoutingParameters ====="
logcat -d -s NxpNfcService 2>/dev/null | grep -E "computeAndSetRoutingParameters|routeAid|commitRouting" | tail -20
echo
echo "===== SYHX module logs ====="
logcat -d 2>/dev/null | grep -E "SYHX-|NfcPower|NfcSak|NfcRoute" | tail -40
echo
echo "===== NXP / NativeNfc / ROUTING / CE / APDU (vendor verbose) ====="
logcat -d 2>/dev/null | grep -iE "NxpNfc|NativeNfc|NfcService|VendorNfc|AidRouting|applyRouting|commitRouting|routeAid|LISTEN|Discover|eSE|OMAPI|APDU|SWP|card_emulation|host_emulation|rf_" | tail -300
echo
echo "===== FULL logcat last 1500 lines ====="
logcat -d -t 1500 2>/dev/null
} > "$OUT" 2>&1
echo "SAVED: $OUT"
ls -l "$OUT"
