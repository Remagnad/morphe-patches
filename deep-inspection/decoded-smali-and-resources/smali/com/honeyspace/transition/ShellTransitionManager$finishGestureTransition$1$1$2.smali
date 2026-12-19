.class final Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation


# instance fields
.field final synthetic $$this$launch:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $closeTransitionCallback:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;->$closeTransitionCallback:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;->emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of p1, p2, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;

    if-eqz p1, :cond_0

    move-object p1, p2

    check-cast p1, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;

    iget v0, p1, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;->label:I

    const/high16 v1, -0x80000000

    and-int v2, v0, v1

    if-eqz v2, :cond_0

    sub-int/2addr v0, v1

    iput v0, p1, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;->label:I

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, p1, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 2
    iget v1, p1, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v3, :cond_1

    iget-object p0, p1, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    .line 3
    iget-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    sget-object v1, Lcom/honeyspace/transition/ShellTransitionManager;->Companion:Lcom/honeyspace/transition/ShellTransitionManager$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/transition/ShellTransitionManager$Companion;->getTransitionRunning()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "transitionRunning END! : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 4
    iget-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p2}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getMainImmediateDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    new-instance v1, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$1;

    iget-object v4, p0, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;->$closeTransitionCallback:Ljava/lang/Runnable;

    invoke-direct {v1, v4, v2}, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$1;-><init>(Ljava/lang/Runnable;Lkotlin/coroutines/Continuation;)V

    iput-object p0, p1, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;->L$0:Ljava/lang/Object;

    iput v3, p1, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2$emit$1;->label:I

    invoke-static {p2, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    .line 5
    :cond_3
    :goto_1
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1$2;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, v2, v3, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 6
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
