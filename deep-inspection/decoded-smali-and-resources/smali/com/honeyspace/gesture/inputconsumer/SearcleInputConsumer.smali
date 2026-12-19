.class public final Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;
.super Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$Companion;
    }
.end annotation


# static fields
.field public static final AWAIT_RECENTS_ANIMATION_TIME_MS:J = 0xaL

.field public static final Companion:Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$Companion;


# instance fields
.field private final extraTouchSlop:I

.field private invokeSearcleJob:Lkotlinx/coroutines/Job;

.field private final invokeSearcleTimeout:J

.field private final motionPauseMinDisplacement:I

.field private final name:Ljava/lang/String;

.field private noMoreDetectSearcle:Z

.field private final systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

.field private final transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemUiProxy"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    const-string p2, "SearcleInputConsumer"

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->name:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f0706ed

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->motionPauseMinDisplacement:I

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p2

    int-to-long p2, p2

    iput-wide p2, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->invokeSearcleTimeout:J

    sget-object p2, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->Companion:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;

    const/4 p3, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p2, p1, v1, p3, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;->extraTouchSlop$default(Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;Landroid/content/Context;IILjava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->extraTouchSlop:I

    return-void
.end method

.method public static final synthetic access$awaitRecentsAnimationFinished(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;Lum/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->awaitRecentsAnimationFinished(Lum/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getInvokeSearcleTimeout$p(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;)J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->invokeSearcleTimeout:J

    return-wide v0
.end method

.method public static final synthetic access$getSystemUiProxy$p(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;)Lcom/honeyspace/sdk/systemui/SystemUiProxy;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    return-object p0
.end method

.method public static final synthetic access$invokeSearcle(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->invokeSearcle()V

    return-void
.end method

.method private final awaitRecentsAnimationFinished(Lum/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;

    iget v1, v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p0, v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v1, v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    iget-object p1, v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lum/a;

    :try_start_0
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_1
    iput-object p1, v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->L$0:Ljava/lang/Object;

    iput v2, v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->label:I

    const-wide/16 v1, 0xa

    invoke-static {v1, v2, v0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p0, p2, :cond_3

    return-object p2

    :cond_3
    :goto_1
    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p0

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    throw p0
.end method

.method private final cancelSearcle()V
    .locals 3

    const-string v0, "cancelSearcle"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->noMoreDetectSearcle:Z

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->invokeSearcleJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->cancelSearcle()V

    return-void
.end method

.method private final invokeSearcle()V
    .locals 7

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->noMoreDetectSearcle:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "invokeSearcle"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->noMoreDetectSearcle:Z

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getInputConsumerScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$invokeSearcle$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$invokeSearcle$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final invokeSearcleTimeout()V
    .locals 7

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->noMoreDetectSearcle:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getInputConsumerScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$invokeSearcleTimeout$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$invokeSearcleTimeout$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->invokeSearcleJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final startSearcle()V
    .locals 1

    const-string v0, "startSearcle"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->startSearcle()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->name:Ljava/lang/String;

    return-object p0
.end method

.method public onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 4

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->startSearcle()V

    goto/16 :goto_7

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->invokeSearcleTimeout()V

    goto/16 :goto_7

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    :goto_0
    if-eqz v0, :cond_3

    move v0, v1

    goto :goto_1

    :cond_3
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;

    :goto_1
    if-eqz v0, :cond_4

    move v0, v1

    goto :goto_2

    :cond_4
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionCancel;

    :goto_2
    if-eqz v0, :cond_5

    move v0, v1

    goto :goto_3

    :cond_5
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    :goto_3
    if-eqz v0, :cond_6

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->cancelSearcle()V

    goto/16 :goto_7

    :cond_6
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDragInTaskbar;

    if-eqz v0, :cond_7

    move v2, v1

    goto :goto_4

    :cond_7
    instance-of v2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    :goto_4
    if-eqz v2, :cond_f

    iget-boolean v2, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->noMoreDetectSearcle:Z

    if-eqz v2, :cond_8

    return-void

    :cond_8
    if-eqz v0, :cond_9

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDragInTaskbar;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDragInTaskbar;->asActionDrag()Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    move-result-object p1

    goto :goto_5

    :cond_9
    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    :goto_5
    iget v0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->motionPauseMinDisplacement:I

    iget v2, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->extraTouchSlop:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getDistanceY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    int-to-float v3, v0

    cmpl-float v2, v2, v3

    const/4 v3, 0x0

    if-ltz v2, :cond_a

    move v2, v1

    goto :goto_6

    :cond_a
    move v2, v3

    :goto_6
    iput-boolean v2, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->noMoreDetectSearcle:Z

    if-eqz v2, :cond_b

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->cancelSearcle()V

    return-void

    :cond_b
    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->isEasyLongPress(I)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->invokeSearcleJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_c

    move v3, v1

    :cond_c
    if-nez v3, :cond_10

    :cond_d
    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getDistanceX()F

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getDistanceY()F

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "restart timer: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->invokeSearcleJob:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_e

    const/4 v0, 0x0

    invoke-static {p1, v0, v1, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_e
    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->invokeSearcleTimeout()V

    goto :goto_7

    :cond_f
    instance-of p1, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$LongPress;

    if-eqz p1, :cond_10

    const-string p1, "long press: invokeSearcle"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->invokeSearcle()V

    :cond_10
    :goto_7
    return-void
.end method
