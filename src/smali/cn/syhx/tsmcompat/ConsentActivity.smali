.class public final Lcn/syhx/tsmcompat/ConsentActivity;
.super Landroid/app/Activity;
.source "ConsentActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private addDescriptions(Landroid/widget/LinearLayout;[Ljava/lang/String;)V
    .locals 6

    .line 87
    if-nez p2, :cond_0

    return-void

    .line 88
    :cond_0
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p2, v2

    .line 89
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 90
    const/16 v4, 0x10

    invoke-direct {p0, v3, v4}, Lcn/syhx/tsmcompat/ConsentActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 91
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v1, v5, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 92
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 95
    :cond_2
    return-void
.end method

.method private addLink(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 98
    invoke-direct {p0, p2}, Lcn/syhx/tsmcompat/ConsentActivity;->button(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object p2

    .line 99
    invoke-direct {p0, p3}, Lcn/syhx/tsmcompat/ConsentActivity;->validLink(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 100
    new-instance v0, Lcn/syhx/tsmcompat/ConsentActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p3}, Lcn/syhx/tsmcompat/ConsentActivity$$ExternalSyntheticLambda2;-><init>(Lcn/syhx/tsmcompat/ConsentActivity;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p3, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    return-void
.end method

.method private button(Ljava/lang/String;)Landroid/widget/Button;
    .locals 1

    .line 129
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 130
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 131
    const/high16 p1, 0x41800000    # 16.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    .line 132
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 133
    const/16 p1, 0x30

    invoke-direct {p0, p1}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 134
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 138
    int-to-float p1, p1

    invoke-virtual {p0}, Lcn/syhx/tsmcompat/ConsentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private text(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 1

    .line 120
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 121
    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 123
    const/4 p1, 0x0

    const p2, 0x3fb33333    # 1.4f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 124
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 125
    return-object v0
.end method

.method private validLink(Ljava/lang/String;)Z
    .locals 3

    .line 110
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 111
    :cond_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 112
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    .line 113
    const-string v2, "https"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    if-eqz v1, :cond_2

    .line 114
    const-string p1, "mi.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, ".mi.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 115
    const-string p1, "miui.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, ".miui.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 116
    const-string p1, "xiaomi.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, ".xiaomi.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    nop

    .line 113
    :goto_0
    return v0
.end method


# virtual methods
.method synthetic lambda$addLink$2$cn-syhx-tsmcompat-ConsentActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 101
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Lcn/syhx/tsmcompat/ConsentActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    goto :goto_0

    .line 102
    :catch_0
    move-exception p1

    .line 103
    const-string p1, "\u5f53\u524d\u6ca1\u6709\u53ef\u6253\u5f00\u94fe\u63a5\u7684\u6d4f\u89c8\u5668"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 105
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$0$cn-syhx-tsmcompat-ConsentActivity(Landroid/view/View;)V
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcn/syhx/tsmcompat/ConsentActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$1$cn-syhx-tsmcompat-ConsentActivity(Landroid/view/View;)V
    .locals 0

    .line 74
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcn/syhx/tsmcompat/ConsentActivity;->setResult(I)V

    .line 75
    invoke-virtual {p0}, Lcn/syhx/tsmcompat/ConsentActivity;->finish()V

    .line 76
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 20
    const-string v0, "com.miui.tsmclient"

    const-string v1, "SYHX-Consent"

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 21
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcn/syhx/tsmcompat/ConsentActivity;->setResult(I)V

    .line 23
    :try_start_0
    invoke-virtual {p0}, Lcn/syhx/tsmcompat/ConsentActivity;->getCallingPackage()Ljava/lang/String;

    move-result-object v2

    .line 24
    invoke-virtual {p0}, Lcn/syhx/tsmcompat/ConsentActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v0, p1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 25
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcn/syhx/tsmcompat/PinnedApk;->matches(Ljava/io/File;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 34
    :cond_0
    :goto_0
    nop

    .line 35
    const-string v0, "\u667a\u80fd\u5361\u4f7f\u7528\u786e\u8ba4"

    invoke-virtual {p0, v0}, Lcn/syhx/tsmcompat/ConsentActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 36
    invoke-virtual {p0}, Lcn/syhx/tsmcompat/ConsentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 37
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 38
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 39
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 40
    const/16 v3, 0x18

    invoke-direct {p0, v3}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x10

    invoke-direct {p0, v5}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v7

    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 42
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 43
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 44
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 45
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 46
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 47
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, p1, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 49
    const-string v3, "\u4f7f\u7528\u667a\u80fd\u5361\u524d\uff0c\u8bf7\u9605\u8bfb"

    const/16 v6, 0x16

    invoke-direct {p0, v3, v6}, Lcn/syhx/tsmcompat/ConsentActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 50
    const/4 v6, 0x0

    invoke-virtual {v3, v6, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 51
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 52
    const-string v3, "all_purpose"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v5}, Lcn/syhx/tsmcompat/ConsentActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 53
    invoke-direct {p0, v5}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x8

    invoke-direct {p0, v7}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v9

    invoke-virtual {v3, p1, v6, p1, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 54
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 55
    const-string v3, "runtime_perm_desc"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v4, v3}, Lcn/syhx/tsmcompat/ConsentActivity;->addDescriptions(Landroid/widget/LinearLayout;[Ljava/lang/String;)V

    .line 56
    const-string v3, "optional_perm_desc"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v4, v3}, Lcn/syhx/tsmcompat/ConsentActivity;->addDescriptions(Landroid/widget/LinearLayout;[Ljava/lang/String;)V

    .line 57
    const-string v3, "\u7cfb\u7edf\u6743\u9650\u7531 Android \u5355\u72ec\u7ba1\u7406\uff0c\u8bf7\u6309\u540e\u7eed\u7cfb\u7edf\u63d0\u793a\u9009\u62e9\u3002"

    const/16 v6, 0xe

    invoke-direct {p0, v3, v6}, Lcn/syhx/tsmcompat/ConsentActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    const-string v3, "privacy_policy"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 60
    const-string v9, "user_agreement"

    invoke-virtual {v0, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 61
    const-string v9, "\u67e5\u770b\u667a\u80fd\u5361\u9690\u79c1\u653f\u7b56"

    invoke-direct {p0, v4, v9, v3}, Lcn/syhx/tsmcompat/ConsentActivity;->addLink(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v9, "\u67e5\u770b\u667a\u80fd\u5361\u7528\u6237\u534f\u8bae"

    invoke-direct {p0, v4, v9, v0}, Lcn/syhx/tsmcompat/ConsentActivity;->addLink(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    const-string v9, "\u517c\u5bb9\u7ec4\u4ef6\u4f5c\u8005\uff1a\u70c1\u4e91\u8f89\u971e"

    invoke-direct {p0, v9, v6}, Lcn/syhx/tsmcompat/ConsentActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v6

    .line 64
    invoke-direct {p0, v5}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v5}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v10

    invoke-virtual {v6, p1, v9, p1, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 65
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-direct {p0, v5}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v9

    invoke-virtual {v6, p1, v9, p1, p1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 69
    const-string v9, "\u4e0d\u540c\u610f\u5e76\u9000\u51fa"

    invoke-direct {p0, v9}, Lcn/syhx/tsmcompat/ConsentActivity;->button(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v9

    .line 70
    new-instance v10, Lcn/syhx/tsmcompat/ConsentActivity$$ExternalSyntheticLambda0;

    invoke-direct {v10, p0}, Lcn/syhx/tsmcompat/ConsentActivity$$ExternalSyntheticLambda0;-><init>(Lcn/syhx/tsmcompat/ConsentActivity;)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    const-string v10, "\u9605\u8bfb\u5e76\u540c\u610f"

    invoke-direct {p0, v10}, Lcn/syhx/tsmcompat/ConsentActivity;->button(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v10

    .line 72
    invoke-direct {p0, v3}, Lcn/syhx/tsmcompat/ConsentActivity;->validLink(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-direct {p0, v0}, Lcn/syhx/tsmcompat/ConsentActivity;->validLink(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v2, p1

    :goto_1
    invoke-virtual {v10, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 73
    new-instance v0, Lcn/syhx/tsmcompat/ConsentActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcn/syhx/tsmcompat/ConsentActivity$$ExternalSyntheticLambda1;-><init>(Lcn/syhx/tsmcompat/ConsentActivity;)V

    invoke-virtual {v10, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, p1, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 78
    invoke-direct {p0, v7}, Lcn/syhx/tsmcompat/ConsentActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, p1, p1, v3, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 79
    invoke-virtual {v6, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    invoke-virtual {v10}, Landroid/widget/Button;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "\u5e94\u7528\u672a\u63d0\u4f9b\u6709\u6548\u7684\u534f\u8bae\u94fe\u63a5\uff0c\u6682\u65e0\u6cd5\u7ee7\u7eed\u3002"

    invoke-direct {p0, p1, v5}, Lcn/syhx/tsmcompat/ConsentActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    :cond_2
    invoke-virtual {p0, v1}, Lcn/syhx/tsmcompat/ConsentActivity;->setContentView(Landroid/view/View;)V

    .line 84
    return-void

    .line 26
    :cond_3
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u62d2\u7edd\u672a\u53d7\u4fe1\u4efb\u7684\u8c03\u7528\u65b9: caller="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    invoke-virtual {p0}, Lcn/syhx/tsmcompat/ConsentActivity;->finish()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 28
    return-void

    .line 30
    :catch_0
    move-exception p1

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6821\u9a8c\u8c03\u7528\u65b9\u5931\u8d25: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    invoke-virtual {p0}, Lcn/syhx/tsmcompat/ConsentActivity;->finish()V

    .line 33
    return-void
.end method
