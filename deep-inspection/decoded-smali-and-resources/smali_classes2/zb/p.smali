.class public final Lzb/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/touch/TouchController;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final i:Lcom/honeyspace/sdk/HoneyScreen;

.field public final j:Lcom/honeyspace/sdk/HoneyWindowController;

.field public final k:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

.field public final l:Lum/c;

.field public final m:Lum/a;

.field public final n:Lum/a;

.field public final o:Ljava/lang/String;

.field public p:Z

.field public q:I

.field public final r:Landroid/util/SparseArray;

.field public final s:Landroid/graphics/PointF;

.field public final t:Lmm/j;

.field public final u:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

.field public final v:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyWindowController;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Lxb/g0;Lxb/j0;Lxb/n;)V
    .locals 1

    const-string v0, "honeyScreenManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyWindowController"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzb/p;->e:Landroid/content/Context;

    iput-object p2, p0, Lzb/p;->h:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p3, p0, Lzb/p;->i:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object p4, p0, Lzb/p;->j:Lcom/honeyspace/sdk/HoneyWindowController;

    iput-object p5, p0, Lzb/p;->k:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    iput-object p6, p0, Lzb/p;->l:Lum/c;

    iput-object p7, p0, Lzb/p;->m:Lum/a;

    iput-object p8, p0, Lzb/p;->n:Lum/a;

    const-string p2, "StatusBarTouchController"

    iput-object p2, p0, Lzb/p;->o:Ljava/lang/String;

    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, Lzb/p;->r:Landroid/util/SparseArray;

    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lzb/p;->s:Landroid/graphics/PointF;

    new-instance p2, Lzb/o;

    const/4 p3, 0x1

    invoke-direct {p2, p0, p3}, Lzb/o;-><init>(Lzb/p;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lzb/p;->t:Lmm/j;

    new-instance p2, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    sget-object p3, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->Companion:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;->getVERTICAL()Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;

    move-result-object p3

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    const/4 p4, 0x2

    int-to-float p5, p4

    mul-float/2addr p1, p5

    invoke-direct {p2, p3, p4, p1}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;-><init>(Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;IF)V

    iput-object p2, p0, Lzb/p;->u:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    new-instance p1, Lzb/o;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lzb/o;-><init>(Lzb/p;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lzb/p;->v:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 12

    iget-object v0, p0, Lzb/p;->t:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getShowNotificationPanel()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lzb/p;->k:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {v2}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->isActive()Z

    move-result v3

    iget-object v4, p0, Lzb/p;->h:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v5

    iget-object v6, p0, Lzb/p;->i:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v6}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v7

    iget-object v8, p0, Lzb/p;->m:Lum/a;

    invoke-interface {v8}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "canInterceptTouch showNotificationPanel : "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " systemUiProxy.isActive() = "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " honeyScreenManager.currentHoneyScreen : "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " honeyScreen.currentHoneyState : "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " isChildScrolling.invoke() : "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    sget-object v1, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne p0, v1, :cond_1

    invoke-interface {v6}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p0

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {p0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-interface {v6}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p0

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Transition;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Transition;

    invoke-static {p0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getShowNotificationPanel()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-interface {v2}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->isActive()Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/EditLockPopup;->isShown()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-interface {v8}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final b(Z)V
    .locals 3

    iget-object v0, p0, Lzb/p;->j:Lcom/honeyspace/sdk/HoneyWindowController;

    iget-object p0, p0, Lzb/p;->e:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/honeyspace/sdk/HoneyWindowController;->getWindowLayoutParam(Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    iget p1, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v2, 0x20000000

    or-int/2addr p1, v2

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_0

    :cond_0
    iget p1, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const v2, -0x20000001

    and-int/2addr p1, v2

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    :goto_0
    invoke-interface {v0, p0, v1}, Lcom/honeyspace/sdk/HoneyWindowController;->setWindowLayoutParam(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;)V

    :cond_1
    return-void
.end method

.method public final clearTouchOperation()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;->clearTouchOperation(Lcom/honeyspace/ui/common/touch/TouchController;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lzb/p;->o:Ljava/lang/String;

    return-object p0
.end method

.method public final isScrollableItemTouch(Landroid/graphics/PointF;)Z
    .locals 1

    const-string v0, "pointF"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lzb/p;->l:Lum/c;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final isTouchOperation()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;->isTouchOperation(Lcom/honeyspace/ui/common/touch/TouchController;)Z

    move-result p0

    return p0
.end method

.method public final onControllerInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    invoke-virtual {p0}, Lzb/p;->a()Z

    move-result v1

    if-eqz v1, :cond_8

    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iput v3, p0, Lzb/p;->q:I

    iget-object v4, p0, Lzb/p;->s:Landroid/graphics/PointF;

    iget-object v5, p0, Lzb/p;->r:Landroid/util/SparseArray;

    if-eqz v1, :cond_2

    const/4 v6, 0x5

    if-eq v1, v6, :cond_1

    goto :goto_0

    :cond_1
    new-instance v6, Landroid/graphics/PointF;

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v5, v3, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lzb/p;->a()Z

    move-result v3

    iput-boolean v3, p0, Lzb/p;->p:Z

    if-nez v3, :cond_3

    return v0

    :cond_3
    iget v3, p0, Lzb/p;->q:I

    new-instance v6, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v5, v3, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v3, 0x0

    invoke-virtual {v4, v3, v3}, Landroid/graphics/PointF;->set(FF)V

    :goto_0
    iget-boolean v3, p0, Lzb/p;->p:Z

    if-nez v3, :cond_4

    return v0

    :cond_4
    const/4 v3, 0x2

    if-ne v1, v3, :cond_8

    iget v1, p0, Lzb/p;->q:I

    invoke-virtual {v5, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_8

    new-instance v1, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v7

    invoke-direct {v1, v6, v7}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p0, v1}, Lzb/p;->isScrollableItemTouch(Landroid/graphics/PointF;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iget v6, p0, Lzb/p;->q:I

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v6

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    iget v6, p0, Lzb/p;->q:I

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float/2addr v2, v5

    invoke-virtual {v4, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    iget-object v1, p0, Lzb/p;->n:Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget-object v2, p0, Lzb/p;->u:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    if-eqz v1, :cond_6

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->getTouchSlop()F

    move-result v1

    int-to-float v3, v3

    mul-float/2addr v1, v3

    goto :goto_1

    :cond_6
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->getTouchSlop()F

    move-result v1

    :goto_1
    invoke-virtual {v2, v4, v1}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->shouldScrollStart(Landroid/graphics/PointF;F)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_8

    const-string v1, "start scroll quick panel"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->setAction(I)V

    iget-object v0, p0, Lzb/p;->k:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {v0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->isActive()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->onStatusBarMotionEvent(Landroid/view/MotionEvent;)V

    :cond_7
    invoke-virtual {p0, v2}, Lzb/p;->b(Z)V

    return v2

    :cond_8
    :goto_2
    return v0
.end method

.method public final onControllerTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    invoke-virtual {p0}, Lzb/p;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-eq v2, v0, :cond_1

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lzb/p;->k:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {v2}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->isActive()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    invoke-interface {v2, p1}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->onStatusBarMotionEvent(Landroid/view/MotionEvent;)V

    :cond_2
    iget-object p1, p0, Lzb/p;->v:Lmm/j;

    invoke-virtual {p1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/honeyspace/common/log/SALogging;

    iget-object v3, p0, Lzb/p;->e:Landroid/content/Context;

    const-string v4, "101"

    const-string v5, "1043"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    invoke-virtual {p0, v1}, Lzb/p;->b(Z)V

    :cond_3
    :goto_0
    return v0

    :cond_4
    :goto_1
    return v1
.end method
