.class public final Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/f;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3"
    f = "TaskChangerRepository.kt"
    i = {}
    l = {
        0xee
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $callback$inlined:Lum/a;

.field private synthetic L$0:Ljava/lang/Object;

.field synthetic L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;


# direct methods
.method public constructor <init>(Lkotlin/coroutines/Continuation;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lum/a;)V
    .locals 0

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iput-object p3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->$callback$inlined:Lum/a;

    const/4 p2, 0x3

    invoke-direct {p0, p2, p1}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, [Ljava/lang/Object;

    check-cast p3, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->invoke(Lkotlinx/coroutines/flow/FlowCollector;[Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/flow/FlowCollector;[Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/FlowCollector<",
            "-",
            "Lmm/n;",
            ">;[",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->$callback$inlined:Lum/a;

    invoke-direct {v0, p3, v1, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;-><init>(Lkotlin/coroutines/Continuation;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lum/a;)V

    iput-object p1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->L$1:Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->label:I

    sget-object v2, Lmm/n;->a:Lmm/n;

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

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->L$1:Ljava/lang/Object;

    check-cast v1, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    const/4 v5, 0x0

    aget-object v5, v1, v5

    aget-object v6, v1, v3

    const/4 v7, 0x2

    aget-object v7, v1, v7

    const/4 v8, 0x3

    aget-object v8, v1, v8

    const/4 v9, 0x4

    aget-object v9, v1, v9

    const/4 v10, 0x5

    aget-object v10, v1, v10

    const/4 v11, 0x6

    aget-object v1, v1, v11

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "runAndCollectTaskChangerOption, taskChangerEnabled = "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", taskChangerLayout = "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", miniModeEnabled = "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", suggestedAppsEnabled = "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", searchButtonEnabled = "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", appLabelEnabled = "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", circularListEnabled = "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->$callback$inlined:Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    iput v3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;->label:I

    invoke-interface {p1, v2, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    return-object v2
.end method
