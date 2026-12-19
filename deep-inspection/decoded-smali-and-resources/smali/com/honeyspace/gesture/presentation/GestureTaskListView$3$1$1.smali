.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1;->emit(Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.honeyspace.gesture.presentation.GestureTaskListView$3$1$1"
    f = "GestureTaskListView.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $child:Landroid/view/View;

.field final synthetic $taskThumbnailInfo:Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/view/View;Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView;",
            "Landroid/view/View;",
            "Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->$child:Landroid/view/View;

    iput-object p3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->$taskThumbnailInfo:Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->$child:Landroid/view/View;

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->$taskThumbnailInfo:Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/view/View;Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getStyler(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->$child:Landroid/view/View;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->$taskThumbnailInfo:Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move-object p1, v0

    check-cast p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->getSceneDataList()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$1;

    invoke-direct {v2, v0, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$1;-><init>(Landroid/view/View;Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    new-instance p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$2;

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$3$1$1$1$2;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, v1, v2, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setSceneData(Ljava/util/List;Lum/a;Lum/a;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
