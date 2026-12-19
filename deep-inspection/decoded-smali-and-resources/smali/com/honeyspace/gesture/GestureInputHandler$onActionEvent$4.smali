.class final Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/GestureInputHandler;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V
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
    c = "com.honeyspace.gesture.GestureInputHandler$onActionEvent$4"
    f = "GestureInputHandler.kt"
    i = {}
    l = {
        0x1c1
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $event:Lcom/honeyspace/gesture/entity/ActionEvent;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/GestureInputHandler;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/entity/ActionEvent;Lcom/honeyspace/gesture/GestureInputHandler;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/entity/ActionEvent;",
            "Lcom/honeyspace/gesture/GestureInputHandler;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->$event:Lcom/honeyspace/gesture/entity/ActionEvent;

    iput-object p2, p0, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->this$0:Lcom/honeyspace/gesture/GestureInputHandler;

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

    new-instance p1, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->$event:Lcom/honeyspace/gesture/entity/ActionEvent;

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->this$0:Lcom/honeyspace/gesture/GestureInputHandler;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;-><init>(Lcom/honeyspace/gesture/entity/ActionEvent;Lcom/honeyspace/gesture/GestureInputHandler;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->$event:Lcom/honeyspace/gesture/entity/ActionEvent;

    instance-of v1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$FinishTaskMoveAnimation;

    if-eqz v1, :cond_2

    move p1, v2

    goto :goto_0

    :cond_2
    instance-of p1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    :goto_0
    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->this$0:Lcom/honeyspace/gesture/GestureInputHandler;

    invoke-static {p1}, Lcom/honeyspace/gesture/GestureInputHandler;->access$getAnimationSession$p(Lcom/honeyspace/gesture/GestureInputHandler;)Lcom/honeyspace/gesture/session/AnimationSession;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v1, Lcom/honeyspace/gesture/entity/ActionEvent$ForceRecentsAnimationFinish;

    invoke-direct {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$ForceRecentsAnimationFinish;-><init>()V

    iput v2, p0, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;->label:I

    invoke-virtual {p1, v1, p0}, Lcom/honeyspace/gesture/session/AnimationSession;->doAction(Lcom/honeyspace/gesture/entity/ActionEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_3
    const-string p0, "animationSession"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
