.class final Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.honeyspace.transition.remote.RecentsAnimationController$finish$1$1"
    f = "RecentsAnimationController.kt"
    i = {}
    l = {
        0x3c
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/transition/remote/RecentsAnimationController;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/remote/RecentsAnimationController;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/remote/RecentsAnimationController;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->this$0:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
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

    new-instance p1, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->this$0:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;-><init>(Lcom/honeyspace/transition/remote/RecentsAnimationController;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->label:I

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

    iput v2, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->label:I

    const-wide/16 v1, 0x8

    invoke-static {v1, v2, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->this$0:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    invoke-static {p1}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->access$isRecentsStarted$p(Lcom/honeyspace/transition/remote/RecentsAnimationController;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->this$0:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    invoke-static {p1}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->access$getHomeIsOnTop$p(Lcom/honeyspace/transition/remote/RecentsAnimationController;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->this$0:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    invoke-static {p1}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->access$getScreenMgr$p(Lcom/honeyspace/transition/remote/RecentsAnimationController;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->RECENTS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq p1, v0, :cond_5

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->this$0:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    invoke-static {p0}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->access$getScreenMgr$p(Lcom/honeyspace/transition/remote/RecentsAnimationController;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/sdk/RecentScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Normal;

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/honeyspace/sdk/transition/ContentsAnimation$DefaultImpls;->updateBackground$default(Lcom/honeyspace/sdk/transition/ContentsAnimation;Lcom/honeyspace/sdk/HoneyState;ZILjava/lang/Object;)V

    goto :goto_1

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->this$0:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    const-string v0, "finish, goToNormal"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RecentsAnimationController$finish$1$1;->this$0:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    invoke-static {p0}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->access$getScreenMgr$p(Lcom/honeyspace/transition/remote/RecentsAnimationController;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_5
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
