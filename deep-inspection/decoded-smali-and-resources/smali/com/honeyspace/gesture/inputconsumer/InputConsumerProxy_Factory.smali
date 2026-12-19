.class public final Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;",
        ">;"
    }
.end annotation


# instance fields
.field private final displayRotationUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;",
            ">;"
        }
    .end annotation
.end field

.field private final gestureTouchEventTrackerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;",
            ">;"
        }
    .end annotation
.end field

.field private final mainDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final roleComponentObserverProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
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
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->mainDispatcherProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->gestureTouchEventTrackerProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->displayRotationUseCaseProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->roleComponentObserverProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;)",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;"
        }
    .end annotation

    new-instance v6, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v6
.end method

.method public static newInstance(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;)Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->mainDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->gestureTouchEventTrackerProvider:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;

    iget-object v3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->displayRotationUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;

    invoke-static {v0, v1, v2, v3}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;)Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    move-result-object v0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->roleComponentObserverProvider:Ljavax/inject/Provider;

    invoke-static {v0, p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_MembersInjector;->injectRoleComponentObserverProvider(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->get()Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    move-result-object p0

    return-object p0
.end method
