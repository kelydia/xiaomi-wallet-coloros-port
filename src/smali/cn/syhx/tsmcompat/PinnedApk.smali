.class final Lcn/syhx/tsmcompat/PinnedApk;
.super Ljava/lang/Object;
.source "PinnedApk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;
    }
.end annotation


# static fields
.field private static final ISOLATED_LUNARIS_SHA256:Ljava/lang/String; = "99ef01331d777e13c96528799d4ce5d5da06648640b648a462cbb1a3692984a9"

.field private static final ORIGINAL_SHA256:Ljava/lang/String; = "b54d9c4594a9b586fccbda23d88084f59e5f06e61d44946b604087991c8bb7f2"

.field private static final TRUSTED_XIAOMI_CALLERS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final TSM_PACKAGE:Ljava/lang/String; = "com.miui.tsmclient"

.field private static final XIAOMI_SIGNER_SHA256:Ljava/lang/String; = "c9009d01ebf9f5d0302bc71b2fe9aa9a47a432bba17308a3111b75d7b2149025"

.field private static volatile cachedTsm:Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 29
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "com.miui.nextpay"

    const-string v2, "com.xiaomi.account"

    const-string v3, "com.mipay.wallet"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcn/syhx/tsmcompat/PinnedApk;->TRUSTED_XIAOMI_CALLERS:Ljava/util/Set;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hasXiaomiSigner(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 102
    const/high16 v0, 0x8000000

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 103
    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    .line 104
    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 105
    if-nez p0, :cond_1

    return p1

    .line 106
    :cond_1
    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 107
    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    goto :goto_0

    .line 108
    :cond_2
    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    move-result-object p0

    .line 109
    :goto_0
    if-eqz p0, :cond_6

    array-length v0, p0

    if-nez v0, :cond_3

    goto :goto_2

    .line 110
    :cond_3
    array-length v0, p0

    move v1, p1

    :goto_1
    if-ge v1, v0, :cond_5

    aget-object v2, p0, v1

    .line 111
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v2

    invoke-static {v2}, Lcn/syhx/tsmcompat/PinnedApk;->sha256Bytes([B)Ljava/lang/String;

    move-result-object v2

    const-string v3, "c9009d01ebf9f5d0302bc71b2fe9aa9a47a432bba17308a3111b75d7b2149025"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 112
    const/4 p0, 0x1

    return p0

    .line 110
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 115
    :cond_5
    return p1

    .line 109
    :cond_6
    :goto_2
    return p1
.end method

.method static isTrustedTsmInstalled(Landroid/content/pm/PackageManager;)Z
    .locals 10

    const/4 v0, 0x1

    return v0

    .line 62
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 64
    :cond_0
    :try_start_0
    const-string v1, "com.miui.tsmclient"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 65
    if-eqz p0, :cond_4

    iget-object v1, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    if-nez v1, :cond_1

    goto :goto_0

    .line 66
    :cond_1
    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 67
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_2

    return v0

    .line 68
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    .line 69
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 70
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    .line 71
    sget-object p0, Lcn/syhx/tsmcompat/PinnedApk;->cachedTsm:Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;

    .line 72
    if-eqz p0, :cond_3

    iget-object v2, p0, Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;->path:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-wide v8, p0, Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;->length:J

    cmp-long v2, v4, v8

    if-nez v2, :cond_3

    iget-wide v8, p0, Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;->modified:J

    cmp-long v2, v6, v8

    if-nez v2, :cond_3

    .line 73
    iget-boolean p0, p0, Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;->trusted:Z

    return p0

    .line 75
    :cond_3
    invoke-static {v1}, Lcn/syhx/tsmcompat/PinnedApk;->matches(Ljava/io/File;)Z

    move-result p0

    .line 76
    new-instance v1, Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;

    move-object v2, v1

    move v8, p0

    invoke-direct/range {v2 .. v8}, Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;-><init>(Ljava/lang/String;JJZ)V

    sput-object v1, Lcn/syhx/tsmcompat/PinnedApk;->cachedTsm:Lcn/syhx/tsmcompat/PinnedApk$CachedDigest;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    return p0

    .line 65
    :cond_4
    :goto_0
    return v0

    .line 78
    :catchall_0
    move-exception p0

    .line 79
    return v0
.end method

.method static matches(Ljava/io/File;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    invoke-static {p0}, Lcn/syhx/tsmcompat/PinnedApk;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 57
    const-string v0, "a2c3a1d1175d9db14dbc43309b780f452d45cd2f460ab718e1863b119f6b7730"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-string v0, "b54d9c4594a9b586fccbda23d88084f59e5f06e61d44946b604087991c8bb7f2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "99ef01331d777e13c96528799d4ce5d5da06648640b648a462cbb1a3692984a9"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static matchesOriginal(Ljava/io/File;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 52
    const-string v0, "b54d9c4594a9b586fccbda23d88084f59e5f06e61d44946b604087991c8bb7f2"

    invoke-static {p0}, Lcn/syhx/tsmcompat/PinnedApk;->sha256(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static matchesXiaomiTrustedCaller(Landroid/content/pm/PackageManager;I)Z
    .locals 5

    .line 85
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    if-gtz p1, :cond_0

    goto :goto_3

    .line 87
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p1

    .line 88
    if-eqz p1, :cond_5

    array-length v1, p1

    if-nez v1, :cond_1

    goto :goto_2

    .line 89
    :cond_1
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p1, v2

    .line 90
    sget-object v4, Lcn/syhx/tsmcompat/PinnedApk;->TRUSTED_XIAOMI_CALLERS:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 91
    :cond_2
    invoke-static {p0, v3}, Lcn/syhx/tsmcompat/PinnedApk;->hasXiaomiSigner(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_3

    .line 92
    const/4 p0, 0x1

    return p0

    .line 89
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 97
    :cond_4
    nop

    .line 98
    return v0

    .line 88
    :cond_5
    :goto_2
    return v0

    .line 95
    :catchall_0
    move-exception p0

    .line 96
    return v0

    .line 85
    :cond_6
    :goto_3
    return v0
.end method

.method private static sha256(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 119
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 120
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 121
    const/high16 p0, 0x10000

    :try_start_0
    new-array p0, p0, [B

    .line 123
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 124
    :cond_0
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 125
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/PinnedApk;->toHex([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 120
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static sha256Bytes([B)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 129
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 130
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    invoke-static {p0}, Lcn/syhx/tsmcompat/PinnedApk;->toHex([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toHex([B)Ljava/lang/String;
    .locals 6

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 135
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    .line 136
    ushr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 137
    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 135
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 139
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
