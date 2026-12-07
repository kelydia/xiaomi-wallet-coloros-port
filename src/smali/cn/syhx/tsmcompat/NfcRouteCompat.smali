.class final Lcn/syhx/tsmcompat/NfcRouteCompat;
.super Ljava/lang/Object;
.source "NfcRouteCompat.java"


# static fields
.field private static final SE_ACTION:Ljava/lang/String; = "android.se.omapi.ISecureElementService"

.field private static final SE_PACKAGE:Ljava/lang/String; = "com.android.se"

.field private static final TAG:Ljava/lang/String; = "SYHX-NfcRoute"

.field private static final loggedOnce:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcn/syhx/tsmcompat/NfcRouteCompat;->loggedOnce:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 18
    sget-object v0, Lcn/syhx/tsmcompat/NfcRouteCompat;->loggedOnce:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .locals 3

    .line 25
    new-instance v0, Lcn/syhx/tsmcompat/NfcRouteCompat$1;

    invoke-direct {v0}, Lcn/syhx/tsmcompat/NfcRouteCompat$1;-><init>()V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "i7.d"

    const-string v2, "l"

    invoke-static {v1, p0, v2, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 59
    return-void
.end method
