.class public final Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;",
        ">;"
    }
.end annotation


# instance fields
.field private final applicationSingleDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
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


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/OverviewEventSource;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;->applicationSingleDispatcherProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;->overviewEventSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/OverviewEventSource;",
            ">;)",
            "Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/source/OverviewEventSource;)Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/source/OverviewEventSource;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;->applicationSingleDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;->overviewEventSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/OverviewEventSource;

    invoke-static {v0, v1, p0}, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/source/OverviewEventSource;)Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository_Factory;->get()Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;

    move-result-object p0

    return-object p0
.end method
