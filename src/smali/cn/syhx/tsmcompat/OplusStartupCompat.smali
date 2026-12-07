.class public final Lcn/syhx/tsmcompat/OplusStartupCompat;
.super Ljava/lang/Object;
.source "OplusStartupCompat.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static install(Ljava/lang/ClassLoader;)V
    .locals 6

    :try_start_0
    const-string v0, "com.android.server.am.OplusAppStartupManager"

    const-string v1, "shouldPreventStartService"

    const/4 v2, 0x7

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "com.android.server.am.ServiceRecord"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "com.android.server.am.ProcessRecord"

    aput-object v4, v2, v3

    const/4 v3, 0x4

    sget-object v4, Ljava/lang/String;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "android.content.Intent"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    new-instance v4, Lcn/syhx/tsmcompat/OplusStartupCompat$PreventHook;

    invoke-direct {v4}, Lcn/syhx/tsmcompat/OplusStartupCompat$PreventHook;-><init>()V

    aput-object v4, v2, v3

    invoke-static {v0, p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "[SYHX-StartupCompat] hooked OplusAppStartupManager.shouldPreventStartService"

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->access$000(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[SYHX-StartupCompat] hook failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->access$000(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
