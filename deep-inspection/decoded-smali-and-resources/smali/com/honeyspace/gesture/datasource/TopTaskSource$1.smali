.class final Lcom/honeyspace/gesture/datasource/TopTaskSource$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/TopTaskSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/RecentsStateSource;Lcom/honeyspace/gesture/datasource/LauncherStateSource;)V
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
    c = "com.honeyspace.gesture.datasource.TopTaskSource$1"
    f = "TopTaskSource.kt"
    i = {
        0x0
    }
    l = {
        0x7e
    }
    m = "invokeSuspend"
    n = {
        "listener"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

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

    new-instance v0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->L$0:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$get_runningTaskInfosVisible$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    :cond_2
    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/util/List;

    invoke-static {v1, v2}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$loadTopTasks(Lcom/honeyspace/gesture/datasource/TopTaskSource;Z)Ljava/util/List;

    move-result-object v5

    invoke-interface {p1, v4, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance p1, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;

    iget-object v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-direct {p1, v1}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const-string v4, "registerTaskStackListener"

    invoke-static {v1, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :try_start_1
    invoke-static {}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->getInstance()Lcom/android/systemui/shared/system/TaskStackChangeListeners;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->registerTaskStackListener(Lcom/android/systemui/shared/system/TaskStackChangeListener;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$2;

    iget-object v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const/4 v7, 0x0

    invoke-direct {v6, v1, v7}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$2;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->label:I

    invoke-static {p0}, Lkotlinx/coroutines/DelayKt;->awaitCancellation(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v1, v0, :cond_3

    return-object v0

    :cond_3
    move-object v0, p1

    :goto_0
    :try_start_2
    new-instance p1, Landroidx/fragment/app/y;

    invoke-direct {p1}, Landroidx/fragment/app/y;-><init>()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_1
    move-exception v0

    move-object v9, v0

    move-object v0, p1

    move-object p1, v9

    :goto_1
    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const-string v1, "unregisterTaskStackListener"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->getInstance()Lcom/android/systemui/shared/system/TaskStackChangeListeners;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->unregisterTaskStackListener(Lcom/android/systemui/shared/system/TaskStackChangeListener;)V

    throw p1
.end method
