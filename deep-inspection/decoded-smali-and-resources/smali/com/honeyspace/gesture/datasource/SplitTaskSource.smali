.class public final Lcom/honeyspace/gesture/datasource/SplitTaskSource;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final _stagePositions:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/gesture/entity/StagePositions;",
            ">;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final splitScreen:Lcom/android/wm/shell/splitscreen/d;

.field private final stagePositions:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/gesture/entity/StagePositions;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/android/wm/shell/splitscreen/d;)V
    .locals 12
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitScreen"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->splitScreen:Lcom/android/wm/shell/splitscreen/d;

    const-string p2, "SplitTaskSource"

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->tag:Ljava/lang/String;

    new-instance p2, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-direct {p2}, Lcom/honeyspace/gesture/entity/StagePositions;-><init>()V

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->_stagePositions:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->stagePositions:Lkotlinx/coroutines/flow/StateFlow;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/datasource/SplitTaskSource$1;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p2}, Lcom/honeyspace/gesture/datasource/SplitTaskSource$1;-><init>(Lcom/honeyspace/gesture/datasource/SplitTaskSource;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2;

    invoke-direct {v9, p0, p2}, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2;-><init>(Lcom/honeyspace/gesture/datasource/SplitTaskSource;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    move-object v6, p1

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getScope$p(Lcom/honeyspace/gesture/datasource/SplitTaskSource;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public static final synthetic access$getSplitScreen$p(Lcom/honeyspace/gesture/datasource/SplitTaskSource;)Lcom/android/wm/shell/splitscreen/d;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->splitScreen:Lcom/android/wm/shell/splitscreen/d;

    return-object p0
.end method

.method public static final synthetic access$get_stagePositions$p(Lcom/honeyspace/gesture/datasource/SplitTaskSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->_stagePositions:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$resetTaskId(Lcom/honeyspace/gesture/datasource/SplitTaskSource;Lkotlinx/coroutines/flow/MutableStateFlow;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->resetTaskId(Lkotlinx/coroutines/flow/MutableStateFlow;I)V

    return-void
.end method

.method private final resetTaskId(Lkotlinx/coroutines/flow/MutableStateFlow;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/gesture/entity/StagePositions;",
            ">;I)V"
        }
    .end annotation

    new-instance p0, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/StagePositions;->getMain()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-static {v0, v1, v1, v2, v3}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;->copy$default(Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;IIILjava/lang/Object;)Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v0

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/StagePositions;->getSide()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v4

    invoke-static {v4, v1, v1, v2, v3}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;->copy$default(Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;IIILjava/lang/Object;)Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v4

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-virtual {v5}, Lcom/honeyspace/gesture/entity/StagePositions;->getCell()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v5

    invoke-static {v5, v1, v1, v2, v3}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;->copy$default(Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;IIILjava/lang/Object;)Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v3

    invoke-direct {p0, v0, v4, v3}, Lcom/honeyspace/gesture/entity/StagePositions;-><init>(Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;)V

    new-array v0, v2, [Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/StagePositions;->getMain()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/StagePositions;->getSide()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/StagePositions;->getCell()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v4

    aput-object v4, v0, v2

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-virtual {v5}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;->getTaskId()I

    move-result v5

    if-ne v5, p2, :cond_1

    move v5, v3

    goto :goto_1

    :cond_1
    move v5, v1

    :goto_1
    if-eqz v5, :cond_0

    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;->setTaskId(I)V

    goto :goto_2

    :cond_3
    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-interface {p1, p2, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    return-void
.end method

.method private final toList(Lkotlinx/coroutines/flow/MutableStateFlow;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/gesture/entity/StagePositions;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;",
            ">;"
        }
    .end annotation

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/StagePositions;->getMain()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;->getPosition()I

    move-result p0

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-nez p0, :cond_0

    new-array p0, v3, [Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-virtual {v3}, Lcom/honeyspace/gesture/entity/StagePositions;->getMain()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v3

    aput-object v3, p0, v2

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/StagePositions;->getSide()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v2

    aput-object v2, p0, v1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/StagePositions;->getCell()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object p1

    aput-object p1, p0, v0

    invoke-static {p0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-array p0, v3, [Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-virtual {v3}, Lcom/honeyspace/gesture/entity/StagePositions;->getSide()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v3

    aput-object v3, p0, v2

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/StagePositions;->getMain()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object v2

    aput-object v2, p0, v1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/gesture/entity/StagePositions;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/StagePositions;->getCell()Lcom/honeyspace/gesture/entity/StagePositions$StagePosition;

    move-result-object p1

    aput-object p1, p0, v0

    invoke-static {p0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final getStagePositions()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/gesture/entity/StagePositions;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->stagePositions:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->tag:Ljava/lang/String;

    return-object p0
.end method
