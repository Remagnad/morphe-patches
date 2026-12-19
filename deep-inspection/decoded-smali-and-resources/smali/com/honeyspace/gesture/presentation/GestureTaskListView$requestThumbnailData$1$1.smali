.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView;->requestThumbnailData(I)V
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
    c = "com.honeyspace.gesture.presentation.GestureTaskListView$requestThumbnailData$1$1"
    f = "GestureTaskListView.kt"
    i = {}
    l = {
        0x177
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $childIndex:I

.field final synthetic $this_run:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

.field final synthetic $thumbList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/shared/recents/model/ThumbnailData;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Ljava/util/List;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView;",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneView;",
            "Ljava/util/List<",
            "Lcom/android/systemui/shared/recents/model/ThumbnailData;",
            ">;I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$this_run:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    iput-object p3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$thumbList:Ljava/util/List;

    iput p4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$childIndex:I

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

    new-instance p1, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget-object v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$this_run:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    iget-object v3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$thumbList:Ljava/util/List;

    iget v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$childIndex:I

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lcom/honeyspace/ui/common/taskScene/TaskSceneView;Ljava/util/List;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getUpdateThumbnailData$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;

    iget-object v3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget-object v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$this_run:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object v4

    iget-object v5, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$thumbList:Ljava/util/List;

    invoke-static {v3, v4, v5}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$collectTaskSceneData(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    iget v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$childIndex:I

    invoke-direct {v1, v3, v4}, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;-><init>(Ljava/util/List;I)V

    iput v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getTaskViewMoveListener$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$thumbList:Ljava/util/List;

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestThumbnailData$1$1;->$this_run:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object p0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {p0, v3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v3, v3, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v3, v3, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    new-instance p0, Lcom/honeyspace/sdk/source/entity/ScreenshotTask;

    invoke-direct {p0, v0, v1, v2}, Lcom/honeyspace/sdk/source/entity/ScreenshotTask;-><init>(Ljava/util/List;Ljava/util/List;Z)V

    invoke-interface {p1, p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->sendPreloadThumbnailDataToRecent(Lcom/honeyspace/sdk/source/entity/ScreenshotTask;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
