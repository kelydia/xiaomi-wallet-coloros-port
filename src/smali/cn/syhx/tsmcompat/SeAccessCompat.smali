.class public final Lcn/syhx/tsmcompat/SeAccessCompat;
.super Ljava/lang/Object;
.source "SeAccessCompat.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static install(Ljava/lang/ClassLoader;)V
    .locals 6

    const-string v0, "SYHX-DIAG SeAccessCompat.install() ENTERED"

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->access$000(Ljava/lang/String;)V

    :try_start_0
    const-string v0, "com.oplus.openmobileapi.romupdate.OplusSeAccessController"

    const-string v1, "isAppAllowToAccessESE"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    new-instance v4, Lcn/syhx/tsmcompat/SeAccessCompat$AllowHook;

    invoke-direct {v4}, Lcn/syhx/tsmcompat/SeAccessCompat$AllowHook;-><init>()V

    const/4 v3, 0x1

    aput-object v4, v2, v3

    invoke-static {v0, p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "[SYHX-SeAccessCompat] hooked isAppAllowToAccessESE"

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->access$000(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcn/syhx/tsmcompat/SeAccessCompat;->logErr(Ljava/lang/Throwable;)V

    :goto_0
    :try_start_1
    const-string v0, "com.oplus.openmobileapi.romupdate.OplusSeAccessController"

    const-string v1, "isAppAllowToAccessOMA"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    new-instance v4, Lcn/syhx/tsmcompat/SeAccessCompat$AllowHook;

    invoke-direct {v4}, Lcn/syhx/tsmcompat/SeAccessCompat$AllowHook;-><init>()V

    const/4 v3, 0x1

    aput-object v4, v2, v3

    invoke-static {v0, p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v0, "[SYHX-SeAccessCompat] hooked isAppAllowToAccessOMA"

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->access$000(Ljava/lang/String;)V

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-static {v0}, Lcn/syhx/tsmcompat/SeAccessCompat;->logErr(Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method public static logErr(Ljava/lang/Throwable;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SYHX-SeAccessCompat] install threw: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->access$000(Ljava/lang/String;)V

    return-void
.end method
