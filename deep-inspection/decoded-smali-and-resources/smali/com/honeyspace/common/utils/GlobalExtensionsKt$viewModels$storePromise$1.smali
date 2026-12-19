.class public final Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$storePromise$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/GlobalExtensionsKt;->viewModels(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;Lum/a;Lum/a;)Lmm/d;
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
.field final synthetic $this_viewModels:Landroidx/lifecycle/HasDefaultViewModelProviderFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$storePromise$1;->$this_viewModels:Landroidx/lifecycle/HasDefaultViewModelProviderFactory;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/ViewModelStore;
    .locals 1

    .line 2
    iget-object p0, p0, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$storePromise$1;->$this_viewModels:Landroidx/lifecycle/HasDefaultViewModelProviderFactory;

    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    const-string v0, "viewModelStore"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$storePromise$1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0
.end method
