.class final Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->onAnimationStart(Landroid/view/IRecentsAnimationController;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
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
    c = "com.honeyspace.transition.ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1"
    f = "ShellTransitionManager.kt"
    i = {}
    l = {
        0x2ba
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $apps:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $homeContentInsets:Landroid/graphics/Rect;

.field final synthetic $listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

.field final synthetic $minimizedHomeBounds:Landroid/graphics/Rect;

.field final synthetic $wallpapers:[Landroid/view/RemoteAnimationTarget;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/RecentsAnimation;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/ShellTransitionManager;",
            "Lcom/honeyspace/sdk/transition/RecentsAnimation;",
            "[",
            "Landroid/view/RemoteAnimationTarget;",
            "[",
            "Landroid/view/RemoteAnimationTarget;",
            "Landroid/graphics/Rect;",
            "Landroid/graphics/Rect;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    iput-object p4, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$wallpapers:[Landroid/view/RemoteAnimationTarget;

    iput-object p5, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$homeContentInsets:Landroid/graphics/Rect;

    iput-object p6, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$minimizedHomeBounds:Landroid/graphics/Rect;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance p1, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    iget-object v3, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    iget-object v4, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$wallpapers:[Landroid/view/RemoteAnimationTarget;

    iget-object v5, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$homeContentInsets:Landroid/graphics/Rect;

    iget-object v6, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$minimizedHomeBounds:Landroid/graphics/Rect;

    move-object v0, p1

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/RecentsAnimation;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->label:I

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

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getMainImmediateDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1$1;

    iget-object v4, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-object v5, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    iget-object v6, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    iget-object v7, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$wallpapers:[Landroid/view/RemoteAnimationTarget;

    iget-object v8, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$homeContentInsets:Landroid/graphics/Rect;

    iget-object v9, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->$minimizedHomeBounds:Landroid/graphics/Rect;

    const/4 v10, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/RecentsAnimation;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;Lkotlin/coroutines/Continuation;)V

    iput v2, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1;->label:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
