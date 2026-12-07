.class Lcn/syhx/tsmcompat/IsolationEntry$5;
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

    .line 212
    iput-object p1, p0, Lcn/syhx/tsmcompat/IsolationEntry$5;->this$0:Lcn/syhx/tsmcompat/IsolationEntry;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .line 215
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    check-cast v0, [Ljava/lang/String;

    invoke-static {p1, v0}, Lcn/syhx/tsmcompat/IsolationEntry;->access$400(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;[Ljava/lang/String;)V

    .line 216
    return-void
.end method
