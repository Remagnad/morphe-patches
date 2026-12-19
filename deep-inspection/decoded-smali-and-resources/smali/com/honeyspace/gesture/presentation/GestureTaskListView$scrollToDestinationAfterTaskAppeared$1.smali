.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView;->scrollToDestinationAfterTaskAppeared(FLandroid/view/MotionEvent;Z)V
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
    c = "com.honeyspace.gesture.presentation.GestureTaskListView$scrollToDestinationAfterTaskAppeared$1"
    f = "GestureTaskListView.kt"
    i = {}
    l = {
        0x29e
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $motionEvent:Landroid/view/MotionEvent;

.field final synthetic $velocity:F

.field final synthetic $wasSkipScroll:Z

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView;",
            "F",
            "Landroid/view/MotionEvent;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iput p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->$velocity:F

    iput-object p3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->$motionEvent:Landroid/view/MotionEvent;

    iput-boolean p4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->$wasSkipScroll:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v6, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->$velocity:F

    iget-object v3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->$motionEvent:Landroid/view/MotionEvent;

    iget-boolean v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->$wasSkipScroll:Z

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;ZLkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->L$0:Ljava/lang/Object;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->label:I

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

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->L$0:Ljava/lang/Object;

    move-object v8, p1

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getTaskListAppear$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;

    iget-object v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget v5, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->$velocity:F

    iget-object v6, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->$motionEvent:Landroid/view/MotionEvent;

    iget-boolean v7, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->$wasSkipScroll:Z

    const/4 v9, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;ZLkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)V

    iput v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->label:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/flow/FlowKt;->collectLatest(Lkotlinx/coroutines/flow/Flow;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
