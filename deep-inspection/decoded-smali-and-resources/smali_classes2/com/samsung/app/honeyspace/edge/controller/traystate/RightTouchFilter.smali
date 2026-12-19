.class public Lcom/samsung/app/honeyspace/edge/controller/traystate/RightTouchFilter;
.super Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    return-void
.end method


# virtual methods
.method public isOverDrag(F)Z
    .locals 0

    const/4 p0, 0x0

    cmpg-float p0, p1, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    sub-float/2addr p0, p1

    const/4 p1, 0x0

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    sget p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->CONST_X_SLOP:I

    int-to-float p1, p1

    const/high16 p2, 0x40800000    # 4.0f

    div-float/2addr p1, p2

    cmpl-float p0, p0, p1

    if-lez p0, :cond_0

    const/high16 p0, -0x3b860000    # -1000.0f

    cmpg-float p0, p3, p0

    if-gez p0, :cond_0

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p1, p2

    cmpg-float p0, p0, p1

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onMove(Landroid/view/MotionEvent;Z)Z
    .locals 8

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->isValidEvent()Z

    move-result v0

    if-nez v0, :cond_0

    return p2

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mStartPosition:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    sub-float v4, v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mStartPosition:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    sub-float v5, v0, v1

    const/4 v0, 0x0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->getTranslationX()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v6

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/RightTouchFilter;->isOverDrag(F)Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, v1

    :cond_1
    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/RightTouchFilter;->isOverDrag(F)Z

    move-result v1

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mIsUseBaseTranslationX:Z

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->getTranslationX()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTranslationX()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->getTranslationX()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    goto :goto_1

    :cond_3
    :goto_0
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_1
    move v7, v1

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mMaxProgress:F

    invoke-static {v1, v7}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mMaxProgress:F

    invoke-virtual {p0, p1, v0, v7}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->progressView(Landroid/view/MotionEvent;FF)V

    move-object v2, p0

    move v3, p2

    invoke-virtual/range {v2 .. v7}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->isOverThreshold(ZFFFF)Z

    move-result p0

    return p0
.end method
