.class public final Lof/f0;
.super Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final h:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field public final i:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

.field public final j:Lcom/honeyspace/ui/common/FastRecyclerView;

.field public final k:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final l:Lcom/honeyspace/sdk/HoneySharedData;

.field public final m:Lcom/honeyspace/ui/common/AnnounceResources;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 1

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "workspaceCellLayout"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "workspaceViewModel"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/common/CellLayout;)V

    iput-object p1, p0, Lof/f0;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p2, p0, Lof/f0;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iput-object p3, p0, Lof/f0;->i:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iput-object p4, p0, Lof/f0;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    iput-object p5, p0, Lof/f0;->k:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object p6, p0, Lof/f0;->l:Lcom/honeyspace/sdk/HoneySharedData;

    new-instance p1, Lcom/honeyspace/ui/common/AnnounceResources;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/honeyspace/ui/common/AnnounceResources;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lof/f0;->m:Lcom/honeyspace/ui/common/AnnounceResources;

    return-void
.end method


# virtual methods
.method public final a(I)Landroid/graphics/Point;
    .locals 2

    new-instance v0, Landroid/graphics/Point;

    iget-object p0, p0, Lof/f0;->i:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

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
    .locals 12

    const-string v0, "reason"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lof/b0;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    iget-object v2, p0, Lof/f0;->i:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iget-object v3, p0, Lof/f0;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eq v0, v5, :cond_4

    if-eq v0, v4, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v3}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object v0

    sget-object v7, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->WORKSPACE:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-ne v0, v7, :cond_5

    iget-object v0, p0, Lof/f0;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->E(Landroid/view/View;)V

    iget-object v7, p0, Lof/f0;->k:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v8, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Llf/i0;

    invoke-virtual {v10}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v10

    invoke-interface {v10}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v10

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v11

    if-ne v10, v11, :cond_2

    move v10, v5

    goto :goto_0

    :cond_2
    move v10, v6

    :goto_0
    if-eqz v10, :cond_1

    goto :goto_1

    :cond_3
    move-object v9, v1

    :goto_1
    check-cast v9, Llf/i0;

    if-eqz v9, :cond_5

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v0, v9}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    invoke-virtual {p0, v6}, Lof/f0;->sendMoveEvent(Z)V

    :cond_5
    :goto_2
    sget-object v0, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->WORKSPACE:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    invoke-virtual {v3, v6, v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->setMoveMode(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;)V

    iget-object v0, p0, Lof/f0;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0, v6}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemAccessibility(I)V

    :cond_6
    const/4 v0, 0x4

    invoke-static {v2, v0, v6, v4, v1}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->endMoveItem(Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;)V

    return-void
.end method

