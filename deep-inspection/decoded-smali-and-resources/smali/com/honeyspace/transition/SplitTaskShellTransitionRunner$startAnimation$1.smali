.class final Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->startAnimation(Landroid/os/IBinder;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Landroid/window/IRemoteTransitionFinishedCallback;)V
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
    c = "com.honeyspace.transition.SplitTaskShellTransitionRunner$startAnimation$1"
    f = "SplitTaskShellTransitionRunner.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $finishAdapter:Ljava/lang/Runnable;

.field final synthetic $info:Landroid/window/TransitionInfo;

.field final synthetic $t:Landroid/view/SurfaceControl$Transaction;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Ljava/lang/Runnable;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;",
            "Landroid/window/TransitionInfo;",
            "Landroid/view/SurfaceControl$Transaction;",
            "Ljava/lang/Runnable;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    iput-object p2, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->$info:Landroid/window/TransitionInfo;

    iput-object p3, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->$t:Landroid/view/SurfaceControl$Transaction;

    iput-object p4, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->$finishAdapter:Ljava/lang/Runnable;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance p1, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;

    iget-object v1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    iget-object v2, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->$info:Landroid/window/TransitionInfo;

    iget-object v3, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->$t:Landroid/view/SurfaceControl$Transaction;

    iget-object v4, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->$finishAdapter:Ljava/lang/Runnable;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;-><init>(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Ljava/lang/Runnable;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    iget-object v0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->$info:Landroid/window/TransitionInfo;

    iget-object v1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->$t:Landroid/view/SurfaceControl$Transaction;

    iget-object p0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$startAnimation$1;->$finishAdapter:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1, p0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->access$composeRecentsSplitLaunchAnimator(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Ljava/lang/Runnable;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
