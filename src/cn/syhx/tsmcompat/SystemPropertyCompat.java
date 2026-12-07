package cn.syhx.tsmcompat;

import android.util.Log;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class SystemPropertyCompat {
    private static final ConcurrentHashMap<String, String> FALLBACK_VALUES = new ConcurrentHashMap<>();
    private static final String TAG = "SYHX-SysProp";

    SystemPropertyCompat() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void info(String str) {
        XposedBridge.log("[SYHX-SysProp] " + str);
        Log.i(TAG, str);
    }

    private static void warn(String str) {
        XposedBridge.log("[SYHX-SysProp] " + str);
        Log.w(TAG, str);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void install(ClassLoader classLoader) {
        Class findClassIfExists = XposedHelpers.findClassIfExists("miuix.core.util.SystemProperties", classLoader);
        int i = 0;
        if (findClassIfExists != null) {
            if (hookSetMethod(findClassIfExists, "miuix")) {
                i = 1;
            }
            hookReadFallbacks(findClassIfExists);
        }
        Class findClassIfExists2 = XposedHelpers.findClassIfExists("android.os.SystemProperties", classLoader);
        if (findClassIfExists2 != null && hookSetMethod(findClassIfExists2, "android")) {
            i++;
        }
        info("system property write guard installed (" + i + ")");
    }

    private static boolean hookSetMethod(Class<?> cls, final String str) {
        try {
            XposedHelpers.findAndHookMethod(cls, "set", new Object[]{String.class, String.class, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.SystemPropertyCompat.1
                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    if (!methodHookParam.hasThrowable() || !SystemPropertyCompat.isPermissionDenied(methodHookParam.getThrowable())) {
                        return;
                    }
                    String str2 = methodHookParam.args[0] instanceof String ? (String) methodHookParam.args[0] : null;
                    if (str2 == null || str2.isEmpty()) {
                        return;
                    }
                    String str3 = methodHookParam.args[1] instanceof String ? (String) methodHookParam.args[1] : "";
                    String str4 = (String) SystemPropertyCompat.FALLBACK_VALUES.put(str2, str3);
                    methodHookParam.setResult((Object) null);
                    if (!str3.equals(str4)) {
                        SystemPropertyCompat.info("denied property write cached in-process (" + str + "): " + str2 + "=" + str3);
                    }
                }
            }});
            return true;
        } catch (Throwable th) {
            warn("hook " + str + " SystemProperties.set failed: " + th.getClass().getName());
            return false;
        }
    }

    private static void hookReadFallbacks(Class<?> cls) {
        try {
            XposedHelpers.findAndHookMethod(cls, "get", new Object[]{String.class, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.SystemPropertyCompat.2
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    String lookupFallback = SystemPropertyCompat.lookupFallback(methodHookParam.args[0]);
                    if (lookupFallback != null) {
                        methodHookParam.setResult(lookupFallback);
                    }
                }
            }});
        } catch (Throwable th) {
        }
        try {
            XposedHelpers.findAndHookMethod(cls, "get", new Object[]{String.class, String.class, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.SystemPropertyCompat.3
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    String lookupFallback = SystemPropertyCompat.lookupFallback(methodHookParam.args[0]);
                    if (lookupFallback != null) {
                        String str = methodHookParam.args[1] instanceof String ? (String) methodHookParam.args[1] : "";
                        if (lookupFallback.isEmpty()) {
                            lookupFallback = str;
                        }
                        methodHookParam.setResult(lookupFallback);
                    }
                }
            }});
        } catch (Throwable th2) {
        }
        try {
            XposedHelpers.findAndHookMethod(cls, "getBoolean", new Object[]{String.class, Boolean.TYPE, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.SystemPropertyCompat.4
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    String lookupFallback = SystemPropertyCompat.lookupFallback(methodHookParam.args[0]);
                    if (lookupFallback != null) {
                        methodHookParam.setResult(Boolean.valueOf(SystemPropertyCompat.parseBooleanProperty(lookupFallback, ((Boolean) methodHookParam.args[1]).booleanValue())));
                    }
                }
            }});
        } catch (Throwable th3) {
        }
        try {
            XposedHelpers.findAndHookMethod(cls, "getInt", new Object[]{String.class, Integer.TYPE, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.SystemPropertyCompat.5
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    String lookupFallback = SystemPropertyCompat.lookupFallback(methodHookParam.args[0]);
                    if (lookupFallback != null) {
                        int intValue = ((Integer) methodHookParam.args[1]).intValue();
                        try {
                            methodHookParam.setResult(Integer.decode(lookupFallback.trim()));
                        } catch (NumberFormatException e) {
                            methodHookParam.setResult(Integer.valueOf(intValue));
                        }
                    }
                }
            }});
        } catch (Throwable th4) {
        }
        try {
            XposedHelpers.findAndHookMethod(cls, "getLong", new Object[]{String.class, Long.TYPE, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.SystemPropertyCompat.6
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    String lookupFallback = SystemPropertyCompat.lookupFallback(methodHookParam.args[0]);
                    if (lookupFallback != null) {
                        long longValue = ((Long) methodHookParam.args[1]).longValue();
                        try {
                            methodHookParam.setResult(Long.decode(lookupFallback.trim()));
                        } catch (NumberFormatException e) {
                            methodHookParam.setResult(Long.valueOf(longValue));
                        }
                    }
                }
            }});
        } catch (Throwable th5) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String lookupFallback(Object obj) {
        if (!(obj instanceof String)) {
            return null;
        }
        return FALLBACK_VALUES.get(obj);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean parseBooleanProperty(String str, boolean z) {
        String lowerCase = str.trim().toLowerCase(Locale.ROOT);
        if ("1".equals(lowerCase) || "y".equals(lowerCase) || "yes".equals(lowerCase) || "true".equals(lowerCase) || "on".equals(lowerCase)) {
            return true;
        }
        if ("0".equals(lowerCase) || "n".equals(lowerCase) || "no".equals(lowerCase) || "false".equals(lowerCase) || "off".equals(lowerCase)) {
            return false;
        }
        return z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean isPermissionDenied(Throwable th) {
        String message;
        if (th == null || (th instanceof IllegalArgumentException)) {
            return false;
        }
        if (th instanceof SecurityException) {
            return true;
        }
        if (!(th instanceof RuntimeException) || (message = th.getMessage()) == null) {
            return false;
        }
        String lowerCase = message.toLowerCase(Locale.ROOT);
        return lowerCase.contains("permission denied") || lowerCase.contains("failed to set system property");
    }
}
