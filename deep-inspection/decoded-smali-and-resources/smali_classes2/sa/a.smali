.class public final Lsa/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/touch/TouchController;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public A:J

.field public final e:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final h:Lcom/honeyspace/sdk/HoneyScreen;

.field public final i:Lum/a;

.field public final j:Lum/a;

.field public final k:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field public final l:Lta/d;

.field public final m:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final n:Ljava/lang/String;

.field public o:Z

.field public p:Z

.field public q:F

.field public r:Z

.field public final s:Landroid/util/SparseArray;

.field public t:I

.field public u:F

.field public v:Landroid/view/VelocityTracker;

.field public final w:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

.field public final x:Landroid/graphics/PointF;

.field public final y:Lmm/j;

.field public final z:Ljava/lang/StringBuffer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyScreen;Lra/u;Lra/u;Lcom/honeyspace/common/utils/AccessibilityUtils;Lta/d;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V
    .locals 1

    const-string v0, "honeyScreen"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lsa/a;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p3, p0, Lsa/a;->h:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object p4, p0, Lsa/a;->i:Lum/a;

    iput-object p5, p0, Lsa/a;->j:Lum/a;

    iput-object p6, p0, Lsa/a;->k:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iput-object p7, p0, Lsa/a;->l:Lta/d;

    iput-object p8, p0, Lsa/a;->m:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const-string p2, "AppscreenHomeTouchController"

    iput-object p2, p0, Lsa/a;->n:Ljava/lang/String;

    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, Lsa/a;->s:Landroid/util/SparseArray;

    new-instance p2, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    sget-object p3, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->Companion:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;->getVERTICAL()Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;

    move-result-object p3

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p4

    invoke-virtual {p4}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p4

    int-to-float p4, p4

    const/4 p5, 0x3

    invoke-direct {p2, p3, p5, p4}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;-><init>(Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;IF)V

    iput-object p2, p0, Lsa/a;->w:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lsa/a;->x:Landroid/graphics/PointF;

    const/16 p2, 0xb

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lsa/a;->y:Lmm/j;

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object p1, p0, Lsa/a;->z:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget v1, v0, Lsa/a;->u:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    if-eqz v1, :cond_2

    iget v4, v0, Lsa/a;->u:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_2

    move v10, v2

    goto :goto_1

    :cond_2
    move v10, v3

    :goto_1
    if-nez v1, :cond_4

    iget v1, v0, Lsa/a;->q:F

    const v4, 0x3ecccccd    # 0.4f

    cmpl-float v1, v1, v4

    if-lez v1, :cond_3

    goto :goto_2

    :cond_3
    move v1, v3

    goto :goto_3

    :cond_4
    :goto_2
    move v1, v2

    :goto_3
    iget-object v5, v0, Lsa/a;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-virtual/range {p0 .. p0}, Lsa/a;->c()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v6

    iget v7, v0, Lsa/a;->q:F

    const/4 v8, 0x1

    if-nez v1, :cond_6

    if-eqz p1, :cond_5

    goto :goto_4

    :cond_5
    move v9, v3

    goto :goto_5

    :cond_6
    :goto_4
    move v9, v2

    :goto_5
    const/4 v11, 0x0

    iget-boolean v12, v0, Lsa/a;->p:Z

    iget v4, v0, Lsa/a;->u:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    if-eqz v1, :cond_7

    if-nez v10, :cond_7

    int-to-float v1, v2

    iget v2, v0, Lsa/a;->q:F

    sub-float/2addr v1, v2

    goto :goto_6

    :cond_7
    iget v1, v0, Lsa/a;->q:F

    :goto_6
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v4, 0x3e4ccccd    # 0.2f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/16 v4, 0x4b0

    int-to-float v4, v4

    div-float/2addr v4, v2

    mul-float/2addr v4, v1

    float-to-long v1, v4

    const-wide/16 v13, 0x64

    invoke-static {v13, v14, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    iget v15, v0, Lsa/a;->u:F

    invoke-interface/range {v5 .. v15}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreenWithAnimation(Lcom/honeyspace/sdk/HoneyState;FZZZZZJF)V

    iget-boolean v1, v0, Lsa/a;->p:Z

    if-eqz v1, :cond_8

    const/4 v1, 0x3

    goto :goto_7

    :cond_8
    const/4 v1, 0x4

    :goto_7
    iget-object v2, v0, Lsa/a;->l:Lta/d;

    invoke-virtual {v2, v1}, Lta/d;->a(I)V

    iput-boolean v3, v0, Lsa/a;->o:Z

    return-void
.end method

.method public final b()Z
    .locals 2

    iget-object v0, p0, Lsa/a;->h:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lsa/a;->i:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lsa/a;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lsa/a;->j:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final c()Lcom/honeyspace/sdk/HoneyState;
    .locals 1

    iget-object v0, p0, Lsa/a;->m:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getFinderAccess()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->getInApps()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lsa/a;->p:Z

    if-nez p0, :cond_0

    sget-object p0, Lcom/honeyspace/sdk/FinderScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/FinderScreen$Normal;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    :goto_0
    return-object p0
.end method

.method public final clearTouchOperation()V
    .locals 1

    iget-object v0, p0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lsa/a;->a(Z)V

    const/4 v0, 0x0

    iput v0, p0, Lsa/a;->u:F

    iget-object v0, p0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lsa/a;->v:Landroid/view/VelocityTracker;

    :cond_1
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lsa/a;->n:Ljava/lang/String;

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

    iget-object p0, p0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onControllerInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    invoke-virtual/range {p0 .. p0}, Lsa/a;->b()Z

    move-result v3

    if-eqz v3, :cond_d

    sget-object v3, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {v3}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onControllerInterceptTouchEvent ev = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v5

    iput v5, v0, Lsa/a;->t:I

    iget-object v6, v0, Lsa/a;->x:Landroid/graphics/PointF;

    iget-object v7, v0, Lsa/a;->s:Landroid/util/SparseArray;

    iget-object v8, v0, Lsa/a;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v3, :cond_8

    const/4 v11, 0x2

    if-eq v3, v11, :cond_2

    const/4 v6, 0x5

    if-eq v3, v6, :cond_1

    return v2

    :cond_1
    iget-boolean v0, v0, Lsa/a;->o:Z

    if-nez v0, :cond_c

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getRawX(I)F

    move-result v3

    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result v1

    invoke-direct {v0, v3, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v7, v5, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    invoke-virtual {v7, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_7

    iget-boolean v3, v0, Lsa/a;->r:Z

    if-nez v3, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getRawX(I)F

    move-result v3

    iget v5, v0, Lsa/a;->t:I

    invoke-virtual {v7, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v5

    invoke-virtual {v1, v4}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result v4

    iget v5, v0, Lsa/a;->t:I

    invoke-virtual {v7, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v5

    invoke-virtual {v6, v3, v4}, Landroid/graphics/PointF;->set(FF)V

    iget-object v3, v0, Lsa/a;->w:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    const/4 v4, 0x0

    invoke-static {v3, v6, v9, v11, v4}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->shouldScrollStart$default(Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;Landroid/graphics/PointF;FILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    if-ne v4, v10, :cond_c

    invoke-virtual {v3, v6}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->isVerticalPositiveDirection(Landroid/graphics/PointF;)Z

    move-result v2

    iput-boolean v2, v0, Lsa/a;->p:Z

    iput-boolean v10, v0, Lsa/a;->o:Z

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lsa/a;->A:J

    iput v9, v0, Lsa/a;->u:F

    iget-object v2, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-nez v2, :cond_4

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    :cond_4
    iput-object v2, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->clear()V

    invoke-virtual {v2, v1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_5
    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/AppScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v2

    invoke-interface {v8, v2}, Lcom/honeyspace/sdk/HoneyScreenManager;->getScreen(Lcom/honeyspace/sdk/HoneyScreen$Name;)Lcom/honeyspace/sdk/HoneyScreen;

    move-result-object v2

    if-eqz v2, :cond_6

    sget-object v3, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    check-cast v2, Lcom/honeyspace/sdk/Honey;

    sget-object v4, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->CLOSE_ALL_APPS_SWIPE:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {v3, v2, v4}, Lcom/honeyspace/common/performance/JankWrapper;->begin(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    :cond_6
    invoke-virtual/range {p0 .. p1}, Lsa/a;->onControllerTouchEvent(Landroid/view/MotionEvent;)Z

    return v10

    :cond_7
    :goto_0
    return v2

    :cond_8
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iget-object v4, v0, Lsa/a;->y:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeInGesture()Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_9

    goto :goto_1

    :cond_9
    move v10, v2

    :goto_1
    iput-boolean v10, v0, Lsa/a;->r:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "canIntercept = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v3, v0, Lsa/a;->r:Z

    if-nez v3, :cond_a

    return v2

    :cond_a
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    invoke-interface {v8}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v4, v5, :cond_b

    if-nez v3, :cond_b

    invoke-interface {v8}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnGoingAnimationRunning()Z

    move-result v3

    if-nez v3, :cond_b

    const-string v3, "current is home, goto appscreen!"

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v10, v0, Lsa/a;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v11, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x1fa

    const/16 v22, 0x0

    invoke-static/range {v10 .. v22}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    :cond_b
    iget v0, v0, Lsa/a;->t:I

    new-instance v3, Landroid/graphics/PointF;

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-direct {v3, v4, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v7, v0, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    invoke-virtual {v6, v9, v9}, Landroid/graphics/PointF;->set(FF)V

    :cond_c
    :goto_2
    return v2

    :cond_d
    :goto_3
    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v3

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lsa/a;->b()Z

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "onControllerInterceptTouchEvent :: , QuickOptionUtil.isShowQuickOption = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", QuickOptionUtil.isDragging = "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", canInterceptTouch = "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2
.end method

.method public final onControllerTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_16

    invoke-virtual {v2}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v2

    if-nez v2, :cond_16

    iget-object v2, v0, Lsa/a;->k:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_7

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/view/MotionEvent;->setLocation(FF)V

    :cond_1
    iget-object v2, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    invoke-virtual {v2, v1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual {v2, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    iget v5, v0, Lsa/a;->t:I

    invoke-virtual {v2, v5}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v2

    iput v2, v0, Lsa/a;->u:F

    :cond_2
    iget-boolean v2, v0, Lsa/a;->p:Z

    const/high16 v5, -0x40800000    # -1.0f

    if-eqz v2, :cond_3

    iget v2, v0, Lsa/a;->u:F

    mul-float/2addr v2, v5

    iput v2, v0, Lsa/a;->u:F

    :cond_3
    const/4 v2, 0x0

    if-eqz v1, :cond_4

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_0

    :cond_4
    move-object v6, v2

    :goto_0
    if-nez v6, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-nez v7, :cond_6

    goto/16 :goto_6

    :cond_6
    :goto_1
    iget-object v7, v0, Lsa/a;->z:Ljava/lang/StringBuffer;

    if-nez v6, :cond_7

    goto/16 :goto_4

    :cond_7
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v9, :cond_d

    iget-object v2, v0, Lsa/a;->s:Landroid/util/SparseArray;

    iget v6, v0, Lsa/a;->t:I

    invoke-virtual {v2, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_8

    goto/16 :goto_7

    :cond_8
    iget v6, v0, Lsa/a;->t:I

    invoke-virtual {v2, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result v1

    sub-float/2addr v2, v1

    const/16 v1, 0x320

    int-to-float v1, v1

    div-float/2addr v2, v1

    iput v2, v0, Lsa/a;->q:F

    iget-boolean v1, v0, Lsa/a;->p:Z

    if-nez v1, :cond_9

    mul-float/2addr v2, v5

    iput v2, v0, Lsa/a;->q:F

    :cond_9
    iget v1, v0, Lsa/a;->q:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v5, v1, v2

    if-lez v5, :cond_a

    iput v2, v0, Lsa/a;->q:F

    goto :goto_2

    :cond_a
    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_b

    iput v2, v0, Lsa/a;->q:F

    :cond_b
    :goto_2
    invoke-virtual {v7}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    const/16 v2, 0x1388

    if-le v1, v2, :cond_c

    goto :goto_3

    :cond_c
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v1

    new-array v5, v9, [Ljava/lang/Object;

    iget v6, v0, Lsa/a;->q:F

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v5, v4

    iget-wide v10, v0, Lsa/a;->A:J

    sub-long v10, v1, v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v5, v3

    invoke-static {v5, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    const-string v5, "(%f, %d)-"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "format(format, *args)"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iput-wide v1, v0, Lsa/a;->A:J

    :goto_3
    iget-object v1, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_15

    iget-object v4, v0, Lsa/a;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-virtual/range {p0 .. p0}, Lsa/a;->c()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v5

    iget v6, v0, Lsa/a;->q:F

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget-boolean v11, v0, Lsa/a;->p:Z

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x1bc

    const/16 v16, 0x0

    invoke-static/range {v4 .. v16}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    goto :goto_6

    :cond_d
    :goto_4
    if-nez v6, :cond_e

    goto :goto_5

    :cond_e
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v3, :cond_11

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "Swipe Pos("

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v0, Lsa/a;->n:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ") : "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "End"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuffer;->setLength(I)V

    const-wide/16 v5, 0x0

    iput-wide v5, v0, Lsa/a;->A:J

    iget-object v1, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_f

    invoke-virtual {v0, v4}, Lsa/a;->a(Z)V

    :cond_f
    iget-object v1, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    :cond_10
    iput-object v2, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    goto :goto_6

    :cond_11
    :goto_5
    if-nez v6, :cond_12

    goto :goto_6

    :cond_12
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v5, 0x3

    if-ne v1, v5, :cond_15

    iget-object v1, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_13

    invoke-virtual {v0, v4}, Lsa/a;->a(Z)V

    :cond_13
    iget-object v1, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_14

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    :cond_14
    iput-object v2, v0, Lsa/a;->v:Landroid/view/VelocityTracker;

    :cond_15
    :goto_6
    move v4, v3

    :cond_16
    :goto_7
    return v4
.end method
