.class final Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/utils/UserUnlockSource;)V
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
    c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$1"
    f = "RecentInteraction.kt"
    i = {}
    l = {
        0xd5
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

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

    new-instance p1, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;-><init>(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    invoke-static {p1}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->access$getUserUnlockSource$p(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;)Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1$invokeSuspend$$inlined$awaitUserUnlocked$1;

    invoke-direct {v1, v2}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1$invokeSuspend$$inlined$awaitUserUnlocked$1;-><init>(Lkotlin/coroutines/Continuation;)V

    iput v3, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->label:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    invoke-static {p1}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->access$getTaskPositionEvent(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1$1;

    iget-object v1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1$1;-><init>(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    invoke-static {v0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->access$getDispatcher$p(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$1;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    invoke-static {p0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->access$getScope$p(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
