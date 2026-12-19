.class public final Lcom/honeyspace/common/utils/UserUnlockSource;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final _userUnlocked:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final applicationScope:Lkotlinx/coroutines/CoroutineScope;

.field private final context:Landroid/content/Context;

.field private final tag:Ljava/lang/String;

.field private final userManager$delegate:Lmm/d;

.field private final userUnlocked:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V
    .locals 6
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "applicationScope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->context:Landroid/content/Context;

    const-string p2, "UserUnlockSource"

    iput-object p2, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->tag:Ljava/lang/String;

    new-instance p2, Lcom/honeyspace/common/utils/UserUnlockSource$userManager$2;

    invoke-direct {p2, p0}, Lcom/honeyspace/common/utils/UserUnlockSource$userManager$2;-><init>(Lcom/honeyspace/common/utils/UserUnlockSource;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->userManager$delegate:Lmm/d;

    invoke-direct {p0}, Lcom/honeyspace/common/utils/UserUnlockSource;->loadUserUnlocked()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->_userUnlocked:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/UserUnlockSource$1;

    const/4 v0, 0x0

    invoke-direct {v3, p0, v0}, Lcom/honeyspace/common/utils/UserUnlockSource$1;-><init>(Lcom/honeyspace/common/utils/UserUnlockSource;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->userUnlocked:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public static final synthetic access$broadcastReceiver(Lcom/honeyspace/common/utils/UserUnlockSource;Lum/f;)Landroid/content/BroadcastReceiver;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/UserUnlockSource;->broadcastReceiver(Lum/f;)Landroid/content/BroadcastReceiver;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getApplicationScope$p(Lcom/honeyspace/common/utils/UserUnlockSource;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/common/utils/UserUnlockSource;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$get_userUnlocked$p(Lcom/honeyspace/common/utils/UserUnlockSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->_userUnlocked:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$loadUserUnlocked(Lcom/honeyspace/common/utils/UserUnlockSource;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/UserUnlockSource;->loadUserUnlocked()Z

    move-result p0

    return p0
.end method

.method private final awaitUserUnlocked$$forInline(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/common/utils/UserUnlockSource$awaitUserUnlocked$2;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/UserUnlockSource$awaitUserUnlocked$2;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {p0, v0, p1}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method private final broadcastReceiver(Lum/f;)Landroid/content/BroadcastReceiver;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/f;",
            ")",
            "Landroid/content/BroadcastReceiver;"
        }
    .end annotation

    new-instance p0, Lcom/honeyspace/common/utils/UserUnlockSource$broadcastReceiver$1;

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/UserUnlockSource$broadcastReceiver$1;-><init>(Lum/f;)V

    return-object p0
.end method

.method private final getUserManager()Landroid/os/UserManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->userManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    return-object p0
.end method

.method private final loadUserUnlocked()Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final awaitUserUnlocked(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/common/utils/UserUnlockSource$awaitUserUnlocked$2;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/UserUnlockSource$awaitUserUnlocked$2;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {p0, v0, p1}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/utils/UserUnlockSource;->userUnlocked:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method
