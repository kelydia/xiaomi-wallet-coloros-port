package cn.syhx.tsmcompat;

import android.content.Context;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.util.Log;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import java.security.MessageDigest;

/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class DeviceIdentityCompat {
    private static final String TAG = "SYHX-DeviceIdentity";

    static String fallbackDeviceId(Context context) {
        if (context == null) {
            return null;
        }
        try {
            String string = Settings.Secure.getString(context.getContentResolver(), "android_id");
            if (string == null || string.isEmpty()) {
                return null;
            }
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(string.getBytes());
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < 15; i++) {
                sb.append((digest[i] & 255) % 10);
            }
            return sb.toString();
        } catch (Throwable th) {
            return null;
        }
    }

    DeviceIdentityCompat() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void install(ClassLoader classLoader) {
        try {
            Class findClassIfExists = XposedHelpers.findClassIfExists("com.android.id.impl.IdProviderImpl", (ClassLoader) null);
            if (findClassIfExists != null) {
                try {
                    findClassIfExists.getMethod("getVAID", Context.class);
                    return;
                } catch (NoSuchMethodException e) {
                }
            }
            XposedHelpers.findAndHookMethod("com.miui.tsmclient.mitsmsdk.DeviceInfoImpl", classLoader, "getDeviceId", new Object[]{Context.class, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.DeviceIdentityCompat.1
                private boolean reported;

                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    if (!methodHookParam.hasThrowable()) {
                        if ((methodHookParam.getResult() instanceof String) && !((String) methodHookParam.getResult()).isEmpty()) {
                            return;
                        }
                        try {
                            boolean z = false;
                            Context context = (Context) methodHookParam.args[0];
                            String str = null;
                            TelephonyManager telephonyManager = context == null ? null : (TelephonyManager) context.getSystemService(TelephonyManager.class);
                            if (telephonyManager != null) {
                                str = telephonyManager.getImei(0);
                            }
                            if (str == null || str.isEmpty()) {
                                String fallbackDeviceId = DeviceIdentityCompat.fallbackDeviceId((Context) methodHookParam.args[0]);
                                if (fallbackDeviceId != null && !fallbackDeviceId.isEmpty()) {
                                    methodHookParam.setResult(fallbackDeviceId);
                                }
                                if (this.reported) {
                                    return;
                                }
                                this.reported = true;
                                String str2 = "[SYHX-DeviceIdentity] Fallback derived device ID present=" + fallbackDeviceId;
                                XposedBridge.log(str2);
                                Log.w(DeviceIdentityCompat.TAG, str2);
                                return;
                            }
                            methodHookParam.setResult(str);
                            if (!this.reported) {
                                this.reported = true;
                                StringBuilder append = new StringBuilder().append("[SYHX-DeviceIdentity] Permission-checked hardware ID present=");
                                if (str != null && !str.isEmpty()) {
                                    z = true;
                                }
                                String sb = append.append(z).toString();
                                XposedBridge.log(sb);
                                Log.i(DeviceIdentityCompat.TAG, sb);
                            }
                        } catch (Throwable th) {
                            if (!this.reported) {
                                this.reported = true;
                                String str3 = "[SYHX-DeviceIdentity] Hardware ID unavailable: " + th.getClass().getName();
                                XposedBridge.log(str3);
                                Log.w(DeviceIdentityCompat.TAG, str3);
                            }
                        }
                    }
                }
            }});
            XposedBridge.log("[SYHX-DeviceIdentity] AOSP device identity adapter installed");
            Log.i(TAG, "AOSP device identity adapter installed");
        } catch (Throwable th) {
            XposedBridge.log("[SYHX-DeviceIdentity] Adapter unavailable: " + th.getClass().getName());
            Log.w(TAG, "Adapter unavailable: " + th.getClass().getName());
        }
    }
}
