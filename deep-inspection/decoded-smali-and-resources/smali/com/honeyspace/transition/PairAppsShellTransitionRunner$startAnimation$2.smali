.class final Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->startAnimation(Landroid/os/IBinder;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Landroid/window/IRemoteTransitionFinishedCallback;)V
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
    c = "com.honeyspace.transition.PairAppsShellTransitionRunner$startAnimation$2"
    f = "PairAppsShellTransitionRunner.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $info:Landroid/window/TransitionInfo;

.field final synthetic $t:Landroid/view/SurfaceControl$Transaction;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/transition/PairAppsShellTransitionRunner;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/PairAppsShellTransitionRunner;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/PairAppsShellTransitionRunner;",
            "Landroid/window/TransitionInfo;",
            "Landroid/view/SurfaceControl$Transaction;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->this$0:Lcom/honeyspace/transition/PairAppsShellTransitionRunner;

    iput-object p2, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->$info:Landroid/window/TransitionInfo;

    iput-object p3, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->$t:Landroid/view/SurfaceControl$Transaction;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;

    iget-object v0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->this$0:Lcom/honeyspace/transition/PairAppsShellTransitionRunner;

    iget-object v1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->$info:Landroid/window/TransitionInfo;

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->$t:Landroid/view/SurfaceControl$Transaction;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;-><init>(Lcom/honeyspace/transition/PairAppsShellTransitionRunner;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->this$0:Lcom/honeyspace/transition/PairAppsShellTransitionRunner;

    iget-object v0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->$info:Landroid/window/TransitionInfo;

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$startAnimation$2;->$t:Landroid/view/SurfaceControl$Transaction;

    invoke-static {p1, v0, p0}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->access$composePairAppsLaunchAnimator(Lcom/honeyspace/transition/PairAppsShellTransitionRunner;Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
