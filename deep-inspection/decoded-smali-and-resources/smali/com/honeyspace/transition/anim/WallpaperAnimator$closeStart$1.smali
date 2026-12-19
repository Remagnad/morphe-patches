.class final Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/anim/WallpaperAnimator;->closeStart(Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.transition.anim.WallpaperAnimator$closeStart$1"
    f = "WallpaperAnimator.kt"
    i = {}
    l = {
        0x5d
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/anim/WallpaperAnimator;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;-><init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->getRefreshRate()Lcom/honeyspace/transition/datasource/RefreshRateSource;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/transition/datasource/RefreshRateSource;->getSingleFrameMs()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    int-to-long v3, p1

    const/4 p1, 0x2

    int-to-long v5, p1

    mul-long/2addr v3, v5

    iput v2, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;->label:I

    invoke-static {v3, v4, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-static {p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->access$getRunningAnim$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;)Landroid/animation/ValueAnimator;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->pause()V

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->access$setPauseJob$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lkotlinx/coroutines/Job;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
