.class public final Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/transition/ShellTransitionManager;",
        ">;"
    }
.end annotation


# instance fields
.field private final proxyProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/transition/ShellTransitions;",
            ">;"
        }
    .end annotation
.end field

.field private final screenMgrProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/transition/ShellTransitions;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->proxyProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->screenMgrProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/transition/ShellTransitions;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/transition/ShellTransitionManager;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectProxy(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransitions;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->proxy:Lcom/honeyspace/sdk/transition/ShellTransitions;

    return-void
.end method

.method public static injectScreenMgr(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/HoneyScreenManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/transition/ShellTransitionManager;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->proxyProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/transition/ShellTransitions;

    invoke-static {p1, v0}, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->injectProxy(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransitions;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->screenMgrProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, p0}, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->injectScreenMgr(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->injectMembers(Lcom/honeyspace/transition/ShellTransitionManager;)V

    return-void
.end method
