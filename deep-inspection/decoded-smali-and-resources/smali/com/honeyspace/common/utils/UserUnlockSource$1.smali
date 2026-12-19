.class final Lcom/honeyspace/common/utils/UserUnlockSource$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/UserUnlockSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V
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
    c = "com.honeyspace.common.utils.UserUnlockSource$1"
    f = "UserUnlockSource.kt"
    i = {}
    l = {
        0x30
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/utils/UserUnlockSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/UserUnlockSource;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/utils/UserUnlockSource$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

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

    new-instance p1, Lcom/honeyspace/common/utils/UserUnlockSource$1;

    iget-object p0, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/common/utils/UserUnlockSource$1;-><init>(Lcom/honeyspace/common/utils/UserUnlockSource;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/UserUnlockSource$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/UserUnlockSource$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/UserUnlockSource$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/UserUnlockSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1;->label:I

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

    iget-object p1, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

    new-instance v1, Lcom/honeyspace/common/utils/UserUnlockSource$1$receiver$1;

    invoke-direct {v1, p1}, Lcom/honeyspace/common/utils/UserUnlockSource$1$receiver$1;-><init>(Lcom/honeyspace/common/utils/UserUnlockSource;)V

    invoke-static {p1, v1}, Lcom/honeyspace/common/utils/UserUnlockSource;->access$broadcastReceiver(Lcom/honeyspace/common/utils/UserUnlockSource;Lum/f;)Landroid/content/BroadcastReceiver;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-static {v1}, Lcom/honeyspace/common/utils/UserUnlockSource;->access$getContext$p(Lcom/honeyspace/common/utils/UserUnlockSource;)Landroid/content/Context;

    move-result-object v1

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.USER_UNLOCKED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x2

    invoke-virtual {v1, p1, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-static {v1}, Lcom/honeyspace/common/utils/UserUnlockSource;->access$loadUserUnlocked(Lcom/honeyspace/common/utils/UserUnlockSource;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v3, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-static {v3}, Lcom/honeyspace/common/utils/UserUnlockSource;->access$getContext$p(Lcom/honeyspace/common/utils/UserUnlockSource;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_2
    iget-object p1, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1;->this$0:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-static {p1}, Lcom/honeyspace/common/utils/UserUnlockSource;->access$get_userUnlocked$p(Lcom/honeyspace/common/utils/UserUnlockSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput v2, p0, Lcom/honeyspace/common/utils/UserUnlockSource$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
