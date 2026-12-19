.class final Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->updateWindowAnimationProgress(I)V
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
    c = "com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$updateWindowAnimationProgress$1"
    f = "RecentsAnimationManager.kt"
    i = {}
    l = {
        0x366
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $topLeashBottom:I

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    iput p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->$topLeashBottom:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->$topLeashBottom:I

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->label:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    iget-object v1, p1, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->displaySize:Landroid/graphics/Point;

    if-nez v1, :cond_2

    return-object v2

    :cond_2
    iget-object v1, p1, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p1

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float p1, p1

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr p1, v1

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v4, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->$topLeashBottom:I

    sub-int/2addr v1, v4

    int-to-float v1, v1

    div-float/2addr v1, p1

    const/4 p1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Float;->max(FF)F

    move-result p1

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$get_swipeUpThresholdPassed$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    const v4, 0x3e199998    # 0.14999998f

    cmpl-float p1, p1, v4

    if-lez p1, :cond_3

    move p1, v3

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput v3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;->label:I

    invoke-interface {v1, p1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    return-object v2
.end method
