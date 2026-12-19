.class final Lcom/honeyspace/gesture/repository/task/TopTaskRepository$1$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/repository/task/TopTaskRepository$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/repository/task/TopTaskRepository;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/repository/task/TopTaskRepository;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository$1$2;->this$0:Lcom/honeyspace/gesture/repository/task/TopTaskRepository;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/repository/task/TopTaskRepository$1$2;->emit(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final emit(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository$1$2;->this$0:Lcom/honeyspace/gesture/repository/task/TopTaskRepository;

    invoke-static {v0}, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->access$get_topTasks$p(Lcom/honeyspace/gesture/repository/task/TopTaskRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    sget-object v1, Lmm/n;->a:Lmm/n;

    if-nez v0, :cond_0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository$1$2;->this$0:Lcom/honeyspace/gesture/repository/task/TopTaskRepository;

    invoke-static {p0}, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->access$get_topTasks$p(Lcom/honeyspace/gesture/repository/task/TopTaskRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    return-object v1
.end method
