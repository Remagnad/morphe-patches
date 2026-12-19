.class final Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->sendToInputProxy(Landroid/view/InputEvent;Z)Z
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
    c = "com.honeyspace.gesture.inputconsumer.InputConsumerProxy$sendToInputProxy$1"
    f = "InputConsumerProxy.kt"
    i = {}
    l = {
        0x65,
        0x66
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $forRecent:Z

.field final synthetic $obtainEvent:Landroid/view/MotionEvent;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;


# direct methods
.method public constructor <init>(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$obtainEvent:Landroid/view/MotionEvent;

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    iput-boolean p3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$forRecent:Z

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

    new-instance p1, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$obtainEvent:Landroid/view/MotionEvent;

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$forRecent:Z

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;-><init>(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$obtainEvent:Landroid/view/MotionEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const-string v1, "obtainEvent"

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    iget-object v4, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$obtainEvent:Landroid/view/MotionEvent;

    invoke-static {v4, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v4}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->access$inEdgeHandleRegion(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->access$getDisplayRotationUseCase$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->rotationSame()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->access$getRoleComponentObserver(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isDefaultHome()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-static {p1, v3}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->access$setTouchInProgress$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Z)V

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    const-string v4, "touchInProgress true"

    invoke-static {p1, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->access$getTouchInProgress$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Z

    move-result p1

    if-eqz p1, :cond_7

    iget-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$forRecent:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->access$getGestureTouchEventTracker$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;->getEventForRecent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$obtainEvent:Landroid/view/MotionEvent;

    invoke-static {v2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput v3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->label:I

    invoke-interface {p1, v2, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->access$getGestureTouchEventTracker$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;->getEventForHome()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    iget-object v4, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$obtainEvent:Landroid/view/MotionEvent;

    invoke-static {v4, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput v2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->label:I

    invoke-interface {p1, v4, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_1
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$obtainEvent:Landroid/view/MotionEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-eq p1, v3, :cond_6

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->$obtainEvent:Landroid/view/MotionEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_7

    :cond_6
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->access$setTouchInProgress$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Z)V

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    const-string v0, "touchInProgress false"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->access$getEndListenerCallback$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Ljava/lang/Runnable;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_7
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
