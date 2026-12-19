.class public final Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final _runningSplitTaskIds:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final runningSplitTaskIds:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final splitTaskSource:Lcom/honeyspace/gesture/datasource/SplitTaskSource;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/SplitTaskSource;)V
    .locals 6
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitTaskSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;->splitTaskSource:Lcom/honeyspace/gesture/datasource/SplitTaskSource;

    const-string p2, "SplitTaskRepository"

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;->tag:Ljava/lang/String;

    sget-object p2, Lnm/o;->e:Lnm/o;

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;->_runningSplitTaskIds:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;->runningSplitTaskIds:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository$1;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p2}, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository$1;-><init>(Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getSplitTaskSource$p(Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;)Lcom/honeyspace/gesture/datasource/SplitTaskSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;->splitTaskSource:Lcom/honeyspace/gesture/datasource/SplitTaskSource;

    return-object p0
.end method

.method public static final synthetic access$get_runningSplitTaskIds$p(Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;->_runningSplitTaskIds:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$toList(Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;Lcom/honeyspace/gesture/entity/StagePositions;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;->toList(Lcom/honeyspace/gesture/entity/StagePositions;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final toList(Lcom/honeyspace/gesture/entity/StagePositions;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/entity/StagePositions;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/StagePositions;->getMain()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;->getPosition()I

    move-result p0

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-nez p0, :cond_0

    new-array p0, v3, [Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/StagePositions;->getMain()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v3

    aput-object v3, p0, v2

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/StagePositions;->getSide()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v2

    aput-object v2, p0, v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/StagePositions;->getCell()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object p1

    aput-object p1, p0, v0

    invoke-static {p0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-array p0, v3, [Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/StagePositions;->getSide()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v3

    aput-object v3, p0, v2

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/StagePositions;->getMain()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v2

    aput-object v2, p0, v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/StagePositions;->getCell()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object p1

    aput-object p1, p0, v0

    invoke-static {p0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final getRunningSplitTaskIds()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;->runningSplitTaskIds:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;->tag:Ljava/lang/String;

    return-object p0
.end method
