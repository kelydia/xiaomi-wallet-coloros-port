package cn.syhx.tsmcompat;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;

/* loaded from: classes.dex */
public class WindowCompat {

    /* loaded from: classes.dex */
    public class NoMultiWindowHook extends XC_MethodHook {
        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            methodHookParam.setResult(false);
        }
    }

    public static void install(ClassLoader classLoader) {
        try {
            Object[] objArr = new Object[0];
            XposedBridge.hookAllMethods(XposedHelpers.findClass("android.app.Activity", classLoader), "isInMultiWindowMode", new NoMultiWindowHook());
            log("disabled multi-window probe (isInMultiWindowMode=false)");
        } catch (Throwable th) {
            log("window adapter unavailable: " + th.getClass().getName());
        }
    }

    private static void log(String str) {
        XposedBridge.log("[SYHX-Lunaris] " + str);
    }
}
