.class final Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;-><init>(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lsf/e;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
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
    c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$7"
    f = "TaskChangerRepository.kt"
    i = {}
    l = {
        0x93
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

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

    new-instance p1, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->label:I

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

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->access$get_taskChangerEnabled$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-static {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->access$getGlobalSettingsDataSource$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v1

    invoke-static {}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->access$getTASK_CHANGER_LAYOUT_TYPE$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v3

    invoke-interface {v1, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    iget-object v3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-static {v3}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->access$getGlobalSettingsDataSource$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->Companion:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$Companion;->getTASK_CHANGER_CIRCULAR_LIST()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7$1;

    iget-object v5, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7$1;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v1, v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->combine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/g;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;->label:I

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->collect(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
