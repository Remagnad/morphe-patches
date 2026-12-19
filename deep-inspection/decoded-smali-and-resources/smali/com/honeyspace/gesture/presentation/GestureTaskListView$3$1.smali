.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic $$this$launch:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->getChildIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 3
    instance-of v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    if-eqz v1, :cond_0

    .line 4
    iget-object v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v1}, Lcom/honeyspace/common/di/ViewDispatcherProviderKt;->getMainDispatcher(Landroid/view/View;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const/4 v6, 0x0

    invoke-direct {v5, v1, v0, p1, v6}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/view/View;Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getThumbnailLoadCompleteCount$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 6
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getThumbnailLoadCompleteCount$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return-object p0

    :cond_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;->emit(Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
