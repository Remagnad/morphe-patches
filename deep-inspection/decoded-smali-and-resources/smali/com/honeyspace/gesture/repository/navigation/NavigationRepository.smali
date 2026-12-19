.class public final Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private _currentMode:Lcom/honeyspace/sdk/NaviMode;

.field private final naviModeSource:Lcom/honeyspace/sdk/NavigationModeSource;

.field private final naviSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

.field private final transparentHint:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/NavigationModeSource;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/common/utils/NavStarSource;)V
    .locals 7
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "naviModeSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "naviSizeSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navStarSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->naviModeSource:Lcom/honeyspace/sdk/NavigationModeSource;

    iput-object p3, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->naviSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository$1;

    const/4 p2, 0x0

    invoke-direct {v4, p0, p2}, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository$1;-><init>(Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p4}, Lcom/honeyspace/common/utils/NavStarSource;->getFlags()Lkotlinx/coroutines/flow/Flow;

    move-result-object p3

    new-instance p4, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository$special$$inlined$transform$1;

    invoke-direct {p4, p3, p2}, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository$special$$inlined$transform$1;-><init>(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)V

    invoke-static {p4}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    sget-object v0, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    invoke-static/range {v0 .. v6}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->WhileSubscribed$default(Lkotlinx/coroutines/flow/SharingStarted$Companion;JJILjava/lang/Object;)Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object p3

    sget-object p4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p2, p1, p3, p4}, Lkotlinx/coroutines/flow/FlowKt;->stateIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->transparentHint:Lkotlinx/coroutines/flow/StateFlow;

    sget-object p1, Lcom/honeyspace/sdk/NaviMode;->THREE_BUTTON:Lcom/honeyspace/sdk/NaviMode;

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->_currentMode:Lcom/honeyspace/sdk/NaviMode;

    return-void
.end method

.method public static final synthetic access$getNaviModeSource$p(Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;)Lcom/honeyspace/sdk/NavigationModeSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->naviModeSource:Lcom/honeyspace/sdk/NavigationModeSource;

    return-object p0
.end method

.method public static final synthetic access$set_currentMode$p(Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/sdk/NaviMode;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->_currentMode:Lcom/honeyspace/sdk/NaviMode;

    return-void
.end method


# virtual methods
.method public final gestureHintEnabled()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->naviSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureHintEnabled()Z

    move-result p0

    return p0
.end method

.method public final getCurrentMode()Lcom/honeyspace/sdk/NaviMode;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->_currentMode:Lcom/honeyspace/sdk/NaviMode;

    return-object p0
.end method

.method public final getHint()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->naviSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getGestureHint()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    return-object p0
.end method

.method public final getMode()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/NaviMode;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->naviModeSource:Lcom/honeyspace/sdk/NavigationModeSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/NavigationModeSource;->getMode()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    return-object p0
.end method

.method public final getSize()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->naviSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getInfo()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    return-object p0
.end method

.method public final getTransparentHint()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->transparentHint:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final loadNaviMode()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->naviModeSource:Lcom/honeyspace/sdk/NavigationModeSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/NavigationModeSource;->updateNaviMode()V

    return-void
.end method

.method public final loadNaviSize()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->naviSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->updateNaviSize()V

    return-void
.end method
