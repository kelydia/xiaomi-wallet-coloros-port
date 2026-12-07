package cn.syhx.tsmcompat;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XC_MethodReplacement;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;

/* loaded from: classes.dex */
public final class NfcRoutePowerCompat {
    private static final String TAG = "SYHX-NfcPower";

    private static void hookPowerGetter(ClassLoader classLoader) {
        try {
            XposedHelpers.findAndHookMethod("com.android.nfc.dhimpl.NativeNfcManager", classLoader, "getDefaultAidPowerState", new Object[]{new XC_MethodReplacement() { // from class: cn.syhx.tsmcompat.NfcRoutePowerCompat.1
                protected Object replaceHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    return 57;
                }
            }});
            XposedHelpers.findAndHookMethod("com.android.nfc.dhimpl.NativeNfcManager", classLoader, "getDefaultDesfirePowerState", new Object[]{new XC_MethodReplacement() { // from class: cn.syhx.tsmcompat.NfcRoutePowerCompat.2
                protected Object replaceHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    return 59;
                }
            }});
            XposedHelpers.findAndHookMethod("com.android.nfc.dhimpl.NativeNfcManager", classLoader, "getDefaultMifareCLTPowerState", new Object[]{new XC_MethodReplacement() { // from class: cn.syhx.tsmcompat.NfcRoutePowerCompat.3
                protected Object replaceHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    return 59;
                }
            }});
            XposedHelpers.findAndHookMethod("com.android.nfc.dhimpl.NativeNfcManager", classLoader, "getDefaultFelicaCLTPowerState", new Object[]{new XC_MethodReplacement() { // from class: cn.syhx.tsmcompat.NfcRoutePowerCompat.4
                protected Object replaceHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    return 59;
                }
            }});
            XposedBridge.log("SYHX-NfcPower native power-state getters hooked OK (AID=0x39, desfire/clt/felica=0x3B)");
        } catch (Throwable th) {
            XposedBridge.log("SYHX-NfcPower hook FAILED: " + th.toString());
        }
    }

    public static void install(ClassLoader classLoader) {
        hookPowerGetter(classLoader);
    }
}
