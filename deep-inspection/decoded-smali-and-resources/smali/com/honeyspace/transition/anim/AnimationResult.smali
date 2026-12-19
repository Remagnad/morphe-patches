.class public final Lcom/honeyspace/transition/anim/AnimationResult;
.super Landroid/view/IRemoteAnimationFinishedCallback$Stub;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private animator:Landroid/animation/AnimatorSet;

.field private asyncFinishRunnable:Ljava/lang/Runnable;

.field private completeCallback:Ljava/lang/Runnable;

.field private finished:Z

.field private initialized:Z

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private syncFinishRunnable:Ljava/lang/Runnable;

.field private final tag:Ljava/lang/String;

.field private final transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/view/IRemoteAnimationFinishedCallback$Stub;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/anim/AnimationResult;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/transition/anim/AnimationResult;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p1, "AnimationResult"

    iput-object p1, p0, Lcom/honeyspace/transition/anim/AnimationResult;->tag:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$getAsyncFinishRunnable$p(Lcom/honeyspace/transition/anim/AnimationResult;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->asyncFinishRunnable:Ljava/lang/Runnable;

    return-object p0
.end method


# virtual methods
.method public final finish()V
    .locals 8

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->finished:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "finish, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->finished:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->syncFinishRunnable:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iget-object v2, p0, Lcom/honeyspace/transition/anim/AnimationResult;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/honeyspace/transition/anim/AnimationResult;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/transition/anim/AnimationResult$finish$1;

    invoke-direct {v5, p0, v1}, Lcom/honeyspace/transition/anim/AnimationResult$finish$1;-><init>(Lcom/honeyspace/transition/anim/AnimationResult;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->finished:Z

    goto :goto_0

    :cond_0
    const-string p0, "syncFinishRunnable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    return-void
.end method

.method public final getAnimator()Landroid/animation/AnimatorSet;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->animator:Landroid/animation/AnimatorSet;

    return-object p0
.end method

.method public final getCompleteCallback()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->completeCallback:Ljava/lang/Runnable;

    return-object p0
.end method

.method public final getFinished()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->finished:Z

    return p0
.end method

.method public final getInitialized()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->initialized:Z

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public onAnimationFinished()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/AnimationResult;->asyncFinishRunnable:Ljava/lang/Runnable;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public final setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1
    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/honeyspace/transition/anim/AnimationResult;->setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public final setAnimation(Landroid/animation/AnimatorSet;Landroid/content/Context;Ljava/lang/Runnable;Z)V
    .locals 2

    .line 2
    iget-boolean p2, p0, Lcom/honeyspace/transition/anim/AnimationResult;->initialized:Z

    const/4 p4, 0x1

    xor-int/2addr p2, p4

    if-eqz p2, :cond_5

    if-nez p1, :cond_0

    move p2, p4

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 3
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setAnimation, animation: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 4
    iput-boolean p4, p0, Lcom/honeyspace/transition/anim/AnimationResult;->initialized:Z

    .line 5
    iput-object p3, p0, Lcom/honeyspace/transition/anim/AnimationResult;->completeCallback:Ljava/lang/Runnable;

    .line 6
    iput-object p1, p0, Lcom/honeyspace/transition/anim/AnimationResult;->animator:Landroid/animation/AnimatorSet;

    if-eqz p1, :cond_3

    .line 7
    iget-boolean p2, p0, Lcom/honeyspace/transition/anim/AnimationResult;->finished:Z

    if-eqz p2, :cond_1

    .line 8
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    .line 9
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->end()V

    .line 10
    iget-object p1, p0, Lcom/honeyspace/transition/anim/AnimationResult;->completeCallback:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 11
    :cond_1
    new-instance p2, Lcom/honeyspace/transition/anim/AnimationResult$setAnimation$2$1;

    invoke-direct {p2, p0}, Lcom/honeyspace/transition/anim/AnimationResult$setAnimation$2$1;-><init>(Lcom/honeyspace/transition/anim/AnimationResult;)V

    invoke-virtual {p1, p2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 12
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    .line 13
    :cond_2
    :goto_1
    sget-object p1, Lmm/n;->a:Lmm/n;

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    :goto_2
    if-nez p1, :cond_4

    .line 14
    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/AnimationResult;->finish()V

    :cond_4
    return-void

    .line 15
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Animation already initialized"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final setAnimator(Landroid/animation/AnimatorSet;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/AnimationResult;->animator:Landroid/animation/AnimatorSet;

    return-void
.end method

.method public final setCompleteCallback(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/AnimationResult;->completeCallback:Ljava/lang/Runnable;

    return-void
.end method

.method public final setFinishRunnable(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 1

    const-string v0, "sync"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/anim/AnimationResult;->syncFinishRunnable:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/honeyspace/transition/anim/AnimationResult;->asyncFinishRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public final setFinished(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/anim/AnimationResult;->finished:Z

    return-void
.end method

.method public final setInitialized(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/anim/AnimationResult;->initialized:Z

    return-void
.end method
