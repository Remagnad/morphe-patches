.class public final Leb/x0;
.super Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final h:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field public final i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

.field public final j:Lcom/honeyspace/ui/common/FastRecyclerView;

.field public final k:Lbb/i;

.field public final l:Lcom/honeyspace/ui/common/AnnounceResources;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;Lcom/honeyspace/ui/common/FastRecyclerView;Lbb/i;)V
    .locals 1

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "openFolderCellLayout"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/common/CellLayout;)V

    iput-object p1, p0, Leb/x0;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p2, p0, Leb/x0;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iput-object p3, p0, Leb/x0;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    iput-object p4, p0, Leb/x0;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    iput-object p5, p0, Leb/x0;->k:Lbb/i;

    new-instance p1, Lcom/honeyspace/ui/common/AnnounceResources;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/honeyspace/ui/common/AnnounceResources;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Leb/x0;->l:Lcom/honeyspace/ui/common/AnnounceResources;

    return-void
.end method


# virtual methods
.method public final a(I)Landroid/graphics/Point;
    .locals 2

    new-instance v0, Landroid/graphics/Point;

    iget-object p0, p0, Leb/x0;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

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

    sget-object v0, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->FOLDER:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iget-object v1, p0, Leb/x0;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->setMoveMode(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;)V

    iget-object v0, p0, Leb/x0;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemAccessibility(I)V

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.presentation.OpenFolderContainerView"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Leb/u1;

    invoke-virtual {v0, v2}, Leb/u1;->j(I)V

    iget-object v0, p0, Leb/x0;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    const/4 v1, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->endMoveItem(Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;)V

    return-void
.end method

.method public final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Leb/x0;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method public final getCellRect(I)Landroid/graphics/Rect;
    .locals 5

    invoke-virtual {p0, p1}, Leb/x0;->a(I)Landroid/graphics/Point;

    move-result-object p1

    iget-object v0, p0, Leb/x0;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    iget-object p0, p0, Leb/x0;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v4

    float-to-int v4, v4

    add-int/2addr v3, v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    add-int/2addr v4, v3

    iget v3, p1, Landroid/graphics/Point;->x:I

    mul-int/2addr v3, v1

    add-int/2addr v3, v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result v4

    float-to-int v4, v4

    add-int/2addr v0, v4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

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

    iget-object p0, p0, Leb/x0;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result p0

    mul-int/2addr p0, v0

    return p0
.end method

.method public final getContentDescription(I)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0, p1}, Leb/x0;->a(I)Landroid/graphics/Point;

    move-result-object p1

    iget-object p0, p0, Leb/x0;->l:Lcom/honeyspace/ui/common/AnnounceResources;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/AnnounceResources;->getMoveToEmptyCell(Landroid/graphics/Point;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getIconView()Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 0

    iget-object p0, p0, Leb/x0;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Leb/x0;->k:Lbb/i;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbb/i;->h:Lhb/i0;

    if-eqz p0, :cond_0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final getTouchOffset()Landroid/graphics/Point;
    .locals 2

    new-instance v0, Landroid/graphics/Point;

    iget-object p0, p0, Leb/x0;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result p0

    float-to-int p0, p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public final moveItem(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0, p1}, Leb/x0;->a(I)Landroid/graphics/Point;

    move-result-object p1

    iget-object p2, p0, Leb/x0;->k:Lbb/i;

    if-eqz p2, :cond_1

    iget-object v0, p2, Lbb/i;->j:Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0}, Leb/x0;->getCellSize()I

    move-result v1

    mul-int/2addr v1, v0

    iget v0, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget-object v2, p0, Leb/x0;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    mul-int/2addr v3, p1

    add-int/2addr v3, v0

    add-int/2addr v3, v1

    iget-object p1, p2, Lbb/i;->h:Lhb/i0;

    if-eqz p1, :cond_0

    iget-object p2, p0, Leb/x0;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1, p2, v3}, Lhb/i0;->V0(Lcom/honeyspace/ui/common/iconview/IconView;I)V

    :cond_0
    iget-object p0, p0, Leb/x0;->l:Lcom/honeyspace/ui/common/AnnounceResources;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/AnnounceResources;->getItemMoved()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final shouldMakeVirtualView(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x1

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public final startMoveItem()V
    .locals 4

    sget-object v0, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->FOLDER:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iget-object v1, p0, Leb/x0;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->setMoveMode(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;)V

    iget-object v0, p0, Leb/x0;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->setHost(Landroid/view/View;)V

    new-instance v1, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;-><init>(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->setHoneyExploreByTouchHelper(Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v1

    const/4 v2, 0x4

    if-eqz v1, :cond_0

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemAccessibility(I)V

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.presentation.OpenFolderContainerView"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Leb/u1;

    invoke-virtual {v0, v2}, Leb/u1;->j(I)V

    iget-object v0, p0, Leb/x0;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, v1, v1, v2, v3}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    invoke-super {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->startMoveItem()V

    return-void
.end method
