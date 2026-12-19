.class final Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/session/AnimationSession;->sendMoveEventToGestureTaskListView(Landroid/view/MotionEvent;)V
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
    c = "com.honeyspace.gesture.session.AnimationSession$sendMoveEventToGestureTaskListView$1"
    f = "AnimationSession.kt"
    i = {}
    l = {
        0x238
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $leashTargetRect:Landroid/graphics/Rect;

.field final synthetic $topRect:Landroid/graphics/Rect;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/session/AnimationSession;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/session/AnimationSession;Landroid/graphics/Rect;Landroid/graphics/Rect;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/session/AnimationSession;",
            "Landroid/graphics/Rect;",
            "Landroid/graphics/Rect;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    iput-object p2, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->$topRect:Landroid/graphics/Rect;

    iput-object p3, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->$leashTargetRect:Landroid/graphics/Rect;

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

    new-instance p1, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    iget-object v1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->$topRect:Landroid/graphics/Rect;

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->$leashTargetRect:Landroid/graphics/Rect;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Landroid/graphics/Rect;Landroid/graphics/Rect;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p1}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getLeashSizeCalculator$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->$topRect:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    iget-object v7, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->$leashTargetRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v1}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->setFullscreenProgress(Landroid/graphics/Rect;)V

    invoke-static {v3}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getTopPositionByGesture$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    new-instance v13, Lcom/honeyspace/sdk/source/entity/LeashTask;

    const/4 v5, 0x0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullScreenProgress()F

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {p1, v4, v6}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getCurrentCornerRadius(FF)F

    move-result v6

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullScreenProgress()F

    move-result v9

    const/4 v10, 0x0

    const/16 v11, 0x20

    const/4 v12, 0x0

    const/4 v8, 0x0

    move-object v4, v13

    invoke-direct/range {v4 .. v12}, Lcom/honeyspace/sdk/source/entity/LeashTask;-><init>(Landroid/view/View;FLandroid/graphics/Rect;FFZILkotlin/jvm/internal/f;)V

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getTargetRect()Landroid/graphics/Rect;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "gesture taskPosition "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;->label:I

    invoke-interface {v1, v13, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
