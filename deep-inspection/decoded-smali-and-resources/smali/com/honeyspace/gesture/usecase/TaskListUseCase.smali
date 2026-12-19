.class public final Lcom/honeyspace/gesture/usecase/TaskListUseCase;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/usecase/TaskListUseCase$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/usecase/TaskListUseCase$Companion;

.field private static final MAX_VISIBLE_COVER_SCREEN_SPLIT_TASKS:I = 0x2


# instance fields
.field private final applicationContext:Landroid/content/Context;

.field private final taskListRepository:Lcom/honeyspace/gesture/repository/task/TaskListRepository;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/usecase/TaskListUseCase$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/usecase/TaskListUseCase$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/usecase/TaskListUseCase;->Companion:Lcom/honeyspace/gesture/usecase/TaskListUseCase$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/gesture/repository/task/TaskListRepository;Landroid/content/Context;)V
    .locals 1
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "taskListRepository"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applicationContext"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/TaskListUseCase;->taskListRepository:Lcom/honeyspace/gesture/repository/task/TaskListRepository;

    iput-object p2, p0, Lcom/honeyspace/gesture/usecase/TaskListUseCase;->applicationContext:Landroid/content/Context;

    return-void
.end method

.method private final isCoverDisplay()Z
    .locals 1

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TaskListUseCase;->applicationContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v0, 0x5

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final getTaskListFlow()Lkotlinx/coroutines/flow/Flow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/honeyspace/gesture/usecase/TaskListUseCase;->isCoverDisplay()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TaskListUseCase;->taskListRepository:Lcom/honeyspace/gesture/repository/task/TaskListRepository;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->getTaskListData(I)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TaskListUseCase;->taskListRepository:Lcom/honeyspace/gesture/repository/task/TaskListRepository;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/task/TaskListRepository;->getTaskListData()Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    :goto_0
    return-object p0
.end method
