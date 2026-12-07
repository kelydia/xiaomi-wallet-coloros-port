package cn.syhx.tsmcompat;

import android.util.Log;
import de.robv.android.xposed.XposedBridge;

/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class TrustedCallerCompat {
    private static final String TAG = "SYHX-TrustedCaller";

    TrustedCallerCompat() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void info(String str) {
        XposedBridge.log("[SYHX-TrustedCaller] " + str);
        Log.i(TAG, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void warn(String str) {
        XposedBridge.log("[SYHX-TrustedCaller] " + str);
        Log.w(TAG, str);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Removed duplicated region for block: B:12:0x00cb  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x007c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0044 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:9:0x00ae  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void install(java.lang.ClassLoader r7) {
        /*
            java.lang.String r0 = "com.miui.tsmclient.database.TSMFeatureProvider"
            java.lang.Class r1 = de.robv.android.xposed.XposedHelpers.findClassIfExists(r0, r7)
            r2 = 1
            r3 = 0
            if (r1 == 0) goto L3b
            java.lang.String r1 = "a"
            java.lang.Object[] r4 = new java.lang.Object[r2]     // Catch: java.lang.Throwable -> L1c
            cn.syhx.tsmcompat.TrustedCallerCompat$1 r5 = new cn.syhx.tsmcompat.TrustedCallerCompat$1     // Catch: java.lang.Throwable -> L1c
            r5.<init>()     // Catch: java.lang.Throwable -> L1c
            r4[r3] = r5     // Catch: java.lang.Throwable -> L1c
            de.robv.android.xposed.XposedHelpers.findAndHookMethod(r0, r7, r1, r4)     // Catch: java.lang.Throwable -> L1c
            r0 = r2
            goto L3c
        L1c:
            r0 = move-exception
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            r1.<init>()
            java.lang.String r4 = "TSMFeatureProvider hook unavailable: "
            java.lang.StringBuilder r1 = r1.append(r4)
            java.lang.Class r0 = r0.getClass()
            java.lang.String r0 = r0.getName()
            java.lang.StringBuilder r0 = r1.append(r0)
            java.lang.String r0 = r0.toString()
            warn(r0)
        L3b:
            r0 = r3
        L3c:
            java.lang.String r1 = "com.miui.tsmclient.service.DKFRequestService$a"
            java.lang.Class r4 = de.robv.android.xposed.XposedHelpers.findClassIfExists(r1, r7)
            if (r4 == 0) goto L74
            java.lang.String r4 = "y4"
            java.lang.Object[] r5 = new java.lang.Object[r2]     // Catch: java.lang.Throwable -> L55
            cn.syhx.tsmcompat.TrustedCallerCompat$2 r6 = new cn.syhx.tsmcompat.TrustedCallerCompat$2     // Catch: java.lang.Throwable -> L55
            r6.<init>()     // Catch: java.lang.Throwable -> L55
            r5[r3] = r6     // Catch: java.lang.Throwable -> L55
            de.robv.android.xposed.XposedHelpers.findAndHookMethod(r1, r7, r4, r5)     // Catch: java.lang.Throwable -> L55
            int r0 = r0 + 1
            goto L74
        L55:
            r1 = move-exception
            java.lang.StringBuilder r4 = new java.lang.StringBuilder
            r4.<init>()
            java.lang.String r5 = "DKFRequestService hook unavailable: "
            java.lang.StringBuilder r4 = r4.append(r5)
            java.lang.Class r1 = r1.getClass()
            java.lang.String r1 = r1.getName()
            java.lang.StringBuilder r1 = r4.append(r1)
            java.lang.String r1 = r1.toString()
            warn(r1)
        L74:
            java.lang.String r1 = "com.miui.tsmclient.service.MiTsmService$b"
            java.lang.Class r4 = de.robv.android.xposed.XposedHelpers.findClassIfExists(r1, r7)
            if (r4 == 0) goto Lac
            java.lang.String r4 = "e4"
            java.lang.Object[] r2 = new java.lang.Object[r2]     // Catch: java.lang.Throwable -> L8d
            cn.syhx.tsmcompat.TrustedCallerCompat$3 r5 = new cn.syhx.tsmcompat.TrustedCallerCompat$3     // Catch: java.lang.Throwable -> L8d
            r5.<init>()     // Catch: java.lang.Throwable -> L8d
            r2[r3] = r5     // Catch: java.lang.Throwable -> L8d
            de.robv.android.xposed.XposedHelpers.findAndHookMethod(r1, r7, r4, r2)     // Catch: java.lang.Throwable -> L8d
            int r0 = r0 + 1
            goto Lac
        L8d:
            r7 = move-exception
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            r1.<init>()
            java.lang.String r2 = "MiTsmService hook unavailable: "
            java.lang.StringBuilder r1 = r1.append(r2)
            java.lang.Class r7 = r7.getClass()
            java.lang.String r7 = r7.getName()
            java.lang.StringBuilder r7 = r1.append(r7)
            java.lang.String r7 = r7.toString()
            warn(r7)
        Lac:
            if (r0 <= 0) goto Lcb
            java.lang.StringBuilder r7 = new java.lang.StringBuilder
            r7.<init>()
            java.lang.String r1 = "trusted Xiaomi caller adapter installed ("
            java.lang.StringBuilder r7 = r7.append(r1)
            java.lang.StringBuilder r7 = r7.append(r0)
            java.lang.String r0 = ")"
            java.lang.StringBuilder r7 = r7.append(r0)
            java.lang.String r7 = r7.toString()
            info(r7)
            goto Ld0
        Lcb:
            java.lang.String r7 = "no trusted caller hook point found"
            warn(r7)
        Ld0:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: cn.syhx.tsmcompat.TrustedCallerCompat.install(java.lang.ClassLoader):void");
    }
}
