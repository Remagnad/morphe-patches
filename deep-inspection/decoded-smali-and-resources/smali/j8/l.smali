.class public abstract Lj8/l;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:Ljava/util/List;

.field public static b:Ljava/util/List;


# direct methods
.method public static a(Landroid/content/Context;)Ljava/util/List;
    .locals 7

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    const-string v2, "<set-?>"

    if-eqz v1, :cond_0

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableMainAppsGridList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lj8/l;->b:Ljava/util/List;

    goto :goto_3

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p0}, Lj8/l;->c(Landroid/content/Context;)D

    move-result-wide v0

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    cmpg-double p0, v0, v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-gez p0, :cond_1

    move p0, v5

    goto :goto_0

    :cond_1
    move p0, v6

    :goto_0
    if-eqz p0, :cond_2

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getSmallTabletGridList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lj8/l;->b:Ljava/util/List;

    goto :goto_3

    :cond_2
    cmpl-double p0, v0, v3

    const-wide/high16 v3, 0x402c000000000000L    # 14.0

    if-ltz p0, :cond_3

    cmpg-double p0, v0, v3

    if-gez p0, :cond_3

    move p0, v5

    goto :goto_1

    :cond_3
    move p0, v6

    :goto_1
    if-eqz p0, :cond_4

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getMediumTabletGridList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lj8/l;->b:Ljava/util/List;

    goto :goto_3

    :cond_4
    cmpl-double p0, v0, v3

    if-ltz p0, :cond_5

    goto :goto_2

    :cond_5
    move v5, v6

    :goto_2
    if-eqz v5, :cond_7

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getLargeTabletGridList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lj8/l;->b:Ljava/util/List;

    goto :goto_3

    :cond_6
    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getPhoneGridList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lj8/l;->b:Ljava/util/List;

    :cond_7
    :goto_3
    sget-object p0, Lj8/l;->b:Ljava/util/List;

    if-eqz p0, :cond_8

    return-object p0

    :cond_8
    const-string p0, "appsSupportedGridList"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static b(Landroid/content/Context;)Ljava/util/List;
    .locals 7

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    const-string v2, "<set-?>"

    if-eqz v1, :cond_0

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableMainHomeGridList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lj8/l;->a:Ljava/util/List;

    goto :goto_3

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p0}, Lj8/l;->c(Landroid/content/Context;)D

    move-result-wide v0

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    cmpg-double p0, v0, v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-gez p0, :cond_1

    move p0, v5

    goto :goto_0

    :cond_1
    move p0, v6

    :goto_0
    if-eqz p0, :cond_2

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getSmallTabletGridList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lj8/l;->a:Ljava/util/List;

    goto :goto_3

    :cond_2
    cmpl-double p0, v0, v3

    const-wide/high16 v3, 0x402c000000000000L    # 14.0

    if-ltz p0, :cond_3

    cmpg-double p0, v0, v3

    if-gez p0, :cond_3

    move p0, v5

    goto :goto_1

    :cond_3
    move p0, v6

    :goto_1
    if-eqz p0, :cond_4

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getMediumTabletGridList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lj8/l;->a:Ljava/util/List;

    goto :goto_3

    :cond_4
    cmpl-double p0, v0, v3

    if-ltz p0, :cond_5

    goto :goto_2

    :cond_5
    move v5, v6

    :goto_2
    if-eqz v5, :cond_7

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getLargeTabletGridList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lj8/l;->a:Ljava/util/List;

    goto :goto_3

    :cond_6
    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getPhoneGridList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lj8/l;->a:Ljava/util/List;

    :cond_7
    :goto_3
    sget-object p0, Lj8/l;->a:Ljava/util/List;

    if-eqz p0, :cond_8

    return-object p0

    :cond_8
    const-string p0, "homeSupportedGridList"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static c(Landroid/content/Context;)D
    .locals 7

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/WindowManager;

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    :try_start_0
    invoke-virtual {p0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v3

    int-to-float v3, v3

    iget v4, v0, Landroid/util/DisplayMetrics;->xdpi:F

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    invoke-virtual {p0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result p0

    int-to-float p0, p0

    iget v5, v0, Landroid/util/DisplayMetrics;->ydpi:F

    div-float/2addr p0, v5

    float-to-double v5, p0

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iget p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    iget v3, v0, Landroid/util/DisplayMetrics;->xdpi:F

    div-float/2addr p0, v3

    float-to-double v3, p0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    iget p0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p0, p0

    iget v0, v0, Landroid/util/DisplayMetrics;->ydpi:F

    div-float/2addr p0, v0

    float-to-double v5, p0

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    :goto_0
    add-double/2addr v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method