.method public final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lof/f0;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method public final getCellRect(I)Landroid/graphics/Rect;
    .locals 4

    invoke-virtual {p0, p1}, Lof/f0;->a(I)Landroid/graphics/Point;

    move-result-object p1

    iget-object v0, p0, Lof/f0;->i:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v0

    iget-object p0, p0, Lof/f0;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    iget v3, p1, Landroid/graphics/Point;->x:I

    mul-int/2addr v3, v1

    add-int/2addr v3, v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getTopMarginForSyncOnGuide()I

    move-result p0

    iget p1, p1, Landroid/graphics/Point;->y:I

    mul-int/2addr p1, v0

    add-int/2addr p1, p0

    new-instance p0, Landroid/graphics/Rect;

    add-int/2addr v1, v3

    add-int/2addr v0, p1

    invoke-direct {p0, v3, p1, v1, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method public final getCellSize()I
    .locals 1

    iget-object p0, p0, Lof/f0;->i:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result p0

    mul-int/2addr p0, v0

    return p0
.end method

.method public final getContentDescription(I)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0, p1}, Lof/f0;->a(I)Landroid/graphics/Point;

    move-result-object p1

    iget-object v0, p0, Lof/f0;->i:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t(Landroid/graphics/Point;)Llf/i0;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lof/f0;->m:Lcom/honeyspace/ui/common/AnnounceResources;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    iget-object p0, p0, Lof/f0;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result p0

    if-eq v2, p0, :cond_2

    instance-of p0, v0, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;

    if-eqz p0, :cond_2

    move-object p0, v0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;->getA11yLabel()Ljava/lang/String;

    move-result-object p0

    instance-of p1, v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p1, :cond_1

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/AnnounceResources;->getAddToFolder(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/AnnounceResources;->getCreateFolder(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0

    :cond_2
    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/AnnounceResources;->getMoveToEmptyCell(Landroid/graphics/Point;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getIconView()Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 0

    iget-object p0, p0, Lof/f0;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lof/f0;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    return-object p0
.end method

.method public final moveItem(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p2, Lof/c0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lof/c0;

    iget v1, v0, Lof/c0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lof/c0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lof/c0;

    invoke-direct {v0, p0, p2}, Lof/c0;-><init>(Lof/f0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lof/c0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lof/c0;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p0, v0, Lof/c0;->h:I

    iget-object p1, v0, Lof/c0;->e:Lof/f0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v12, p1

    move p1, p0

    move-object p0, v12

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lof/f0;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v2

    iget-object v4, p0, Lof/f0;->k:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v4, v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v2

    if-nez v2, :cond_4

    iget-object v5, p0, Lof/f0;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v5}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->HOTSEAT:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-ne v5, v6, :cond_4

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result p2

    iput-object p0, v0, Lof/c0;->e:Lof/f0;

    iput p1, v0, Lof/c0;->h:I

    iput v3, v0, Lof/c0;->k:I

    invoke-virtual {v4, p2, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    move-object v2, p2

    check-cast v2, Llf/i0;

    :cond_4
    invoke-virtual {p0, p1}, Lof/f0;->a(I)Landroid/graphics/Point;

    move-result-object p1

    iget-object p2, p0, Lof/f0;->i:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t(Landroid/graphics/Point;)Llf/i0;

    move-result-object v0

    if-eqz v2, :cond_7

    if-eqz v0, :cond_7

    invoke-virtual {v2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    invoke-virtual {v0}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    if-ne v1, v4, :cond_5

    sget-object v1, Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;->MOVE_TO_POINT:Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v1, :cond_6

    sget-object v1, Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;->MOVE_TO_FOLDER:Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;

    goto :goto_2

    :cond_6
    sget-object v1, Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;->MAKE_FOLDER:Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;

    goto :goto_2

    :cond_7
    sget-object v1, Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;->MOVE_TO_POINT:Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;

    :goto_2
    sget-object v4, Lof/b0;->b:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v4, v1

    iget-object v4, p0, Lof/f0;->k:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v11, p0, Lof/f0;->m:Lcom/honeyspace/ui/common/AnnounceResources;

    if-eq v1, v3, :cond_a

    const/4 p1, 0x2

    if-eq v1, p1, :cond_9

    const/4 p0, 0x3

    if-eq v1, p0, :cond_8

    goto :goto_3

    :cond_8
    if-eqz v2, :cond_b

    if-eqz v0, :cond_b

    new-array p0, p1, [Lcom/honeyspace/sdk/source/entity/BaseItem;

    const/4 p1, 0x0

    invoke-virtual {v2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    aput-object v1, p0, p1

    invoke-virtual {v0}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    aput-object p1, p0, v3

    invoke-static {p0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v4, p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C(Ljava/util/List;)V

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/AnnounceResources;->getFolderCreated()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_3

    :cond_9
    if-eqz v0, :cond_b

    iget-object p0, p0, Lof/f0;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result p1

    invoke-virtual {v0}, Llf/i0;->getId()I

    move-result v0

    invoke-virtual {v4, p1, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s(II)V

    invoke-virtual {p2, p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->E(Landroid/view/View;)V

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/AnnounceResources;->getMovedIntoFolder()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_3

    :cond_a
    if-eqz v2, :cond_b

    invoke-virtual {v2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v5

    invoke-virtual {p2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result p0

    invoke-virtual {v4, p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v6

    iget v7, p1, Landroid/graphics/Point;->x:I

    iget v8, p1, Landroid/graphics/Point;->y:I

    const/4 v9, 0x1

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v10}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D(Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZZ)Llf/i0;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/AnnounceResources;->getItemMoved()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_b
    :goto_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final sendMoveEvent(Z)V
    .locals 7

    iget-object v0, p0, Lof/f0;->k:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lof/d0;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lof/d0;-><init>(Lof/f0;ZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final shouldMakeVirtualView(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p2, Lof/e0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lof/e0;

    iget v1, v0, Lof/e0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lof/e0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lof/e0;

    invoke-direct {v0, p0, p2}, Lof/e0;-><init>(Lof/f0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lof/e0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lof/e0;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p0, v0, Lof/e0;->h:I

    iget-object p1, v0, Lof/e0;->e:Lof/f0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v7, p1

    move p1, p0

    move-object p0, v7

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lof/f0;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v2

    iget-object v4, p0, Lof/f0;->k:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v4, v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v2

    if-nez v2, :cond_4

    iget-object v5, p0, Lof/f0;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v5}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->HOTSEAT:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-ne v5, v6, :cond_4

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result p2

    iput-object p0, v0, Lof/e0;->e:Lof/f0;

    iput p1, v0, Lof/e0;->h:I

    iput v3, v0, Lof/e0;->k:I

    invoke-virtual {v4, p2, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    move-object v2, p2

    check-cast v2, Llf/i0;

    :cond_4
    const/4 p2, 0x0

    if-eqz v2, :cond_7

    iget-object v0, p0, Lof/f0;->i:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {p0, p1}, Lof/f0;->a(I)Landroid/graphics/Point;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t(Landroid/graphics/Point;)Llf/i0;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {v2}, Llf/i0;->isFolderItem()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/A11yMovableItem;

    if-eqz p0, :cond_5

    goto :goto_2

    :cond_5
    move v3, p2

    :cond_6
    :goto_2
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_7
    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public final startMoveItem()V
    .locals 4

    sget-object v0, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->WORKSPACE:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iget-object v1, p0, Lof/f0;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->setMoveMode(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;)V

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object v1

    if-ne v1, v0, :cond_0

    invoke-virtual {p0, v2}, Lof/f0;->sendMoveEvent(Z)V

    :cond_0
    iget-object v0, p0, Lof/f0;->j:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->setHost(Landroid/view/View;)V

    new-instance v1, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;-><init>(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->setHoneyExploreByTouchHelper(Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemAccessibility(I)V

    :cond_1
    const/4 v0, 0x2

    const/4 v1, 0x0

    iget-object v2, p0, Lof/f0;->i:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v0, v1}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    invoke-super {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->startMoveItem()V

    return-void
.end method
