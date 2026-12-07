.class final Lcn/syhx/tsmcompat/TrustedCallerCompat;
.super Ljava/lang/Object;
.source "TrustedCallerCompat.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SYHX-TrustedCaller"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-static {p0}, Lcn/syhx/tsmcompat/TrustedCallerCompat;->info(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-static {p0}, Lcn/syhx/tsmcompat/TrustedCallerCompat;->warn(Ljava/lang/String;)V

    return-void
.end method

.method private static info(Ljava/lang/String;)V
    .locals 2

    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SYHX-TrustedCaller] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 21
    const-string v0, "SYHX-TrustedCaller"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 7

    .line 30
    nop

    .line 33
    const-string v0, "com.miui.tsmclient.database.TSMFeatureProvider"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 35
    :try_start_0
    const-string v1, "a"

    new-array v4, v2, [Ljava/lang/Object;

    new-instance v5, Lcn/syhx/tsmcompat/TrustedCallerCompat$1;

    invoke-direct {v5}, Lcn/syhx/tsmcompat/TrustedCallerCompat$1;-><init>()V

    aput-object v5, v4, v3

    invoke-static {v0, p0, v1, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    nop

    .line 58
    move v0, v2

    goto :goto_0

    .line 56
    :catchall_0
    move-exception v0

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TSMFeatureProvider hook unavailable: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/syhx/tsmcompat/TrustedCallerCompat;->warn(Ljava/lang/String;)V

    .line 62
    :cond_0
    move v0, v3

    :goto_0
    const-string v1, "com.miui.tsmclient.service.DKFRequestService$a"

    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 64
    :try_start_1
    const-string v4, "y4"

    new-array v5, v2, [Ljava/lang/Object;

    new-instance v6, Lcn/syhx/tsmcompat/TrustedCallerCompat$2;

    invoke-direct {v6}, Lcn/syhx/tsmcompat/TrustedCallerCompat$2;-><init>()V

    aput-object v6, v5, v3

    invoke-static {v1, p0, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 84
    add-int/lit8 v0, v0, 0x1

    .line 87
    goto :goto_1

    .line 85
    :catchall_1
    move-exception v1

    .line 86
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DKFRequestService hook unavailable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/syhx/tsmcompat/TrustedCallerCompat;->warn(Ljava/lang/String;)V

    .line 91
    :cond_1
    :goto_1
    const-string v1, "com.miui.tsmclient.service.MiTsmService$b"

    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 93
    :try_start_2
    const-string v4, "e4"

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v5, Lcn/syhx/tsmcompat/TrustedCallerCompat$3;

    invoke-direct {v5}, Lcn/syhx/tsmcompat/TrustedCallerCompat$3;-><init>()V

    aput-object v5, v2, v3

    invoke-static {v1, p0, v4, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 121
    add-int/lit8 v0, v0, 0x1

    .line 124
    goto :goto_2

    .line 122
    :catchall_2
    move-exception p0

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiTsmService hook unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/TrustedCallerCompat;->warn(Ljava/lang/String;)V

    .line 127
    :cond_2
    :goto_2
    if-lez v0, :cond_3

    .line 128
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "trusted Xiaomi caller adapter installed ("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/TrustedCallerCompat;->info(Ljava/lang/String;)V

    goto :goto_3

    .line 130
    :cond_3
    const-string p0, "no trusted caller hook point found"

    invoke-static {p0}, Lcn/syhx/tsmcompat/TrustedCallerCompat;->warn(Ljava/lang/String;)V

    .line 132
    :goto_3
    return-void
.end method

.method private static warn(Ljava/lang/String;)V
    .locals 2

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SYHX-TrustedCaller] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 26
    const-string v0, "SYHX-TrustedCaller"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    return-void
.end method
