.class public abstract Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneySpace;


# instance fields
.field public spaceViewModelStoreOwner:Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getHomeView()Landroid/view/View;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneySpace$DefaultImpls;->getHomeView(Lcom/honeyspace/sdk/HoneySpace;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getRootView()Landroid/view/View;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneySpace$DefaultImpls;->getRootView(Lcom/honeyspace/sdk/HoneySpace;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;->spaceViewModelStoreOwner:Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "spaceViewModelStoreOwner"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public onCreate()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneySpace$DefaultImpls;->onCreate(Lcom/honeyspace/sdk/HoneySpace;)V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneySpace$DefaultImpls;->onDestroy(Lcom/honeyspace/sdk/HoneySpace;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->clear()V

    return-void
.end method

.method public final setSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;->spaceViewModelStoreOwner:Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    return-void
.end method
