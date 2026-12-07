.class final Lcn/syhx/tsmcompat/AccountVisibilityCompat;
.super Ljava/lang/Object;
.source "AccountVisibilityCompat.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SYHX-AccountVis"

.field private static final XIAOMI_ACCOUNT_TYPE:Ljava/lang/String; = "com.xiaomi"

.field private static final loggedAlreadyVisible:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->loggedAlreadyVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-static {p0, p1}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->scheduleVisibilitySync(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-static {p0}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->warn(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-static {p0, p1}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->syncVisibilityNow(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static info(Ljava/lang/String;)V
    .locals 2

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SYHX-AccountVis] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 28
    const-string v0, "SYHX-AccountVis"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    return-void
.end method

.method static installInSystemServer(Ljava/lang/ClassLoader;)V
    .locals 4

    .line 100
    const-string v0, "com.android.server.accounts.AccountManagerService"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 102
    const-string v1, "com.android.server.accounts.AccountManagerService$UserAccounts"

    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 104
    if-eqz v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    const-class v1, Landroid/accounts/Account;

    const-class v2, Ljava/lang/String;

    new-instance v3, Lcn/syhx/tsmcompat/AccountVisibilityCompat$5;

    invoke-direct {v3}, Lcn/syhx/tsmcompat/AccountVisibilityCompat$5;-><init>()V

    filled-new-array {v1, v2, p0, v3}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "resolveAccountVisibility"

    invoke-static {v0, v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 142
    const-string p0, "system_server AccountManagerService visibility fallback installed"

    invoke-static {p0}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->info(Ljava/lang/String;)V

    .line 143
    return-void

    .line 105
    :cond_1
    :goto_0
    const-string p0, "AccountManagerService class absent on host"

    invoke-static {p0}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->warn(Ljava/lang/String;)V

    .line 106
    return-void
.end method

.method static installInXiaomiAccount(Ljava/lang/ClassLoader;)V
    .locals 9

    .line 38
    const-string v0, "addAccountExplicitly"

    const-class v1, Landroid/app/Application;

    new-instance v2, Lcn/syhx/tsmcompat/AccountVisibilityCompat$1;

    invoke-direct {v2}, Lcn/syhx/tsmcompat/AccountVisibilityCompat$1;-><init>()V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "onCreate"

    invoke-static {v1, v3, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 47
    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    :try_start_0
    const-class v6, Landroid/accounts/AccountManager;

    new-array v7, v2, [Ljava/lang/Object;

    const-class v8, Landroid/accounts/Account;

    aput-object v8, v7, v5

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v4

    const-class v8, Landroid/os/Bundle;

    aput-object v8, v7, v3

    new-instance v8, Lcn/syhx/tsmcompat/AccountVisibilityCompat$2;

    invoke-direct {v8}, Lcn/syhx/tsmcompat/AccountVisibilityCompat$2;-><init>()V

    aput-object v8, v7, v1

    invoke-static {v6, v0, v7}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    goto :goto_0

    .line 58
    :catchall_0
    move-exception v6

    .line 63
    :goto_0
    :try_start_1
    const-class v6, Landroid/accounts/AccountManager;

    const/4 v7, 0x5

    new-array v7, v7, [Ljava/lang/Object;

    const-class v8, Landroid/accounts/Account;

    aput-object v8, v7, v5

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v4

    const-class v8, Landroid/os/Bundle;

    aput-object v8, v7, v3

    const-class v8, Ljava/util/Map;

    aput-object v8, v7, v1

    new-instance v1, Lcn/syhx/tsmcompat/AccountVisibilityCompat$3;

    invoke-direct {v1}, Lcn/syhx/tsmcompat/AccountVisibilityCompat$3;-><init>()V

    aput-object v1, v7, v2

    invoke-static {v6, v0, v7}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 76
    goto :goto_1

    .line 74
    :catchall_1
    move-exception v0

    .line 78
    :goto_1
    const-string v0, "com.xiaomi.account.authenticator.SystemAccountAuthenticator"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 80
    :try_start_2
    new-array v1, v3, [Ljava/lang/Object;

    const-class v2, Landroid/content/Context;

    aput-object v2, v1, v5

    new-instance v2, Lcn/syhx/tsmcompat/AccountVisibilityCompat$4;

    invoke-direct {v2}, Lcn/syhx/tsmcompat/AccountVisibilityCompat$4;-><init>()V

    aput-object v2, v1, v4

    invoke-static {v0, p0, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookConstructor(Ljava/lang/String;Ljava/lang/ClassLoader;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 92
    goto :goto_2

    .line 90
    :catchall_2
    move-exception p0

    .line 95
    :cond_0
    :goto_2
    const-string p0, "Xiaomi account visibility sync hooks installed"

    invoke-static {p0}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->info(Ljava/lang/String;)V

    .line 96
    return-void
.end method

.method private static scheduleVisibilitySync(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 146
    if-nez p0, :cond_0

    return-void

    .line 147
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 148
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 149
    :cond_1
    nop

    .line 150
    :goto_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/syhx/tsmcompat/AccountVisibilityCompat$6;

    invoke-direct {v1, p0, p1}, Lcn/syhx/tsmcompat/AccountVisibilityCompat$6;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string p0, "syhx-account-vis"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 156
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 157
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 158
    return-void
.end method

.method private static syncVisibilityNow(Landroid/content/Context;Ljava/lang/String;)V
    .locals 11

    .line 162
    const-string v0, "com.miui.tsmclient"

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-static {v1}, Lcn/syhx/tsmcompat/PinnedApk;->isTrustedTsmInstalled(Landroid/content/pm/PackageManager;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 163
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "skipped visibility sync ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "): TSM package not trusted or absent"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->warn(Ljava/lang/String;)V

    .line 164
    return-void

    .line 166
    :cond_0
    invoke-static {p0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object p0

    .line 167
    const-string v1, "com.xiaomi"

    invoke-virtual {p0, v1}, Landroid/accounts/AccountManager;->getAccountsByType(Ljava/lang/String;)[Landroid/accounts/Account;

    move-result-object v1

    .line 168
    if-eqz v1, :cond_8

    array-length v2, v1

    if-nez v2, :cond_1

    goto/16 :goto_3

    .line 172
    :cond_1
    nop

    .line 173
    nop

    .line 174
    array-length v2, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    :goto_0
    const-string v7, ")"

    const/4 v8, 0x1

    if-ge v4, v2, :cond_5

    :try_start_1
    aget-object v9, v1, v4

    .line 175
    if-nez v9, :cond_2

    goto :goto_1

    .line 176
    :cond_2
    invoke-virtual {p0, v9, v0}, Landroid/accounts/AccountManager;->getAccountVisibility(Landroid/accounts/Account;Ljava/lang/String;)I

    move-result v10

    .line 177
    if-ne v10, v8, :cond_3

    .line 178
    add-int/lit8 v6, v6, 0x1

    .line 179
    goto :goto_1

    .line 181
    :cond_3
    invoke-virtual {p0, v9, v0, v8}, Landroid/accounts/AccountManager;->setAccountVisibility(Landroid/accounts/Account;Ljava/lang/String;I)Z

    move-result v8

    .line 183
    if-eqz v8, :cond_4

    .line 184
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 186
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "setAccountVisibility returned false for com.miui.tsmclient (prev="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->warn(Ljava/lang/String;)V

    .line 174
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 189
    :cond_5
    if-lez v5, :cond_6

    .line 190
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Xiaomi account visibility granted to com.miui.tsmclient ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", updated="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->info(Ljava/lang/String;)V

    goto :goto_2

    .line 192
    :cond_6
    if-lez v6, :cond_7

    sget-object p0, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->loggedAlreadyVisible:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v3, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 193
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Xiaomi account already visible to com.miui.tsmclient ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", count="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->info(Ljava/lang/String;)V

    .line 198
    :cond_7
    :goto_2
    goto :goto_4

    .line 169
    :cond_8
    :goto_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "no Xiaomi account present during "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->info(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 170
    return-void

    .line 196
    :catchall_0
    move-exception p0

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "visibility sync failed ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "): "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->warn(Ljava/lang/String;)V

    .line 199
    :goto_4
    return-void
.end method

.method private static warn(Ljava/lang/String;)V
    .locals 2

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SYHX-AccountVis] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 33
    const-string v0, "SYHX-AccountVis"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    return-void
.end method
