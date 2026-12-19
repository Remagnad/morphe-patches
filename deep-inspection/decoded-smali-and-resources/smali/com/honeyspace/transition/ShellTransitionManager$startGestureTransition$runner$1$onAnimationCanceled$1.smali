.class final Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->onAnimationCanceled([I[Landroid/window/TaskSnapshot;)V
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
    c = "com.honeyspace.transition.ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1"
    f = "ShellTransitionManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/RecentsAnimation;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/ShellTransitionManager;",
            "Lcom/honeyspace/sdk/transition/RecentsAnimation;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->$listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->$listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    invoke-direct {v0, v1, p0, p2}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/RecentsAnimation;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->label:I

    if-nez v0, :cond_4

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getRecentsAnimationController$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/remote/RecentsAnimationController;

    move-result-object p1

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->cancel()V

    move-object p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v1, 0x0

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-virtual {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getOpenTransitionInfo()Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getOpenOngoing()Z

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    if-eqz v3, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreenManager;->isNormalHomescreen()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_2
    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$executeRestRunnables(Lcom/honeyspace/transition/ShellTransitionManager;)V

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->$listener:Lcom/honeyspace/sdk/transition/RecentsAnimation;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-interface {p1, v2}, Lcom/honeyspace/sdk/transition/RecentsAnimation;->onAnimationCanceled(Ljava/util/HashMap;)V

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/ShellTransitionManager;->setRunningGestureTransition(Z)V

    return-object v0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
