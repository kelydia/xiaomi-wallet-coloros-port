package cn.syhx.tsmcompat;

import android.content.Context;
import android.content.Intent;
import android.os.UserHandle;
import android.provider.Settings;
import android.util.Log;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;

/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class PowerShortcutCompat {
    private static final String COMPONENT = "com.miui.tsmclient.ui.quick.DoubleClickActivity";
    private static final String ENABLED = "syhx_tsm_power_shortcut";
    private static final String EXTRA_SOURCE = "event_source";
    private static final String EXTRA_VALUE = "double_click_power";
    private static final int FLAGS = 270532608;
    private static final String PACKAGE = "com.miui.tsmclient";
    private static final ThreadLocal doublePress = new ThreadLocal();

    /* renamed from: cn.syhx.tsmcompat.PowerShortcutCompat$1, reason: invalid class name */
    /* loaded from: classes.dex */
    class AnonymousClass1 extends XC_MethodHook {
        AnonymousClass1() {
        }

        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            PowerShortcutCompat.doublePress.remove();
        }

        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            Object[] objArr = methodHookParam.args;
            if (objArr != null && objArr.length >= 2) {
                PowerShortcutCompat.doublePress.set(((Integer) objArr[1]).intValue() == 2 ? Boolean.TRUE : Boolean.FALSE);
            }
        }
    }

    PowerShortcutCompat() {
    }

    private static boolean dismissKeyguardIfShowing(Context context) {
        Object objectField;
        Object objectField2;
        Object objectField3;
        try {
            Object objectField4 = XposedHelpers.getObjectField(context.getSystemService("activity"), "mService");
            if (objectField4 == null || (objectField = XposedHelpers.getObjectField(objectField4, "mWindowManager")) == null || (objectField2 = XposedHelpers.getObjectField(objectField, "mPolicy")) == null || (objectField3 = XposedHelpers.getObjectField(objectField2, "mKeyguardDelegate")) == null || !((Boolean) XposedHelpers.callMethod(objectField3, "isShowing", new Object[0])).booleanValue()) {
                return false;
            }
            Intent intent = new Intent();
            intent.setClassName(PACKAGE, COMPONENT);
            intent.putExtra(EXTRA_SOURCE, EXTRA_VALUE);
            intent.addFlags(FLAGS);
            XposedHelpers.callMethod(objectField2, "dismissKeyguardToLaunch", new Object[]{intent});
            XposedBridge.log("[SYHX-Lunaris] ColorOS double-press launched via keyguard");
            return true;
        } catch (Throwable th) {
            logFailure(th);
            return false;
        }
    }

    static boolean enabled(Context context) {
        try {
            if (Settings.Global.getInt(context.getContentResolver(), ENABLED, 0) != 1) {
                return false;
            }
            return context.getPackageManager().getApplicationInfo(PACKAGE, 0) != null;
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void install(ClassLoader classLoader) {
        try {
            XposedHelpers.findAndHookMethod("com.android.server.policy.OplusWalletController", classLoader, "startWallet", new Object[]{Boolean.TYPE, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.PowerShortcutCompat.3
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    try {
                        Context context = (Context) XposedHelpers.getObjectField(methodHookParam.thisObject, "mContext");
                        if (context != null && PowerShortcutCompat.enabled(context)) {
                            PowerShortcutCompat.launchTarget(context);
                            methodHookParam.setResult((Object) null);
                        }
                    } catch (Throwable th) {
                        Log.w("[SYHX-Lunaris] wallet start adapter failed: ", th);
                    }
                }
            }});
            XposedBridge.log("[SYHX-PowerKey] OplusWalletController.startWallet hook installed");
        } catch (Throwable th) {
            logFailure(th);
        }
        try {
            XposedHelpers.findAndHookMethod("com.android.server.policy.PhoneWindowManager", classLoader, "launchTargetActivityOnMultiPressPower", new Object[]{new XC_MethodHook() { // from class: cn.syhx.tsmcompat.PowerShortcutCompat.2
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    Context context;
                    try {
                        if (Boolean.TRUE.equals(PowerShortcutCompat.doublePress.get()) && (context = (Context) XposedHelpers.getObjectField(methodHookParam.thisObject, "mContext")) != null && PowerShortcutCompat.enabled(context)) {
                            PowerShortcutCompat.launchTarget(context);
                            methodHookParam.setResult((Object) null);
                        }
                    } catch (Throwable th2) {
                        Log.w("[SYHX-Lunaris] double-press adapter failed: ", th2);
                    }
                }
            }});
            XposedBridge.log("[SYHX-Lunaris] ColorOS power shortcut hooks installed");
        } catch (Throwable th2) {
            logFailure(th2);
        }
    }

    static void launchTarget(Context context) {
        try {
            Intent intent = new Intent();
            intent.setClassName(PACKAGE, COMPONENT);
            intent.putExtra(EXTRA_SOURCE, EXTRA_VALUE);
            Intent addFlags = intent.addFlags(FLAGS);
            if (context.getPackageManager().resolveActivity(addFlags, 0) == null) {
                XposedBridge.log("[SYHX-Lunaris] double-press target unresolved: com.miui.tsmclient.ui.quick.DoubleClickActivity");
            } else {
                if (dismissKeyguardIfShowing(context)) {
                    return;
                }
                context.startActivityAsUser(addFlags, UserHandle.CURRENT_OR_SELF);
                XposedBridge.log("[SYHX-Lunaris] ColorOS double-press target launched");
            }
        } catch (Throwable th) {
            logFailure(th);
        }
    }

    private static void logFailure(Throwable th) {
        try {
            XposedBridge.log("[SYHX-Lunaris] power shortcut unavailable: " + th.getClass().getName() + ": " + th.getMessage());
        } catch (Throwable th2) {
        }
    }
}
