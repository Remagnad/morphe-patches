.class final Lcom/honeyspace/common/performance/PerformanceManager$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/performance/PerformanceManager;-><init>(Lcom/honeyspace/common/performance/PerformancePolicy;Lcom/honeyspace/common/performance/BinderChecker;Lcom/honeyspace/common/performance/FrameChecker;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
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
    c = "com.honeyspace.common.performance.PerformanceManager$1"
    f = "PerformanceManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/performance/PerformanceManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/performance/PerformanceManager;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/performance/PerformanceManager;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/performance/PerformanceManager$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/performance/PerformanceManager$1;->this$0:Lcom/honeyspace/common/performance/PerformanceManager;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/honeyspace/common/performance/PerformanceManager$1;

    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformanceManager$1;->this$0:Lcom/honeyspace/common/performance/PerformanceManager;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/common/performance/PerformanceManager$1;-><init>(Lcom/honeyspace/common/performance/PerformanceManager;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/common/performance/PerformanceManager$1;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/performance/PerformanceManager$1;->invoke(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/performance/PerformanceManager$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/performance/PerformanceManager$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/performance/PerformanceManager$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/common/performance/PerformanceManager$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/common/performance/PerformanceManager$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    const-string v0, "enable"

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformanceManager$1;->this$0:Lcom/honeyspace/common/performance/PerformanceManager;

    invoke-static {p0}, Lcom/honeyspace/common/performance/PerformanceManager;->access$enableAll(Lcom/honeyspace/common/performance/PerformanceManager;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformanceManager$1;->this$0:Lcom/honeyspace/common/performance/PerformanceManager;

    invoke-static {p0}, Lcom/honeyspace/common/performance/PerformanceManager;->access$disableAll(Lcom/honeyspace/common/performance/PerformanceManager;)V

    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
