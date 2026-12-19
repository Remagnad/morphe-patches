.class final Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/BroadcastDispatcher;->getBroadcasts(Lcom/honeyspace/common/utils/BroadcastToken;)Lkotlinx/coroutines/flow/Flow;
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
    c = "com.honeyspace.common.utils.BroadcastDispatcher$getBroadcasts$3"
    f = "BroadcastDispatcher.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $token:Lcom/honeyspace/common/utils/BroadcastToken;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/utils/BroadcastDispatcher;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/common/utils/BroadcastToken;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher;",
            "Lcom/honeyspace/common/utils/BroadcastToken;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;->this$0:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iput-object p2, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;->$token:Lcom/honeyspace/common/utils/BroadcastToken;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;

    iget-object v0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;->this$0:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;->$token:Lcom/honeyspace/common/utils/BroadcastToken;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;-><init>(Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/common/utils/BroadcastToken;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;->invoke(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/FlowCollector<",
            "-",
            "Landroid/content/Intent;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;->this$0:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object p0, p0, Lcom/honeyspace/common/utils/BroadcastDispatcher$getBroadcasts$3;->$token:Lcom/honeyspace/common/utils/BroadcastToken;

    invoke-static {p1, p0}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->access$addToken(Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/common/utils/BroadcastToken;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
