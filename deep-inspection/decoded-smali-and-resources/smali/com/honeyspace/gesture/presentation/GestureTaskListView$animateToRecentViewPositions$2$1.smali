.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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

.field final synthetic $taskListView:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

.field final synthetic $taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lcom/honeyspace/sdk/source/entity/TaskViewInfo;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->$taskListView:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iput-object p3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->$taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    iput-object p4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getRequestThumbnailDataCount$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)I

    move-result p2

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-eq p1, p2, :cond_0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Not yet load completed thumbnail. : "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0

    .line 4
    :cond_0
    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->$taskListView:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-virtual {p2}, Landroid/view/View;->getAlpha()F

    move-result p2

    const/4 v1, 0x0

    cmpg-float p2, p2, v1

    const/4 v1, 0x1

    if-nez p2, :cond_1

    move p2, v1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_2

    .line 5
    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const-string v2, "TaskListView not appeared yet."

    invoke-static {p2, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 6
    :cond_2
    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    .line 7
    iget-object v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->$taskViewInfo:Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->getTaskIdList()Ljava/util/List;

    move-result-object v2

    .line 8
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "animateToRecents : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", loadCompleteCount : "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 9
    invoke-static {p2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 10
    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getTaskViewMoveListener$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->onStartAnimatingToRecents()V

    .line 11
    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getRecentEnteringAnimationHelper$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance p2, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1$1;

    iget-object v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-direct {p2, v2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    invoke-virtual {p1, p2}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->animateToRecent(Lum/a;)V

    .line 12
    :cond_3
    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$setRecentEnteringAnimationHelper$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;)V

    .line 13
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, p2, v1, p2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$animateToRecentViewPositions$2$1;->emit(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
