.class final Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;
.super Ljava/lang/Object;
.source "PinnedApk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/syhx/tsmcompat/PinnedApk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CachedDigest"
.end annotation


# instance fields
.field final length:J

.field final modified:J

.field final path:Ljava/lang/String;

.field final trusted:Z


# direct methods
.method constructor <init>(Ljava/lang/String;JJZ)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;->path:Ljava/lang/String;

    .line 43
    iput-wide p2, p0, Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;->length:J

    .line 44
    iput-wide p4, p0, Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;->modified:J

    .line 45
    iput-boolean p6, p0, Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;->trusted:Z

    .line 46
    return-void
.end method
