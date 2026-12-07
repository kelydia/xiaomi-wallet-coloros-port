.class Lcn/syhx/tsmcompat/AccountVisibilityCompat$4;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "AccountVisibilityCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/syhx/tsmcompat/AccountVisibilityCompat;->installInXiaomiAccount(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 84
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1

    .line 87
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    check-cast p1, Landroid/content/Context;

    const-string v0, "authenticator-init"

    invoke-static {p1, v0}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    .line 88
    return-void
.end method
