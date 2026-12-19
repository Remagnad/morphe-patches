.class public final Lka/r;
.super Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final h:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field public final i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

.field public final j:Lcom/honeyspace/ui/common/FastRecyclerView;

.field public final k:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public final l:Lcom/honeyspace/ui/common/AnnounceResources;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V
    .locals 1

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applistCellLayout"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/common/CellLayout;)V

    iput-object p1, p0, Lka/r;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p2, p0, Lka/r;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iput-object p3, p0, Lka/r;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    iput-object p4, p0, Lka/r;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    iput-object p5, p0, Lka/r;->k:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    new-instance p1, Lcom/honeyspace/ui/common/AnnounceResources;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/honeyspace/ui/common/AnnounceResources;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lka/r;->l:Lcom/honeyspace/ui/common/AnnounceResources;

    return-void
.end method


# virtual methods
.method public final a(I)Landroid/graphics/Point;
    .locals 2

    new-instance v0, Landroid/graphics/Point;

    iget-object p0, p0, Lka/r;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v1

    rem-int v1, p1, v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p0

    div-int/2addr p1, p0

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public final endMoveItem(Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;)V
    .locals 5

    const-string v0, "reason"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->APPLIST:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iget-object v1, p0, Lka/r;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->setMoveMode(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;)V

    iget-object v0, p0, Lka/r;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemAccessibility(I)V

    :cond_0
    const/4 v0, 0x2

    const/4 v1, 0x0

    iget-object v3, p0, Lka/r;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const/4 v4, 0x4

    invoke-static {v3, v4, v2, v0, v1}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->endMoveItem(Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;)V

    return-void
.end method

.method public final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lka/r;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method public final getCellRect(I)Landroid/graphics/Rect;
    .locals 5

    invoke-virtual {p0, p1}, Lka/r;->a(I)Landroid/graphics/Point;

    move-result-object p1

    iget-object v0, p0, Lka/r;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    iget-object p0, p0, Lka/r;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    add-int/2addr v4, v3

    iget v3, p1, Landroid/graphics/Point;->x:I

    mul-int/2addr v3, v1

    add-int/2addr v3, v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getTopMarginForSyncOnGuide()I

    move-result p0

    add-int/2addr p0, v0

    iget p1, p1, Landroid/graphics/Point;->y:I

    mul-int/2addr p1, v2

    add-int/2addr p1, p0

    new-instance p0, Landroid/graphics/Rect;

    add-int/2addr v1, v3

    add-int/2addr v2, p1

    invoke-direct {p0, v3, p1, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method public final getCellSize()I
    .locals 1

    iget-object p0, p0, Lka/r;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result p0

    mul-int/2addr p0, v0

    return p0
.end method

.method public final getContentDescription(I)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0, p1}, Lka/r;->a(I)Landroid/graphics/Point;

    move-result-object v0

    iget-object v1, p0, Lka/r;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v1

    iget-object v2, p0, Lka/r;->k:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {v2, p1, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E(II)Lha/e;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object v1, p0, Lka/r;->l:Lcom/honeyspace/ui/common/AnnounceResources;

    if-eqz p1, :cond_3

    iget-object p0, p0, Lka/r;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/iconview/IconView;->cellCoordEquals(Landroid/graphics/Point;)Z

    move-result p0

    if-nez p0, :cond_3

    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;

    if-nez p0, :cond_1

    goto :goto_2

    :cond_1
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p0, :cond_2

    check-cast p1, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;->getA11yLabel()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/AnnounceResources;->getAddToFolder(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    check-cast p1, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;->getA11yLabel()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/AnnounceResources;->getCreateFolder(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0

    :cond_3
    :goto_2
    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/AnnounceResources;->getMoveToEmptyCell(Landroid/graphics/Point;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getIconView()Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 0

    iget-object p0, p0, Lka/r;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lka/r;->k:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    return-object p0
.end method

.method public final moveItem(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    invoke-virtual {p0, p1}, Lka/r;->a(I)Landroid/graphics/Point;

    move-result-object p1

    iget-object p2, p0, Lka/r;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j(Landroid/graphics/Point;)I

    move-result p1

    iget-object v0, p0, Lka/r;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v1

    iget-object v2, p0, Lka/r;->k:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A(I)Lha/e;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne p1, v3, :cond_0

    move v3, v5

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    iget-object p0, p0, Lka/r;->l:Lcom/honeyspace/ui/common/AnnounceResources;

    if-ne v3, v5, :cond_3

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v3

    invoke-virtual {v2, p1, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E(II)Lha/e;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v3

    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    invoke-virtual {v1}, Lha/e;->d()I

    move-result v1

    invoke-virtual {p2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v6

    if-ne v1, v6, :cond_1

    move v4, v5

    :cond_1
    invoke-virtual {v2, v3, p1, v4}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->b0(IIZ)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A(I)Lha/e;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lha/e;->e()I

    move-result p1

    invoke-virtual {p2, v0, p1}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/AnnounceResources;->getItemMoved()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_3
    if-nez v3, :cond_5

    invoke-virtual {p2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v3

    invoke-virtual {v2, p1, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E(II)Lha/e;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    instance-of v3, v3, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v0

    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    invoke-virtual {v2, v0, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->r(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/AnnounceResources;->getMovedIntoFolder()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;

    if-eqz v0, :cond_6

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {v1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    aput-object p1, v0, v5

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x(Ljava/util/List;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/AnnounceResources;->getFolderCreated()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_5
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_6
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final shouldMakeVirtualView(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    iget-object p2, p0, Lka/r;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {p2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result p2

    iget-object v0, p0, Lka/r;->k:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {v0, p1, p2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E(II)Lha/e;

    move-result-object p1

    iget-object p0, p0, Lka/r;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A(I)Lha/e;

    move-result-object p0

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    move p2, v0

    :cond_0
    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;

    if-eqz p0, :cond_3

    :cond_2
    move p2, v0

    :cond_3
    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public final startMoveItem()V
    .locals 4

    const/4 v0, 0x1

    sget-object v1, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->APPLIST:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iget-object v2, p0, Lka/r;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v2, v0, v1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->setMoveMode(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;)V

    iget-object v0, p0, Lka/r;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->setHost(Landroid/view/View;)V

    new-instance v1, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;-><init>(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->setHoneyExploreByTouchHelper(Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemAccessibility(I)V

    :cond_0
    const/4 v0, 0x2

    const/4 v1, 0x0

    iget-object v2, p0, Lka/r;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v0, v1}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    invoke-super {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->startMoveItem()V

    return-void
.end method
