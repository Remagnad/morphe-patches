.class public final Lka/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;


# instance fields
.field public final e:Lmm/j;

.field public final synthetic h:Lka/q;


# direct methods
.method public constructor <init>(Lka/q;)V
    .locals 2

    iput-object p1, p0, Lka/p;->h:Lka/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lka/c;

    const/4 v1, 0x4

    invoke-direct {v0, p1, v1}, Lka/c;-><init>(Lka/q;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lka/p;->e:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a(II)Landroid/view/View;
    .locals 5

    invoke-virtual {p0}, Lka/p;->getFastRecyclerView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    const/4 v1, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    goto :goto_1

    :cond_1
    move-object p0, v0

    :goto_1
    instance-of v2, p0, Lcom/honeyspace/ui/common/CellLayout;

    if-eqz v2, :cond_2

    check-cast p0, Lcom/honeyspace/ui/common/CellLayout;

    goto :goto_2

    :cond_2
    move-object p0, v0

    :goto_2
    if-nez p0, :cond_3

    return-object v0

    :cond_3
    const/4 v2, 0x2

    new-array v2, v2, [I

    invoke-virtual {p0, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v3, v2, v1

    sub-int/2addr p1, v3

    const/4 v3, 0x1

    aget v2, v2, v3

    sub-int/2addr p2, v2

    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-direct {v2, v1, v1, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v2, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v1

    if-nez v1, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->findChildByCoordinate(II)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_5
    return-object v0
.end method

.method public final addToFolder(Landroid/view/View;IIZ)V
    .locals 0

    const-string p4, "sourceView"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p4, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez p4, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p2, p3}, Lka/p;->a(II)Landroid/view/View;

    move-result-object p2

    instance-of p3, p2, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez p3, :cond_1

    return-void

    :cond_1
    iget-object p0, p0, Lka/p;->h:Lka/q;

    iget-object p0, p0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    check-cast p1, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {p1}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result p1

    check-cast p2, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {p2}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->r(II)V

    return-void
.end method

.method public final addToHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 7

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lka/p;->h:Lka/q;

    iget-object v0, p0, Lka/q;->A:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    const-string v1, "pref_lock_screen_layout"

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lka/q;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lka/n;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lka/n;-><init>(Lka/q;Lcom/honeyspace/sdk/source/entity/BaseItem;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final checkPosition(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->checkPosition(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method

.method public final createFolder(Landroid/view/View;IIZ)V
    .locals 7

    const-string p4, "sourceView"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p4, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez p4, :cond_0

    return-void

    :cond_0
    iget-object p4, p0, Lka/p;->h:Lka/q;

    iget-object v0, p4, Lka/q;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lha/e;

    invoke-virtual {v5}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    move-object v6, p1

    check-cast v6, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v6}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v6

    if-ne v5, v6, :cond_2

    move v5, v3

    goto :goto_0

    :cond_2
    move v5, v4

    :goto_0
    if-eqz v5, :cond_1

    goto :goto_1

    :cond_3
    move-object v1, v2

    :goto_1
    check-cast v1, Lha/e;

    if-nez v1, :cond_4

    return-void

    :cond_4
    invoke-virtual {p0, p2, p3}, Lka/p;->a(II)Landroid/view/View;

    move-result-object p0

    instance-of p1, p0, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez p1, :cond_5

    return-void

    :cond_5
    iget-object p1, p4, Lka/q;->q:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object p3, p2

    check-cast p3, Lha/e;

    invoke-virtual {p3}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p3

    invoke-interface {p3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p3

    move-object v0, p0

    check-cast v0, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v0

    if-ne p3, v0, :cond_7

    move p3, v3

    goto :goto_2

    :cond_7
    move p3, v4

    :goto_2
    if-eqz p3, :cond_6

    move-object v2, p2

    :cond_8
    check-cast v2, Lha/e;

    if-nez v2, :cond_9

    return-void

    :cond_9
    const/4 p0, 0x2

    new-array p0, p0, [Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {v1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    aput-object p1, p0, v4

    invoke-virtual {v2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    aput-object p1, p0, v3

    invoke-static {p0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    iget-object p1, p4, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x(Ljava/util/List;)V

    return-void
.end method

.method public final deleteFolder(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 5

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lka/p;->h:Lka/q;

    iget-object v0, p0, Lka/q;->e:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-nez v1, :cond_1

    return-void

    :cond_1
    sget-object v1, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;->Companion:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog$Companion;

    move-object v2, v0

    check-cast v2, Landroid/app/Activity;

    const v3, 0x7f13020d

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "context.getString(R.stri\u2026tion_delete_folder_alert)"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lf/e;

    const/16 v4, 0x19

    invoke-direct {v3, v4, p1, p0}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v0, v3}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog$Companion;->createAndShow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/app/FragmentTransaction;

    return-void
.end method

.method public final disable(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->disable(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V

    return-void
.end method

.method public final getDisableCandidateAppCache()Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;
    .locals 0

    iget-object p0, p0, Lka/p;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    return-object p0
.end method

.method public final getFastRecyclerView()Lcom/honeyspace/ui/common/FastRecyclerView;
    .locals 2

    iget-object p0, p0, Lka/p;->h:Lka/q;

    iget-object p0, p0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    instance-of v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;

    if-nez v0, :cond_2

    if-nez p0, :cond_1

    return-object v1

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_2
    check-cast p0, Lcom/honeyspace/ui/common/FastRecyclerView;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->getTag(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final moveItem(Landroid/view/View;IIZ)V
    .locals 3

    const-string p4, "sourceView"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p4, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez p4, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p2, p3}, Lka/p;->a(II)Landroid/view/View;

    move-result-object p2

    instance-of p3, p2, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez p3, :cond_1

    return-void

    :cond_1
    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    iget-object p0, p0, Lka/p;->h:Lka/q;

    iget-object p3, p0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-object p4, p1

    check-cast p4, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {p4}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v0

    check-cast p2, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {p2}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result p2

    const/4 v1, 0x1

    invoke-virtual {p3, v0, p2, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->b0(IIZ)V

    iget-object p2, p0, Lka/q;->q:Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    check-cast v0, Lha/e;

    invoke-virtual {v0}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    invoke-interface {p4}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v2

    if-ne v0, v2, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    goto :goto_1

    :cond_4
    const/4 p3, 0x0

    :goto_1
    check-cast p3, Lha/e;

    if-eqz p3, :cond_5

    iget-object p0, p0, Lka/q;->o:Ljava/util/ArrayList;

    invoke-virtual {p3}, Lha/e;->d()I

    move-result p2

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lga/a;

    iget-object p0, p0, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {p3}, Lha/e;->e()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    :cond_5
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
    .locals 1

    const-string p4, "view"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lka/p;->getFastRecyclerView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p4

    const-string v0, "Move"

    if-eqz p4, :cond_4

    invoke-virtual {p0, p2, p3}, Lka/p;->a(II)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    instance-of p1, p1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    instance-of p0, p0, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz p0, :cond_3

    const-string v0, "Folder"

    goto :goto_0

    :cond_3
    const-string v0, "App"

    :cond_4
    :goto_0
    return-object v0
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

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object p0, p0, Lka/p;->h:Lka/q;

    invoke-virtual {p0, p1, p2}, Lka/q;->r(Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    return-void
.end method

.method public final removeFromHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->removeFromHome(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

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
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->uninstall(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V

    return-void
.end method
