.class Lcn/syhx/tsmcompat/AccountVisibilityCompat$6;
.super Ljava/lang/Object;
.source "AccountVisibilityCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/syhx/tsmcompat/AccountVisibilityCompat;->scheduleVisibilitySync(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appContext:Landroid/content/Context;

.field final synthetic val$trigger:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 150
    iput-object p1, p0, Lcn/syhx/tsmcompat/AccountVisibilityCompat$6;->val$appContext:Landroid/content/Context;

    iput-object p2, p0, Lcn/syhx/tsmcompat/AccountVisibilityCompat$6;->val$trigger:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 153
    iget-object v0, p0, Lcn/syhx/tsmcompat/AccountVisibilityCompat$6;->val$appContext:Landroid/content/Context;

    iget-object v1, p0, Lcn/syhx/tsmcompat/AccountVisibilityCompat$6;->val$trigger:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/syhx/tsmcompat/AccountVisibilityCompat;->access$200(Landroid/content/Context;Ljava/lang/String;)V

    .line 154
    return-void
.end method
