.class public final Lcom/honeyspace/common/performance/PerformanceManager_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/common/performance/PerformanceManager;",
        ">;"
    }
.end annotation


# instance fields
.field private final binderCheckerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/performance/BinderChecker;",
            ">;"
        }
    .end annotation
.end field

.field private final dispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final frameCheckerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/performance/FrameChecker;",
            ">;"
        }
    .end annotation
.end field

.field private final policyProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/performance/PerformancePolicy;",
            ">;"
        }
    .end annotation
.end field

.field private final scopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/performance/PerformancePolicy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/performance/BinderChecker;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/performance/FrameChecker;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->policyProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->binderCheckerProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->frameCheckerProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->dispatcherProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/common/performance/PerformanceManager_Factory;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/performance/PerformancePolicy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/performance/BinderChecker;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/performance/FrameChecker;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;)",
            "Lcom/honeyspace/common/performance/PerformanceManager_Factory;"
        }
    .end annotation

    new-instance v6, Lcom/honeyspace/common/performance/PerformanceManager_Factory;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/common/performance/PerformanceManager_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v6
.end method

.method public static newInstance(Lcom/honeyspace/common/performance/PerformancePolicy;Lcom/honeyspace/common/performance/BinderChecker;Lcom/honeyspace/common/performance/FrameChecker;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)Lcom/honeyspace/common/performance/PerformanceManager;
    .locals 7

    new-instance v6, Lcom/honeyspace/common/performance/PerformanceManager;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/common/performance/PerformanceManager;-><init>(Lcom/honeyspace/common/performance/PerformancePolicy;Lcom/honeyspace/common/performance/BinderChecker;Lcom/honeyspace/common/performance/FrameChecker;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v6
.end method


# virtual methods
.method public get()Lcom/honeyspace/common/performance/PerformanceManager;
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->policyProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/performance/PerformancePolicy;

    iget-object v1, p0, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->binderCheckerProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/performance/BinderChecker;

    iget-object v2, p0, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->frameCheckerProvider:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/performance/FrameChecker;

    iget-object v3, p0, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->dispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->newInstance(Lcom/honeyspace/common/performance/PerformancePolicy;Lcom/honeyspace/common/performance/BinderChecker;Lcom/honeyspace/common/performance/FrameChecker;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)Lcom/honeyspace/common/performance/PerformanceManager;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/performance/PerformanceManager_Factory;->get()Lcom/honeyspace/common/performance/PerformanceManager;

    move-result-object p0

    return-object p0
.end method
