.class public final Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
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


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->ioDispatcherProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->honeySystemSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectContext(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->context:Landroid/content/Context;

    return-void
.end method

.method public static injectHoneySystemSource(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    return-void
.end method

.method public static injectIoDispatcher(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->injectContext(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Landroid/content/Context;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->ioDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p1, v0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->injectIoDispatcher(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lkotlinx/coroutines/CoroutineDispatcher;)V

    .line 4
    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->honeySystemSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {p1, p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->injectHoneySystemSource(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->injectMembers(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;)V

    return-void
.end method
