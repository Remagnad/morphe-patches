.class public final Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;",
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

.field private final ioDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final omcConfigOperatorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/omc/OMCConfigOperator;",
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
            "Lcom/honeyspace/common/omc/OMCConfigOperator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->omcConfigOperatorProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->ioDispatcherProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->honeySystemSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/omc/OMCConfigOperator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;)",
            "Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lcom/honeyspace/common/omc/OMCConfigOperator;)Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;
    .locals 1

    new-instance v0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    invoke-direct {v0, p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;-><init>(Lcom/honeyspace/common/omc/OMCConfigOperator;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->omcConfigOperatorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/omc/OMCConfigOperator;

    invoke-static {v0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->newInstance(Lcom/honeyspace/common/omc/OMCConfigOperator;)Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->injectContext(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Landroid/content/Context;)V

    .line 4
    iget-object v1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->ioDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v0, v1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->injectIoDispatcher(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lkotlinx/coroutines/CoroutineDispatcher;)V

    .line 5
    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->honeySystemSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v0, p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->injectHoneySystemSource(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->get()Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    move-result-object p0

    return-object p0
.end method
