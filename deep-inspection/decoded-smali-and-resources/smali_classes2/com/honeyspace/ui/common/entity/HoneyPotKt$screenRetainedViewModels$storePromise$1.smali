.class public final Lcom/honeyspace/ui/common/entity/HoneyPotKt$screenRetainedViewModels$storePromise$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/entity/HoneyPotKt;->screenRetainedViewModels(Lcom/honeyspace/ui/common/entity/HoneyPot;)Lmm/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic $this_screenRetainedViewModels:Lcom/honeyspace/ui/common/entity/HoneyPot;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPotKt$screenRetainedViewModels$storePromise$1;->$this_screenRetainedViewModels:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/ViewModelStore;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPotKt$screenRetainedViewModels$storePromise$1;->$this_screenRetainedViewModels:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    if-nez v0, :cond_2

    .line 3
    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPotKt$screenRetainedViewModels$storePromise$1;->$this_screenRetainedViewModels:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPotKt$screenRetainedViewModels$storePromise$1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0
.end method
