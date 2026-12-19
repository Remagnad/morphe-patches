.class public final Lcom/honeyspace/common/performance/PerformanceManager;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/performance/PerformanceManager$WhenMappings;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final binderChecker:Lcom/honeyspace/common/performance/BinderChecker;

.field private final frameChecker:Lcom/honeyspace/common/performance/FrameChecker;

.field private final policy:Lcom/honeyspace/common/performance/PerformancePolicy;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/performance/PerformancePolicy;Lcom/honeyspace/common/performance/BinderChecker;Lcom/honeyspace/common/performance/FrameChecker;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "policy"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "binderChecker"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "frameChecker"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/performance/PerformanceManager;->policy:Lcom/honeyspace/common/performance/PerformancePolicy;

    iput-object p2, p0, Lcom/honeyspace/common/performance/PerformanceManager;->binderChecker:Lcom/honeyspace/common/performance/BinderChecker;

    iput-object p3, p0, Lcom/honeyspace/common/performance/PerformanceManager;->frameChecker:Lcom/honeyspace/common/performance/FrameChecker;

    invoke-static {}, Landroid/os/Debug;->semIsProductDev()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/common/performance/PerformancePolicy;->getSettingEnabled$common_release()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/common/performance/PerformanceManager$1;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/honeyspace/common/performance/PerformanceManager$1;-><init>(Lcom/honeyspace/common/performance/PerformanceManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p5}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public static final synthetic access$disableAll(Lcom/honeyspace/common/performance/PerformanceManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/performance/PerformanceManager;->disableAll()V

    return-void
.end method

.method public static final synthetic access$enableAll(Lcom/honeyspace/common/performance/PerformanceManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/performance/PerformanceManager;->enableAll()V

    return-void
.end method

.method private final disable(Lcom/honeyspace/common/performance/CheckType;)V
    .locals 1

    sget-object v0, Lcom/honeyspace/common/performance/PerformanceManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformanceManager;->frameChecker:Lcom/honeyspace/common/performance/FrameChecker;

    invoke-virtual {p0}, Lcom/honeyspace/common/performance/FrameChecker;->disable()V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformanceManager;->binderChecker:Lcom/honeyspace/common/performance/BinderChecker;

    invoke-virtual {p0}, Lcom/honeyspace/common/performance/BinderChecker;->disable()V

    :goto_0
    return-void
.end method

.method private final disableAll()V
    .locals 1

    sget-object v0, Lcom/honeyspace/common/performance/CheckType;->BINDER_CALL_CHECK:Lcom/honeyspace/common/performance/CheckType;

    invoke-direct {p0, v0}, Lcom/honeyspace/common/performance/PerformanceManager;->disable(Lcom/honeyspace/common/performance/CheckType;)V

    sget-object v0, Lcom/honeyspace/common/performance/CheckType;->FRAME_CHECK:Lcom/honeyspace/common/performance/CheckType;

    invoke-direct {p0, v0}, Lcom/honeyspace/common/performance/PerformanceManager;->disable(Lcom/honeyspace/common/performance/CheckType;)V

    return-void
.end method

.method private final enable(Lcom/honeyspace/common/performance/CheckType;)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/common/performance/PerformanceManager;->policy:Lcom/honeyspace/common/performance/PerformancePolicy;

    invoke-virtual {v0}, Lcom/honeyspace/common/performance/PerformancePolicy;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/honeyspace/common/performance/PerformanceManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/common/performance/PerformanceManager;->frameChecker:Lcom/honeyspace/common/performance/FrameChecker;

    iget-object v0, p0, Lcom/honeyspace/common/performance/PerformanceManager;->policy:Lcom/honeyspace/common/performance/PerformancePolicy;

    invoke-virtual {v0}, Lcom/honeyspace/common/performance/PerformancePolicy;->getFrameThreshold$common_release()I

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformanceManager;->policy:Lcom/honeyspace/common/performance/PerformancePolicy;

    invoke-virtual {p0}, Lcom/honeyspace/common/performance/PerformancePolicy;->getLevel$common_release()Lcom/honeyspace/common/performance/Level;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/common/performance/FrameChecker;->enable(ILcom/honeyspace/common/performance/Level;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/honeyspace/common/performance/PerformanceManager;->binderChecker:Lcom/honeyspace/common/performance/BinderChecker;

    iget-object v0, p0, Lcom/honeyspace/common/performance/PerformanceManager;->policy:Lcom/honeyspace/common/performance/PerformancePolicy;

    invoke-virtual {v0}, Lcom/honeyspace/common/performance/PerformancePolicy;->getLevel$common_release()Lcom/honeyspace/common/performance/Level;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformanceManager;->policy:Lcom/honeyspace/common/performance/PerformancePolicy;

    invoke-virtual {p0}, Lcom/honeyspace/common/performance/PerformancePolicy;->getBinderOption$common_release()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/common/performance/BinderChecker;->enable(Lcom/honeyspace/common/performance/Level;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private final enableAll()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/common/performance/PerformanceManager;->policy:Lcom/honeyspace/common/performance/PerformancePolicy;

    invoke-virtual {v0}, Lcom/honeyspace/common/performance/PerformancePolicy;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/common/performance/PerformanceManager;->policy:Lcom/honeyspace/common/performance/PerformancePolicy;

    invoke-virtual {v0}, Lcom/honeyspace/common/performance/PerformancePolicy;->updateProperties()V

    sget-object v0, Lcom/honeyspace/common/performance/CheckType;->BINDER_CALL_CHECK:Lcom/honeyspace/common/performance/CheckType;

    invoke-direct {p0, v0}, Lcom/honeyspace/common/performance/PerformanceManager;->enable(Lcom/honeyspace/common/performance/CheckType;)V

    sget-object v0, Lcom/honeyspace/common/performance/CheckType;->FRAME_CHECK:Lcom/honeyspace/common/performance/CheckType;

    invoke-direct {p0, v0}, Lcom/honeyspace/common/performance/PerformanceManager;->enable(Lcom/honeyspace/common/performance/CheckType;)V

    return-void
.end method
