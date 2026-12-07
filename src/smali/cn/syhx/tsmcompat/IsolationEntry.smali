.class public final Lcn/syhx/tsmcompat/IsolationEntry;
.super Ljava/lang/Object;
.source "IsolationEntry.java"

# interfaces
.implements Lde/robv/android/xposed/IXposedHookLoadPackage;
.implements Lde/robv/android/xposed/IXposedHookZygoteInit;


# static fields
.field private static final ACCOUNT_PACKAGE:Ljava/lang/String; = "com.xiaomi.account"

.field private static final PACKAGE:Ljava/lang/String; = "com.miui.tsmclient"

.field private static final SE_PACKAGE:Ljava/lang/String; = "com.android.se"

.field private static final TAG:Ljava/lang/String; = "SYHX-Lunaris"

.field private static modulePath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-static {p0}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/ClassLoader;)Z
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcn/syhx/tsmcompat/IsolationEntry;->isApduAllowed(Ljava/lang/Object;Ljava/lang/ClassLoader;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcn/syhx/tsmcompat/IsolationEntry;->createAllowedChannelAccess(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-static {p0}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;[Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-static {p0, p1}, Lcn/syhx/tsmcompat/IsolationEntry;->allowTsmInEventResult(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;[Ljava/lang/String;)V

    return-void
.end method

.method private static allowTsmInEventResult(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;[Ljava/lang/String;)V
    .locals 4

    .line 346
    if-eqz p1, :cond_7

    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_3

    .line 347
    :cond_0
    nop

    .line 348
    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_2

    .line 349
    const-string v1, "com.miui.tsmclient"

    aget-object v2, p1, v0

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 350
    nop

    .line 351
    goto :goto_1

    .line 348
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    .line 354
    :goto_1
    if-gez v0, :cond_3

    return-void

    .line 355
    :cond_3
    invoke-virtual {p0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->hasThrowable()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Z

    .line 356
    :goto_2
    if-eqz v1, :cond_5

    array-length v2, v1

    array-length v3, p1

    if-eq v2, v3, :cond_6

    .line 357
    :cond_5
    array-length p1, p1

    new-array v1, p1, [Z

    .line 359
    :cond_6
    const/4 p1, 0x1

    aput-boolean p1, v1, v0

    .line 360
    invoke-virtual {p0, v1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 361
    return-void

    .line 346
    :cond_7
    :goto_3
    return-void
.end method

.method private static createAllowedChannelAccess(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 333
    const-string v0, "com.android.se.security.ChannelAccess"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 334
    const-string v1, "com.android.se.security.ChannelAccess$ACCESS"

    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 335
    const-string v1, "ALLOWED"

    invoke-static {p0, v1}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 336
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 337
    const-string v1, "setPackageName"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    const-string p1, "SYHX TSM"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "setAccess"

    invoke-static {v0, v1, p1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    const-string p1, "setApduAccess"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    const-string p1, "setNFCEventAccess"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    const-string p1, "setPrivilegeAccess"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p1, p0}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    return-object v0
.end method

.method private hookSecureElement(Ljava/lang/ClassLoader;)V
    .locals 14

    const-string v0, "SYHX-DIAG hookSecureElement ENTERED (new dex)"

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->access$000(Ljava/lang/String;)V

    :try_start_0
    invoke-static {p1}, Lcn/syhx/tsmcompat/SeAccessCompat;->install(Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcn/syhx/tsmcompat/SeAccessCompat;->logErr(Ljava/lang/Throwable;)V

    .line 149
    :goto_0
    const-string v0, "isNfcEventAllowed"

    const-string v1, "com.android.se.security.AccessControlEnforcer"

    const-string v2, "com.android.se.Terminal"

    const-class v3, [B

    .line 152
    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_1
    const-string v7, "isPrivilegedApplication"

    new-array v8, v4, [Ljava/lang/Object;

    const-class v9, Ljava/lang/String;

    aput-object v9, v8, v6

    new-instance v9, Lcn/syhx/tsmcompat/IsolationEntry$3;

    invoke-direct {v9, p0}, Lcn/syhx/tsmcompat/IsolationEntry$3;-><init>(Lcn/syhx/tsmcompat/IsolationEntry;)V

    aput-object v9, v8, v5

    invoke-static {v2, p1, v7, v8}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 166
    nop

    .line 167
    :try_start_2
    const-string v7, "AOSP Terminal.isPrivilegedApplication adapter installed"

    invoke-static {v7}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 170
    move v8, v5

    goto :goto_2

    .line 168
    :catchall_1
    move-exception v7

    move v8, v5

    goto :goto_1

    :catchall_2
    move-exception v7

    move v8, v6

    .line 169
    :goto_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Terminal.isPrivilegedApplication unavailable: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 174
    :goto_2
    const/4 v7, 0x4

    const/4 v9, 0x3

    :try_start_3
    const-string v10, "setUpChannelAccess"

    const/4 v11, 0x5

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v3, v11, v6

    const-class v12, Ljava/lang/String;

    aput-object v12, v11, v5

    aput-object v3, v11, v4

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v9

    new-instance v12, Lcn/syhx/tsmcompat/IsolationEntry$4;

    invoke-direct {v12, p0, p1}, Lcn/syhx/tsmcompat/IsolationEntry$4;-><init>(Lcn/syhx/tsmcompat/IsolationEntry;Ljava/lang/ClassLoader;)V

    aput-object v12, v11, v7

    invoke-static {v1, p1, v10, v11}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 197
    nop

    .line 198
    :try_start_4
    const-string v8, "AOSP AccessControlEnforcer.setUpChannelAccess adapter installed"

    invoke-static {v8}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 201
    move v10, v5

    goto :goto_4

    .line 199
    :catchall_3
    move-exception v8

    move v10, v5

    goto :goto_3

    :catchall_4
    move-exception v10

    move-object v13, v10

    move v10, v8

    move-object v8, v13

    .line 200
    :goto_3
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "AccessControlEnforcer.setUpChannelAccess unavailable: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 205
    :goto_4
    :try_start_5
    new-array v7, v7, [Ljava/lang/Object;

    const-class v8, Landroid/content/pm/PackageManager;

    aput-object v8, v7, v6

    aput-object v3, v7, v5

    const-class v8, [Ljava/lang/String;

    aput-object v8, v7, v4

    new-instance v8, Lcn/syhx/tsmcompat/IsolationEntry$5;

    invoke-direct {v8, p0}, Lcn/syhx/tsmcompat/IsolationEntry$5;-><init>(Lcn/syhx/tsmcompat/IsolationEntry;)V

    aput-object v8, v7, v9

    invoke-static {v2, p1, v0, v7}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 218
    const-string v2, "AOSP Terminal.isNfcEventAllowed adapter installed"

    invoke-static {v2}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 221
    goto :goto_5

    .line 219
    :catchall_5
    move-exception v2

    .line 220
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Terminal.isNfcEventAllowed unavailable: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 224
    :goto_5
    :try_start_6
    new-array v2, v9, [Ljava/lang/Object;

    aput-object v3, v2, v6

    const-class v3, [Ljava/lang/String;

    aput-object v3, v2, v5

    new-instance v3, Lcn/syhx/tsmcompat/IsolationEntry$6;

    invoke-direct {v3, p0}, Lcn/syhx/tsmcompat/IsolationEntry$6;-><init>(Lcn/syhx/tsmcompat/IsolationEntry;)V

    aput-object v3, v2, v4

    invoke-static {v1, p1, v0, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 236
    const-string v0, "AOSP AccessControlEnforcer.isNfcEventAllowed adapter installed"

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 239
    goto :goto_6

    .line 237
    :catchall_6
    move-exception v0

    .line 238
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AccessControlEnforcer.isNfcEventAllowed unavailable: "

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

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 242
    :goto_6
    const-string v0, "com.oplus.se.security.OplusAccessControlEnforcer"

    invoke-static {v0, p1}, Lde/robv/android/xposed/XposedHelpers;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 244
    :try_start_7
    const-string v1, "setupChannelAccessCheckPermission"

    new-array v2, v9, [Ljava/lang/Object;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v6

    const-string v3, "com.android.se.security.ChannelAccess"

    aput-object v3, v2, v5

    new-instance v3, Lcn/syhx/tsmcompat/IsolationEntry$7;

    invoke-direct {v3, p0, p1}, Lcn/syhx/tsmcompat/IsolationEntry$7;-><init>(Lcn/syhx/tsmcompat/IsolationEntry;Ljava/lang/ClassLoader;)V

    aput-object v3, v2, v4

    invoke-static {v0, p1, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    .line 262
    nop

    .line 263
    :try_start_8
    const-string p1, "Oplus eSE permission adapter installed"

    invoke-static {p1}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 266
    goto :goto_8

    .line 264
    :catchall_7
    move-exception p1

    goto :goto_7

    :catchall_8
    move-exception p1

    move v5, v10

    .line 265
    :goto_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Oplus eSE adapter unavailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    goto :goto_8

    .line 242
    :cond_0
    move v5, v10

    .line 269
    :goto_8
    if-eqz v5, :cond_1

    .line 270
    const-string p1, "eSE permission adapter installed"

    invoke-static {p1}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V

    goto :goto_9

    .line 272
    :cond_1
    const-string p1, "no eSE permission adapter could be installed"

    invoke-static {p1}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 274
    :goto_9
    return-void
.end method

.method private hookSystemServer(Ljava/lang/ClassLoader;)V
    .locals 3

    .line 279
    :try_start_0
    invoke-static {p1}, Lcn/syhx/tsmcompat/PowerShortcutCompat;->install(Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 281
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "power shortcut adapter unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 284
    :goto_0
    :try_start_1
    invoke-static {p1}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->installInSystemServer(Ljava/lang/ClassLoader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 287
    goto :goto_1

    .line 285
    :catchall_1
    move-exception v0

    .line 286
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "system account visibility fallback unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 289
    :goto_1
    return-void
.end method

.method private hookTsmClient(Ljava/lang/ClassLoader;)V
    .locals 8

    .line 73
    const-string v0, "com.miui.tsmclient.util.p3"

    :try_start_0
    invoke-static {p1}, Lcn/syhx/tsmcompat/DeviceIdentityCompat;->install(Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    goto :goto_0

    .line 74
    :catchall_0
    move-exception v1

    .line 75
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "identity adapter unavailable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 78
    :goto_0
    invoke-static {p1}, Lcn/syhx/tsmcompat/WindowCompat;->install(Ljava/lang/ClassLoader;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_1
    const-string v3, "com.miui.tsmclient.util.w0"

    const-string v4, "y"

    new-array v5, v2, [Ljava/lang/Object;

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 82
    invoke-static {v6}, Lde/robv/android/xposed/XC_MethodReplacement;->returnConstant(Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodReplacement;

    move-result-object v6

    aput-object v6, v5, v1

    .line 78
    invoke-static {v3, p1, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 83
    const-string v3, "foldable-device probe disabled"

    invoke-static {v3}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 86
    goto :goto_1

    .line 84
    :catchall_1
    move-exception v3

    .line 85
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "foldable-device adapter unavailable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 88
    :goto_1
    :try_start_2
    invoke-static {p1}, Lcn/syhx/tsmcompat/NfcRouteCompat;->install(Ljava/lang/ClassLoader;)V

    .line 89
    const-string v3, "NFC eSE route adapter installed"

    invoke-static {v3}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 92
    goto :goto_2

    .line 90
    :catchall_2
    move-exception v3

    .line 91
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "eSE route adapter unavailable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 94
    :goto_2
    const/4 v3, 0x2

    const/4 v4, 0x3

    :try_start_3
    const-string v5, "b"

    new-array v6, v4, [Ljava/lang/Object;

    const-class v7, Landroid/content/Intent;

    aput-object v7, v6, v1

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    new-instance v7, Lcn/syhx/tsmcompat/IsolationEntry$1;

    invoke-direct {v7, p0}, Lcn/syhx/tsmcompat/IsolationEntry$1;-><init>(Lcn/syhx/tsmcompat/IsolationEntry;)V

    aput-object v7, v6, v3

    invoke-static {v0, p1, v5, v6}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 113
    const-string v5, "consent adapter installed"

    invoke-static {v5}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 116
    goto :goto_3

    .line 114
    :catchall_3
    move-exception v5

    .line 115
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "consent adapter unavailable: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 118
    :goto_3
    :try_start_4
    const-string v5, "f"

    const/4 v6, 0x5

    new-array v6, v6, [Ljava/lang/Object;

    const-string v7, "androidx.fragment.app.Fragment"

    aput-object v7, v6, v1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v6, v2

    const-string v1, "com.miui.tsmclient.util.p3$a"

    aput-object v1, v6, v3

    const-string v1, "android.os.Bundle"

    aput-object v1, v6, v4

    new-instance v1, Lcn/syhx/tsmcompat/IsolationEntry$2;

    invoke-direct {v1, p0}, Lcn/syhx/tsmcompat/IsolationEntry$2;-><init>(Lcn/syhx/tsmcompat/IsolationEntry;)V

    const/4 v2, 0x4

    aput-object v1, v6, v2

    invoke-static {v0, p1, v5, v6}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 131
    const-string v0, "TSM launcher capacity raised"

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->info(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 134
    goto :goto_4

    .line 132
    :catchall_4
    move-exception v0

    .line 133
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TSM launcher adapter unavailable: "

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

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 136
    :goto_4
    :try_start_5
    invoke-static {p1}, Lcn/syhx/tsmcompat/TrustedCallerCompat;->install(Ljava/lang/ClassLoader;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 139
    goto :goto_5

    .line 137
    :catchall_5
    move-exception v0

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "trusted caller adapter unavailable: "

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

    invoke-static {v0}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 141
    :goto_5
    :try_start_6
    invoke-static {p1}, Lcn/syhx/tsmcompat/SystemPropertyCompat;->install(Ljava/lang/ClassLoader;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 144
    goto :goto_6

    .line 142
    :catchall_6
    move-exception p1

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "system property guard unavailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 145
    :goto_6
    return-void
.end method

.method private hookXiaomiAccount(Ljava/lang/ClassLoader;)V
    .locals 2

    .line 64
    :try_start_0
    invoke-static {p1}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->installInXiaomiAccount(Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    goto :goto_0

    .line 65
    :catchall_0
    move-exception p1

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "account visibility adapter unavailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/syhx/tsmcompat/IsolationEntry;->warn(Ljava/lang/String;)V

    .line 68
    :goto_0
    return-void
.end method

.method private static info(Ljava/lang/String;)V
    .locals 2

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SYHX-Lunaris] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 28
    const-string v0, "SYHX-Lunaris"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    return-void
.end method

.method private static isApduAllowed(Ljava/lang/Object;Ljava/lang/ClassLoader;)Z
    .locals 4

    .line 319
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 321
    :cond_0
    :try_start_0
    const-string v1, "com.android.se.security.ChannelAccess$ACCESS"

    .line 322
    invoke-static {v1, p1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    const-string v1, "ALLOWED"

    .line 321
    invoke-static {p1, v1}, Lde/robv/android/xposed/XposedHelpers;->getStaticObjectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 324
    const-string v1, "getApduAccess"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 325
    const-string v2, "getPrivilegeAccess"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 326
    if-ne p1, v1, :cond_1

    if-ne p1, p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 327
    :catchall_0
    move-exception p0

    .line 328
    return v0
.end method

.method private static warn(Ljava/lang/String;)V
    .locals 2

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SYHX-Lunaris] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 33
    const-string v0, "SYHX-Lunaris"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    return-void
.end method


# virtual methods
.method public handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 2

    .line 43
    const-string v0, "com.miui.tsmclient"

    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 44
    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-direct {p0, p1}, Lcn/syhx/tsmcompat/IsolationEntry;->hookTsmClient(Ljava/lang/ClassLoader;)V

    :try_start_0
    invoke-static {p1}, Lcn/syhx/tsmcompat/SettingsCompat;->install(Ljava/lang/ClassLoader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 45
    :goto_0
    return-void

    .line 47
    :cond_0
    const-string v0, "com.android.se"

    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 48
    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-direct {p0, p1}, Lcn/syhx/tsmcompat/IsolationEntry;->hookSecureElement(Ljava/lang/ClassLoader;)V

    .line 49
    return-void

    .line 51
    :cond_1
    const-string v0, "com.xiaomi.account"

    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 52
    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-direct {p0, p1}, Lcn/syhx/tsmcompat/IsolationEntry;->hookXiaomiAccount(Ljava/lang/ClassLoader;)V

    .line 53
    return-void

    .line 55
    :cond_2
    const-string v0, "com.android.nfc"

    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {p1}, Lcn/syhx/tsmcompat/NfcFeatureCompat;->install(Ljava/lang/ClassLoader;)V

    invoke-static {p1}, Lcn/syhx/tsmcompat/NfcSakCompat;->install(Ljava/lang/ClassLoader;)V

    invoke-static {p1}, Lcn/syhx/tsmcompat/NfcRoutePowerCompat;->install(Ljava/lang/ClassLoader;)V

    return-void

    :cond_3
    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    const-string v1, "android"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->processName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_4

    .line 57
    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-direct {p0, p1}, Lcn/syhx/tsmcompat/IsolationEntry;->hookSystemServer(Ljava/lang/ClassLoader;)V

    .line 59
    :cond_4
    return-void
.end method

.method public initZygote(Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;)V
    .locals 0

    .line 38
    iget-object p1, p1, Lde/robv/android/xposed/IXposedHookZygoteInit$StartupParam;->modulePath:Ljava/lang/String;

    sput-object p1, Lcn/syhx/tsmcompat/IsolationEntry;->modulePath:Ljava/lang/String;

    .line 39
    return-void
.end method
