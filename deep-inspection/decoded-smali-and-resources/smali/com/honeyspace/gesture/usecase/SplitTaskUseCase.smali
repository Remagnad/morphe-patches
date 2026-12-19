.class public final Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final _runningSplitTaskIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final runningSplitTaskIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final splitTaskRepository:Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;)V
    .locals 6
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitTaskRepository"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;->splitTaskRepository:Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;

    const-string p2, "SplitTaskUseCase"

    iput-object p2, p0, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;->tag:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase$1;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p2}, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase$1;-><init>(Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;->_runningSplitTaskIds:Ljava/util/List;

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;->runningSplitTaskIds:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getSplitTaskRepository$p(Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;)Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;->splitTaskRepository:Lcom/honeyspace/gesture/repository/task/SplitTaskRepository;

    return-object p0
.end method

.method public static final synthetic access$get_runningSplitTaskIds$p(Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;->_runningSplitTaskIds:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public final getRunningSplitTaskIds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;->runningSplitTaskIds:Ljava/util/List;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/SplitTaskUseCase;->tag:Ljava/lang/String;

    return-object p0
.end method
