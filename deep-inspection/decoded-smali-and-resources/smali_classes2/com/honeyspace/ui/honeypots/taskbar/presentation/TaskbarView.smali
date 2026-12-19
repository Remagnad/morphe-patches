.class public final Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final synthetic u:I


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lkotlinx/coroutines/flow/StateFlow;

.field public i:Z

.field public j:Lvd/d;

.field public final k:Landroid/graphics/Point;

.field public l:F

.field public m:F

.field public n:Z

.field public o:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public p:Lum/c;

.field public q:Lum/c;

.field public r:F

.field public final s:Lmm/j;

.field public t:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "TaskbarView"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->e:Ljava/lang/String;

    new-instance p2, Landroid/graphics/Point;

    const/4 v0, 0x0

    invoke-direct {p2, v0, v0}, Landroid/graphics/Point;-><init>(II)V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->k:Landroid/graphics/Point;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->n:Z

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    int-to-float p2, p2

    const/16 v0, 0x3c

    int-to-float v0, v0

    add-float/2addr p2, v0

    iput p2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->r:F

    const/16 p2, 0x1c

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->s:Lmm/j;

    return-void
.end method

.method public static synthetic b(Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->a(ZFZ)V

    return-void
.end method

.method private final getMaxTransY()F
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->j:Lvd/d;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lvd/d;->v()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const v1, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->j:Lvd/d;

    if-eqz p0, :cond_0

    iget p0, p0, Lvd/d;->t:I

    int-to-float p0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    add-float/2addr v0, p0

    goto :goto_1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1
    return v0
.end method

.method private final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->s:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method private final getSystemController()Lcom/honeyspace/sdk/HoneySystemController;
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySystemController$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(ZFZ)V
    .locals 7

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "animateFloatingStyle() show = ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "] force = "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    if-ne v0, p1, :cond_0

    if-nez p3, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lxd/h1;

    const/4 p3, 0x0

    invoke-direct {v4, p0, p2, p1, p3}, Lxd/h1;-><init>(Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;FZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final c(Landroid/view/MotionEvent;)Z
    .locals 17

    move-object/from16 v0, p0

    const-string v1, "event"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->k:Landroid/graphics/Point;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v1, :cond_10

    if-eq v1, v5, :cond_8

    const/4 v7, 0x2

    if-eq v1, v7, :cond_4

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {v0, v6, v4, v6}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->a(ZFZ)V

    goto/16 :goto_7

    :cond_1
    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->n:Z

    if-nez v1, :cond_2

    return v6

    :cond_2
    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    iget v2, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->m:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->r:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_3

    move v2, v6

    goto :goto_0

    :cond_3
    move v2, v5

    :goto_0
    iget v3, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->l:F

    iget v4, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->m:F

    sub-float/2addr v3, v4

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->getMaxTransY()F

    move-result v4

    div-float/2addr v3, v4

    invoke-virtual {v0, v2, v3, v5}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->a(ZFZ)V

    iput-boolean v6, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->n:Z

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return v1

    :cond_4
    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->n:Z

    if-nez v1, :cond_5

    return v6

    :cond_5
    iget v1, v3, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    sub-float/2addr v1, v4

    iget-boolean v4, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    if-eqz v4, :cond_6

    move v4, v6

    goto :goto_1

    :cond_6
    const/16 v4, 0x3c

    :goto_1
    int-to-float v4, v4

    add-float/2addr v1, v4

    iput v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->m:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v4, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->r:F

    cmpg-float v1, v1, v4

    if-gez v1, :cond_7

    return v6

    :cond_7
    iget v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->l:F

    iget v4, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->m:F

    sub-float/2addr v1, v4

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->q:Lum/c;

    if-eqz v1, :cond_11

    iget v3, v3, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    sub-float/2addr v3, v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_7

    :cond_8
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getTranslationY()F

    move-result v1

    cmpg-float v1, v1, v4

    if-nez v1, :cond_9

    move v1, v5

    goto :goto_2

    :cond_9
    move v1, v6

    :goto_2
    if-eqz v1, :cond_a

    invoke-virtual {v0, v6, v4, v6}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->a(ZFZ)V

    return v6

    :cond_a
    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->n:Z

    if-nez v1, :cond_b

    return v6

    :cond_b
    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    if-eqz v1, :cond_c

    iget v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->m:F

    neg-float v1, v1

    const/high16 v2, 0x41a00000    # 20.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_d

    goto :goto_3

    :cond_c
    iget v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->m:F

    const/16 v2, 0x50

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_d

    :goto_3
    move v1, v5

    goto :goto_4

    :cond_d
    move v1, v6

    :goto_4
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    const-string v2, "context"

    invoke-static {v8, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "900"

    if-eqz v1, :cond_e

    const-string v2, "9021"

    goto :goto_5

    :cond_e
    const-string v2, "9022"

    :goto_5
    move-object v10, v2

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x38

    const/16 v16, 0x0

    invoke-static/range {v7 .. v16}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    iget-boolean v2, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    if-eqz v2, :cond_f

    if-nez v1, :cond_f

    move v2, v5

    goto :goto_6

    :cond_f
    move v2, v6

    :goto_6
    iget v3, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->l:F

    iget v4, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->m:F

    sub-float/2addr v3, v4

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->getMaxTransY()F

    move-result v4

    div-float/2addr v3, v4

    invoke-virtual {v0, v1, v3, v5}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->a(ZFZ)V

    iput-boolean v6, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->n:Z

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return v2

    :cond_10
    iput v4, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->m:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    float-to-int v1, v1

    iput v1, v3, Landroid/graphics/Point;->x:I

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    float-to-int v1, v1

    iput v1, v3, Landroid/graphics/Point;->y:I

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getTranslationY()F

    move-result v1

    iput v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->l:F

    iput-boolean v5, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->n:Z

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_11
    :goto_7
    return v6
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->o:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->handleTouchEvent(Landroid/view/MotionEvent;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_1
    const-string p0, "quickOptionUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getFloating()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->h:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getFloatingTaskbarTouchSlop()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->r:F

    return p0
.end method

.method public final getFloatingTimeoutJob()Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->t:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public final getGestureProgress()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->q:Lum/c;

    return-object p0
.end method

.method public final getLayoutInfo()Lvd/d;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->j:Lvd/d;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final getVisibilityChanged()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->p:Lum/c;

    return-object p0
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->h:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->c(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_1
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public setEnabled(Z)V
    .locals 1

    invoke-super {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final setFloating(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->h:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setFloatingTaskbarTouchSlop(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->r:F

    return-void
.end method

.method public final setFloatingTimeoutJob(Lkotlinx/coroutines/Job;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->t:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setGestureProgress(Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->q:Lum/c;

    return-void
.end method

.method public final setLayoutInfo(Lvd/d;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->j:Lvd/d;

    return-void
.end method

.method public final setShowing(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    return-void
.end method

.method public final setVisibilityChanged(Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->p:Lum/c;

    return-void
.end method

.method public final setup(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V
    .locals 1

    const-string v0, "quickOptionUtil"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->o:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_FLOATING_TASKBAR()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p1

    new-instance v0, Lxd/j1;

    invoke-direct {v0, p0}, Lxd/j1;-><init>(Ljava/lang/Object;)V

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/HoneySystemController;->setCloseFloatingTaskbar(Lum/a;)V

    :cond_0
    return-void
.end method
