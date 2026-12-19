.class final Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType$TRIPLE_BOTTOM;
.super Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TRIPLE_BOTTOM"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/f;)V

    return-void
.end method


# virtual methods
.method public drawIcons(Landroid/graphics/Canvas;Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/drawable/Drawable;",
            ">;)V"
        }
    .end annotation

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "position"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "icons"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getCenterArea()F

    move-result v0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getChildIconSize()F

    move-result v1

    add-float/2addr v1, v0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getCenterMargin()F

    move-result v0

    add-float v4, v0, v1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getChildIconSize()F

    move-result v0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getStartMargin()F

    move-result v1

    const/4 v7, 0x2

    int-to-float v8, v7

    mul-float/2addr v1, v8

    add-float v5, v1, v0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getChildIconSize()F

    move-result v0

    float-to-int v6, v0

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->drawChild(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFI)V

    const/4 v0, 0x1

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getParentIconSize()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getChildIconSize()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v4, v0, v1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getStartMargin()F

    move-result v5

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getChildIconSize()F

    move-result v0

    float-to-int v6, v0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->drawChild(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFI)V

    invoke-interface {p3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    move-object v2, p3

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getCenterArea()F

    move-result v3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getChildIconSize()F

    move-result p3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getStartMargin()F

    move-result v0

    mul-float/2addr v0, v8

    add-float v4, v0, p3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->getChildIconSize()F

    move-result p2

    float-to-int v5, p2

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->drawChild(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFI)V

    return-void
.end method

.method public getBackgroundId(Z)I
    .locals 0

    if-eqz p1, :cond_0

    sget p0, Lcom/honeyspace/ui/common/R$drawable;->app_triple_dockside_bottom_adaptive:I

    goto :goto_0

    :cond_0
    sget p0, Lcom/honeyspace/ui/common/R$drawable;->app_pair3_theme_dockside_bottom:I

    :goto_0
    return p0
.end method

.method public getChildIconCount()I
    .locals 0

    const/4 p0, 0x3

    return p0
.end method
