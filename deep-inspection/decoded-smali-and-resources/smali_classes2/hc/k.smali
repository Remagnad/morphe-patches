.class public final Lhc/k;
.super Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final h:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field public final i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

.field public final j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public final k:Lcom/honeyspace/sdk/HoneySharedData;

.field public final l:Lcom/honeyspace/ui/common/AnnounceResources;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 1

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hotseatCellLayout"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/common/CellLayout;)V

    iput-object p1, p0, Lhc/k;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p2, p0, Lhc/k;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iput-object p3, p0, Lhc/k;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iput-object p4, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object p5, p0, Lhc/k;->k:Lcom/honeyspace/sdk/HoneySharedData;

    new-instance p1, Lcom/honeyspace/ui/common/AnnounceResources;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/honeyspace/ui/common/AnnounceResources;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lhc/k;->l:Lcom/honeyspace/ui/common/AnnounceResources;

    return-void
.end method


# virtual methods
.method public final a(Lfc/i;Lfc/i;)Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;
    .locals 2

    iget-object v0, p0, Lhc/k;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->WORKSPACE:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object p0, p0, Lhc/k;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getHotseatMaxCount()I

    move-result p0

    const/4 v1, 0x0

    if-ne v0, p0, :cond_2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p0, :cond_1

    return-object v1

    :cond_1
    invoke-virtual {p2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-nez p0, :cond_2

    sget-object p0, Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;->MAKE_FOLDER:Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;

    return-object p0

    :cond_2
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    :cond_3
    instance-of p0, v1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-nez p0, :cond_4

    invoke-virtual {p2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p0, :cond_4

    sget-object p0, Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;->MOVE_TO_FOLDER:Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;

    return-object p0

    :cond_4
    sget-object p0, Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;->MOVE_TO_POINT:Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;

    return-object p0
.end method

.method public final endMoveItem(Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;)V
    .locals 12

    const-string v0, "reason"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lhc/f;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    iget-object v2, p0, Lhc/k;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 v3, 0x2

    const/4 v4, 0x1

    iget-object v5, p0, Lhc/k;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    const/4 v6, 0x0

    if-eq v0, v4, :cond_5

    if-eq v0, v3, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v2}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object v0

    sget-object v7, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->HOTSEAT:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-ne v0, v7, :cond_6

    iget-object v0, p0, Lhc/k;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v5, v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->x(Landroid/view/View;)V

    iget-object v7, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v8, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lfc/i;

    invoke-virtual {v10}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v10

    invoke-interface {v10}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v10

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v11

    if-ne v10, v11, :cond_2

    move v10, v4

    goto :goto_0

    :cond_2
    move v10, v6

    :goto_0
    if-eqz v10, :cond_1

    goto :goto_1

    :cond_3
    move-object v9, v1

    :goto_1
    check-cast v9, Lfc/i;

    if-eqz v9, :cond_4

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_4
    const/4 v0, 0x3

    invoke-static {v5, v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lum/a;I)V

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X()V

    goto :goto_2

    :cond_5
    invoke-virtual {p0, v6}, Lhc/k;->sendMoveEvent(Z)V

    :cond_6
    :goto_2
    sget-object v0, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->HOTSEAT:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    invoke-virtual {v2, v6, v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->setMoveMode(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;)V

    invoke-virtual {v5, v3}, Landroid/view/View;->setImportantForAccessibility(I)V

    invoke-static {v5}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    invoke-virtual {v0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/view/View;->setImportantForAccessibility(I)V

    goto :goto_3

    :cond_7
    const/4 v0, 0x4

    invoke-static {v5, v0, v6, v3, v1}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->endMoveItem(Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;)V

    return-void
.end method

.method public final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lhc/k;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method public final getCellRect(I)Landroid/graphics/Rect;
    .locals 4

    iget-object p0, p0, Lhc/k;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v3

    float-to-int v3, v3

    add-int/2addr v2, v3

    mul-int/2addr p1, v0

    add-int/2addr p1, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const-string v3, "null cannot be cast to non-null type android.view.View"

    invoke-static {p0, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result p0

    float-to-int p0, p0

    add-int/2addr v2, p0

    new-instance p0, Landroid/graphics/Rect;

    add-int/2addr v0, p1

    add-int/2addr v1, v2

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method public final getCellSize()I
    .locals 0

    iget-object p0, p0, Lhc/k;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p0

    return p0
.end method

.method public final getContentDescription(I)Ljava/lang/String;
    .locals 13

    new-instance v0, Lkotlin/jvm/internal/z;

    invoke-direct {v0}, Lkotlin/jvm/internal/z;-><init>()V

    iget-object v1, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lfc/i;

    invoke-virtual {v7}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    iget-object v8, p0, Lhc/k;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v8

    if-ne v7, v8, :cond_1

    move v7, v5

    goto :goto_0

    :cond_1
    move v7, v4

    :goto_0
    if-eqz v7, :cond_0

    goto :goto_1

    :cond_2
    move-object v3, v6

    :goto_1
    iput-object v3, v0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    if-nez v3, :cond_3

    iget-object v2, p0, Lhc/k;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->WORKSPACE:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-ne v2, v3, :cond_3

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lhc/g;

    invoke-direct {v10, v0, p0, v6}, Lhc/g;-><init>(Lkotlin/jvm/internal/z;Lhc/k;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lfc/i;

    invoke-virtual {v3}, Lfc/i;->c()I

    move-result v3

    if-ne v3, p1, :cond_5

    move v3, v5

    goto :goto_2

    :cond_5
    move v3, v4

    :goto_2
    if-eqz v3, :cond_4

    move-object v6, v2

    :cond_6
    check-cast v6, Lfc/i;

    iget-object p1, v0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    const-string v0, ""

    if-eqz p1, :cond_c

    if-nez v6, :cond_7

    goto :goto_4

    :cond_7
    check-cast p1, Lfc/i;

    invoke-virtual {p0, p1, v6}, Lhc/k;->a(Lfc/i;Lfc/i;)Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, -0x1

    goto :goto_3

    :cond_8
    sget-object v1, Lhc/f;->b:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v1, p1

    :goto_3
    iget-object p0, p0, Lhc/k;->l:Lcom/honeyspace/ui/common/AnnounceResources;

    if-eq p1, v5, :cond_b

    const/4 v1, 0x2

    if-eq p1, v1, :cond_a

    const/4 v1, 0x3

    if-eq p1, v1, :cond_9

    goto :goto_4

    :cond_9
    invoke-static {v6}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getLabel(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/AnnounceResources;->getCreateFolder(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_a
    invoke-static {v6}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo$DefaultImpls;->getLabel(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/AnnounceResources;->getAddToFolder(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_b
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/AnnounceResources;->getMoveToEmptyCell(Landroid/graphics/Point;)Ljava/lang/String;

    move-result-object v0

    :cond_c
    :goto_4
    return-object v0
.end method

.method public final getIconView()Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 0

    iget-object p0, p0, Lhc/k;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    return-object p0
.end method

.method public final getTouchOffset()Landroid/graphics/Point;
    .locals 3

    new-instance v0, Landroid/graphics/Point;

    iget-object p0, p0, Lhc/k;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const-string v2, "null cannot be cast to non-null type android.view.View"

    invoke-static {p0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result p0

    float-to-int p0, p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public final moveItem(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p2, Lhc/h;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lhc/h;

    iget v1, v0, Lhc/h;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lhc/h;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lhc/h;

    invoke-direct {v0, p0, p2}, Lhc/h;-><init>(Lhc/k;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lhc/h;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lhc/h;->k:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v5, :cond_1

    iget p1, v0, Lhc/h;->h:I

    iget-object p0, v0, Lhc/h;->e:Lhc/k;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v2, p2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    iget-object v7, p0, Lhc/k;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v6, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Lfc/i;

    invoke-virtual {v8}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v9

    if-ne v8, v9, :cond_4

    move v8, v5

    goto :goto_1

    :cond_4
    move v8, v4

    :goto_1
    if-eqz v8, :cond_3

    goto :goto_2

    :cond_5
    move-object v6, v3

    :goto_2
    check-cast v6, Lfc/i;

    if-nez v6, :cond_7

    iget-object v2, p0, Lhc/k;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object v2

    sget-object v8, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->WORKSPACE:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-ne v2, v8, :cond_7

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v2

    iput-object p0, v0, Lhc/h;->e:Lhc/k;

    iput p1, v0, Lhc/h;->h:I

    iput v5, v0, Lhc/h;->k:I

    invoke-virtual {p2, v2, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->H(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    move-object v6, p2

    check-cast v6, Lfc/i;

    :cond_7
    iget-object p2, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object p2, p2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_8
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lfc/i;

    invoke-virtual {v1}, Lfc/i;->c()I

    move-result v1

    if-ne v1, p1, :cond_9

    move v1, v5

    goto :goto_4

    :cond_9
    move v1, v4

    :goto_4
    if-eqz v1, :cond_8

    goto :goto_5

    :cond_a
    move-object v0, v3

    :goto_5
    check-cast v0, Lfc/i;

    sget-object p1, Lmm/n;->a:Lmm/n;

    if-eqz v6, :cond_11

    if-nez v0, :cond_b

    goto/16 :goto_8

    :cond_b
    invoke-virtual {p0, v6, v0}, Lhc/k;->a(Lfc/i;Lfc/i;)Lcom/honeyspace/ui/common/accessibility/CustomAction$MoveType;

    move-result-object p2

    if-nez p2, :cond_c

    const/4 p2, -0x1

    goto :goto_6

    :cond_c
    sget-object v1, Lhc/f;->b:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p2, v1, p2

    :goto_6
    iget-object v1, p0, Lhc/k;->l:Lcom/honeyspace/ui/common/AnnounceResources;

    iget-object v2, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v7, p0, Lhc/k;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    if-eq p2, v5, :cond_f

    const/4 p0, 0x3

    const/4 v8, 0x2

    if-eq p2, v8, :cond_e

    if-eq p2, p0, :cond_d

    goto :goto_7

    :cond_d
    new-array p0, v8, [Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p2

    aput-object p2, p0, v4

    invoke-virtual {v0}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p2

    aput-object p2, p0, v5

    invoke-static {p0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->x(Ljava/util/List;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/AnnounceResources;->getFolderCreated()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_7

    :cond_e
    invoke-virtual {v0}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p2

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p2

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v2, p2, v0, v5, v4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u(ILjava/util/List;ZZ)I

    invoke-static {v7, v3, p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lum/a;I)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/AnnounceResources;->getMovedIntoFolder()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_7

    :cond_f
    iget-object p2, p0, Lhc/k;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object p2

    sget-object v3, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->HOTSEAT:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iget-object p0, p0, Lhc/k;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    if-ne p2, v3, :cond_10

    invoke-virtual {v7, p0}, Lcom/honeyspace/ui/common/CellLayout;->removeView(Landroid/view/View;)V

    iget-object p2, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_10
    iget-object p2, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lfc/i;->c()I

    move-result v3

    invoke-virtual {p2, v3, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v0}, Lfc/i;->c()I

    move-result p2

    invoke-virtual {v7, p0, p2}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/AnnounceResources;->getItemMoved()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :goto_7
    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X()V

    :cond_11
    :goto_8
    return-object p1
.end method

.method public final sendMoveEvent(Z)V
    .locals 7

    iget-object v0, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lhc/i;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lhc/i;-><init>(Lhc/k;ZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final shouldMakeVirtualView(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    instance-of p1, p2, Lhc/j;

    if-eqz p1, :cond_0

    move-object p1, p2

    check-cast p1, Lhc/j;

    iget v0, p1, Lhc/j;->j:I

    const/high16 v1, -0x80000000

    and-int v2, v0, v1

    if-eqz v2, :cond_0

    sub-int/2addr v0, v1

    iput v0, p1, Lhc/j;->j:I

    goto :goto_0

    :cond_0
    new-instance p1, Lhc/j;

    invoke-direct {p1, p0, p2}, Lhc/j;-><init>(Lhc/k;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, p1, Lhc/j;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p1, Lhc/j;->j:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    iget-object p0, p1, Lhc/j;->e:Lhc/k;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lhc/k;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object p2

    sget-object v1, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->WORKSPACE:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-ne p2, v1, :cond_4

    iget-object p2, p0, Lhc/k;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result p2

    iput-object p0, p1, Lhc/j;->e:Lhc/k;

    iput v2, p1, Lhc/j;->j:I

    iget-object v1, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {v1, p2, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->H(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    check-cast p2, Lfc/i;

    if-eqz p2, :cond_4

    iget-object p1, p0, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget-object p0, p0, Lhc/k;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getHotseatMaxCount()I

    move-result v0

    if-ne p1, v0, :cond_4

    invoke-virtual {p2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    instance-of p1, p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p1, :cond_4

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Landroid/view/View;->setImportantForAccessibility(I)V

    const/4 p0, 0x0

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_4
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public final startMoveItem()V
    .locals 5

    sget-object v0, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->HOTSEAT:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    iget-object v1, p0, Lhc/k;->h:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->setMoveMode(ZLcom/honeyspace/sdk/source/entity/MoveItemFrom;)V

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->getMoveFrom()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object v1

    if-ne v1, v0, :cond_0

    invoke-virtual {p0, v2}, Lhc/k;->sendMoveEvent(Z)V

    :cond_0
    iget-object v0, p0, Lhc/k;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->setHost(Landroid/view/View;)V

    new-instance v1, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;-><init>(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->setHoneyExploreByTouchHelper(Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;)V

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v0, v3, v3, v4, v1}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    invoke-virtual {v0, v2}, Landroid/view/View;->setImportantForAccessibility(I)V

    invoke-static {v0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    invoke-virtual {v1}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/View;->setImportantForAccessibility(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getHoneyExploreByTouchHelper()Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    move-result-object v1

    invoke-static {v0, v1}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getHoneyExploreByTouchHelper()Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    invoke-super {p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->startMoveItem()V

    return-void
.end method
