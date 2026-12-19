.class final Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;

    iget v1, v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;->label:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;->L$1:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;

    iget-object p0, v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    .line 2
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "collect "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getCancelByActivated()Z

    move-result p2

    const/4 v2, 0x0

    if-eqz p2, :cond_3

    .line 4
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    const-string p2, "collect cancel by activated"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 5
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, v2, v4, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v3

    .line 6
    :cond_3
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-eqz p2, :cond_6

    .line 7
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isDisableQuickSwitch$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 8
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->finishTaskMoveAnimation()V

    .line 9
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, v2, v4, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v3

    .line 10
    :cond_4
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$activate(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)V

    .line 11
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isDeferredDown(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 12
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-static {p2, v0, v6, v5, v2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->startTaskMoveAnimation$default(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;IILjava/lang/Object;)V

    .line 13
    :cond_5
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    .line 14
    new-instance p2, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-direct {p2, v6, p1}, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;-><init>(ZLandroid/view/MotionEvent;)V

    .line 15
    invoke-interface {p0, p2}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    goto/16 :goto_3

    .line 16
    :cond_6
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    if-eqz p2, :cond_9

    .line 17
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isDisableQuickSwitch$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 18
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->finishTaskMoveAnimation()V

    .line 19
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, v2, v4, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v3

    .line 20
    :cond_7
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$activate(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)V

    .line 21
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isDeferredDown(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 22
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-static {p2, v0, v6, v5, v2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->startTaskMoveAnimation$default(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;IILjava/lang/Object;)V

    .line 23
    :cond_8
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    .line 24
    new-instance p2, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-direct {p2, v6, p1}, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;-><init>(ZLandroid/view/MotionEvent;)V

    .line 25
    invoke-interface {p0, p2}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    goto/16 :goto_3

    .line 26
    :cond_9
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;

    if-eqz p2, :cond_a

    .line 27
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->finishTaskMoveAnimation()V

    .line 28
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, v2, v4, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v3

    .line 29
    :cond_a
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    if-eqz p2, :cond_c

    .line 30
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getUseKeyInject()Z

    move-result p2

    if-eqz p2, :cond_b

    .line 31
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->finishTaskMoveAnimation()V

    .line 32
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, v2, v4, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v3

    .line 33
    :cond_b
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$activate(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)V

    .line 34
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isDeferredDown(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-eqz p2, :cond_1e

    .line 35
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$getExtraTouchSlop$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)I

    move-result p0

    invoke-static {p2, p1, p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$startTaskMoveAnimation(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;I)V

    goto/16 :goto_3

    .line 36
    :cond_c
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    if-eqz p2, :cond_d

    .line 37
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$moveRecentsAnimation(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;)V

    goto/16 :goto_3

    .line 38
    :cond_d
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;

    if-eqz p2, :cond_10

    .line 39
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$get_motionPaused$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    move-object v2, p1

    check-cast v2, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;->isPaused()Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object p0, v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;->L$1:Ljava/lang/Object;

    iput v4, v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1$emit$1;->label:I

    invoke-interface {p2, v2, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_e

    return-object v1

    .line 40
    :cond_e
    :goto_1
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isStartTaskMoveAnimation$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-nez p2, :cond_f

    .line 41
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    const-string p1, "Not started TaskMoveAnimation, AppearTaskList skipped."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3

    .line 42
    :cond_f
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    .line 43
    new-instance p2, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-direct {p2, v4, p1}, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;-><init>(ZLandroid/view/MotionEvent;)V

    .line 44
    invoke-interface {p0, p2}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    goto/16 :goto_3

    .line 45
    :cond_10
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    if-eqz p2, :cond_12

    .line 46
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getUseKeyInject()Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result p1

    if-nez p1, :cond_11

    .line 47
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->finishTaskMoveAnimation()V

    .line 48
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, v2, v4, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v3

    .line 49
    :cond_11
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p0, v4}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$setFlingUp$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Z)V

    goto/16 :goto_3

    .line 50
    :cond_12
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;

    if-eqz p2, :cond_13

    .line 51
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p0, v4}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$setFlingDown$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Z)V

    goto/16 :goto_3

    .line 52
    :cond_13
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionCancel;

    if-eqz p2, :cond_14

    .line 53
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->finishTaskMoveAnimation()V

    goto/16 :goto_3

    .line 54
    :cond_14
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SingleTapUp;

    if-eqz p2, :cond_15

    .line 55
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p0, v4}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$setSingleTapUp$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Z)V

    goto/16 :goto_3

    .line 56
    :cond_15
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$LongPress;

    if-eqz p2, :cond_16

    .line 57
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p0, v4}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$setLongPress$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Z)V

    goto/16 :goto_3

    .line 58
    :cond_16
    instance-of p2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    if-eqz p2, :cond_1e

    .line 59
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$get_motionPaused$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {v1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isStartTaskMoveAnimation$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result v1

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "action up: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 60
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p2

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$WallPaperAnimationStart;

    invoke-direct {v0}, Lcom/honeyspace/gesture/entity/ActionEvent$WallPaperAnimationStart;-><init>()V

    invoke-interface {p2, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    .line 61
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$get_motionPaused$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_18

    .line 62
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isStartTaskMoveAnimation$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-nez p2, :cond_17

    .line 63
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$activate(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)V

    .line 64
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-static {p2, v0, v6, v5, v2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->startTaskMoveAnimation$default(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;IILjava/lang/Object;)V

    .line 65
    :cond_17
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p2

    .line 66
    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-direct {v0, v4, p1}, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;-><init>(ZLandroid/view/MotionEvent;)V

    .line 67
    invoke-interface {p2, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    .line 68
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsActivity;

    invoke-direct {p2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsActivity;-><init>()V

    invoke-interface {p1, p2}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    .line 69
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsScreenAnimation;

    invoke-direct {p2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsScreenAnimation;-><init>()V

    invoke-interface {p1, p2}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    .line 70
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/gesture/entity/ActionEvent$RequestTaskViewPosition;

    invoke-direct {p2, v6, v4, v2}, Lcom/honeyspace/gesture/entity/ActionEvent$RequestTaskViewPosition;-><init>(ZILkotlin/jvm/internal/f;)V

    invoke-interface {p1, p2}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    goto/16 :goto_2

    .line 71
    :cond_18
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getVelocityY()F

    move-result v4

    invoke-static {p2, v0, v1, v4}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isQuickSwitchAction(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;FF)Z

    move-result p2

    if-eqz p2, :cond_1a

    .line 72
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isStartTaskMoveAnimation$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-nez p2, :cond_19

    .line 73
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$activate(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)V

    .line 74
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-static {p2, v0, v6, v5, v2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->startTaskMoveAnimation$default(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;IILjava/lang/Object;)V

    .line 75
    :cond_19
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p2

    .line 76
    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    .line 77
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getVelocityY()F

    move-result v2

    invoke-static {p0, v1, v2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$getQuickSwitchVelocity(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;FF)F

    move-result v5

    .line 78
    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x0

    move-object v4, v0

    .line 79
    invoke-direct/range {v4 .. v9}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;-><init>(FLandroid/view/MotionEvent;ZILkotlin/jvm/internal/f;)V

    .line 80
    invoke-interface {p2, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    return-object v3

    .line 81
    :cond_1a
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isNotActivatedWhenOverlayWindowExist(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-eqz p2, :cond_1b

    .line 82
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    const-string v0, "isNotActivatedWhenOverlayWindowExist"

    invoke-static {p2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 83
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    .line 84
    new-instance p2, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    const/4 v5, 0x0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x0

    move-object v4, p2

    invoke-direct/range {v4 .. v9}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;-><init>(FLandroid/view/MotionEvent;ZILkotlin/jvm/internal/f;)V

    .line 85
    invoke-interface {p0, p2}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    return-object v3

    .line 86
    :cond_1b
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$getSingleTapUp$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-nez p2, :cond_1d

    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$getLongPress$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-nez p2, :cond_1d

    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$getMultiTouched$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-nez p2, :cond_1d

    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$getFlingDown$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-nez p2, :cond_1d

    .line 87
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    .line 88
    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$getFlingUp$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result v0

    .line 89
    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "startCollect, StartHomeScreenAnimation flingUp = "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", activated = "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 90
    invoke-static {p2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 91
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isStartTaskMoveAnimation$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p2

    if-nez p2, :cond_1c

    .line 92
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$activate(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)V

    .line 93
    iget-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-static {p2, p1, v6, v5, v2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->startTaskMoveAnimation$default(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;IILjava/lang/Object;)V

    .line 94
    :cond_1c
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeScreenAnimation;

    invoke-direct {p2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeScreenAnimation;-><init>()V

    invoke-interface {p1, p2}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    .line 95
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    const-string p2, "homekey"

    invoke-static {p1, p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$closeSystemWindows(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Ljava/lang/String;)V

    .line 96
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$getEnableGestureHomeVibration$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 97
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object p1

    sget-object p2, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_V()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/honeyspace/gesture/utils/Vibrator;->vibrate(I)V

    .line 98
    :cond_1d
    :goto_2
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->finishTaskMoveAnimation()V

    :cond_1e
    :goto_3
    return-object v3
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 99
    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1$1;->emit(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
