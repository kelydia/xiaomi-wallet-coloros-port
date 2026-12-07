.class Lcn/syhx/tsmcompat/IsolationEntry$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "IsolationEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/syhx/tsmcompat/IsolationEntry;->hookTsmClient(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/syhx/tsmcompat/IsolationEntry;


# direct methods
.method constructor <init>(Lcn/syhx/tsmcompat/IsolationEntry;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcn/syhx/tsmcompat/IsolationEntry$1;->this$0:Lcn/syhx/tsmcompat/IsolationEntry;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3

    .line 98
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    check-cast p1, Landroid/content/Intent;

    .line 99
    if-nez p1, :cond_0

    return-void

    .line 100
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 101
    const-string v1, "miui.intent.action.CTA_DECLARE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 102
    const-string v1, "miui.intent.action.SYSTEM_PERMISSION_DECLARE_NEW"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 103
    :cond_1
    invoke-static {}, Landroid/app/AndroidAppHelper;->currentApplication()Landroid/app/Application;

    move-result-object v0

    .line 104
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_2

    .line 105
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 106
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "cn.syhx.lunariswalletcompat"

    const-string v2, "cn.syhx.tsmcompat.ConsentActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 109
    const-string p1, "redirected CTA declaration to ConsentActivity"

    invoke-static {p1}, Lcn/syhx/tsmcompat/IsolationEntry;->access$000(Ljava/lang/String;)V

    .line 111
    :cond_2
    return-void
.end method
