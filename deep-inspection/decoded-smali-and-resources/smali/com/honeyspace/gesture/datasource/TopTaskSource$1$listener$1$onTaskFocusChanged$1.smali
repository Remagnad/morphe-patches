.class final Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->onTaskFocusChanged(IZ)V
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
    c = "com.honeyspace.gesture.datasource.TopTaskSource$1$listener$1$onTaskFocusChanged$1"
    f = "TopTaskSource.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $focused:Z

.field final synthetic $taskId:I

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

.field final synthetic this$1:Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;


# direct methods
.method public constructor <init>(ZLcom/honeyspace/gesture/datasource/TopTaskSource;ILcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource;",
            "I",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->$focused:Z

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    iput p3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->$taskId:I

    iput-object p4, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->this$1:Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance p1, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;

    iget-boolean v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->$focused:Z

    iget-object v2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    iget v3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->$taskId:I

    iget-object v4, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->this$1:Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;-><init>(ZLcom/honeyspace/gesture/datasource/TopTaskSource;ILcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->label:I

    if-nez v0, :cond_4

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->$focused:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    iget v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->$taskId:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onTaskFocusChanged(): taskId = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$get_runningTaskInfos$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    iget v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->$taskId:I

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/app/ActivityManager$RunningTaskInfo;

    iget v2, v2, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    if-ne v2, v0, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_0

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    check-cast v1, Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz v1, :cond_3

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;->this$1:Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->onTaskMovedToFront(Landroid/app/ActivityManager$RunningTaskInfo;)V

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
