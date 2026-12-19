.class final Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;

.field final synthetic this$1:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$1:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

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

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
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

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string v1, "open animation start"

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$1:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->access$getOpenCallbackWaitingJob$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)Lkotlinx/coroutines/Job;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-static {p0, v0, p2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$1:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->access$getOpenCallbackWaitingJob$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)Lkotlinx/coroutines/Job;

    move-result-object p1

    if-nez p1, :cond_1

    .line 5
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string p2, "open start"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 6
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$1:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->access$getScope$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1$1;

    iget-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$1:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    invoke-direct {v4, p2, p0, v0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->access$setOpenCallbackWaitingJob$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;Lkotlinx/coroutines/Job;)V

    goto :goto_0

    .line 7
    :cond_1
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string v1, "open normal end"

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 8
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$1:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->setOpenOngoing(Z)V

    .line 9
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$1:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->access$getEndCallback$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)Lum/a;

    move-result-object p1

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    .line 10
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo$1$1;->this$1:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->access$getAnimationOngoingJob$p(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)Lkotlinx/coroutines/Job;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-static {p0, v0, p2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 11
    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
