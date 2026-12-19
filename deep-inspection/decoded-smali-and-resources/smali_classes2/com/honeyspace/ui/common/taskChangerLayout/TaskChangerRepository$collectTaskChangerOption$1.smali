.class final Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->collectTaskChangerOption(Lkotlinx/coroutines/CoroutineScope;Lum/a;)V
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
    c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$collectTaskChangerOption$1"
    f = "TaskChangerRepository.kt"
    i = {}
    l = {
        0xac
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $callback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lum/a;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;",
            "Lum/a;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->$callback:Lum/a;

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

    new-instance p1, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->$callback:Lum/a;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lum/a;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 p1, 0x7

    new-array p1, p1, [Lkotlinx/coroutines/flow/Flow;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getTaskChangerEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    const/4 v3, 0x0

    aput-object v1, p1, v3

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getTaskChangerLayout()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    aput-object v1, p1, v2

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getMiniModeEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, p1, v3

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getSuggestedAppsEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    const/4 v3, 0x3

    aput-object v1, p1, v3

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getSearchButtonEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    const/4 v3, 0x4

    aput-object v1, p1, v3

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getAppLabelEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    const/4 v3, 0x5

    aput-object v1, p1, v3

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getCircularListEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    const/4 v3, 0x6

    aput-object v1, p1, v3

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iget-object v3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->$callback:Lum/a;

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1;

    invoke-direct {v4, p1, v1, v3}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1;-><init>([Lkotlinx/coroutines/flow/Flow;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lum/a;)V

    iput v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->label:I

    invoke-static {v4, p0}, Lkotlinx/coroutines/flow/FlowKt;->collect(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
