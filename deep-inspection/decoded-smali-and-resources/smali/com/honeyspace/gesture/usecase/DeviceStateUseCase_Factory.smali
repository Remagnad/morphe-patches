.class public final Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;",
        ">;"
    }
.end annotation


# instance fields
.field private final displayRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/display/DisplayRepository;",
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

.field private final scopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field

.field private final taskChangerRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/display/DisplayRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;->navigationRepositoryProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;->displayRepositoryProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;->taskChangerRepositoryProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/display/DisplayRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/repository/display/DisplayRepository;Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/repository/display/DisplayRepository;Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;->navigationRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    iget-object v2, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;->displayRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;->taskChangerRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    invoke-static {v0, v1, v2, p0}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/repository/display/DisplayRepository;Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase_Factory;->get()Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    move-result-object p0

    return-object p0
.end method
