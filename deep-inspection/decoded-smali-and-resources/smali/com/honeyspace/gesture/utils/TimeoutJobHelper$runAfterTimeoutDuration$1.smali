.class final Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->runAfterTimeoutDuration(Lum/a;Ljava/lang/String;)V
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
    c = "com.honeyspace.gesture.utils.TimeoutJobHelper$runAfterTimeoutDuration$1"
    f = "TimeoutJobHelper.kt"
    i = {
        0x0
    }
    l = {
        0x26
    }
    m = "invokeSuspend"
    n = {
        "$this$launch"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $reason:Ljava/lang/String;

.field final synthetic $timeoutCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/utils/TimeoutJobHelper;Ljava/lang/String;Lum/a;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/utils/TimeoutJobHelper;",
            "Ljava/lang/String;",
            "Lum/a;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->this$0:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

    iput-object p2, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->$reason:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->$timeoutCallback:Lum/a;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->this$0:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

    iget-object v2, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->$reason:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->$timeoutCallback:Lum/a;

    invoke-direct {v0, v1, v2, p0, p2}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;-><init>(Lcom/honeyspace/gesture/utils/TimeoutJobHelper;Ljava/lang/String;Lum/a;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    const/16 v1, 0x258

    int-to-float v1, v1

    iget-object v3, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->this$0:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

    invoke-static {v3}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->access$getAnimationDurationScale$p(Lcom/honeyspace/gesture/utils/TimeoutJobHelper;)F

    move-result v3

    mul-float/2addr v3, v1

    float-to-long v3, v3

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->label:I

    invoke-static {v3, v4, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    :goto_0
    iget-object p1, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->this$0:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->$reason:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Timeout reason : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;->$timeoutCallback:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    const/4 p0, 0x0

    invoke-static {v0, p0, v2, p0}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
