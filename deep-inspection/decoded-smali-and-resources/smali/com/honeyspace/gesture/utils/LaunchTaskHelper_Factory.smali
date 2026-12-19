.class public final Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/utils/LaunchTaskHelper;",
        ">;"
    }
.end annotation


# instance fields
.field private final honeySpaceManagerContainerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lh8/y2;",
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

.field private final transitionDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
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
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lh8/y2;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;->mainDispatcherProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;->transitionDispatcherProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;->honeySpaceManagerContainerProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lh8/y2;",
            ">;)",
            "Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/utils/LaunchTaskHelper;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Ljavax/inject/Provider<",
            "Lh8/y2;",
            ">;)",
            "Lcom/honeyspace/gesture/utils/LaunchTaskHelper;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;-><init>(Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Ljavax/inject/Provider;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/utils/LaunchTaskHelper;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;->mainDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;->transitionDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;->honeySpaceManagerContainerProvider:Ljavax/inject/Provider;

    invoke-static {v0, v1, p0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;->newInstance(Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper_Factory;->get()Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    move-result-object p0

    return-object p0
.end method
