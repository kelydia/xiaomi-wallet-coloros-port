package cn.syhx.tsmcompat;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedHelpers;

/* loaded from: classes.dex */
public final class SettingsCompat {

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public class PutHook extends XC_MethodHook {
        PutHook() {
        }

        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            try {
                if (methodHookParam.hasThrowable()) {
                    methodHookParam.setThrowable((Throwable) null);
                    methodHookParam.setResult(Boolean.TRUE);
                }
            } catch (Throwable unused) {
            }
        }

        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
        }
    }

    public static void install(ClassLoader classLoader) {
        try {
            XposedHelpers.findAndHookMethod("android.provider.Settings$Secure", classLoader, "putIntForUser", new Object[]{Integer.TYPE, String.TYPE, Integer.TYPE, new PutHook()});
        } catch (Throwable th) {
        }
    }
}
