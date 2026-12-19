.class public final Lcom/honeyspace/ui/common/entity/HoneyPotKt$spaceRetainedViewModels$storePromise$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/entity/HoneyPotKt;->spaceRetainedViewModels(Lcom/honeyspace/ui/common/entity/HoneyPot;)Lmm/d;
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
.field final synthetic $this_spaceRetainedViewModels:Lcom/honeyspace/ui/common/entity/HoneyPot;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPotKt$spaceRetainedViewModels$storePromise$1;->$this_spaceRetainedViewModels:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/ViewModelStore;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPotKt$spaceRetainedViewModels$storePromise$1;->$this_spaceRetainedViewModels:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPotKt$spaceRetainedViewModels$storePromise$1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0
.end method
