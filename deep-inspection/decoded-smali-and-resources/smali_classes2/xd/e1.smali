.class public final Lxd/e1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Landroid/animation/AnimatorSet;

.field public h:Landroid/animation/ValueAnimator;

.field public i:Landroid/animation/ValueAnimator;

.field public j:I

.field public final synthetic k:Lxd/f1;

.field public final synthetic l:Ljava/lang/Runnable;

.field public final synthetic m:Landroid/view/View;


# direct methods
.method public constructor <init>(Lxd/f1;Ljava/lang/Runnable;Landroid/view/View;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxd/e1;->k:Lxd/f1;

    iput-object p2, p0, Lxd/e1;->l:Ljava/lang/Runnable;

    iput-object p3, p0, Lxd/e1;->m:Landroid/view/View;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lxd/e1;

    iget-object v0, p0, Lxd/e1;->l:Ljava/lang/Runnable;

    iget-object v1, p0, Lxd/e1;->m:Landroid/view/View;

    iget-object p0, p0, Lxd/e1;->k:Lxd/f1;

    invoke-direct {p1, p0, v0, v1, p2}, Lxd/e1;-><init>(Lxd/f1;Ljava/lang/Runnable;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxd/e1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxd/e1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxd/e1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lxd/e1;->j:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    iget-object v10, v0, Lxd/e1;->l:Ljava/lang/Runnable;

    const/4 v11, 0x0

    iget-object v12, v0, Lxd/e1;->m:Landroid/view/View;

    const/4 v13, 0x2

    const/4 v14, 0x1

    iget-object v15, v0, Lxd/e1;->k:Lxd/f1;

    if-eqz v2, :cond_2

    if-eq v2, v14, :cond_1

    if-ne v2, v13, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v4, 0x0

    goto/16 :goto_c

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Lxd/e1;->i:Landroid/animation/ValueAnimator;

    iget-object v4, v0, Lxd/e1;->h:Landroid/animation/ValueAnimator;

    iget-object v5, v0, Lxd/e1;->e:Landroid/animation/AnimatorSet;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v2

    goto/16 :goto_6

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v5, Landroid/animation/AnimatorSet;

    invoke-direct {v5}, Landroid/animation/AnimatorSet;-><init>()V

    new-array v2, v13, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v4

    sget-object v2, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->INSTANCE:Lcom/honeyspace/common/utils/KeyguardManagerHelper;

    iget-object v8, v15, Lxd/f1;->e:Landroid/content/Context;

    invoke-virtual {v2, v8}, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->isDeviceLocked(Landroid/content/Context;)Z

    move-result v8

    if-eqz v8, :cond_3

    const-wide/16 v8, 0x0

    goto :goto_0

    :cond_3
    const-wide/16 v8, 0xc8

    :goto_0
    invoke-virtual {v15}, Lxd/f1;->b()Z

    move-result v16

    const-wide/16 v17, 0x85

    if-eqz v16, :cond_4

    move-wide/from16 v6, v17

    goto :goto_1

    :cond_4
    const-wide/16 v6, 0x0

    :goto_1
    invoke-virtual {v4, v6, v7}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    invoke-virtual {v15}, Lxd/f1;->b()Z

    move-result v6

    if-eqz v6, :cond_5

    const-wide/16 v8, 0x11b

    :cond_5
    invoke-virtual {v4, v8, v9}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v6, Landroid/view/animation/PathInterpolator;

    const v7, 0x3e6147ae    # 0.22f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v11, v11, v8}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v4, v6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v6, Lcom/honeyspace/transition/anim/d;

    const/4 v7, 0x5

    invoke-direct {v6, v12, v15, v7, v4}, Lcom/honeyspace/transition/anim/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v4, v6}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object v6, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result v8

    const-string v9, "animateIconAlphaScale"

    if-eqz v8, :cond_6

    invoke-static {v4, v9}, Lcom/honeyspace/common/utils/AnimatorExtentionsKt;->addTraceTag(Landroid/animation/Animator;Ljava/lang/String;)Landroid/animation/Animator$AnimatorListener;

    :cond_6
    new-instance v8, Lxd/d1;

    invoke-direct {v8, v12, v15, v13}, Lxd/d1;-><init>(Landroid/view/View;Lxd/f1;I)V

    invoke-virtual {v4, v8}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v8, Lxd/d1;

    invoke-direct {v8, v12, v15, v14}, Lxd/d1;-><init>(Landroid/view/View;Lxd/f1;I)V

    invoke-virtual {v4, v8}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v8, Lxd/d1;

    const/4 v11, 0x0

    invoke-direct {v8, v12, v15, v11}, Lxd/d1;-><init>(Landroid/view/View;Lxd/f1;I)V

    invoke-virtual {v4, v8}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-array v8, v13, [F

    fill-array-data v8, :array_1

    invoke-static {v8}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v8

    iget-object v11, v15, Lxd/f1;->e:Landroid/content/Context;

    invoke-virtual {v2, v11}, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->isDeviceLocked(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_7

    const-wide/16 v19, 0x0

    goto :goto_2

    :cond_7
    const-wide/16 v19, 0x42

    :goto_2
    invoke-virtual {v15}, Lxd/f1;->b()Z

    move-result v2

    if-eqz v2, :cond_8

    move-wide/from16 v13, v17

    goto :goto_3

    :cond_8
    const-wide/16 v13, 0x0

    :goto_3
    invoke-virtual {v8, v13, v14}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    invoke-virtual {v15}, Lxd/f1;->b()Z

    move-result v13

    if-eqz v13, :cond_9

    const-wide/16 v13, 0x11b

    goto :goto_4

    :cond_9
    move-wide/from16 v13, v19

    :goto_4
    invoke-virtual {v8, v13, v14}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v13, Lxd/y0;

    const/4 v11, 0x1

    invoke-direct {v13, v11, v12, v8}, Lxd/y0;-><init>(ILandroid/view/View;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v8, v13}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v6}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-static {v8, v9}, Lcom/honeyspace/common/utils/AnimatorExtentionsKt;->addTraceTag(Landroid/animation/Animator;Ljava/lang/String;)Landroid/animation/Animator$AnimatorListener;

    :cond_a
    new-instance v6, Lxd/d1;

    invoke-direct {v6, v12, v15, v7}, Lxd/d1;-><init>(Landroid/view/View;Lxd/f1;I)V

    invoke-virtual {v8, v6}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v6, Lxd/d1;

    const/4 v7, 0x4

    invoke-direct {v6, v12, v15, v7}, Lxd/d1;-><init>(Landroid/view/View;Lxd/f1;I)V

    invoke-virtual {v8, v6}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v6, Lxd/d1;

    const/4 v7, 0x3

    invoke-direct {v6, v12, v15, v7}, Lxd/d1;-><init>(Landroid/view/View;Lxd/f1;I)V

    invoke-virtual {v8, v6}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object v6, v15, Lxd/f1;->o:Lkotlinx/coroutines/Job;

    if-eqz v6, :cond_b

    invoke-interface {v6}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_b

    const/4 v6, 0x1

    goto :goto_5

    :cond_b
    const/4 v6, 0x0

    :goto_5
    if-eqz v6, :cond_e

    const-string v6, "skip animation because of stash animation running"

    invoke-static {v15, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v15}, Lxd/f1;->b()Z

    move-result v6

    if-eqz v6, :cond_d

    const/4 v6, 0x0

    iput-object v6, v15, Lxd/f1;->n:Lkotlinx/coroutines/Job;

    if-eqz v10, :cond_c

    invoke-interface {v10}, Ljava/lang/Runnable;->run()V

    :cond_c
    return-object v3

    :cond_d
    iput-object v5, v0, Lxd/e1;->e:Landroid/animation/AnimatorSet;

    iput-object v4, v0, Lxd/e1;->h:Landroid/animation/ValueAnimator;

    iput-object v8, v0, Lxd/e1;->i:Landroid/animation/ValueAnimator;

    const/4 v6, 0x1

    iput v6, v0, Lxd/e1;->j:I

    const-wide/16 v6, 0x190

    invoke-static {v6, v7, v0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_e

    return-object v1

    :cond_e
    :goto_6
    iget-object v6, v15, Lxd/f1;->i:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getNeedToHide()Z

    move-result v6

    if-nez v6, :cond_11

    invoke-virtual {v12}, Landroid/view/View;->getTranslationY()F

    move-result v6

    const/4 v7, 0x0

    cmpg-float v6, v6, v7

    if-nez v6, :cond_f

    const/4 v6, 0x1

    goto :goto_7

    :cond_f
    const/4 v6, 0x0

    :goto_7
    if-eqz v6, :cond_10

    invoke-virtual {v15}, Lxd/f1;->b()Z

    move-result v6

    if-eqz v6, :cond_10

    goto :goto_8

    :cond_10
    const/4 v2, 0x2

    new-array v6, v2, [Landroid/animation/Animator;

    const/4 v7, 0x0

    aput-object v4, v6, v7

    const/4 v4, 0x1

    aput-object v8, v6, v4

    invoke-virtual {v5, v6}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    goto :goto_a

    :cond_11
    :goto_8
    sget-object v4, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->INSTANCE:Lcom/honeyspace/common/utils/KeyguardManagerHelper;

    iget-object v6, v15, Lxd/f1;->e:Landroid/content/Context;

    invoke-virtual {v4, v6}, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->isDeviceLocked(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_12

    const-wide/16 v6, 0x0

    goto :goto_9

    :cond_12
    const-wide/16 v6, 0x11b

    :goto_9
    const-wide/16 v13, 0x0

    invoke-virtual {v8, v13, v14}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    invoke-virtual {v8, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    const/4 v4, 0x0

    invoke-virtual {v12, v4}, Landroid/view/View;->setTranslationY(F)V

    const/4 v4, 0x1

    new-array v4, v4, [Landroid/animation/Animator;

    const/4 v6, 0x0

    aput-object v8, v4, v6

    invoke-virtual {v5, v4}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    :goto_a
    invoke-virtual {v15}, Lxd/f1;->b()Z

    move-result v4

    if-eqz v4, :cond_13

    invoke-virtual {v5}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_b

    :cond_13
    invoke-virtual {v5}, Landroid/animation/AnimatorSet;->reverse()V

    :goto_b
    const/4 v4, 0x0

    iput-object v4, v0, Lxd/e1;->e:Landroid/animation/AnimatorSet;

    iput-object v4, v0, Lxd/e1;->h:Landroid/animation/ValueAnimator;

    iput-object v4, v0, Lxd/e1;->i:Landroid/animation/ValueAnimator;

    const/4 v2, 0x2

    iput v2, v0, Lxd/e1;->j:I

    invoke-static {v5, v0}, Lcom/honeyspace/common/utils/CoroutineUtilKt;->awaitEnd(Landroid/animation/Animator;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_14

    return-object v1

    :cond_14
    :goto_c
    iput-object v4, v15, Lxd/f1;->n:Lkotlinx/coroutines/Job;

    if-eqz v10, :cond_15

    invoke-interface {v10}, Ljava/lang/Runnable;->run()V

    :cond_15
    return-object v3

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
