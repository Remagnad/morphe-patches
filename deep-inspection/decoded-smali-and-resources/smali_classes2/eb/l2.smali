.class public final Leb/l2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;


# instance fields
.field public final e:Lmm/j;

.field public final synthetic h:Leb/m2;


# direct methods
.method public constructor <init>(Leb/m2;)V
    .locals 2

    iput-object p1, p0, Leb/l2;->h:Leb/m2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Leb/f2;

    const/4 v1, 0x4

    invoke-direct {v0, p1, v1}, Leb/f2;-><init>(Leb/m2;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Leb/l2;->e:Lmm/j;

    return-void
.end method


# virtual methods
.method public final addToFolder(Landroid/view/View;IIZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->addToFolder(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/view/View;IIZ)V

    return-void
.end method

.method public final addToHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 6

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Leb/l2;->h:Leb/m2;

    iget-object v0, p0, Leb/m2;->z:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Leb/m2;->e:Lhb/i0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lhb/d;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lhb/d;-><init>(Lhb/i0;Lcom/honeyspace/sdk/source/entity/BaseItem;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final checkPosition(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->checkPosition(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method

.method public final createFolder(Landroid/view/View;IIZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->createFolder(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/view/View;IIZ)V

    return-void
.end method

.method public final deleteFolder(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->deleteFolder(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    return-void
.end method

.method public final disable(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "componentName"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Leb/l2;->h:Leb/m2;

    iget-object v0, v0, Leb/m2;->z:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->disable(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V

    return-void
.end method

.method public final getDisableCandidateAppCache()Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;
    .locals 0

    iget-object p0, p0, Leb/l2;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    return-object p0
.end method

.method public final getFastRecyclerView()Lcom/honeyspace/ui/common/FastRecyclerView;
    .locals 2

    iget-object p0, p0, Leb/l2;->h:Leb/m2;

    iget-object v0, p0, Leb/m2;->p:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    iget-object p0, p0, Leb/m2;->p:Ljava/util/ArrayList;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lbb/i;

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v0, :cond_1

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/common/FastRecyclerView;

    :cond_1
    return-object v1
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->getTag(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final moveItem(Landroid/view/View;IIZ)V
    .locals 6

    const-string p4, "sourceView"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Leb/l2;->h:Leb/m2;

    iget-object p4, p0, Leb/m2;->e:Lhb/i0;

    invoke-virtual {p4}, Lhb/i0;->F()Z

    move-result p4

    if-eqz p4, :cond_8

    instance-of p4, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz p4, :cond_8

    instance-of p4, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-nez p4, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object p4, p0, Leb/m2;->h:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p4, :cond_2

    invoke-virtual {p4}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p4

    if-eqz p4, :cond_2

    invoke-interface {p4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    iget-object v3, p0, Leb/m2;->p:Ljava/util/ArrayList;

    invoke-virtual {v3, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lbb/i;

    iget-object p4, p4, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    const-string v3, "pageItems[currentPage].openFolderCellLayout"

    invoke-static {p4, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x2

    new-array v3, v3, [I

    invoke-virtual {p4, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v4, v3, v1

    sub-int/2addr p2, v4

    aget v3, v3, v0

    sub-int/2addr p3, v3

    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {p4}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p4}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-direct {v3, v1, v1, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v3, p2, p3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p4, p2, p3}, Lcom/honeyspace/ui/common/CellLayout;->findChildByCoordinate(II)Landroid/view/View;

    move-result-object p2

    goto :goto_1

    :cond_2
    :goto_0
    move-object p2, v2

    :goto_1
    instance-of p3, p2, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez p3, :cond_3

    return-void

    :cond_3
    iget-object p0, p0, Leb/m2;->e:Lhb/i0;

    check-cast p2, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {p2}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result p2

    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lhb/i0;->F()Z

    move-result p3

    if-nez p3, :cond_4

    goto :goto_3

    :cond_4
    iget-object p3, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_5
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_7

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    move-object v3, p4

    check-cast v3, Lcb/n;

    invoke-virtual {v3}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    if-ne v3, p2, :cond_6

    move v3, v0

    goto :goto_2

    :cond_6
    move v3, v1

    :goto_2
    if-eqz v3, :cond_5

    move-object v2, p4

    :cond_7
    check-cast v2, Lcb/n;

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcb/n;->e()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lhb/i0;->V0(Lcom/honeyspace/ui/common/iconview/IconView;I)V

    :cond_8
    :goto_3
    return-void
.end method

.method public final moveNextPage(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->moveNextPage(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;)V

    return-void
.end method

.method public final movePreviousPage(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->movePreviousPage(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;)V

    return-void
.end method

.method public final moveThis(Landroid/view/View;IIZ)Ljava/lang/String;
    .locals 0

    const-string p0, "sourceView"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "Move"

    return-object p0
.end method

.method public final openHomeOptions(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->openHomeOptions(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;)V

    return-void
.end method

.method public final openQuickOptions(Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "anchorInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {p2}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object p0, p0, Leb/l2;->h:Leb/m2;

    invoke-static {p0, p1, v0, p2, p0}, Leb/m2;->a(Leb/m2;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Leb/m2;)V

    return-void
.end method

.method public final removeFromHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Leb/l2;->h:Leb/m2;

    iget-object v0, p0, Leb/m2;->z:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iget-object p0, p0, Leb/m2;->e:Lhb/i0;

    invoke-virtual {p0, p1}, Lhb/i0;->k1(Ljava/util/List;)V

    return-void
.end method

.method public final removeItem(Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->removeItem(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/view/View;)V

    return-void
.end method

.method public final sendMoveToOther(ZLandroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->sendMoveToOther(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;ZLandroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method

.method public final uninstall(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "componentName"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Leb/l2;->h:Leb/m2;

    iget-object v0, v0, Leb/m2;->z:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->uninstall(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V

    return-void
.end method
