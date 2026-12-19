.class final Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->ready()V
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
    c = "com.honeyspace.ui.common.entity.HoneyPot$HoneyDrawingMonitor$ready$1"
    f = "HoneyPot.kt"
    i = {}
    l = {
        0x194
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

.field final synthetic this$1:Lcom/honeyspace/ui/common/entity/HoneyPot;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    iput-object p2, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->this$1:Lcom/honeyspace/ui/common/entity/HoneyPot;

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

    new-instance p1, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->this$1:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    invoke-static {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->access$getDrawingFinishedStateList(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->this$1:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const-string v0, "HoneyDrawingMonitor.ready():child is empty "

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    invoke-static {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->access$finishSelfDrawing(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)V

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlinx/coroutines/flow/StateFlow;

    new-instance v3, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1$1$1;

    invoke-direct {v3, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1$1$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)V

    iput v2, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;->label:I

    invoke-interface {p1, v3, p0}, Lkotlinx/coroutines/flow/SharedFlow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
