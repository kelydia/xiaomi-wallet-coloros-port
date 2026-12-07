package cn.syhx.tsmcompat;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedHelpers;

/* loaded from: classes.dex */
public final class OplusStartupCompat {

    /* loaded from: classes.dex */
    class PreventHook extends XC_MethodHook {
        PreventHook() {
        }

        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            try {
                Object obj = methodHookParam.args[0];
                if (obj == null) {
                    return;
                }
                new StringBuilder().append("appInfo=");
                obj.toString();
                methodHookParam.setResult(false);
            } catch (Throwable unused) {
            }
        }
    }

    public static void install(ClassLoader classLoader) {
        try {
            XposedHelpers.findAndHookMethod("com.android.server.am.OplusAppStartupManager", classLoader, "shouldPreventStartService", new Object[]{"com.android.server.am.ServiceRecord", Integer.TYPE, Integer.TYPE, "com.android.server.am.ProcessRecord", String.TYPE, "android.content.Intent", new PreventHook()});
            IsolationEntry.info("[SYHX-StartupCompat] hooked OplusAppStartupManager.shouldPreventStartService");
        } catch (Throwable th) {
            IsolationEntry.info("[SYHX-StartupCompat] hook failed: " + th.getClass().getName());
        }
    }
}
