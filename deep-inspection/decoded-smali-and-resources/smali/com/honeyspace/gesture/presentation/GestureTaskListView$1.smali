.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView;-><init>(Landroid/content/Context;Landroid/graphics/RectF;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;IZZLcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;Landroid/graphics/Point;ZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)V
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
    c = "com.honeyspace.gesture.presentation.GestureTaskListView$1"
    f = "GestureTaskListView.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xb1,
        0xb1
    }
    m = "invokeSuspend"
    n = {
        "prevScrolling",
        "jankStarted"
    }
    s = {
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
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

    new-instance p1, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->L$1:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/v;

    iget-object v3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/v;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Lkotlin/jvm/internal/v;

    invoke-direct {p1}, Lkotlin/jvm/internal/v;-><init>()V

    new-instance v1, Lkotlin/jvm/internal/v;

    invoke-direct {v1}, Lkotlin/jvm/internal/v;-><init>()V

    iget-object v5, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v5}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getScrollChanged$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v5

    iget-object v6, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    new-instance v7, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1;

    invoke-direct {v7, v5, v4, v6}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1;-><init>(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    invoke-static {v7}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v5

    iget-object v6, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->L$0:Ljava/lang/Object;

    iput-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->L$1:Ljava/lang/Object;

    iput v3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->label:I

    invoke-static {v5, v6, p0}, Lkotlinx/coroutines/flow/FlowKt;->stateIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_3

    return-object v0

    :cond_3
    move-object v8, v3

    move-object v3, p1

    move-object p1, v8

    :goto_0
    check-cast p1, Lkotlinx/coroutines/flow/StateFlow;

    new-instance v5, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;

    iget-object v6, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-direct {v5, v3, v1, v6}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$2;-><init>(Lkotlin/jvm/internal/v;Lkotlin/jvm/internal/v;Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    iput-object v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->L$0:Ljava/lang/Object;

    iput-object v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->L$1:Ljava/lang/Object;

    iput v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1;->label:I

    invoke-interface {p1, v5, p0}, Lkotlinx/coroutines/flow/SharedFlow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0
.end method
