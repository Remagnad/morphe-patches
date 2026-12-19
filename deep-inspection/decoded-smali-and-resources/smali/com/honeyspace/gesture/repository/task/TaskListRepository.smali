.class public final Lcom/honeyspace/gesture/repository/task/TaskListRepository;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final context:Landroid/content/Context;

.field private final immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final recentTaskDataSource:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/RecentTaskDataSource;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "immediateDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentTaskDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p3, p0, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->recentTaskDataSource:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    const-string p1, "TaskListRepository"

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->tag:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$fetchTaskList(Lcom/honeyspace/gesture/repository/task/TaskListRepository;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->fetchTaskList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final fetchTaskList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;

    iget v1, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;-><init>(Lcom/honeyspace/gesture/repository/task/TaskListRepository;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-wide v1, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->J$0:J

    iget-object p0, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->L$1:Ljava/lang/Object;

    check-cast p0, Lkotlin/jvm/internal/z;

    iget-object v0, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, p1

    move-object p1, p0

    move-object p0, v0

    move-object v0, v8

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Lkotlin/jvm/internal/z;

    invoke-direct {p1}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-static {}, Len/d;->a()J

    move-result-wide v4

    iget-object v2, p0, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->recentTaskDataSource:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    iput-object p0, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->L$1:Ljava/lang/Object;

    iput-wide v4, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->J$0:J

    iput v3, v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$fetchTaskList$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v2, v6, v0, v3, v7}, Lcom/honeyspace/sdk/source/RecentTaskDataSource$DefaultImpls;->getRecentTaskData$default(Lcom/honeyspace/sdk/source/RecentTaskDataSource;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_3

    return-object v1

    :cond_3
    move-wide v1, v4

    :goto_1
    check-cast v0, Ljava/util/List;

    sget-object v3, Lcom/honeyspace/ui/common/util/GroupTask;->Companion:Lcom/honeyspace/ui/common/util/GroupTask$Companion;

    iget-object v4, p0, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->context:Landroid/content/Context;

    invoke-virtual {v3, v0, v4}, Lcom/honeyspace/ui/common/util/GroupTask$Companion;->convertTaskList(Ljava/util/List;Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-static {v1, v2}, Len/e;->a(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Len/a;->f(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fetchTaskList duration : "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    return-object p0
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskListData()Lkotlinx/coroutines/flow/Flow;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;>;"
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$getTaskListData$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/honeyspace/gesture/repository/task/TaskListRepository$getTaskListData$1;-><init>(Lcom/honeyspace/gesture/repository/task/TaskListRepository;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method

.method public final getTaskListData(I)Lkotlinx/coroutines/flow/Flow;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;>;"
        }
    .end annotation

    .line 3
    new-instance v0, Lcom/honeyspace/gesture/repository/task/TaskListRepository$getTaskListData$2;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/honeyspace/gesture/repository/task/TaskListRepository$getTaskListData$2;-><init>(Lcom/honeyspace/gesture/repository/task/TaskListRepository;ILkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    .line 4
    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method
