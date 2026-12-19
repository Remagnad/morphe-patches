.class final Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->startForcePauseTimeout(Landroid/view/MotionEvent;)V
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
    c = "com.honeyspace.gesture.motiondetector.MotionPauseDetector$startForcePauseTimeout$1"
    f = "MotionPauseDetector.kt"
    i = {}
    l = {
        0x3b
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $ev:Landroid/view/MotionEvent;

.field final synthetic $timeoutMs:J

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;


# direct methods
.method public constructor <init>(JLcom/honeyspace/gesture/motiondetector/MotionPauseDetector;Landroid/view/MotionEvent;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;",
            "Landroid/view/MotionEvent;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;",
            ">;)V"
        }
    .end annotation

    iput-wide p1, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->$timeoutMs:J

    iput-object p3, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->this$0:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    iput-object p4, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->$ev:Landroid/view/MotionEvent;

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

    new-instance p1, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;

    iget-wide v1, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->$timeoutMs:J

    iget-object v3, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->this$0:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    iget-object v4, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->$ev:Landroid/view/MotionEvent;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;-><init>(JLcom/honeyspace/gesture/motiondetector/MotionPauseDetector;Landroid/view/MotionEvent;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->label:I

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

    iget-wide v3, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->$timeoutMs:J

    iput v2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->label:I

    invoke-static {v3, v4, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->this$0:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    const-string v0, "motion pause detected by force pause timeout"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->this$0:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->$ev:Landroid/view/MotionEvent;

    const-string v1, "Force pause timeout"

    invoke-static {p1, v0, v2, v1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->access$updatePaused(Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;Landroid/view/MotionEvent;ZLjava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;->this$0:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    invoke-static {p0}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->access$cancelForcePauseTimeout(Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
