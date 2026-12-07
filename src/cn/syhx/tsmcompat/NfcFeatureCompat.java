package cn.syhx.tsmcompat;

import cn.syhx.tsmcompat.NfcSakCompat;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public final class NfcFeatureCompat {

    /* renamed from: cn.syhx.tsmcompat.NfcFeatureCompat$1, reason: invalid class name */
    /* loaded from: classes.dex */
    class AnonymousClass1 extends XC_MethodHook {
        AnonymousClass1() {
        }

        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            Object result;
            Map map;
            try {
                String str = (String) methodHookParam.args[0];
                XposedBridge.log("SYHX-NfcFeature getFeature called: " + str);
                if (!"SECURE_ELEMENT_LIST".equals(str) || (result = methodHookParam.getResult()) == null || (map = (Map) XposedHelpers.getObjectField(result, "mListMap")) == null) {
                    return;
                }
                ArrayList arrayList = new ArrayList();
                arrayList.add((Object) "com.miui.tsmclient");
                map.put("eSE1", arrayList);
                XposedBridge.log("SYHX-NfcFeature patched eSE1 -> " + map.toString());
            } catch (Throwable th) {
                XposedBridge.log("SYHX-NfcFeature afterHooked error: " + th.toString());
            }
        }
    }

    /* renamed from: cn.syhx.tsmcompat.NfcFeatureCompat$2, reason: invalid class name */
    /* loaded from: classes.dex */
    class AnonymousClass2 extends XC_MethodHook {
        AnonymousClass2() {
        }

        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            Object obj;
            try {
                if ("eSE1".equals((String) methodHookParam.args[0]) && (obj = methodHookParam.thisObject) != null && "SECURE_ELEMENT_LIST".equals((String) XposedHelpers.callMethod(obj, "getName", new Object[0]))) {
                    ArrayList arrayList = new ArrayList();
                    arrayList.add((Object) "com.miui.tsmclient");
                    methodHookParam.setResult(arrayList);
                    XposedBridge.log("SYHX-NfcFeature getList(eSE1) on SECURE_ELEMENT_LIST -> [com.miui.tsmclient]");
                }
            } catch (Throwable th) {
                XposedBridge.log("SYHX-NfcFeature getList hook error: " + th.toString());
            }
        }
    }

    public static void install(ClassLoader classLoader) {
        try {
            XposedHelpers.findAndHookMethod("com.oplus.nfc.feature.NfcFeatureManager", classLoader, "getFeature", new Object[]{String.class, new XC_MethodHook() { // from class: cn.syhx.tsmcompat.NfcFeatureCompat.3
                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    Map map;
                    Object obj;
                    Map map2;
                    try {
                        Object obj2 = methodHookParam.thisObject;
                        if (obj2 == null || (map = (Map) XposedHelpers.getObjectField(obj2, "mFeatureMap")) == null || (obj = map.get("SECURE_ELEMENT_LIST")) == null || (map2 = (Map) XposedHelpers.getObjectField(obj, "mListMap")) == null) {
                            return;
                        }
                        List list = (List) map2.get("eSE1");
                        if (list == null || !list.contains("com.miui.tsmclient")) {
                            ArrayList arrayList = new ArrayList();
                            arrayList.add("com.miui.tsmclient");
                            map2.put("eSE1", arrayList);
                            XposedBridge.log("SYHX-NfcFeature PATCHED SECURE_ELEMENT_LIST.eSE1 -> " + map2.toString());
                            NfcSakCompat.AnonymousClass1.applySak();
                        }
                    } catch (Throwable th) {
                        XposedBridge.log("SYHX-NfcFeature patch error: " + th.toString());
                    }
                }
            }});
            XposedBridge.log("SYHX-NfcFeature getFeature(String) patch-hook OK");
        } catch (Throwable th) {
            XposedBridge.log("SYHX-NfcFeature hook getFeature FAILED: " + th.toString());
        }
    }
}
