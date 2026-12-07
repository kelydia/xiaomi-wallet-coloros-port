.class Lcn/syhx/tsmcompat/IsolationEntry$7;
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

.field final synthetic val$loader:Ljava/lang/ClassLoader;


# direct methods
.method constructor <init>(Lcn/syhx/tsmcompat/IsolationEntry;Ljava/lang/ClassLoader;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lcn/syhx/tsmcompat/IsolationEntry$7;->this$0:Lcn/syhx/tsmcompat/IsolationEntry;

    iput-object p2, p0, Lcn/syhx/tsmcompat/IsolationEntry$7;->val$loader:Ljava/lang/ClassLoader;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .line 253
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const-string v1, "com.miui.tsmclient"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 255
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcn/syhx/tsmcompat/IsolationEntry$7;->val$loader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1}, Lcn/syhx/tsmcompat/IsolationEntry;->access$200(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 256
    const-string p1, "TSM eSE Oplus adapter granted"

    invoke-static {p1}, Lcn/syhx/tsmcompat/IsolationEntry;->access$000(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 259
    goto :goto_0

    .line 257
    :catchall_0
    move-exception p1

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Oplus ChannelAccess build failed: "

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

    invoke-static {p1}, Lcn/syhx/tsmcompat/IsolationEntry;->access$300(Ljava/lang/String;)V

    .line 260
    :goto_0
    return-void
.end method
