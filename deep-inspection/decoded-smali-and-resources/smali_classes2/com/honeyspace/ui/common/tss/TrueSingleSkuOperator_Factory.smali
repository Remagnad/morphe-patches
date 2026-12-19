.class public final Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;",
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

.field private final honeySystemSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;"
        }
    .end annotation
.end field

.field private final installSessionHelperProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/InstallSessionHelper;",
            ">;"
        }
    .end annotation
.end field

.field private final ioDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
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
            "Lcom/honeyspace/ui/common/InstallSessionHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;->installSessionHelperProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;->honeySystemSourceProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;->ioDispatcherProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/InstallSessionHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;)",
            "Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lcom/honeyspace/ui/common/InstallSessionHelper;Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineDispatcher;)Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;-><init>(Lcom/honeyspace/ui/common/InstallSessionHelper;Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;->installSessionHelperProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/InstallSessionHelper;

    iget-object v1, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;->honeySystemSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object p0, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;->ioDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v0, v1, v2, p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;->newInstance(Lcom/honeyspace/ui/common/InstallSessionHelper;Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineDispatcher;)Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator_Factory;->get()Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    move-result-object p0

    return-object p0
.end method
