.class public final Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/region/RegionManagerImpl;",
        ">;"
    }
.end annotation


# instance fields
.field private final contextProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private final navigationRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;",
            ">;"
        }
    .end annotation
.end field

.field private final navigationSizeSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/NavigationSizeSource;",
            ">;"
        }
    .end annotation
.end field

.field private final overviewEventSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/OverviewEventSource;",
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

.field private final systemGestureUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;",
            ">;"
        }
    .end annotation
.end field

.field private final taskChangerUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/OverviewEventSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/NavigationSizeSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->systemGestureUseCaseProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->overviewEventSourceProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->navigationSizeSourceProvider:Ljavax/inject/Provider;

    iput-object p6, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->navigationRepositoryProvider:Ljavax/inject/Provider;

    iput-object p7, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->taskChangerUseCaseProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/OverviewEventSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/NavigationSizeSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;",
            ">;)",
            "Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;"
        }
    .end annotation

    new-instance v8, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v8
.end method

.method public static newInstance(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/sdk/source/OverviewEventSource;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;)Lcom/honeyspace/gesture/region/RegionManagerImpl;
    .locals 9

    new-instance v8, Lcom/honeyspace/gesture/region/RegionManagerImpl;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/gesture/region/RegionManagerImpl;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/sdk/source/OverviewEventSource;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;)V

    return-object v8
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/region/RegionManagerImpl;
    .locals 8

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->systemGestureUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->overviewEventSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/sdk/source/OverviewEventSource;

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->navigationSizeSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/common/utils/NavigationSizeSource;

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->navigationRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->taskChangerUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v7, p0

    check-cast v7, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/sdk/source/OverviewEventSource;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;)Lcom/honeyspace/gesture/region/RegionManagerImpl;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl_Factory;->get()Lcom/honeyspace/gesture/region/RegionManagerImpl;

    move-result-object p0

    return-object p0
.end method
