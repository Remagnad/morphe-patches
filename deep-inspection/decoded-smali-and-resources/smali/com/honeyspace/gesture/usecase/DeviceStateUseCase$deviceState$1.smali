.class final Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/repository/display/DisplayRepository;Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)V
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
    c = "com.honeyspace.gesture.usecase.DeviceStateUseCase$deviceState$1"
    f = "DeviceStateUseCase.kt"
    i = {}
    l = {
        0x3c
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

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

    new-instance v0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;-><init>(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/channels/ProducerScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->invoke(Lkotlinx/coroutines/channels/ProducerScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/channels/ProducerScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/channels/ProducerScope<",
            "-",
            "Lcom/honeyspace/gesture/entity/DeviceState;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->label:I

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

    iget-object p1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/channels/ProducerScope;

    iget-object v1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-static {v1}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->access$getNaviData$p(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    iget-object v3, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-static {v3}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->access$getDisplayRepository$p(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;)Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->getInfo()Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    iget-object v4, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-static {v4}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->access$getDisplayRepository$p(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;)Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/gesture/repository/display/DisplayRepository;->getExtraInfo()Lkotlinx/coroutines/flow/Flow;

    move-result-object v4

    iget-object v5, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-static {v5}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->access$getTaskChangerRepository$p(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;)Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->getTaskChangerOverlayWindow()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    new-instance v6, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;

    iget-object v7, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    const/4 v8, 0x0

    invoke-direct {v6, v7, v8}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;-><init>(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3, v4, v5, v6}, Lkotlinx/coroutines/flow/FlowKt;->combine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/h;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    new-instance v3, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$2;

    iget-object v4, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-direct {v3, p1, v4, v8}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$2;-><init>(Lkotlinx/coroutines/channels/ProducerScope;Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lkotlin/coroutines/Continuation;)V

    iput v2, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->label:I

    invoke-static {v1, v3, p0}, Lkotlinx/coroutines/flow/FlowKt;->collectLatest(Lkotlinx/coroutines/flow/Flow;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
