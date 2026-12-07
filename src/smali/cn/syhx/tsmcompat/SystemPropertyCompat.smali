.class final Lcn/syhx/tsmcompat/SystemPropertyCompat;
.super Ljava/lang/Object;
.source "SystemPropertyCompat.java"


# static fields
.field private static final FALLBACK_VALUES:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "SYHX-SysProp"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcn/syhx/tsmcompat/SystemPropertyCompat;->FALLBACK_VALUES:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Throwable;)Z
    .locals 0

    .line 15
    invoke-static {p0}, Lcn/syhx/tsmcompat/SystemPropertyCompat;->isPermissionDenied(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 15
    sget-object v0, Lcn/syhx/tsmcompat/SystemPropertyCompat;->FALLBACK_VALUES:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-static {p0}, Lcn/syhx/tsmcompat/SystemPropertyCompat;->info(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 15
    invoke-static {p0}, Lcn/syhx/tsmcompat/SystemPropertyCompat;->lookupFallback(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljava/lang/String;Z)Z
    .locals 0

    .line 15
    invoke-static {p0, p1}, Lcn/syhx/tsmcompat/SystemPropertyCompat;->parseBooleanProperty(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static hookReadFallbacks(Ljava/lang/Class;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 89
    const-string v0, "get"

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    :try_start_0
    new-array v4, v3, [Ljava/lang/Object;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v2

    new-instance v5, Lcn/syhx/tsmcompat/SystemPropertyCompat$2;

    invoke-direct {v5}, Lcn/syhx/tsmcompat/SystemPropertyCompat$2;-><init>()V

    aput-object v5, v4, v1

    invoke-static {p0, v0, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    goto :goto_0

    .line 102
    :catchall_0
    move-exception v4

    .line 106
    :goto_0
    const/4 v4, 0x3

    :try_start_1
    new-array v5, v4, [Ljava/lang/Object;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v2

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v1

    new-instance v6, Lcn/syhx/tsmcompat/SystemPropertyCompat$3;

    invoke-direct {v6}, Lcn/syhx/tsmcompat/SystemPropertyCompat$3;-><init>()V

    aput-object v6, v5, v3

    invoke-static {p0, v0, v5}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 122
    goto :goto_1

    .line 121
    :catchall_1
    move-exception v0

    .line 125
    :goto_1
    :try_start_2
    const-string v0, "getBoolean"

    new-array v5, v4, [Ljava/lang/Object;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v2

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    new-instance v6, Lcn/syhx/tsmcompat/SystemPropertyCompat$4;

    invoke-direct {v6}, Lcn/syhx/tsmcompat/SystemPropertyCompat$4;-><init>()V

    aput-object v6, v5, v3

    invoke-static {p0, v0, v5}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 141
    goto :goto_2

    .line 140
    :catchall_2
    move-exception v0

    .line 144
    :goto_2
    :try_start_3
    const-string v0, "getInt"

    new-array v5, v4, [Ljava/lang/Object;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v2

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    new-instance v6, Lcn/syhx/tsmcompat/SystemPropertyCompat$5;

    invoke-direct {v6}, Lcn/syhx/tsmcompat/SystemPropertyCompat$5;-><init>()V

    aput-object v6, v5, v3

    invoke-static {p0, v0, v5}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 164
    goto :goto_3

    .line 163
    :catchall_3
    move-exception v0

    .line 167
    :goto_3
    :try_start_4
    const-string v0, "getLong"

    new-array v4, v4, [Ljava/lang/Object;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v2

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v4, v1

    new-instance v1, Lcn/syhx/tsmcompat/SystemPropertyCompat$6;

    invoke-direct {v1}, Lcn/syhx/tsmcompat/SystemPropertyCompat$6;-><init>()V

    aput-object v1, v4, v3

    invoke-static {p0, v0, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 187
    goto :goto_4

    .line 186
    :catchall_4
    move-exception p0

    .line 188
    :goto_4
    return-void
.end method

.method private static hookSetMethod(Ljava/lang/Class;Ljava/lang/String;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 52
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "set"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v0

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    new-instance v3, Lcn/syhx/tsmcompat/SystemPropertyCompat$1;

    invoke-direct {v3, p1}, Lcn/syhx/tsmcompat/SystemPropertyCompat$1;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x2

    aput-object v3, v2, v5

    invoke-static {p0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    return v4

    .line 81
    :catchall_0
    move-exception p0

    .line 82
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hook "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " SystemProperties.set failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/SystemPropertyCompat;->warn(Ljava/lang/String;)V

    .line 83
    return v0
.end method

.method private static info(Ljava/lang/String;)V
    .locals 2

    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SYHX-SysProp] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 21
    const-string v0, "SYHX-SysProp"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    return-void
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 3

    .line 30
    nop

    .line 33
    const-string v0, "miuix.core.util.SystemProperties"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 34
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 35
    const-string v2, "miuix"

    invoke-static {v0, v2}, Lcn/syhx/tsmcompat/SystemPropertyCompat;->hookSetMethod(Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 36
    const/4 v1, 0x1

    .line 38
    :cond_0
    invoke-static {v0}, Lcn/syhx/tsmcompat/SystemPropertyCompat;->hookReadFallbacks(Ljava/lang/Class;)V

    .line 42
    :cond_1
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClassIfExists(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 43
    if-eqz p0, :cond_2

    const-string v0, "android"

    invoke-static {p0, v0}, Lcn/syhx/tsmcompat/SystemPropertyCompat;->hookSetMethod(Ljava/lang/Class;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 44
    add-int/lit8 v1, v1, 0x1

    .line 47
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "system property write guard installed ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/SystemPropertyCompat;->info(Ljava/lang/String;)V

    .line 48
    return-void
.end method

.method private static isPermissionDenied(Ljava/lang/Throwable;)Z
    .locals 3

    .line 211
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    instance-of v1, p0, Ljava/lang/IllegalArgumentException;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    instance-of v1, p0, Ljava/lang/SecurityException;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 215
    return v2

    .line 217
    :cond_1
    instance-of v1, p0, Ljava/lang/RuntimeException;

    if-nez v1, :cond_2

    .line 218
    return v0

    .line 220
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 221
    if-nez p0, :cond_3

    .line 222
    return v0

    .line 224
    :cond_3
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 225
    const-string v1, "permission denied"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "failed to set system property"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_4
    move v0, v2

    :cond_5
    return v0

    .line 212
    :cond_6
    :goto_0
    return v0
.end method

.method private static lookupFallback(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 191
    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_0

    .line 192
    const/4 p0, 0x0

    return-object p0

    .line 194
    :cond_0
    sget-object v0, Lcn/syhx/tsmcompat/SystemPropertyCompat;->FALLBACK_VALUES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static parseBooleanProperty(Ljava/lang/String;Z)Z
    .locals 1

    .line 198
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 199
    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "y"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "yes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 200
    const-string v0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 203
    :cond_0
    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "n"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "no"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 204
    const-string v0, "false"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    .line 207
    :cond_1
    return p1

    .line 205
    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0

    .line 201
    :cond_3
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method private static warn(Ljava/lang/String;)V
    .locals 2

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SYHX-SysProp] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 26
    const-string v0, "SYHX-SysProp"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    return-void
.end method
