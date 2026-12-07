package cn.syhx.tsmcompat;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedHelpers;

/* loaded from: classes.dex */
public final class SeAccessCompat {

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public class AllowHook extends XC_MethodHook {
        AllowHook() {
        }

        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            try {
                String str = (String) methodHookParam.args[0];
                if (str != null && "com.miui.tsmclient".equals(str)) {
                    methodHookParam.setResult(true);
                }
            } catch (Throwable unused) {
            }
        }
    }

    public static void install(ClassLoader classLoader) {
        IsolationEntry.info("SYHX-DIAG SeAccessCompat.install() ENTERED");
        try {
            XposedHelpers.findAndHookMethod("com.oplus.openmobileapi.romupdate.OplusSeAccessController", classLoader, "isAppAllowToAccessESE", new Object[]{String.class, new AllowHook()});
            IsolationEntry.info("[SYHX-SeAccessCompat] hooked isAppAllowToAccessESE");
        } catch (Throwable th) {
            logErr(th);
        }
        try {
            XposedHelpers.findAndHookMethod("com.oplus.openmobileapi.romupdate.OplusSeAccessController", classLoader, "isAppAllowToAccessOMA", new Object[]{String.class, new AllowHook()});
            IsolationEntry.info("[SYHX-SeAccessCompat] hooked isAppAllowToAccessOMA");
        } catch (Throwable th2) {
            logErr(th2);
        }
    }

    public static void logErr(Throwable th) {
        IsolationEntry.info("[SYHX-SeAccessCompat] install threw: " + th.getClass().getName() + ": " + th.getMessage());
    }
}
