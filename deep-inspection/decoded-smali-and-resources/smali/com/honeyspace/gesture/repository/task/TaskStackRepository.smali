.class public final Lcom/honeyspace/gesture/repository/task/TaskStackRepository;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private _taskListFrozen:Z

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;

.field private final taskStackSource:Lcom/honeyspace/gesture/datasource/TaskStackSource;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/TaskStackSource;)V
    .locals 6
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskStackSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;->taskStackSource:Lcom/honeyspace/gesture/datasource/TaskStackSource;

    const-string p2, "TaskStackRepository"

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;->tag:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/repository/task/TaskStackRepository$1;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p2}, Lcom/honeyspace/gesture/repository/task/TaskStackRepository$1;-><init>(Lcom/honeyspace/gesture/repository/task/TaskStackRepository;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getTaskStackSource$p(Lcom/honeyspace/gesture/repository/task/TaskStackRepository;)Lcom/honeyspace/gesture/datasource/TaskStackSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;->taskStackSource:Lcom/honeyspace/gesture/datasource/TaskStackSource;

    return-object p0
.end method

.method public static final synthetic access$set_taskListFrozen$p(Lcom/honeyspace/gesture/repository/task/TaskStackRepository;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;->_taskListFrozen:Z

    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskListFrozen()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;->_taskListFrozen:Z

    return p0
.end method
