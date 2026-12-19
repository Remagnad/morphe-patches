.class final Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;-><init>(Landroid/content/Context;)V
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
    c = "com.honeyspace.gesture.datasource.ExtraDisplaySource$info$1"
    f = "ExtraDisplaySource.kt"
    i = {}
    l = {
        0x6e
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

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

    new-instance v0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;-><init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/channels/ProducerScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->invoke(Lkotlinx/coroutines/channels/ProducerScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->label:I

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

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/channels/ProducerScope;

    iget-object v1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    const-string v3, "Gesture extraDisplayInfo monitor start"

    invoke-static {v1, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;

    iget-object v3, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-direct {v1, v3, p1}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;-><init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;Lkotlinx/coroutines/channels/ProducerScope;)V

    iget-object v3, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-static {v3}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->access$getDeviceStateManager$p(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Landroid/hardware/devicestate/DeviceStateManager;

    move-result-object v3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    invoke-static {v4}, Lkotlinx/coroutines/ExecutorsKt;->asExecutor(Lkotlinx/coroutines/CoroutineDispatcher;)Ljava/util/concurrent/Executor;

    move-result-object v4

    move-object v5, v1

    check-cast v5, Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;

    invoke-virtual {v3, v4, v5}, Landroid/hardware/devicestate/DeviceStateManager;->registerCallback(Ljava/util/concurrent/Executor;Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;)V

    new-instance v3, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$componentCallbacks$1;

    iget-object v4, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-direct {v3, v4, p1}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$componentCallbacks$1;-><init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;Lkotlinx/coroutines/channels/ProducerScope;)V

    iget-object v4, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-static {v4}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->access$getWindowContext(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4, v3}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    :cond_2
    new-instance v4, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;

    iget-object v5, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-direct {v4, v5, v1, v3}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$1;-><init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$componentCallbacks$1;)V

    iput v2, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->label:I

    invoke-static {p1, v4, p0}, Lkotlinx/coroutines/channels/ProduceKt;->awaitClose(Lkotlinx/coroutines/channels/ProducerScope;Lum/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
