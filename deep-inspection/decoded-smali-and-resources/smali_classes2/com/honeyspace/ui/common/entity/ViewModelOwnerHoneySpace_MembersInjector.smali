.class public final Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;",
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


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace_MembersInjector;->spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace_MembersInjector;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace_MembersInjector;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;->spaceViewModelStoreOwner:Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace_MembersInjector;->spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;)V

    return-void
.end method
