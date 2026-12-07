package cn.syhx.tsmcompat;

import android.content.Context;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import java.lang.reflect.Field;

/* loaded from: classes.dex */
public final class NfcSakCompat {

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: cn.syhx.tsmcompat.NfcSakCompat$1, reason: invalid class name */
    /* loaded from: classes.dex */
    public class AnonymousClass1 extends XC_MethodHook {
        public static Context sContext;

        AnonymousClass1() {
        }

        public static void applySak() {
            if (sContext == null) {
                XposedBridge.log("SYHX-NfcSak applySak: sContext null");
                return;
            }
            try {
                Class.forName("com.oplus.nfc.NfcUtils").getMethod("setSak", Context.class, Boolean.TYPE, Integer.TYPE, String.class).invoke(null, sContext, true, 8, "lunaris");
                XposedBridge.log("SYHX-NfcSak applySak setSak(ctx,true,8) invoked");
            } catch (Throwable th) {
                XposedBridge.log("SYHX-NfcSak setSak error: " + th.toString());
            }
        }

        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            Class<? super Object> superclass;
            try {
                Object obj = methodHookParam.thisObject;
                if (obj == null) {
                    return;
                }
                Class<?> cls = obj.getClass();
                Field declaredField = cls.getDeclaredField("mContext");
                declaredField.setAccessible(true);
                Context context = (Context) declaredField.get(obj);
                if (context == null && (superclass = cls.getSuperclass()) != null) {
                    Field declaredField2 = superclass.getDeclaredField("mContext");
                    declaredField2.setAccessible(true);
                    context = (Context) declaredField2.get(obj);
                }
                if (context != null) {
                    sContext = context;
                }
                applySak();
            } catch (Throwable th) {
                XposedBridge.log("SYHX-NfcSak context-extract error: " + th.toString());
            }
        }
    }

    public static void install(ClassLoader classLoader) {
        try {
            XposedHelpers.findAndHookMethod("com.android.nfc.NfcService", classLoader, "applyRouting", new Object[]{Boolean.TYPE, new AnonymousClass1()});
            XposedBridge.log("SYHX-NfcSak applyRouting(boolean) patch-hook OK");
        } catch (Throwable th) {
            XposedBridge.log("SYHX-NfcSak hook applyRouting FAILED: " + th.toString());
        }
        try {
            XposedHelpers.findAndHookMethod("com.android.nfc.VendorNfcService", classLoader, "applyPreRfConfig", new Object[]{new AnonymousClass1()});
            XposedBridge.log("SYHX-NfcSak applyPreRfConfig() patch-hook OK");
        } catch (Throwable th2) {
            XposedBridge.log("SYHX-NfcSak hook applyPreRfConfig FAILED: " + th2.toString());
        }
    }
}
