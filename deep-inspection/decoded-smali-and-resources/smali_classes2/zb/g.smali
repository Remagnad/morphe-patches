.class public abstract Lzb/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/touch/TouchController;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:Ljava/lang/StringBuffer;

.field public B:J

.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final i:Lum/c;

.field public final j:Lum/a;

.field public k:Z

.field public l:Z

.field public m:F

.field public n:Z

.field public final o:Landroid/util/SparseArray;

.field public p:I

.field public q:F

.field public r:Landroid/view/VelocityTracker;

.field public s:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

.field public final t:Landroid/graphics/PointF;

.field public final u:Lmm/j;

.field public final v:Lmm/j;

.field public final w:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

.field public final x:Lmm/j;

.field public final y:Lmm/j;

.field public final z:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lxb/g0;Lxb/j0;)V
    .locals 1

    const-string v0, "honeyScreenManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzb/g;->e:Landroid/content/Context;

    iput-object p2, p0, Lzb/g;->h:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p3, p0, Lzb/g;->i:Lum/c;

    iput-object p4, p0, Lzb/g;->j:Lum/a;

    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, Lzb/g;->o:Landroid/util/SparseArray;

    new-instance p2, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    sget-object p3, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->Companion:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;->getVERTICAL()Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;

    move-result-object p3

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p4

    invoke-virtual {p4}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p4

    int-to-float p4, p4

    const/4 v0, 0x3

    invoke-direct {p2, p3, v0, p4}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;-><init>(Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;IF)V

    iput-object p2, p0, Lzb/g;->s:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lzb/g;->t:Landroid/graphics/PointF;

    sget-object p2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    new-instance p2, Lzb/e;

    const/4 p3, 0x2

    invoke-direct {p2, p0, p3}, Lzb/e;-><init>(Lzb/g;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lzb/g;->u:Lmm/j;

    new-instance p2, Lzb/e;

    invoke-direct {p2, p0, v0}, Lzb/e;-><init>(Lzb/g;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lzb/g;->v:Lmm/j;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    const-class p2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-static {p1, p2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-interface {p1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p1

    iput-object p1, p0, Lzb/g;->w:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    new-instance p1, Lzb/e;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lzb/e;-><init>(Lzb/g;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lzb/g;->x:Lmm/j;

    new-instance p1, Lzb/f;

    invoke-direct {p1, p0}, Lzb/f;-><init>(Lzb/g;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lzb/g;->y:Lmm/j;

    new-instance p1, Lzb/e;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lzb/e;-><init>(Lzb/g;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lzb/g;->z:Lmm/j;

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object p1, p0, Lzb/g;->A:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public abstract a()Z
.end method

.method public final b(Z)V
    .locals 24

    move-object/from16 v0, p0

    iget-object v1, v0, Lzb/g;->r:Landroid/view/VelocityTracker;

    if-nez v1, :cond_0

    const-string v1, "do not start animation by velocityTracker"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    iget v1, v0, Lzb/g;->q:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    const/4 v2, 0x1

    if-lez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    iget v4, v0, Lzb/g;->q:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_2

    move v10, v2

    goto :goto_1

    :cond_2
    const/4 v10, 0x0

    :goto_1
    if-nez v1, :cond_4

    iget v1, v0, Lzb/g;->m:F

    const v4, 0x3ecccccd    # 0.4f

    cmpl-float v1, v1, v4

    if-lez v1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    move v1, v2

    :goto_3
    iget-object v5, v0, Lzb/g;->h:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-virtual/range {p0 .. p0}, Lzb/g;->c()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v6

    iget v7, v0, Lzb/g;->m:F

    const/4 v8, 0x1

    if-nez v1, :cond_6

    if-eqz p1, :cond_5

    goto :goto_4

    :cond_5
    const/4 v9, 0x0

    goto :goto_5

    :cond_6
    :goto_4
    move v9, v2

    :goto_5
    const/4 v11, 0x0

    iget-boolean v12, v0, Lzb/g;->l:Z

    iget v4, v0, Lzb/g;->q:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    if-eqz v1, :cond_7

    if-nez v10, :cond_7

    int-to-float v1, v2

    iget v13, v0, Lzb/g;->m:F

    sub-float/2addr v1, v13

    goto :goto_6

    :cond_7
    iget v1, v0, Lzb/g;->m:F

    :goto_6
    const/high16 v13, 0x3f000000    # 0.5f

    mul-float/2addr v4, v13

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v13, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const v13, 0x3e4ccccd    # 0.2f

    invoke-static {v13, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/16 v13, 0x4b0

    int-to-float v13, v13

    div-float/2addr v13, v4

    mul-float/2addr v13, v1

    float-to-long v13, v13

    const-wide/16 v2, 0x64

    invoke-static {v2, v3, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    iget v15, v0, Lzb/g;->q:F

    invoke-interface/range {v5 .. v15}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreenWithAnimation(Lcom/honeyspace/sdk/HoneyState;FZZZZZJF)V

    const/4 v2, 0x0

    iput-boolean v2, v0, Lzb/g;->k:Z

    iget-object v2, v0, Lzb/g;->y:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lzb/d;

    const/4 v2, 0x0

    invoke-direct {v8, v0, v2}, Lzb/d;-><init>(Lzb/g;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lzb/g;->c()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, v0, Lzb/g;->z:Lmm/j;

    if-eqz v2, :cond_9

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/common/log/SALogging;

    iget-object v3, v0, Lzb/g;->e:Landroid/content/Context;

    const-string v4, "101"

    const-string v5, "1010"

    const-wide/16 v6, 0x0

    iget-boolean v0, v0, Lzb/g;->l:Z

    if-eqz v0, :cond_8

    const-string v0, "0"

    goto :goto_7

    :cond_8
    const-string v0, "1"

    :goto_7
    move-object v8, v0

    const/4 v9, 0x0

    const/16 v10, 0x28

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_8

    :cond_9
    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/common/log/SALogging;

    iget-object v6, v0, Lzb/g;->e:Landroid/content/Context;

    const-string v7, "101"

    const-string v8, "1344"

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x38

    const/4 v14, 0x0

    invoke-static/range {v5 .. v14}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    sget-object v15, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    const-string v16, "FD_1002"

    const-string v17, "FD_101"

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/4 v0, 0x1

    new-array v0, v0, [Lmm/f;

    new-instance v1, Lmm/f;

    const-string v2, "det"

    const-string v3, "GESTURE"

    invoke-direct {v1, v2, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v21

    const/16 v22, 0xc

    const/16 v23, 0x0

    invoke-static/range {v15 .. v23}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    :goto_8
    return-void
.end method

.method public abstract c()Lcom/honeyspace/sdk/HoneyState;
.end method

.method public final clearTouchOperation()V
    .locals 1

    iget-object v0, p0, Lzb/g;->r:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lzb/g;->b(Z)V

    const/4 v0, 0x0

    iput v0, p0, Lzb/g;->q:F

    invoke-virtual {p0}, Lzb/g;->e()V

    :cond_0
    return-void
.end method

.method public d()Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;
    .locals 0

    iget-object p0, p0, Lzb/g;->s:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    return-object p0
.end method

.method public final e()V
    .locals 1

    const-string v0, "recycleVelocityTracker"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lzb/g;->r:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lzb/g;->r:Landroid/view/VelocityTracker;

    return-void
.end method

.method public abstract getTag()Ljava/lang/String;
.end method

.method public final isScrollableItemTouch(Landroid/graphics/PointF;)Z
    .locals 1

    const-string v0, "pointF"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lzb/g;->i:Lum/c;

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

    iget-object p0, p0, Lzb/g;->r:Landroid/view/VelocityTracker;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onControllerInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    const/4 v0, 0x0

    if-eqz p1, :cond_f

    invoke-virtual {p0}, Lzb/g;->a()Z

    move-result v1

    if-eqz v1, :cond_f

    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v2

    if-nez v2, :cond_f

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iput v3, p0, Lzb/g;->p:I

    iget-object v4, p0, Lzb/g;->t:Landroid/graphics/PointF;

    iget-object v5, p0, Lzb/g;->o:Landroid/util/SparseArray;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v1, :cond_b

    const/4 v8, 0x2

    if-eq v1, v8, :cond_2

    const/4 v4, 0x5

    if-eq v1, v4, :cond_1

    return v0

    :cond_1
    iget-boolean p0, p0, Lzb/g;->k:Z

    if-nez p0, :cond_e

    new-instance p0, Landroid/graphics/PointF;

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getRawX(I)F

    move-result v1

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result p1

    invoke-direct {p0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v5, v3, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-boolean v1, p0, Lzb/g;->n:Z

    if-eqz v1, :cond_a

    new-instance v1, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v9

    invoke-direct {v1, v3, v9}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p0, v1}, Lzb/g;->isScrollableItemTouch(Landroid/graphics/PointF;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_0

    :cond_3
    iget-object v1, p0, Lzb/g;->j:Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p1, "scrolling"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v0

    :cond_4
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getRawX(I)F

    move-result v1

    iget v3, p0, Lzb/g;->p:I

    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v3

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result v2

    iget v3, p0, Lzb/g;->p:I

    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    sub-float/2addr v2, v3

    invoke-virtual {v4, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    invoke-virtual {p0}, Lzb/g;->d()Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v4, v6, v8, v2}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->shouldScrollStart$default(Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;Landroid/graphics/PointF;FILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-ne v1, v7, :cond_e

    invoke-virtual {p0}, Lzb/g;->d()Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->isVerticalPositiveDirection(Landroid/graphics/PointF;)Z

    move-result v1

    iput-boolean v1, p0, Lzb/g;->l:Z

    iget-object v1, p0, Lzb/g;->u:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getShowNotificationPanel()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-boolean v1, p0, Lzb/g;->l:Z

    if-eqz v1, :cond_e

    :cond_5
    iput-boolean v7, p0, Lzb/g;->k:Z

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lzb/g;->B:J

    const-string v0, "initVelocityTracker"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput v6, p0, Lzb/g;->q:F

    iget-object v0, p0, Lzb/g;->r:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    :cond_6
    iget-object v0, p0, Lzb/g;->r:Landroid/view/VelocityTracker;

    if-nez v0, :cond_7

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    :cond_7
    iput-object v0, p0, Lzb/g;->r:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_8
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HomeScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    iget-object v1, p0, Lzb/g;->h:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getScreen(Lcom/honeyspace/sdk/HoneyScreen$Name;)Lcom/honeyspace/sdk/HoneyScreen;

    move-result-object v0

    if-eqz v0, :cond_9

    sget-object v1, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    check-cast v0, Lcom/honeyspace/sdk/Honey;

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->OPEN_ALL_APPS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {v1, v0, v2}, Lcom/honeyspace/common/performance/JankWrapper;->begin(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    :cond_9
    invoke-virtual {p0, p1}, Lzb/g;->onControllerTouchEvent(Landroid/view/MotionEvent;)Z

    return v7

    :cond_a
    :goto_0
    return v0

    :cond_b
    invoke-virtual {p0}, Lzb/g;->a()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget-object v2, p0, Lzb/g;->v:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeInGesture()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_c

    goto :goto_1

    :cond_c
    move v7, v0

    :goto_1
    iput-boolean v7, p0, Lzb/g;->n:Z

    if-nez v7, :cond_d

    return v0

    :cond_d
    iget p0, p0, Lzb/g;->p:I

    new-instance v1, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-direct {v1, v2, p1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v5, p0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    invoke-virtual {v4, v6, v6}, Landroid/graphics/PointF;->set(FF)V

    :cond_e
    :goto_2
    return v0

    :cond_f
    :goto_3
    invoke-virtual {p0}, Lzb/g;->a()Z

    move-result p1

    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onControllerInterceptTouchEvent :: canInterceptTouch() = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", QuickOptionUtil.isShowQuickOption() : "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " QuickOptionUtil.isDragging : "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v0
.end method

.method public onControllerTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Lzb/g;->a()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_12

    sget-object v2, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v4

    if-nez v4, :cond_12

    invoke-virtual {v2}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_7

    :cond_0
    iget-object v2, v0, Lzb/g;->j:Lum/a;

    invoke-interface {v2}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v1, "scrolling"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lzb/g;->r:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_1

    invoke-virtual {v0, v3}, Lzb/g;->b(Z)V

    invoke-virtual/range {p0 .. p0}, Lzb/g;->e()V

    :cond_1
    return v3

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    invoke-virtual {v1, v2, v4}, Landroid/view/MotionEvent;->setLocation(FF)V

    :cond_3
    iget-object v2, v0, Lzb/g;->r:Landroid/view/VelocityTracker;

    const/4 v4, 0x1

    if-eqz v2, :cond_4

    invoke-virtual {v2, v1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual {v2, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    iget v5, v0, Lzb/g;->p:I

    invoke-virtual {v2, v5}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v2

    iput v2, v0, Lzb/g;->q:F

    :cond_4
    iget-boolean v2, v0, Lzb/g;->l:Z

    const/high16 v5, -0x40800000    # -1.0f

    if-eqz v2, :cond_5

    iget v2, v0, Lzb/g;->q:F

    mul-float/2addr v2, v5

    iput v2, v0, Lzb/g;->q:F

    :cond_5
    if-eqz v1, :cond_6

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0

    :cond_6
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_7

    goto :goto_1

    :cond_7
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-nez v6, :cond_8

    goto/16 :goto_6

    :cond_8
    :goto_1
    iget-object v6, v0, Lzb/g;->A:Ljava/lang/StringBuffer;

    if-nez v2, :cond_9

    goto/16 :goto_4

    :cond_9
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v8, 0x2

    if-ne v7, v8, :cond_d

    iget-object v2, v0, Lzb/g;->o:Landroid/util/SparseArray;

    iget v7, v0, Lzb/g;->p:I

    invoke-virtual {v2, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    const/4 v9, 0x0

    if-nez v7, :cond_a

    move v2, v9

    goto :goto_2

    :cond_a
    iget v7, v0, Lzb/g;->p:I

    invoke-virtual {v2, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v7

    invoke-virtual {v1, v7}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result v1

    sub-float/2addr v2, v1

    :goto_2
    const/16 v1, 0x320

    int-to-float v1, v1

    div-float/2addr v2, v1

    iput v2, v0, Lzb/g;->m:F

    iget-boolean v1, v0, Lzb/g;->l:Z

    if-nez v1, :cond_b

    mul-float/2addr v2, v5

    iput v2, v0, Lzb/g;->m:F

    :cond_b
    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, v0, Lzb/g;->m:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lzb/g;->m:F

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    const/16 v2, 0x1388

    if-le v1, v2, :cond_c

    goto :goto_3

    :cond_c
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v1

    new-array v5, v8, [Ljava/lang/Object;

    iget v7, v0, Lzb/g;->m:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v5, v3

    iget-wide v9, v0, Lzb/g;->B:J

    sub-long v9, v1, v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v5, v4

    invoke-static {v5, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v5, "(%f, %d)-"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "format(format, *args)"

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iput-wide v1, v0, Lzb/g;->B:J

    :goto_3
    iget-object v1, v0, Lzb/g;->r:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_11

    iget-object v5, v0, Lzb/g;->h:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-virtual/range {p0 .. p0}, Lzb/g;->c()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v6

    iget v7, v0, Lzb/g;->m:F

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-boolean v12, v0, Lzb/g;->l:Z

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1bc

    const/16 v17, 0x0

    invoke-static/range {v5 .. v17}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    goto :goto_6

    :cond_d
    :goto_4
    if-nez v2, :cond_e

    goto :goto_5

    :cond_e
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v4, :cond_f

    invoke-virtual/range {p0 .. p0}, Lzb/g;->getTag()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Swipe Pos("

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") : "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "End"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->setLength(I)V

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lzb/g;->B:J

    invoke-virtual {v0, v3}, Lzb/g;->b(Z)V

    invoke-virtual/range {p0 .. p0}, Lzb/g;->e()V

    goto :goto_6

    :cond_f
    :goto_5
    if-nez v2, :cond_10

    goto :goto_6

    :cond_10
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_11

    invoke-virtual {v0, v3}, Lzb/g;->b(Z)V

    invoke-virtual/range {p0 .. p0}, Lzb/g;->e()V

    :cond_11
    :goto_6
    return v4

    :cond_12
    :goto_7
    iget-object v1, v0, Lzb/g;->r:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_13

    invoke-virtual {v0, v3}, Lzb/g;->b(Z)V

    invoke-virtual/range {p0 .. p0}, Lzb/g;->e()V

    :cond_13
    return v3
.end method
