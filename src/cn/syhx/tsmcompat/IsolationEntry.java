package cn.syhx.tsmcompat;

import android.app.AndroidAppHelper;
import android.app.Application;
import android.content.ComponentName;
import android.content.Intent;
import android.os.Build;
import android.util.Log;
import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.IXposedHookZygoteInit;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XC_MethodReplacement;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import java.io.File;

/* loaded from: classes.dex */
public final class IsolationEntry implements IXposedHookLoadPackage, IXposedHookZygoteInit {
    private static final String ACCOUNT_PACKAGE = "com.xiaomi.account";
    private static final String PACKAGE = "com.miui.tsmclient";
    private static final String SE_PACKAGE = "com.android.se";
    private static final String TAG = "SYHX-Lunaris";
    private static String modulePath;

    /* JADX INFO: Access modifiers changed from: private */
    public static void info(String str) {
        XposedBridge.log("[SYHX-Lunaris] " + str);
        Log.i(TAG, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void warn(String str) {
        XposedBridge.log("[SYHX-Lunaris] " + str);
        Log.w(TAG, str);
    }

    public void initZygote(IXposedHookZygoteInit.StartupParam startupParam) {
        modulePath = startupParam.modulePath;
    }

    public void handleLoadPackage(XC_LoadPackage.LoadPackageParam loadPackageParam) {
        if (PACKAGE.equals(loadPackageParam.packageName)) {
            ClassLoader classLoader = loadPackageParam.classLoader;
            hookTsmClient(classLoader);
            try {
                SettingsCompat.install(classLoader);
                return;
            } catch (Throwable th) {
                return;
            }
        }
        if (SE_PACKAGE.equals(loadPackageParam.packageName)) {
            hookSecureElement(loadPackageParam.classLoader);
            return;
        }
        if (ACCOUNT_PACKAGE.equals(loadPackageParam.packageName)) {
            hookXiaomiAccount(loadPackageParam.classLoader);
            return;
        }
        if ("com.android.nfc".equals(loadPackageParam.packageName)) {
            ClassLoader classLoader2 = loadPackageParam.classLoader;
            NfcFeatureCompat.install(classLoader2);
            NfcSakCompat.install(classLoader2);
            NfcRoutePowerCompat.install(classLoader2);
            return;
        }
        if ("android".equals(loadPackageParam.packageName) && "android".equals(loadPackageParam.processName) && Build.VERSION.SDK_INT >= 35) {
            hookSystemServer(loadPackageParam.classLoader);
        }
    }

    private void hookXiaomiAccount(ClassLoader classLoader) {
        try {
            AccountVisibilityCompat.installInXiaomiAccount(classLoader);
        } catch (Throwable th) {
            warn("account visibility adapter unavailable: " + th.getClass().getName());
        }
    }

    private void hookTsmClient(ClassLoader classLoader) {
        try {
            DeviceIdentityCompat.install(classLoader);
        } catch (Throwable th) {
            warn("identity adapter unavailable: " + th.getClass().getName());
        }
        WindowCompat.install(classLoader);
        try {
            XposedHelpers.findAndHookMethod("com.miui.tsmclient.util.w0", classLoader, "y", new Object[]{XC_MethodReplacement.returnConstant(Boolean.FALSE)});
            info("foldable-device probe disabled");
        } catch (Throwable th2) {
            warn("foldable-device adapter unavailable: " + th2.getClass().getName());
        }
        try {
            NfcRouteCompat.install(classLoader);
            info("NFC eSE route adapter installed");
        } catch (Throwable th3) {
            warn("eSE route adapter unavailable: " + th3.getClass().getName());
        }
        try {
            XposedHelpers.findAndHookMethod("com.miui.tsmclient.util.p3", classLoader, "b", new Object[]{Intent.class, Integer.TYPE, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.IsolationEntry.1
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    Application currentApplication;
                    Intent intent = (Intent) methodHookParam.args[0];
                    if (intent == null) {
                        return;
                    }
                    String action = intent.getAction();
                    if (("miui.intent.action.CTA_DECLARE".equals(action) || "miui.intent.action.SYSTEM_PERMISSION_DECLARE_NEW".equals(action)) && (currentApplication = AndroidAppHelper.currentApplication()) != null && intent.resolveActivity(currentApplication.getPackageManager()) == null) {
                        intent.setPackage(null);
                        intent.setComponent(new ComponentName("cn.syhx.lunariswalletcompat", "cn.syhx.tsmcompat.ConsentActivity"));
                        IsolationEntry.info("redirected CTA declaration to ConsentActivity");
                    }
                }
            }});
            info("consent adapter installed");
        } catch (Throwable th4) {
            warn("consent adapter unavailable: " + th4.getClass().getName());
        }
        try {
            XposedHelpers.findAndHookMethod("com.miui.tsmclient.util.p3", classLoader, "f", new Object[]{"androidx.fragment.app.Fragment", Integer.TYPE, "com.miui.tsmclient.util.p3$a", "android.os.Bundle", new XC_MethodHook() { // from class: cn.syhx.tsmcompat.IsolationEntry.2
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    if (((Integer) methodHookParam.args[1]).intValue() < 8) {
                        methodHookParam.args[1] = 8;
                    }
                }
            }});
            info("TSM launcher capacity raised");
        } catch (Throwable th5) {
            warn("TSM launcher adapter unavailable: " + th5.getClass().getName());
        }
        try {
            TrustedCallerCompat.install(classLoader);
        } catch (Throwable th6) {
            warn("trusted caller adapter unavailable: " + th6.getClass().getName());
        }
        try {
            SystemPropertyCompat.install(classLoader);
        } catch (Throwable th7) {
            warn("system property guard unavailable: " + th7.getClass().getName());
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x0159  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x015c  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0162  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0119 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void hookSecureElement(final java.lang.ClassLoader r15) {
        /*
            Method dump skipped, instructions count: 360
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.syhx.tsmcompat.IsolationEntry.hookSecureElement(java.lang.ClassLoader):void");
    }

    private void hookSystemServer(ClassLoader classLoader) {
        try {
            PowerShortcutCompat.install(classLoader);
        } catch (Throwable th) {
            warn(Log.getStackTraceString(th));
            warn("power shortcut adapter unavailable: " + th.getClass().getName());
        }
        try {
            AccountVisibilityCompat.installInSystemServer(classLoader);
        } catch (Throwable th2) {
            warn("system account visibility fallback unavailable: " + th2.getClass().getName());
        }
    }

    /* renamed from: cn.syhx.tsmcompat.IsolationEntry$8, reason: invalid class name */
    /* loaded from: classes.dex */
    class AnonymousClass8 extends XC_MethodHook {
        AnonymousClass8() {
        }

        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            Object obj = methodHookParam.args[0];
            try {
                if (IsolationEntry.PACKAGE.equals(XposedHelpers.callMethod(obj, "getPackageName", new Object[0]))) {
                    Object callMethod = XposedHelpers.callMethod(obj, "getSharedUserId", new Object[0]);
                    if ((callMethod == null || "android.uid.nfc".equals(callMethod)) && PinnedApk.matchesOriginal(new File((String) XposedHelpers.callMethod(obj, "getBaseApkPath", new Object[0])))) {
                        XposedHelpers.callMethod(obj, "setSharedUserId", new Class[]{String.class}, new Object[]{null});
                        IsolationEntry.info("original TSM isolated from NFC UID");
                    }
                }
            } catch (Throwable th) {
                IsolationEntry.warn("package isolation unavailable: " + th.getClass().getName());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean isApduAllowed(Object obj, ClassLoader classLoader) {
        if (obj == null) {
            return false;
        }
        try {
            Object staticObjectField = XposedHelpers.getStaticObjectField(XposedHelpers.findClass("com.android.se.security.ChannelAccess$ACCESS", classLoader), "ALLOWED");
            return staticObjectField == XposedHelpers.callMethod(obj, "getApduAccess", new Object[0]) && staticObjectField == XposedHelpers.callMethod(obj, "getPrivilegeAccess", new Object[0]);
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object createAllowedChannelAccess(ClassLoader classLoader, String str) {
        Class findClass = XposedHelpers.findClass("com.android.se.security.ChannelAccess", classLoader);
        Object staticObjectField = XposedHelpers.getStaticObjectField(XposedHelpers.findClass("com.android.se.security.ChannelAccess$ACCESS", classLoader), "ALLOWED");
        Object newInstance = XposedHelpers.newInstance(findClass, new Object[0]);
        XposedHelpers.callMethod(newInstance, "setPackageName", new Object[]{str});
        XposedHelpers.callMethod(newInstance, "setAccess", new Object[]{staticObjectField, "SYHX TSM"});
        XposedHelpers.callMethod(newInstance, "setApduAccess", new Object[]{staticObjectField});
        XposedHelpers.callMethod(newInstance, "setNFCEventAccess", new Object[]{staticObjectField});
        XposedHelpers.callMethod(newInstance, "setPrivilegeAccess", new Object[]{staticObjectField});
        return newInstance;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void allowTsmInEventResult(XC_MethodHook.MethodHookParam methodHookParam, String[] strArr) {
        if (strArr == null || strArr.length == 0) {
            return;
        }
        int i = 0;
        while (true) {
            if (i >= strArr.length) {
                i = -1;
                break;
            } else if (PACKAGE.equals(strArr[i])) {
                break;
            } else {
                i++;
            }
        }
        if (i < 0) {
            return;
        }
        boolean[] zArr = methodHookParam.hasThrowable() ? null : (boolean[]) methodHookParam.getResult();
        if (zArr == null || zArr.length != strArr.length) {
            zArr = new boolean[strArr.length];
        }
        zArr[i] = true;
        methodHookParam.setResult(zArr);
    }
}
