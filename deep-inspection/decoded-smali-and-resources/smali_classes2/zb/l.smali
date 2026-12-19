.class public final Lzb/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/touch/TouchController;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:Lmm/j;

.field public final B:Z

.field public final C:Lmm/j;

.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/sdk/HoneySharedData;

.field public final i:Lcom/honeyspace/sdk/HoneyScreen;

.field public final j:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final k:Lvb/a;

.field public final l:Lvb/h;

.field public final m:Lum/c;

.field public final n:Lcom/honeyspace/ui/common/SPayHandler;

.field public final o:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field public final p:Lum/a;

.field public final q:Lcom/honeyspace/sdk/NavigationModeSource;

.field public final r:Lcom/honeyspace/common/utils/NavigationSizeSource;

.field public final s:Ljava/lang/String;

.field public final t:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

.field public u:Lvb/d;

.field public v:Landroid/graphics/PointF;

.field public w:Z

.field public final x:Lmm/j;

.field public y:Ljava/lang/String;

.field public final z:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyScreenManager;Lvb/a;Lvb/h;Lxb/g0;Lcom/honeyspace/ui/common/SPayHandler;Lcom/honeyspace/common/utils/AccessibilityUtils;Lxb/j0;Lcom/honeyspace/sdk/NavigationModeSource;Lcom/honeyspace/common/utils/NavigationSizeSource;)V
    .locals 1

    const-string v0, "honeyPotScope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pageOverlayMover"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sPayHandler"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzb/l;->e:Landroid/content/Context;

    iput-object p4, p0, Lzb/l;->h:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p5, p0, Lzb/l;->i:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object p6, p0, Lzb/l;->j:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p7, p0, Lzb/l;->k:Lvb/a;

    iput-object p8, p0, Lzb/l;->l:Lvb/h;

    iput-object p9, p0, Lzb/l;->m:Lum/c;

    iput-object p10, p0, Lzb/l;->n:Lcom/honeyspace/ui/common/SPayHandler;

    iput-object p11, p0, Lzb/l;->o:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iput-object p12, p0, Lzb/l;->p:Lum/a;

    iput-object p13, p0, Lzb/l;->q:Lcom/honeyspace/sdk/NavigationModeSource;

    iput-object p14, p0, Lzb/l;->r:Lcom/honeyspace/common/utils/NavigationSizeSource;

    const-string p4, "MinusOnePageController"

    iput-object p4, p0, Lzb/l;->s:Ljava/lang/String;

    new-instance p4, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    sget-object p5, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->Companion:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;

    invoke-virtual {p5}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;->getHORIZONTAL()Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;

    move-result-object p5

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p6

    invoke-virtual {p6}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p6

    int-to-float p6, p6

    const/4 p7, 0x3

    invoke-direct {p4, p5, p7, p6}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;-><init>(Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;IF)V

    iput-object p4, p0, Lzb/l;->t:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    new-instance p4, Lzb/k;

    const/4 p5, 0x2

    invoke-direct {p4, p0, p5}, Lzb/k;-><init>(Lzb/l;I)V

    invoke-static {p4}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p4

    iput-object p4, p0, Lzb/l;->x:Lmm/j;

    invoke-virtual {p0}, Lzb/l;->a()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p4

    invoke-interface {p4}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPageContents()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p4

    invoke-interface {p4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    iput-object p4, p0, Lzb/l;->y:Ljava/lang/String;

    new-instance p4, Lzb/k;

    invoke-direct {p4, p0, p7}, Lzb/k;-><init>(Lzb/l;I)V

    invoke-static {p4}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p4

    iput-object p4, p0, Lzb/l;->z:Lmm/j;

    new-instance p4, Lzb/k;

    const/4 p5, 0x0

    invoke-direct {p4, p0, p5}, Lzb/k;-><init>(Lzb/l;I)V

    invoke-static {p4}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p4

    iput-object p4, p0, Lzb/l;->A:Lmm/j;

    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p1

    const/4 p4, 0x1

    if-ne p1, p4, :cond_0

    move p5, p4

    :cond_0
    iput-boolean p5, p0, Lzb/l;->B:Z

    new-instance p1, Lzb/k;

    invoke-direct {p1, p0, p4}, Lzb/k;-><init>(Lzb/l;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lzb/l;->C:Lmm/j;

    iget-object p1, p0, Lzb/l;->y:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lzb/l;->c(Ljava/lang/String;)V

    invoke-virtual {p0}, Lzb/l;->d()V

    const/4 p7, 0x0

    new-instance p8, Lzb/h;

    const/4 p1, 0x0

    invoke-direct {p8, p0, p1}, Lzb/h;-><init>(Lzb/l;Lkotlin/coroutines/Continuation;)V

    const/4 p9, 0x2

    const/4 p10, 0x0

    move-object p5, p2

    move-object p6, p3

    invoke-static/range {p5 .. p10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lzb/l;->a()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p5

    invoke-interface {p5}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPageContents()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p5

    invoke-static {p5, p4}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object p5

    new-instance p6, Lzb/i;

    invoke-direct {p6, p0, p1}, Lzb/i;-><init>(Lzb/l;Lkotlin/coroutines/Continuation;)V

    invoke-static {p5, p6}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p5

    invoke-static {p5, p3}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p5

    invoke-static {p5, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lzb/l;->a()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p5

    invoke-interface {p5}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p5

    invoke-static {p5, p4}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object p4

    new-instance p5, Lzb/j;

    invoke-direct {p5, p0, p1}, Lzb/j;-><init>(Lzb/l;Lkotlin/coroutines/Continuation;)V

    invoke-static {p4, p5}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p3}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lzb/l;->x:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method public final b()Z
    .locals 3

    invoke-virtual {p0}, Lzb/l;->a()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPageContents()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v1, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    iget-object v2, p0, Lzb/l;->e:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/ui/common/util/PackageUtils;->isAppEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p0, p0, Lzb/l;->y:Ljava/lang/String;

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final c(Ljava/lang/String;)V
    .locals 3

    const-string v0, "com.google.android.googlequicksearchbox"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_GOOGLE_DISCOVER()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v2

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    iput-object p1, p0, Lzb/l;->y:Ljava/lang/String;

    sget-object v2, Lmm/n;->a:Lmm/n;

    :cond_2
    if-nez v2, :cond_3

    const-string p1, "com.samsung.android.app.spage"

    iput-object p1, p0, Lzb/l;->y:Ljava/lang/String;

    :cond_3
    return-void
.end method

.method public final clearTouchOperation()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;->clearTouchOperation(Lcom/honeyspace/ui/common/touch/TouchController;)V

    return-void
.end method

.method public final d()V
    .locals 4

    iget-object v0, p0, Lzb/l;->y:Ljava/lang/String;

    const-string v1, "com.google.android.googlequicksearchbox"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lzb/l;->k:Lvb/a;

    if-eqz v0, :cond_1

    new-instance v1, Lvb/c;

    iget-object v2, p0, Lzb/l;->e:Landroid/content/Context;

    iget-object v3, p0, Lzb/l;->n:Lcom/honeyspace/ui/common/SPayHandler;

    invoke-direct {v1, v2, v0, v3}, Lvb/c;-><init>(Landroid/content/Context;Lvb/a;Lcom/honeyspace/ui/common/SPayHandler;)V

    iput-object v1, p0, Lzb/l;->u:Lvb/d;

    goto :goto_0

    :cond_0
    const-string v1, "com.samsung.android.app.spage"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lzb/l;->l:Lvb/h;

    iput-object v0, p0, Lzb/l;->u:Lvb/d;

    :cond_1
    :goto_0
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lzb/l;->s:Ljava/lang/String;

    return-object p0
.end method

.method public final isScrollableItemTouch(Landroid/graphics/PointF;)Z
    .locals 1

    const-string v0, "pointF"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lzb/l;->m:Lum/c;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isTouchOperation()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;->isTouchOperation(Lcom/honeyspace/ui/common/touch/TouchController;)Z

    move-result p0

    return p0
.end method

.method public final onControllerInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    const/4 v0, 0x0

    if-eqz p1, :cond_11

    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v2

    if-nez v2, :cond_11

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v1

    if-nez v1, :cond_11

    iget-object v1, p0, Lzb/l;->j:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v1

    if-nez v1, :cond_11

    iget-object v1, p0, Lzb/l;->z:Lmm/j;

    iget-object v2, p0, Lzb/l;->i:Lcom/honeyspace/sdk/HoneyScreen;

    const/4 v3, 0x1

    iget-object v4, p0, Lzb/l;->q:Lcom/honeyspace/sdk/NavigationModeSource;

    if-eqz v4, :cond_1

    iget-object v5, p0, Lzb/l;->r:Lcom/honeyspace/common/utils/NavigationSizeSource;

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Lcom/honeyspace/sdk/NavigationModeSource;->getMode()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    sget-object v6, Lcom/honeyspace/sdk/NaviMode;->THREE_BUTTON:Lcom/honeyspace/sdk/NaviMode;

    if-eq v4, v6, :cond_1

    invoke-virtual {v5}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getInfo()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v5}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Point;->y:I

    sub-int/2addr v5, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_1

    move v4, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v0

    :goto_1
    if-eqz v4, :cond_2

    goto/16 :goto_9

    :cond_2
    new-instance v4, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v5

    if-eqz v5, :cond_b

    const/4 v1, 0x2

    if-eq v5, v1, :cond_3

    goto/16 :goto_4

    :cond_3
    iget-object v5, p0, Lzb/l;->v:Landroid/graphics/PointF;

    if-nez v5, :cond_4

    iput-object v4, p0, Lzb/l;->v:Landroid/graphics/PointF;

    :cond_4
    iget v5, v4, Landroid/graphics/PointF;->x:F

    iget-object v6, p0, Lzb/l;->v:Landroid/graphics/PointF;

    const/4 v7, 0x0

    const-string v8, "touchDownCoordinate"

    if-eqz v6, :cond_a

    iget v6, v6, Landroid/graphics/PointF;->x:F

    sub-float/2addr v5, v6

    iget-boolean v6, p0, Lzb/l;->B:Z

    if-eqz v6, :cond_5

    const/4 v6, -0x1

    goto :goto_2

    :cond_5
    move v6, v3

    :goto_2
    int-to-float v6, v6

    mul-float/2addr v5, v6

    iget-boolean v6, p0, Lzb/l;->w:Z

    if-eqz v6, :cond_9

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v6

    sget-object v9, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v6, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v2

    invoke-static {v2, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    move v2, v3

    goto :goto_3

    :cond_6
    move v2, v0

    :goto_3
    if-eqz v2, :cond_9

    iget-object v2, p0, Lzb/l;->v:Landroid/graphics/PointF;

    if-eqz v2, :cond_8

    new-instance v6, Landroid/graphics/PointF;

    iget v8, v4, Landroid/graphics/PointF;->x:F

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-direct {v6, v8, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iget v4, v2, Landroid/graphics/PointF;->x:F

    neg-float v4, v4

    iget v2, v2, Landroid/graphics/PointF;->y:F

    neg-float v2, v2

    invoke-virtual {v6, v4, v2}, Landroid/graphics/PointF;->offset(FF)V

    iget-object v2, p0, Lzb/l;->t:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    const/4 v4, 0x0

    invoke-static {v2, v6, v4, v1, v7}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->shouldScrollStart$default(Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;Landroid/graphics/PointF;FILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    cmpl-float v1, v5, v4

    if-lez v1, :cond_9

    new-instance v1, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-direct {v1, v2, p1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p0, v1}, Lzb/l;->isScrollableItemTouch(Landroid/graphics/PointF;)Z

    move-result p1

    if-nez p1, :cond_9

    iget-object p0, p0, Lzb/l;->u:Lvb/d;

    if-eqz p0, :cond_7

    invoke-interface {p0}, Lvb/d;->g()V

    return v3

    :cond_7
    const-string p0, "minusOnePageMover"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_8
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_9
    :goto_4
    return v0

    :cond_a
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_b
    iput-object v4, p0, Lzb/l;->v:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeInGesture()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_c

    return v0

    :cond_c
    invoke-virtual {p0}, Lzb/l;->a()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_10

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p1

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    move p1, v3

    goto :goto_5

    :cond_d
    move p1, v0

    :goto_5
    if-eqz p1, :cond_10

    iget-object p1, p0, Lzb/l;->h:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "GetWorkspaceLayoutParameter"

    invoke-static {p1, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    if-eqz v2, :cond_e

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    if-eqz v2, :cond_e

    const-string v4, "workspaceCurrentPage"

    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_e

    move v2, v3

    goto :goto_6

    :cond_e
    move v2, v0

    :goto_6
    if-eqz v2, :cond_10

    invoke-static {p1, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    if-eqz p1, :cond_f

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    if-eqz p1, :cond_f

    const-string v1, "workspacePageScrolling"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_f

    move p1, v3

    goto :goto_7

    :cond_f
    move p1, v0

    :goto_7
    if-eqz p1, :cond_10

    iget-object p1, p0, Lzb/l;->p:Lum/a;

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_10

    goto :goto_8

    :cond_10
    move v3, v0

    :goto_8
    iput-boolean v3, p0, Lzb/l;->w:Z

    :cond_11
    :goto_9
    return v0
.end method

.method public final onControllerTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    if-eqz p1, :cond_5

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lzb/l;->o:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lzb/l;->v:Landroid/graphics/PointF;

    if-nez v0, :cond_1

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lzb/l;->v:Landroid/graphics/PointF;

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget-object v1, p0, Lzb/l;->v:Landroid/graphics/PointF;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iget-boolean v1, p0, Lzb/l;->B:Z

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    :goto_0
    mul-int/2addr v0, v1

    iget-object p0, p0, Lzb/l;->u:Lvb/d;

    if-eqz p0, :cond_3

    invoke-interface {p0, p1, v0}, Lvb/d;->a(Landroid/view/MotionEvent;I)Z

    move-result p0

    return p0

    :cond_3
    const-string p0, "minusOnePageMover"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    const-string p0, "touchDownCoordinate"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    :goto_1
    const/4 p0, 0x0

    return p0
.end method
