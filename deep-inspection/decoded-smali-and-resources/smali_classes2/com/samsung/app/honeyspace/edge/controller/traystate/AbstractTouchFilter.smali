.class public abstract Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field protected static CONST_X_SLOP:I = 0x0

.field protected static CONST_Y_SLOP:I = 0x0

.field protected static final DEBUG:Z

.field protected static final OVER_DRAG_X_COEFFI:F = 0.05f

.field protected static final OVER_THREASHOLD_DEGREE:F = 15.0f

.field protected static final OVER_THREASHOLD_PROGRESS:F = 0.7f

.field protected static final TAG:Ljava/lang/String; = "Edge.AbstractTouchFilter"

.field protected static final UNDER_THREASHOLD_DEGREE:F = 9.0f


# instance fields
.field protected final mContext:Landroid/content/Context;

.field protected mIsOverStartThreshold:Z

.field protected mIsUseBaseTranslationX:Z

.field private mIsValidEvent:Z

.field protected mMaxProgress:F

.field protected mPrevBlurBasePosition:Landroid/graphics/PointF;

.field protected final mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

.field protected mStartPosition:Landroid/graphics/PointF;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->DEBUG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mIsValidEvent:Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mIsUseBaseTranslationX:Z

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object p1

    invoke-virtual {p1}, Lhk/f;->a()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070216

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    sput p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->CONST_Y_SLOP:I

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->getTranslationX()I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    sput p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->CONST_X_SLOP:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mMaxProgress:F

    return-void
.end method

.method private setProgress(Landroid/view/MotionEvent;F)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mPrevBlurBasePosition:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x40a00000    # 5.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateBlurAlpha(F)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mPrevBlurBasePosition:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Landroid/graphics/PointF;->x:F

    :cond_0
    return-void
.end method

.method private setTranslationX(F)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationX(F)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationX(F)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method


# virtual methods
.method public getTranslationX()I
    .locals 1

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mIsUseBaseTranslationX:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    invoke-virtual {v0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lhk/j;->g(Landroid/content/Context;)I

    move-result p0

    add-int/2addr p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public abstract isOverDrag(F)Z
.end method

.method public isOverThreshold(ZFFFF)Z
    .locals 7

    const/4 v0, 0x0

    const-string v1, "Edge.AbstractTouchFilter"

    const v2, 0x3f333333    # 0.7f

    if-nez p1, :cond_2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    float-to-double v3, p2

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p2

    float-to-double v5, p2

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    sget-boolean p2, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->DEBUG:Z

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v5, "degree="

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v5, ",directDx="

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, ", mMaxProgress="

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mMaxProgress:F

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, ",dy="

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget p2, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->CONST_X_SLOP:I

    int-to-float p2, p2

    cmpl-float p2, p4, p2

    if-lez p2, :cond_1

    const-wide/high16 v5, 0x402e000000000000L    # 15.0

    cmpl-double p2, v3, v5

    if-lez p2, :cond_1

    iget p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mMaxProgress:F

    mul-float/2addr p2, v2

    cmpg-float p2, p2, p5

    if-gtz p2, :cond_1

    const/4 p0, 0x1

    move p1, p0

    goto :goto_0

    :cond_1
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p2

    sget p3, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->CONST_Y_SLOP:I

    int-to-float p3, p3

    cmpl-float p2, p2, p3

    if-lez p2, :cond_4

    const-wide/high16 p2, 0x4022000000000000L    # 9.0

    cmpg-double p2, v3, p2

    if-gez p2, :cond_4

    iget-boolean p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mIsOverStartThreshold:Z

    if-nez p2, :cond_4

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setValidEvent(Z)V

    goto :goto_0

    :cond_2
    sget-boolean p2, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->DEBUG:Z

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "progress="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p3, ",mMaxProgress="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mMaxProgress:F

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mMaxProgress:F

    mul-float/2addr p0, v2

    cmpl-float p0, p0, p5

    if-lez p0, :cond_4

    move p1, v0

    :cond_4
    :goto_0
    return p1
.end method

.method public isValidEvent()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mIsValidEvent:Z

    return p0
.end method

.method public abstract onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
.end method

.method public abstract onMove(Landroid/view/MotionEvent;Z)Z
.end method

.method public progressView(Landroid/view/MotionEvent;FF)V
    .locals 0

    invoke-direct {p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setTranslationX(F)V

    iget-boolean p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mIsOverStartThreshold:Z

    if-eqz p2, :cond_0

    invoke-direct {p0, p1, p3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->setProgress(Landroid/view/MotionEvent;F)V

    :cond_0
    return-void
.end method

.method public setIsOverStartThreshold(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mIsOverStartThreshold:Z

    return-void
.end method

.method public setPrevBlurBasePosition(Landroid/graphics/PointF;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mPrevBlurBasePosition:Landroid/graphics/PointF;

    return-void
.end method

.method public setStartPosition(Landroid/graphics/PointF;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mStartPosition:Landroid/graphics/PointF;

    return-void
.end method

.method public setUseTranslationX(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mIsUseBaseTranslationX:Z

    return-void
.end method

.method public setValidEvent(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->mIsValidEvent:Z

    return-void
.end method
