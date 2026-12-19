.class public final Lcom/honeyspace/gesture/datasource/TopTaskSource;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/datasource/TopTaskSource$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/datasource/TopTaskSource$Companion;

.field public static final MAX_CACHED_TASK_SIZE:I = 0xa


# instance fields
.field private final _pinnedTaskId:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _runningTaskInfos:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final _runningTaskInfosVisible:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final am$delegate:Lmm/d;

.field private final dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

.field private final launcherStateSource:Lcom/honeyspace/gesture/datasource/LauncherStateSource;

.field private final pinnedTaskId:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final recentsState:Lcom/honeyspace/gesture/datasource/RecentsStateSource;

.field private final runningTaskInfos:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final runningTaskInfosVisible:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/datasource/TopTaskSource$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/datasource/TopTaskSource$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->Companion:Lcom/honeyspace/gesture/datasource/TopTaskSource$Companion;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/RecentsStateSource;Lcom/honeyspace/gesture/datasource/LauncherStateSource;)V
    .locals 9
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentsState"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "launcherStateSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->recentsState:Lcom/honeyspace/gesture/datasource/RecentsStateSource;

    iput-object p3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->launcherStateSource:Lcom/honeyspace/gesture/datasource/LauncherStateSource;

    const-string p2, "TopTaskSource"

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->tag:Ljava/lang/String;

    sget-object p2, Lcom/honeyspace/gesture/datasource/TopTaskSource$am$2;->INSTANCE:Lcom/honeyspace/gesture/datasource/TopTaskSource$am$2;

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->am$delegate:Lmm/d;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    const-string p3, "newSingleThreadExecutor()"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    sget-object p3, Lnm/o;->e:Lnm/o;

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->_runningTaskInfosVisible:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->runningTaskInfosVisible:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->_runningTaskInfos:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->runningTaskInfos:Lkotlinx/coroutines/flow/StateFlow;

    const/4 p3, -0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->_pinnedTaskId:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->pinnedTaskId:Lkotlinx/coroutines/flow/StateFlow;

    const/4 p3, 0x0

    new-instance v3, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;

    const/4 v6, 0x0

    invoke-direct {v3, p0, v6}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p1

    move-object v1, p2

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v3, Lcom/honeyspace/gesture/datasource/TopTaskSource$2;

    invoke-direct {v3, p0, v6}, Lcom/honeyspace/gesture/datasource/TopTaskSource$2;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v3, Lcom/honeyspace/gesture/datasource/TopTaskSource$3;

    invoke-direct {v3, p0, v6}, Lcom/honeyspace/gesture/datasource/TopTaskSource$3;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;Lkotlin/coroutines/Continuation;)V

    move-object v2, p3

    move v4, v7

    move-object v5, v8

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getDispatcher$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    return-object p0
.end method

.method public static final synthetic access$getLauncherStateSource$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lcom/honeyspace/gesture/datasource/LauncherStateSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->launcherStateSource:Lcom/honeyspace/gesture/datasource/LauncherStateSource;

    return-object p0
.end method

.method public static final synthetic access$getRecentsState$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lcom/honeyspace/gesture/datasource/RecentsStateSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->recentsState:Lcom/honeyspace/gesture/datasource/RecentsStateSource;

    return-object p0
.end method

.method public static final synthetic access$getScope$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public static final synthetic access$get_pinnedTaskId$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->_pinnedTaskId:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_runningTaskInfos$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->_runningTaskInfos:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_runningTaskInfosVisible$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->_runningTaskInfosVisible:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$loadTopTasks(Lcom/honeyspace/gesture/datasource/TopTaskSource;Z)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->loadTopTasks(Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$updateRunningTasks(Lcom/honeyspace/gesture/datasource/TopTaskSource;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->updateRunningTasks(Ljava/util/List;)V

    return-void
.end method

.method private final getAm()Lcom/android/systemui/shared/system/ActivityManagerWrapper;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->am$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-am>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    return-object p0
.end method

.method private final loadTopTasks(Z)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->getAm()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getRunningTasks(Z)[Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object p0, Lnm/o;->e:Lnm/o;

    :goto_0
    return-object p0
.end method

.method private final updateRunningTasks(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;)V"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->_runningTaskInfos:Lkotlinx/coroutines/flow/MutableStateFlow;

    :cond_0
    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/List;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lcom/honeyspace/gesture/datasource/TopTaskSourceKt;->access$takeMax(Ljava/util/List;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void
.end method


# virtual methods
.method public final getPinnedTaskId()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->pinnedTaskId:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getRunningTaskInfos()Lkotlinx/coroutines/flow/StateFlow;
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

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->runningTaskInfos:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getRunningTaskInfosVisible()Lkotlinx/coroutines/flow/StateFlow;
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

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->runningTaskInfosVisible:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource;->tag:Ljava/lang/String;

    return-object p0
.end method
