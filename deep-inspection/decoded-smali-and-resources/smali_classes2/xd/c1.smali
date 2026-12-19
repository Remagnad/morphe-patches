.class public final Lxd/c1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Z

.field public final synthetic j:Ljava/lang/Runnable;

.field public final synthetic k:Lxd/f1;


# direct methods
.method public constructor <init>(Landroid/view/View;ZLjava/lang/Runnable;Lxd/f1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxd/c1;->h:Landroid/view/View;

    iput-boolean p2, p0, Lxd/c1;->i:Z

    iput-object p3, p0, Lxd/c1;->j:Ljava/lang/Runnable;

    iput-object p4, p0, Lxd/c1;->k:Lxd/f1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lxd/c1;

    iget-object v1, p0, Lxd/c1;->h:Landroid/view/View;

    iget-boolean v2, p0, Lxd/c1;->i:Z

    iget-object v3, p0, Lxd/c1;->j:Ljava/lang/Runnable;

    iget-object v4, p0, Lxd/c1;->k:Lxd/f1;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lxd/c1;-><init>(Landroid/view/View;ZLjava/lang/Runnable;Lxd/f1;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxd/c1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxd/c1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxd/c1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lxd/c1;->e:I

    iget-object v2, p0, Lxd/c1;->j:Ljava/lang/Runnable;

    iget-object v3, p0, Lxd/c1;->k:Lxd/f1;

    const/4 v4, 0x1

    iget-boolean v5, p0, Lxd/c1;->i:Z

    if-eqz v1, :cond_1

    if-ne v1, v4, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object p1, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    if-eqz v5, :cond_2

    sget-object v1, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->TASKBAR_COLLAPSE:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->TASKBAR_EXPAND:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    :goto_0
    iget-object v6, p0, Lxd/c1;->h:Landroid/view/View;

    invoke-virtual {p1, v6, v1}, Lcom/honeyspace/common/performance/JankWrapper;->begin(Landroid/view/View;Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v1, 0x2

    new-array v7, v1, [F

    fill-array-data v7, :array_0

    invoke-static {v7}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v7

    new-instance v8, Lxd/y0;

    const/4 v9, 0x0

    invoke-direct {v8, v9, v6, v7}, Lxd/y0;-><init>(ILandroid/view/View;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v7, v8}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object v8, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result v8

    if-eqz v8, :cond_3

    const-string v8, "animateIconAlphaScale"

    invoke-static {v7, v8}, Lcom/honeyspace/common/utils/AnimatorExtentionsKt;->addTraceTag(Landroid/animation/Animator;Ljava/lang/String;)Landroid/animation/Animator$AnimatorListener;

    :cond_3
    new-instance v8, Lxd/a1;

    invoke-direct {v8, v6, v3, v5, v1}, Lxd/a1;-><init>(Landroid/view/View;Lxd/f1;ZI)V

    invoke-virtual {v7, v8}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v8, Lxd/a1;

    invoke-direct {v8, v6, v3, v5, v4}, Lxd/a1;-><init>(Landroid/view/View;Lxd/f1;ZI)V

    invoke-virtual {v7, v8}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v8, Lxd/a1;

    invoke-direct {v8, v6, v3, v5, v9}, Lxd/a1;-><init>(Landroid/view/View;Lxd/f1;ZI)V

    invoke-virtual {v7, v8}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-array v8, v1, [F

    fill-array-data v8, :array_1

    invoke-static {v8}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v8

    iget-object v10, v3, Lxd/f1;->k:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object v11, v3, Lxd/f1;->e:Landroid/content/Context;

    invoke-virtual {v10, v11}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result v10

    new-instance v11, Lxd/z0;

    invoke-direct {v11, v10, v6, v8}, Lxd/z0;-><init>(ILandroid/view/View;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v8, v11}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v11, Lxd/b1;

    invoke-direct {v11, v6, v10, v1, v5}, Lxd/b1;-><init>(Landroid/view/View;IIZ)V

    invoke-virtual {v8, v11}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v11, Lxd/b1;

    invoke-direct {v11, v6, v10, v4, v5}, Lxd/b1;-><init>(Landroid/view/View;IIZ)V

    invoke-virtual {v8, v11}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v11, Lxd/b1;

    invoke-direct {v11, v6, v10, v9, v5}, Lxd/b1;-><init>(Landroid/view/View;IIZ)V

    invoke-virtual {v8, v11}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-array v1, v1, [Landroid/animation/Animator;

    aput-object v7, v1, v9

    aput-object v8, v1, v4

    invoke-virtual {p1, v1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v6, 0x190

    invoke-virtual {p1, v6, v7}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    if-nez v5, :cond_4

    const-wide/16 v6, 0x12c

    goto :goto_1

    :cond_4
    const-wide/16 v6, 0x0

    :goto_1
    invoke-virtual {p1, v6, v7}, Landroid/animation/AnimatorSet;->setStartDelay(J)V

    if-nez v5, :cond_5

    if-eqz v2, :cond_5

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    :cond_5
    if-eqz v5, :cond_6

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->reverse()V

    goto :goto_2

    :cond_6
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    :goto_2
    iput v4, p0, Lxd/c1;->e:I

    invoke-static {p1, p0}, Lcom/honeyspace/common/utils/CoroutineUtilKt;->awaitEnd(Landroid/animation/Animator;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_7

    return-object v0

    :cond_7
    :goto_3
    if-eqz v5, :cond_8

    if-eqz v2, :cond_8

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    :cond_8
    const/4 p0, 0x0

    iput-object p0, v3, Lxd/f1;->o:Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
