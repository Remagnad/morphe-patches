.class public final Lcom/honeyspace/gesture/repository/task/TopTaskRepository;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final _topTasks:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

.field private hasFreeForm:Z

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final topTaskSource:Lcom/honeyspace/gesture/datasource/TopTaskSource;

.field private final topTasks:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/TopTaskSource;)V
    .locals 7
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "topTaskSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->topTaskSource:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    const-string v0, "newSingleThreadExecutor()"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    sget-object v0, Lnm/o;->e:Lnm/o;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->_topTasks:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->topTasks:Lkotlinx/coroutines/flow/StateFlow;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/repository/task/TopTaskRepository$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/gesture/repository/task/TopTaskRepository$1;-><init>(Lcom/honeyspace/gesture/repository/task/TopTaskRepository;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v4, Lcom/honeyspace/gesture/repository/task/TopTaskRepository$2;

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/gesture/repository/task/TopTaskRepository$2;-><init>(Lcom/honeyspace/gesture/repository/task/TopTaskRepository;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getTopTaskSource$p(Lcom/honeyspace/gesture/repository/task/TopTaskRepository;)Lcom/honeyspace/gesture/datasource/TopTaskSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->topTaskSource:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    return-object p0
.end method

.method public static final synthetic access$get_topTasks$p(Lcom/honeyspace/gesture/repository/task/TopTaskRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->_topTasks:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method


# virtual methods
.method public final getHasFreeForm()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->hasFreeForm:Z

    return p0
.end method

.method public final getTopTaskOnlyVisible()Lkotlinx/coroutines/flow/Flow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->topTaskSource:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->getRunningTaskInfos()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    return-object p0
.end method

.method public final getTopTasks()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->topTasks:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final setHasFreeForm(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->hasFreeForm:Z

    return-void
.end method
