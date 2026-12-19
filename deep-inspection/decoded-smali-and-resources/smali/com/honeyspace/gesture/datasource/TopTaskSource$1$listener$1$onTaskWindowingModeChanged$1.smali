.class final Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->onTaskWindowingModeChanged(I)V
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
    c = "com.honeyspace.gesture.datasource.TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1"
    f = "TopTaskSource.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $taskId:I

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    iput p2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->$taskId:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    iget p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->$taskId:I

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->label:I

    if-nez v0, :cond_4

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    iget v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->$taskId:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onTaskWindowingModeChanged() called with: taskId = ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$loadTopTasks(Lcom/honeyspace/gesture/datasource/TopTaskSource;Z)Ljava/util/List;

    move-result-object p1

    iget v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->$taskId:I

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/app/ActivityManager$RunningTaskInfo;

    iget v3, v3, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    if-ne v3, v1, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v0

    :goto_0
    if-eqz v3, :cond_0

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    check-cast v2, Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz v2, :cond_3

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {p0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$get_runningTaskInfos$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-static {p1, v2}, Lcom/honeyspace/gesture/datasource/TopTaskSourceKt;->access$replace(Ljava/util/List;Landroid/app/ActivityManager$RunningTaskInfo;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$updateRunningTasks(Lcom/honeyspace/gesture/datasource/TopTaskSource;Ljava/util/List;)V

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
