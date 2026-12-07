.class Lcn/syhx/tsmcompat/IsolationEntry$3;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "IsolationEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/syhx/tsmcompat/IsolationEntry;->hookSecureElement(Ljava/lang/ClassLoader;)V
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

    .line 157
    iput-object p1, p0, Lcn/syhx/tsmcompat/IsolationEntry$3;->this$0:Lcn/syhx/tsmcompat/IsolationEntry;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .line 160
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const-string v1, "com.miui.tsmclient"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 162
    const-string p1, "TSM eSE privileged channel granted"

    invoke-static {p1}, Lcn/syhx/tsmcompat/IsolationEntry;->access$000(Ljava/lang/String;)V

    .line 164
    :cond_0
    return-void
.end method
