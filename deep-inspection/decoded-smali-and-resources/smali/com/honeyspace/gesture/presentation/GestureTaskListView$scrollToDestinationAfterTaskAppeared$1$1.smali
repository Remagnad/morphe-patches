.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.honeyspace.gesture.presentation.GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1"
    f = "GestureTaskListView.kt"
    i = {}
    l = {
        0x2a4
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $$this$launch:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $motionEvent:Landroid/view/MotionEvent;

.field final synthetic $velocity:F

.field final synthetic $wasSkipScroll:Z

.field synthetic Z$0:Z

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;ZLkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView;",
            "F",
            "Landroid/view/MotionEvent;",
            "Z",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iput p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$velocity:F

    iput-object p3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$motionEvent:Landroid/view/MotionEvent;

    iput-boolean p4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$wasSkipScroll:Z

    iput-object p5, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v7, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget v2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$velocity:F

    iget-object v3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$motionEvent:Landroid/view/MotionEvent;

    iget-boolean v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$wasSkipScroll:Z

    iget-object v5, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;ZLkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    iput-boolean p0, v7, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->Z$0:Z

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->invoke(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->Z$0:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const-string v1, "scrollToDestination, TaskList late appeared."

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$velocity:F

    iget-object v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$motionEvent:Landroid/view/MotionEvent;

    iget-boolean v5, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$wasSkipScroll:Z

    invoke-static {p1, v1, v4, v5}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$startScrollToDestination(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;Z)V

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v2, v3, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_2
    iput v3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->label:I

    const-wide/16 v4, 0x1f4

    invoke-static {v4, v5, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const-string v0, "scrollToDestination TimeOut. ActionUp logic will start."

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$velocity:F

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$motionEvent:Landroid/view/MotionEvent;

    iget-boolean v4, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$wasSkipScroll:Z

    invoke-static {p1, v0, v1, v4}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$startScrollToDestination(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FLandroid/view/MotionEvent;Z)V

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$scrollToDestinationAfterTaskAppeared$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, v2, v3, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
