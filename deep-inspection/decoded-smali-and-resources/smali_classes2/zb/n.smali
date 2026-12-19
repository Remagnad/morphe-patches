.class public final Lzb/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/touch/TouchController;
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final h:Lcom/honeyspace/sdk/HoneyScreen;

.field public final i:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field public final j:Lcom/honeyspace/sdk/HoneySharedData;

.field public final k:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

.field public final l:Lum/a;

.field public final m:Ljava/lang/String;

.field public final n:Landroid/view/ScaleGestureDetector;

.field public o:F

.field public p:Z

.field public q:Lcom/honeyspace/sdk/HomeScreen;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/pagereorder/PageReorder;Lr9/b;)V
    .locals 1

    const-string v0, "honeyScreenManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pageReorder"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lzb/n;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p3, p0, Lzb/n;->h:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object p4, p0, Lzb/n;->i:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iput-object p5, p0, Lzb/n;->j:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p6, p0, Lzb/n;->k:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iput-object p7, p0, Lzb/n;->l:Lum/a;

    const-string p2, "PageEditTouchController"

    iput-object p2, p0, Lzb/n;->m:Ljava/lang/String;

    sget-object p2, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    iput-object p2, p0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    new-instance p2, Landroid/view/ScaleGestureDetector;

    invoke-direct {p2, p1, p0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lzb/n;->n:Landroid/view/ScaleGestureDetector;

    const/4 p0, 0x0

    invoke-virtual {p2, p0}, Landroid/view/ScaleGestureDetector;->setQuickScaleEnabled(Z)V

    invoke-virtual {p2, p0}, Landroid/view/ScaleGestureDetector;->setStylusScaleEnabled(Z)V

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 2

    iget-object v0, p0, Lzb/n;->h:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-nez v0, :cond_1

    iget-object p0, p0, Lzb/n;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public final clearTouchOperation()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;->clearTouchOperation(Lcom/honeyspace/ui/common/touch/TouchController;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lzb/n;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final isScrollableItemTouch(Landroid/graphics/PointF;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;->isScrollableItemTouch(Lcom/honeyspace/ui/common/touch/TouchController;Landroid/graphics/PointF;)Z

    move-result p0

    return p0
.end method

.method public final isTouchOperation()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;->isTouchOperation(Lcom/honeyspace/ui/common/touch/TouchController;)Z

    move-result p0

    return p0
.end method

.method public final onControllerInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lzb/n;->a()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lzb/n;->j:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "HomeDataLoading"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_4

    iget-object v0, p0, Lzb/n;->k:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isActiveTouchEvent()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedSpringAnimation()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lzb/n;->n:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onControllerInterceptTouchEvent, isInProgress = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_3

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    :cond_3
    invoke-virtual {v0}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result p0

    return p0

    :cond_4
    :goto_2
    return v2
.end method

.method public final onControllerTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lzb/n;->i:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lzb/n;->a()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lzb/n;->j:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "HomeDataLoading"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lzb/n;->n:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onControllerTouchEvent, isInProgress = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_2

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    :cond_2
    :goto_1
    return v2
.end method

.method public final onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 20

    move-object/from16 v0, p0

    const-string v1, "detector"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onScale to "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v1, v0, Lzb/n;->o:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v3

    mul-float/2addr v3, v1

    iput v3, v0, Lzb/n;->o:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v1

    const/4 v4, 0x0

    if-lez v3, :cond_0

    iget-object v3, v0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    sget-object v5, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    :cond_0
    iget v3, v0, Lzb/n;->o:F

    cmpg-float v3, v3, v1

    if-gez v3, :cond_2

    iget-object v3, v0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    sget-object v5, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    iput v1, v0, Lzb/n;->o:F

    return v4

    :cond_2
    iget-object v1, v0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v5, 0x1

    if-eqz v1, :cond_3

    iget v1, v0, Lzb/n;->o:F

    goto :goto_0

    :cond_3
    int-to-float v1, v5

    iget v6, v0, Lzb/n;->o:F

    div-float/2addr v1, v6

    :goto_0
    int-to-float v6, v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v7

    sub-float v7, v6, v7

    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getTimeDelta()J

    move-result-wide v8

    long-to-float v2, v8

    div-float/2addr v7, v2

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v8, 0x3a83126f    # 0.001f

    cmpl-float v2, v2, v8

    if-ltz v2, :cond_5

    const/4 v2, 0x0

    cmpl-float v2, v7, v2

    if-lez v2, :cond_4

    goto :goto_1

    :cond_4
    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    :goto_1
    iget-object v2, v0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    invoke-static {v3, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    goto :goto_2

    :cond_5
    const v2, 0x3f266666    # 0.65f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_6

    move v4, v5

    :cond_6
    :goto_2
    iput-boolean v4, v0, Lzb/n;->p:Z

    iget-object v7, v0, Lzb/n;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object v8, v0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    sub-float v9, v6, v1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x17c

    const/16 v19, 0x0

    invoke-static/range {v7 .. v19}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    return v5
.end method

.method public final onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 4

    const-string v0, "detector"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "onScaleBegin"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lzb/n;->h:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return v2

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lzb/n;->o:F

    iput-boolean v2, p0, Lzb/n;->p:Z

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    iput-object v1, p0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    sget-object p1, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->OPEN_ALL_APPS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/performance/JankWrapper;->cancel(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public final onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 17

    move-object/from16 v0, p0

    const-string v1, "detector"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onScaleEnd"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v1, v0, Lzb/n;->o:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v2

    mul-float/2addr v2, v1

    iput v2, v0, Lzb/n;->o:F

    iget-object v1, v0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    iget v1, v0, Lzb/n;->o:F

    goto :goto_0

    :cond_0
    int-to-float v1, v3

    iget v4, v0, Lzb/n;->o:F

    div-float/2addr v1, v4

    :goto_0
    const/4 v4, 0x0

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v4, v0, Lzb/n;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object v5, v0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    int-to-float v6, v3

    sub-float/2addr v6, v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-boolean v1, v0, Lzb/n;->p:Z

    xor-int/lit8 v9, v1, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x1ec

    const/16 v16, 0x0

    invoke-static/range {v4 .. v16}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    iget-object v1, v0, Lzb/n;->q:Lcom/honeyspace/sdk/HomeScreen;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-boolean v1, v0, Lzb/n;->p:Z

    if-eqz v1, :cond_1

    iget-object v0, v0, Lzb/n;->l:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_1
    return-void
.end method
