package cn.syhx.tsmcompat;

import android.app.AndroidAppHelper;
import android.app.Application;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.nfc.NfcAdapter;
import android.util.Log;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XC_MethodReplacement;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class NfcRouteCompat {
    private static final String SE_ACTION = "android.se.omapi.ISecureElementService";
    private static final String SE_PACKAGE = "com.android.se";
    private static final String TAG = "SYHX-NfcRoute";
    private static final AtomicBoolean loggedOnce = new AtomicBoolean(false);

    NfcRouteCompat() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void install(ClassLoader classLoader) {
        XposedHelpers.findAndHookMethod("i7.d", classLoader, "l", new Object[]{new XC_MethodReplacement() { // from class: cn.syhx.tsmcompat.NfcRouteCompat.1
            protected Object replaceHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                boolean z;
                boolean z2;
                Application currentApplication = AndroidAppHelper.currentApplication();
                int i = -1;
                if (currentApplication == null) {
                    return -1;
                }
                PackageManager packageManager = currentApplication.getPackageManager();
                boolean hasSystemFeature = packageManager.hasSystemFeature("android.hardware.nfc.ese");
                boolean hasSystemFeature2 = packageManager.hasSystemFeature("android.hardware.se.omapi.ese");
                try {
                    z = NfcAdapter.getDefaultAdapter(currentApplication) != null;
                } catch (Throwable th) {
                    z = false;
                }
                try {
                    z2 = packageManager.resolveService(new Intent(NfcRouteCompat.SE_ACTION).setPackage(NfcRouteCompat.SE_PACKAGE), 0) != null;
                } catch (Throwable th2) {
                    z2 = false;
                }
                if (hasSystemFeature && z && (hasSystemFeature2 || z2)) {
                    i = 1;
                }
                if (NfcRouteCompat.loggedOnce.compareAndSet(false, true)) {
                    String str = "eSE route resolved=" + i + " (hasEse=" + hasSystemFeature + ", hasOmapiEse=" + hasSystemFeature2 + ", hasNfc=" + z + ", hasSeService=" + z2 + ")";
                    XposedBridge.log("[SYHX-NfcRoute] " + str);
                    Log.i(NfcRouteCompat.TAG, str);
                }
                return Integer.valueOf(i);
            }
        }});
    }
}
