.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;,
        Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;,
        Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;,
        Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;,
        Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    if-eqz p0, :cond_0

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    if-nez p0, :cond_0

    const/4 p1, 0x1

    :cond_0
    invoke-static {}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->access$getInstance$cp()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    move-result-object p0

    if-nez p0, :cond_3

    sget-object p0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance p0, Lcom/honeyspace/ui/common/quickoption/TabletQuickOptionLayoutInfo;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/TabletQuickOptionLayoutInfo;-><init>()V

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->access$setInstance$cp(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p0

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    new-instance p0, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout;-><init>()V

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->access$setInstance$cp(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;)V

    goto :goto_0

    :cond_2
    new-instance p0, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo;-><init>()V

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->access$setInstance$cp(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;)V

    :cond_3
    :goto_0
    return-object p0
.end method

.method public final getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F
    .locals 0

    const-string p0, "res"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p3, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    int-to-float p0, p0

    int-to-float p1, p3

    div-float/2addr p0, p1

    int-to-float p1, p2

    mul-float/2addr p0, p1

    :goto_0
    return p0
.end method

.method public final updateInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    if-eqz p0, :cond_0

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    sget-object p1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p0, :cond_1

    new-instance p0, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout;-><init>()V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Lcom/honeyspace/ui/common/quickoption/TabletQuickOptionLayoutInfo;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/TabletQuickOptionLayoutInfo;-><init>()V

    goto :goto_1

    :cond_2
    new-instance p0, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo;-><init>()V

    :goto_1
    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->access$setInstance$cp(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;)V

    invoke-static {}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->access$getInstance$cp()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
