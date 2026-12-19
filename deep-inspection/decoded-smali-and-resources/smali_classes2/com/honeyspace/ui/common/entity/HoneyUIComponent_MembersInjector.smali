.class public final Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/entity/HoneyUIComponent;",
        ">;"
    }
.end annotation


# instance fields
.field private final spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;"
        }
    .end annotation
.end field

.field private final viewModelFactoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/ViewModelProvider$Factory;",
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
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/ViewModelProvider$Factory;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->viewModelFactoryProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/ViewModelProvider$Factory;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/entity/HoneyUIComponent;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->spaceViewModelStoreOwner:Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    return-void
.end method

.method public static injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->viewModelFactory:Landroidx/lifecycle/ViewModelProvider$Factory;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->viewModelFactoryProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)V

    return-void
.end method
