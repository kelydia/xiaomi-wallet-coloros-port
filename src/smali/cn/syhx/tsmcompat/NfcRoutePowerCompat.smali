.class public final Lcn/syhx/tsmcompat/NfcRoutePowerCompat;
.super Ljava/lang/Object;
.source "NfcRoutePowerCompat.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SYHX-NfcPower"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static install(Ljava/lang/ClassLoader;)V
    .locals 0

    invoke-static {p0}, Lcn/syhx/tsmcompat/NfcRoutePowerCompat;->hookPowerGetter(Ljava/lang/ClassLoader;)V

    return-void
.end method

.method private static hookPowerGetter(Ljava/lang/ClassLoader;)V
    .locals 4

    :try_start_0
    const-string v0, "com.android.nfc.dhimpl.NativeNfcManager"

    const/4 v3, 0x1

    # getDefaultAidPowerState() -> 0x39
    const-string v1, "getDefaultAidPowerState"

    new-array v2, v3, [Ljava/lang/Object;

    new-instance v3, Lcn/syhx/tsmcompat/NfcRoutePowerCompat$1;

    invoke-direct {v3}, Lcn/syhx/tsmcompat/NfcRoutePowerCompat$1;-><init>()V

    const/4 v0, 0x0

    aput-object v3, v2, v0

    const-string v0, "com.android.nfc.dhimpl.NativeNfcManager"

    invoke-static {v0, p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    # getDefaultDesfirePowerState() -> 0x3B
    const/4 v3, 0x1

    const-string v1, "getDefaultDesfirePowerState"

    new-array v2, v3, [Ljava/lang/Object;

    new-instance v3, Lcn/syhx/tsmcompat/NfcRoutePowerCompat$2;

    invoke-direct {v3}, Lcn/syhx/tsmcompat/NfcRoutePowerCompat$2;-><init>()V

    const/4 v0, 0x0

    aput-object v3, v2, v0

    const-string v0, "com.android.nfc.dhimpl.NativeNfcManager"

    invoke-static {v0, p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    # getDefaultMifareCLTPowerState() -> 0x3B
    const/4 v3, 0x1

    const-string v1, "getDefaultMifareCLTPowerState"

    new-array v2, v3, [Ljava/lang/Object;

    new-instance v3, Lcn/syhx/tsmcompat/NfcRoutePowerCompat$3;

    invoke-direct {v3}, Lcn/syhx/tsmcompat/NfcRoutePowerCompat$3;-><init>()V

    const/4 v0, 0x0

    aput-object v3, v2, v0

    const-string v0, "com.android.nfc.dhimpl.NativeNfcManager"

    invoke-static {v0, p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    # getDefaultFelicaCLTPowerState() -> 0x3B
    const/4 v3, 0x1

    const-string v1, "getDefaultFelicaCLTPowerState"

    new-array v2, v3, [Ljava/lang/Object;

    new-instance v3, Lcn/syhx/tsmcompat/NfcRoutePowerCompat$4;

    invoke-direct {v3}, Lcn/syhx/tsmcompat/NfcRoutePowerCompat$4;-><init>()V

    const/4 v0, 0x0

    aput-object v3, v2, v0

    const-string v0, "com.android.nfc.dhimpl.NativeNfcManager"

    invoke-static {v0, p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    const-string v0, "SYHX-NfcPower native power-state getters hooked OK (AID=0x39, desfire/clt/felica=0x3B)"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SYHX-NfcPower hook FAILED: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    return-void
.end method
