package cn.syhx.tsmcompat;

import android.accounts.Account;
import android.accounts.AccountManager;
import android.app.AndroidAppHelper;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import android.util.Log;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class AccountVisibilityCompat {
    private static final String TAG = "SYHX-AccountVis";
    private static final String XIAOMI_ACCOUNT_TYPE = "com.xiaomi";
    private static final AtomicBoolean loggedAlreadyVisible = new AtomicBoolean(false);

    AccountVisibilityCompat() {
    }

    private static void info(String str) {
        XposedBridge.log("[SYHX-AccountVis] " + str);
        Log.i(TAG, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void warn(String str) {
        XposedBridge.log("[SYHX-AccountVis] " + str);
        Log.w(TAG, str);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void installInXiaomiAccount(ClassLoader classLoader) {
        XposedHelpers.findAndHookMethod(Application.class, "onCreate", new Object[]{new XC_MethodHook() { // from class: cn.syhx.tsmcompat.AccountVisibilityCompat.1
            protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                AccountVisibilityCompat.scheduleVisibilitySync((Context) methodHookParam.thisObject, "app-onCreate");
            }
        }});
        try {
            XposedHelpers.findAndHookMethod(AccountManager.class, "addAccountExplicitly", new Object[]{Account.class, String.class, Bundle.class, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.AccountVisibilityCompat.2
                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    Account account = (Account) methodHookParam.args[0];
                    if (account != null && AccountVisibilityCompat.XIAOMI_ACCOUNT_TYPE.equals(account.type) && Boolean.TRUE.equals(methodHookParam.getResult())) {
                        AccountVisibilityCompat.scheduleVisibilitySync(AndroidAppHelper.currentApplication(), "addAccountExplicitly");
                    }
                }
            }});
        } catch (Throwable th) {
        }
        try {
            XposedHelpers.findAndHookMethod(AccountManager.class, "addAccountExplicitly", new Object[]{Account.class, String.class, Bundle.class, Map.class, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.AccountVisibilityCompat.3
                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    Account account = (Account) methodHookParam.args[0];
                    if (account != null && AccountVisibilityCompat.XIAOMI_ACCOUNT_TYPE.equals(account.type) && Boolean.TRUE.equals(methodHookParam.getResult())) {
                        AccountVisibilityCompat.scheduleVisibilitySync(AndroidAppHelper.currentApplication(), "addAccountExplicitlyMap");
                    }
                }
            }});
        } catch (Throwable th2) {
        }
        if (XposedHelpers.findClassIfExists("com.xiaomi.account.authenticator.SystemAccountAuthenticator", classLoader) != null) {
            try {
                XposedHelpers.findAndHookConstructor("com.xiaomi.account.authenticator.SystemAccountAuthenticator", classLoader, new Object[]{Context.class, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.AccountVisibilityCompat.4
                    protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                        AccountVisibilityCompat.scheduleVisibilitySync((Context) methodHookParam.args[0], "authenticator-init");
                    }
                }});
            } catch (Throwable th3) {
            }
        }
        info("Xiaomi account visibility sync hooks installed");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void installInSystemServer(ClassLoader classLoader) {
        Class findClassIfExists = XposedHelpers.findClassIfExists("com.android.server.accounts.AccountManagerService", classLoader);
        Class findClassIfExists2 = XposedHelpers.findClassIfExists("com.android.server.accounts.AccountManagerService$UserAccounts", classLoader);
        if (findClassIfExists == null || findClassIfExists2 == null) {
            warn("AccountManagerService class absent on host");
        } else {
            XposedHelpers.findAndHookMethod(findClassIfExists, "resolveAccountVisibility", new Object[]{Account.class, String.class, findClassIfExists2, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.AccountVisibilityCompat.5
                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    int intValue;
                    if (methodHookParam.hasThrowable()) {
                        return;
                    }
                    Account account = (Account) methodHookParam.args[0];
                    String str = (String) methodHookParam.args[1];
                    if (account == null || !AccountVisibilityCompat.XIAOMI_ACCOUNT_TYPE.equals(account.type) || !"com.miui.tsmclient".equals(str)) {
                        return;
                    }
                    Object result = methodHookParam.getResult();
                    if ((result instanceof Integer) && ((intValue = ((Integer) result).intValue()) == 1 || intValue == 2)) {
                        return;
                    }
                    try {
                        Context context = (Context) XposedHelpers.getObjectField(methodHookParam.thisObject, "mContext");
                        if (context != null && PinnedApk.isTrustedTsmInstalled(context.getPackageManager())) {
                            methodHookParam.setResult(1);
                        }
                    } catch (Throwable th) {
                        AccountVisibilityCompat.warn("system_server visibility fallback failed: " + th.getClass().getName());
                    }
                }
            }});
            info("system_server AccountManagerService visibility fallback installed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void scheduleVisibilitySync(final Context context, final String str) {
        if (context == null) {
            return;
        }
        if (context.getApplicationContext() != null) {
            context = context.getApplicationContext();
        }
        Thread thread = new Thread(new Runnable() { // from class: cn.syhx.tsmcompat.AccountVisibilityCompat.6
            @Override // java.lang.Runnable
            public void run() {
                AccountVisibilityCompat.syncVisibilityNow(context, str);
            }
        }, "syhx-account-vis");
        thread.setDaemon(true);
        thread.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void syncVisibilityNow(Context context, String str) {
        try {
            if (!PinnedApk.isTrustedTsmInstalled(context.getPackageManager())) {
                warn("skipped visibility sync (" + str + "): TSM package not trusted or absent");
                return;
            }
            AccountManager accountManager = AccountManager.get(context);
            Account[] accountsByType = accountManager.getAccountsByType(XIAOMI_ACCOUNT_TYPE);
            if (accountsByType != null && accountsByType.length != 0) {
                int i = 0;
                int i2 = 0;
                for (Account account : accountsByType) {
                    if (account != null) {
                        int accountVisibility = accountManager.getAccountVisibility(account, "com.miui.tsmclient");
                        if (accountVisibility == 1) {
                            i2++;
                        } else if (accountManager.setAccountVisibility(account, "com.miui.tsmclient", 1)) {
                            i++;
                        } else {
                            warn("setAccountVisibility returned false for com.miui.tsmclient (prev=" + accountVisibility + ")");
                        }
                    }
                }
                if (i > 0) {
                    info("Xiaomi account visibility granted to com.miui.tsmclient (" + str + ", updated=" + i + ")");
                } else if (i2 > 0 && loggedAlreadyVisible.compareAndSet(false, true)) {
                    info("Xiaomi account already visible to com.miui.tsmclient (" + str + ", count=" + i2 + ")");
                }
                return;
            }
            info("no Xiaomi account present during " + str);
        } catch (Throwable th) {
            warn("visibility sync failed (" + str + "): " + th.getClass().getName());
        }
    }
}
