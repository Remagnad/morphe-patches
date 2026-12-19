.class public final Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;
.super Lcom/honeyspace/ui/common/CellLayout;
.source "SourceFile"


# static fields
.field public static final synthetic w:I


# instance fields
.field public e:Z

.field public final h:Ljava/lang/String;

.field public i:Lcom/honeyspace/ui/common/model/FolderStyle;

.field public j:Z

.field public k:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

.field public l:Lhc/h0;

.field public m:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public o:Landroid/animation/AnimatorSet;

.field public p:Landroid/animation/AnimatorSet;

.field public q:Z

.field public final r:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final s:Lkotlinx/coroutines/flow/SharedFlow;

.field public t:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

.field public u:Z

.field public v:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    const-string p2, "HotseatCellLayout@"

    invoke-static {p2, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->h:Ljava/lang/String;

    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q:Z

    const/4 p2, 0x0

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-static {p1, v1, p2, v0, p2}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->r:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->s:Lkotlinx/coroutines/flow/SharedFlow;

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->u:Z

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->v:F

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->setCellX(I)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->setCellY(I)V

    return-void
.end method

.method private final getContainerPadding()Lhc/l0;
    .locals 5

    new-instance v0, Lhc/l0;

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v2, 0x0

    const-string v3, "viewModel"

    if-eqz v1, :cond_3

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h0:Lfc/m;

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v1, Lfc/m;->h:Lfc/l;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lfc/l;->c()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h0:Lfc/m;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lfc/m;->h:Lfc/l;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lfc/l;->d()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v4

    :cond_1
    invoke-direct {v0, v1, v4}, Lhc/l0;-><init>(II)V

    return-object v0

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method private final getEmptyCellCount()I
    .locals 7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v4

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_1

    invoke-virtual {p0, v5, v2}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->e(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method

.method private final getMultiSelectPanel()Lcom/honeyspace/ui/common/MultiSelectPanel;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p0

    const v1, 0x7f0a035b

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->getVm()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object v0

    :cond_0
    return-object v0

    :cond_1
    const-string p0, "parentHoney"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public static s(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;ILcom/honeyspace/sdk/source/entity/BaseItem;I)V
    .locals 1

    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    const/4 v0, 0x0

    if-eqz p3, :cond_1

    move-object p2, v0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p0, :cond_2

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p2, p3, p3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h0(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)V

    return-void

    :cond_2
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method private final setCenterAlign(Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_4

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getOrientation()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isLockedToGrid()Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v2

    if-ne v2, v1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->iconSize()I

    move-result v1

    sub-int/2addr p0, v1

    div-int/lit8 p0, p0, 0x2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconPadding()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    sub-int/2addr p0, v1

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setX(I)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getX()I

    move-result p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getX()I

    move-result v2

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result v3

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    add-int/2addr v3, v0

    invoke-virtual {p1, p0, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result p0

    mul-int/2addr p0, v1

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setX(I)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getX()I

    move-result p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getX()I

    move-result v2

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result v3

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    add-int/2addr v3, v0

    invoke-virtual {p1, p0, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    :cond_3
    :goto_0
    return-void

    :cond_4
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static w(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lum/a;I)V
    .locals 16

    move-object/from16 v0, p0

    and-int/lit8 v1, p2, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    move-object/from16 v1, p1

    :goto_0
    const/4 v3, 0x2

    and-int/lit8 v4, p2, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    move v4, v6

    goto :goto_1

    :cond_1
    move v4, v5

    :goto_1
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v7, "removeEmptyCell()"

    invoke-static {v0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->f()Z

    move-result v7

    if-nez v7, :cond_2

    if-eqz v1, :cond_14

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    goto/16 :goto_b

    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getContainerPadding()Lhc/l0;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getEmptyCellPosition()Landroid/graphics/Point;

    move-result-object v8

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-static/range {p0 .. p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v10

    invoke-static {v9, v10}, Lnm/l;->y0(Ljava/util/ArrayList;Ly0/b1;)V

    new-instance v10, Lhb/a0;

    const/16 v11, 0x9

    invoke-direct {v10, v11}, Lhb/a0;-><init>(I)V

    invoke-static {v9, v10}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const-string v11, "viewModel"

    if-eqz v10, :cond_18

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D()Z

    move-result v10

    if-eqz v10, :cond_6

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v10, :cond_5

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v12, :cond_4

    invoke-virtual {v12}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result v12

    if-lt v10, v12, :cond_6

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v10, :cond_3

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result v10

    goto :goto_2

    :cond_3
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v10

    sub-int/2addr v10, v6

    :goto_2
    invoke-static {v10, v6}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-virtual {v0, v10}, Lcom/honeyspace/ui/common/CellLayout;->setCellX(I)V

    invoke-virtual {v0, v6}, Lcom/honeyspace/ui/common/CellLayout;->setCellY(I)V

    new-instance v10, Lcom/honeyspace/ui/common/GridOccupancy;

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v12, :cond_17

    invoke-virtual {v12}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v12

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v13

    invoke-direct {v10, v12, v13}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    invoke-virtual {v0, v10}, Lcom/honeyspace/ui/common/CellLayout;->setOccupied(Lcom/honeyspace/ui/common/GridOccupancy;)V

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v10, :cond_16

    iget-boolean v12, v10, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v12, :cond_7

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result v10

    if-nez v10, :cond_7

    const/4 v10, 0x3

    invoke-static {v0, v5, v5, v10, v2}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize$default(Lcom/honeyspace/ui/common/CellLayout;IIILjava/lang/Object;)V

    goto :goto_4

    :cond_7
    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v10, :cond_15

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result v10

    if-eqz v10, :cond_9

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l:Lhc/h0;

    if-eqz v10, :cond_8

    invoke-static/range {p0 .. p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v11

    invoke-static {v11}, Lcn/m;->w0(Lcn/j;)I

    move-result v11

    invoke-static {v10, v0, v11}, Lhc/h0;->t(Lhc/h0;Landroid/view/ViewGroup;I)V

    goto :goto_3

    :cond_8
    const-string v0, "adapter"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->C()V

    :goto_3
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    iget v10, v10, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {v0, v10, v5, v3, v2}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize$default(Lcom/honeyspace/ui/common/CellLayout;IIILjava/lang/Object;)V

    :goto_4
    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v10}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v10

    if-eqz v10, :cond_a

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v10}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_a
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->i()I

    move-result v11

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_12

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    instance-of v14, v13, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-eqz v14, :cond_b

    check-cast v13, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    goto :goto_6

    :cond_b
    move-object v13, v2

    :goto_6
    if-eqz v13, :cond_11

    invoke-virtual {v12, v5}, Landroid/view/View;->setVisibility(I)V

    if-ltz v11, :cond_c

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v14

    add-int/lit8 v15, v11, 0x1

    if-ne v14, v15, :cond_c

    move v14, v3

    goto :goto_8

    :cond_c
    if-ltz v11, :cond_e

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v14

    if-ne v11, v14, :cond_e

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v14

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v15

    if-gt v14, v15, :cond_d

    goto :goto_7

    :cond_d
    move v14, v5

    goto :goto_8

    :cond_e
    :goto_7
    move v14, v6

    :goto_8
    new-instance v15, Landroid/graphics/Point;

    iget v3, v8, Landroid/graphics/Point;->x:I

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v5

    if-ge v3, v5, :cond_f

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v3

    sub-int/2addr v3, v14

    goto :goto_9

    :cond_f
    invoke-virtual {v13}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v3

    :goto_9
    invoke-virtual {v13}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v5

    invoke-direct {v15, v3, v5}, Landroid/graphics/Point;-><init>(II)V

    if-eqz v4, :cond_10

    invoke-virtual {v0, v7}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->k(Lhc/l0;)Lhc/l0;

    move-result-object v3

    invoke-virtual {v0, v12, v15, v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o(Landroid/view/View;Landroid/graphics/Point;Lhc/l0;)Landroid/animation/ValueAnimator;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_10
    iget v3, v15, Landroid/graphics/Point;->x:I

    iget v5, v15, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v3, v12, v5}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q(ILandroid/view/View;I)V

    invoke-virtual {v0, v12}, Lcom/honeyspace/ui/common/CellLayout;->layoutChild(Landroid/view/View;)V

    :cond_11
    :goto_a
    const/4 v3, 0x2

    const/4 v5, 0x0

    goto :goto_5

    :cond_12
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v6

    if-eqz v2, :cond_13

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v2, v10}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    new-instance v3, Lr8/j;

    const/4 v4, 0x4

    invoke-direct {v3, v4, v0, v1}, Lr8/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_b

    :cond_13
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->z()V

    if-eqz v1, :cond_14

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_14
    :goto_b
    return-void

    :cond_15
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_16
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_17
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_18
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method public final A(Z)V
    .locals 10

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "shrinkEmptyCells() remainEmptyCell = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getEmptyCellCount()I

    move-result v0

    if-gt v0, p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/2addr v0, p1

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v2, 0x0

    const-string v3, "viewModel"

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D()Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P()Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_0

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v4

    if-ne v4, v0, :cond_5

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D()Z

    move-result v4

    if-nez v4, :cond_5

    return-void

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setCellX(I)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/CellLayout;->setCellY(I)V

    new-instance v0, Lcom/honeyspace/ui/common/GridOccupancy;

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v4

    invoke-direct {v0, v3, v4}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setOccupied(Lcom/honeyspace/ui/common/GridOccupancy;)V

    const/4 v0, 0x3

    const/4 v3, 0x0

    invoke-static {p0, v3, v3, v0, v2}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize$default(Lcom/honeyspace/ui/common/CellLayout;IIILjava/lang/Object;)V

    xor-int/2addr p1, v1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v2

    invoke-static {v2}, Lcn/m;->H0(Lcn/j;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, v1, :cond_7

    new-instance v2, Lhb/a0;

    const/16 v4, 0xa

    invoke-direct {v2, v4}, Lhb/a0;-><init>(I)V

    invoke-static {v0, v2}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_7
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v3

    move v6, v5

    :goto_1
    if-ge v5, v4, :cond_9

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "childrenClone[i]"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    const-string v9, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v8, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v8

    if-eq v6, v8, :cond_8

    if-nez p1, :cond_8

    add-int/lit8 v6, v6, 0x1

    move p1, v1

    :cond_8
    new-instance v8, Landroid/graphics/Point;

    add-int/lit8 v9, v6, 0x1

    invoke-direct {v8, v6, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance v6, Lhc/l0;

    invoke-direct {v6, v3, v3}, Lhc/l0;-><init>(II)V

    invoke-virtual {p0, v7, v8, v6}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o(Landroid/view/View;Landroid/graphics/Point;Lhc/l0;)Landroid/animation/ValueAnimator;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move v6, v9

    goto :goto_1

    :cond_9
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {p1, v2}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :cond_a
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_b
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_c
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final B(Lum/a;)V
    .locals 8

    const/4 v0, 0x2

    invoke-static {p0, p1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lum/a;I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q:Z

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x3f

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    return-void

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final C()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v1, 0x0

    const-string v2, "viewModel"

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h0:Lfc/m;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lfc/m;->h:Lfc/l;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "updatePaddingAndWidth cellX="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    invoke-virtual {v0, v3}, Lfc/l;->i(I)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {v0}, Lfc/l;->g()I

    move-result v4

    invoke-virtual {v0}, Lfc/l;->c()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {v0}, Lfc/l;->d()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    sub-int/2addr v4, v0

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p0

    div-int/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Z:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final D()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l:Lhc/h0;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, v0, Lhc/h0;->y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfc/i;

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m(Lfc/i;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2}, Lfc/i;->isFolderItem()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    instance-of v4, v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v4, :cond_0

    instance-of v4, v3, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v4, :cond_1

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_1

    :cond_1
    move-object v3, v1

    :goto_1
    invoke-virtual {v2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    iput-boolean v4, v2, Lfc/i;->h:Z

    if-eqz v3, :cond_0

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/iconview/IconView;->updateRunningCueVisibility(Z)V

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    const-string p0, "adapter"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final c(ILjava/util/ArrayList;ZZ)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u(ILjava/util/List;ZZ)I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "addToExistFolder result : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final d(Landroid/graphics/Point;)V
    .locals 11

    iget v0, p1, Landroid/graphics/Point;->x:I

    iget v1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    iget v2, p1, Landroid/graphics/Point;->x:I

    sub-int/2addr v0, v2

    sub-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Point;->x:I

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v0, "context"

    invoke-static {v2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->R()Z

    move-result v8

    const/16 v9, 0x30

    const/4 v10, 0x0

    move-object v3, p1

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->checkAndUpdateDragOutlinePosition$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;Landroid/content/Context;Landroid/graphics/Point;IIIIZILjava/lang/Object;)V

    return-void

    :cond_3
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final e(Landroid/view/View;)Z
    .locals 0

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final f()Z
    .locals 6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_1

    invoke-virtual {p0, v4, v2}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->e(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public final g(Landroid/view/View;)V
    .locals 40

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "context"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v5

    new-instance v6, Lhc/m0;

    const/4 v7, 0x0

    invoke-direct {v6, v7, v0}, Lhc/m0;-><init>(ILcom/honeyspace/common/log/LogTag;)V

    new-instance v19, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const-string v8, "context.resources"

    invoke-static {v9, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    const-string v20, "viewModel"

    const/16 v21, 0x0

    if-nez v8, :cond_3

    instance-of v8, v2, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v8, :cond_0

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_0

    :cond_0
    move-object/from16 v8, v21

    :goto_0
    if-eqz v8, :cond_1

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v8

    if-eqz v8, :cond_1

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getOrientation()I

    move-result v8

    const/4 v10, 0x1

    if-ne v8, v10, :cond_1

    move v7, v10

    :cond_1
    if-eqz v7, :cond_3

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfc/m;

    if-eqz v7, :cond_4

    iget-object v7, v7, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v7, :cond_4

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x7ffb

    const/16 v39, 0x0

    move-object/from16 v22, v7

    invoke-static/range {v22 .. v39}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v7

    goto :goto_1

    :cond_2
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v21

    :cond_3
    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfc/m;

    if-eqz v7, :cond_4

    iget-object v7, v7, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    :goto_1
    move-object v10, v7

    goto :goto_2

    :cond_4
    move-object/from16 v10, v21

    :goto_2
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0xfc

    const/16 v18, 0x0

    move-object/from16 v8, v19

    invoke-direct/range {v8 .. v18}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;-><init>(Landroid/content/res/Resources;Lcom/honeyspace/sdk/source/entity/IconStyle;ZIILjava/lang/Integer;IZILkotlin/jvm/internal/f;)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->R()Z

    move-result v7

    move-object v0, v1

    move-object v1, v3

    move-object/from16 v2, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object/from16 v6, v19

    invoke-virtual/range {v0 .. v7}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->createDragOutline(Landroid/content/Context;Landroid/view/View;IILum/a;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;Z)V

    return-void

    :cond_5
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v21

    :cond_6
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v21
.end method

.method public final getDataUpdateEnd()Lkotlinx/coroutines/flow/SharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/SharedFlow<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->s:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public final getDragAnnouncer()Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->t:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    return-object p0
.end method

.method public final getDragging()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    instance-of v1, p0, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v1, :cond_0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    :cond_1
    sget-object p0, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_2
    const-string p0, "parentHoney"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final getDropAnimationRunning()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->j:Z

    return p0
.end method

.method public final getEmptyCellPosition()Landroid/graphics/Point;
    .locals 6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_1

    invoke-virtual {p0, v4, v2}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->e(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v4, v2}, Landroid/graphics/Point;-><init>(II)V

    return-object p0

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    new-instance p0, Landroid/graphics/Point;

    const/4 v0, -0x1

    invoke-direct {p0, v0, v0}, Landroid/graphics/Point;-><init>(II)V

    return-object p0
.end method

.method public final getFolderStyle()Lcom/honeyspace/ui/common/model/FolderStyle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->i:Lcom/honeyspace/ui/common/model/FolderStyle;

    return-object p0
.end method

.method public final getGetIconPadding()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lfc/m;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconPadding()Landroid/graphics/Point;

    move-result-object p0

    if-nez p0, :cond_1

    :cond_0
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0}, Landroid/graphics/Point;-><init>()V

    :cond_1
    return-object p0

    :cond_2
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getGetIconSize()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lfc/m;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p0

    goto :goto_0

    :cond_0
    const/16 p0, 0x96

    :goto_0
    return p0

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHotseatMaxCount()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result p0

    return p0

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getIsMoveMode()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final getStart()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result p0

    :goto_0
    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Ljava/util/ArrayList;)V
    .locals 11

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->j(I)Lcom/honeyspace/sdk/Honey;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v4, :cond_1

    const/4 v5, 0x2

    invoke-static {v4, v1, v3, v5, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const-string p0, "parentHoney"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p0, :cond_8

    const/4 v8, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dropItems "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lfc/i;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    if-ne v6, v0, :cond_5

    const/4 v6, 0x1

    goto :goto_2

    :cond_5
    move v6, v3

    :goto_2
    if-eqz v6, :cond_4

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfc/i;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x1

    const/16 v10, 0xe

    move-object v3, p0

    invoke-static/range {v3 .. v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    return-void

    :cond_8
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final i()I
    .locals 3

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lfc/d;

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-eqz v0, :cond_2

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result p0

    return p0

    :cond_3
    const/4 p0, -0x1

    return p0
.end method

.method public final initAccessibilityMoveOperator(Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 7

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lhc/k;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v3

    iget-object v5, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v1, 0x0

    if-eqz v5, :cond_1

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l:Lhc/h0;

    if-eqz v2, :cond_0

    iget-object v6, v2, Lhc/h0;->j:Lcom/honeyspace/sdk/HoneySharedData;

    move-object v1, v0

    move-object v2, p1

    move-object v4, p0

    invoke-direct/range {v1 .. v6}, Lhc/k;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lcom/honeyspace/sdk/HoneySharedData;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setAccessibilityMoveOperator(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;)V

    return-void

    :cond_0
    const-string p0, "adapter"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final j(I)Lcom/honeyspace/sdk/Honey;
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v2

    if-ne v2, p1, :cond_1

    const/4 v3, 0x1

    :cond_1
    if-eqz v3, :cond_0

    move-object v0, v1

    :cond_2
    check-cast v0, Lcom/honeyspace/sdk/Honey;

    return-object v0

    :cond_3
    const-string p0, "parentHoney"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final k(Lhc/l0;)Lhc/l0;
    .locals 3

    new-instance v0, Lhc/l0;

    iget v1, p1, Lhc/l0;->a:I

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getContainerPadding()Lhc/l0;

    move-result-object v2

    iget v2, v2, Lhc/l0;->a:I

    sub-int/2addr v1, v2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getContainerPadding()Lhc/l0;

    move-result-object p0

    iget p0, p0, Lhc/l0;->b:I

    iget p1, p1, Lhc/l0;->b:I

    sub-int/2addr p1, p0

    invoke-direct {v0, v1, p1}, Lhc/l0;-><init>(II)V

    return-object v0
.end method

.method public final l(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)Ljava/util/ArrayList;
    .locals 12

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [Lcom/honeyspace/ui/common/drag/DragItem;

    new-instance v10, Lcom/honeyspace/ui/common/drag/DragItem;

    new-instance v5, Landroid/graphics/Point;

    const/4 v11, 0x0

    invoke-direct {v5, p1, v11}, Landroid/graphics/Point;-><init>(II)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x18

    const/4 v9, 0x0

    move-object v2, v10

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v2 .. v9}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    aput-object v10, v1, v11

    invoke-static {v1}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p2, :cond_8

    iget-object p2, p2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result p2

    if-ne p2, v0, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    move p2, v11

    :goto_0
    if-eqz p2, :cond_7

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getMultiSelectPanel()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItemsFromType()Ljava/util/HashMap;

    move-result-object p2

    invoke-virtual {p1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragType;

    invoke-virtual {v1, p2}, Lcom/honeyspace/ui/common/drag/DragItem;->setFromType(Lcom/honeyspace/ui/common/drag/DragType;)V

    :cond_1
    invoke-interface {p3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getMultiSelectPanel()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object p3

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_2
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    if-eq v3, p2, :cond_3

    move v3, v0

    goto :goto_2

    :cond_3
    move v3, v11

    :goto_2
    if-eqz v3, :cond_2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v2, p3

    check-cast v2, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getItemView(Lcom/honeyspace/sdk/source/entity/BaseItem;)Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    instance-of p3, p3, Lfc/d;

    if-eqz p3, :cond_5

    goto :goto_3

    :cond_5
    new-instance p3, Lcom/honeyspace/ui/common/drag/DragItem;

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItemsFromType()Ljava/util/HashMap;

    move-result-object v0

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/ui/common/drag/DragType;

    const/4 v5, 0x0

    const/16 v6, 0x14

    const/4 v7, 0x0

    move-object v0, p3

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "selected view is null"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    return-object p1

    :cond_8
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final m(Lfc/i;)Landroid/view/View;
    .locals 4

    const-string v0, "hotseatItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lfc/i;

    if-eqz v3, :cond_1

    move-object v1, v2

    check-cast v1, Lfc/i;

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    if-ne v1, v2, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    move-object v1, v0

    :cond_3
    check-cast v1, Landroid/view/View;

    return-object v1
.end method

.method public final n(I)Lcom/honeyspace/ui/common/iconview/FolderIconView;
    .locals 3

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    sget-object v0, Lfa/d;->y:Lfa/d;

    invoke-static {p0, v0}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    sget-object v0, Lfa/d;->z:Lfa/d;

    invoke-static {p0, v0}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    new-instance v0, Lcn/f;

    invoke-direct {v0, p0}, Lcn/f;-><init>(Lcn/g;)V

    :cond_0
    invoke-virtual {v0}, Lcn/f;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v0}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.transition.SearchableView"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v1

    if-ne v1, p1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    check-cast p0, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    return-object p0
.end method

.method public final o(Landroid/view/View;Landroid/graphics/Point;Lhc/l0;)Landroid/animation/ValueAnimator;
    .locals 11

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1, p1, v0}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    iget v8, v1, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget v2, p2, Landroid/graphics/Point;->x:I

    iget v3, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {p0, v2, p1, v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q(ILandroid/view/View;I)V

    iget v2, p2, Landroid/graphics/Point;->x:I

    iget p2, p2, Landroid/graphics/Point;->y:I

    new-instance v6, Landroid/graphics/Point;

    invoke-direct {v6}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v5

    sub-int/2addr v5, v2

    sub-int/2addr v5, v4

    mul-int/2addr v5, v3

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v3

    mul-int v5, v3, v2

    :goto_1
    iput v5, v6, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v4, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v2

    if-ne v2, v4, :cond_3

    move-object v2, p1

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getOrientation()I

    move-result v5

    if-ne v5, v4, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->iconSize()I

    move-result v5

    sub-int/2addr v4, v5

    div-int/2addr v4, v3

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconPadding()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v4, v2

    iput v4, v6, Landroid/graphics/Point;->x:I

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v2

    mul-int/2addr v2, p2

    iput v2, v6, Landroid/graphics/Point;->y:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    iget p2, v6, Landroid/graphics/Point;->x:I

    goto :goto_2

    :cond_4
    iget p2, v0, Landroid/graphics/Rect;->left:I

    iget v2, p3, Lhc/l0;->a:I

    add-int/2addr p2, v2

    :goto_2
    move v5, p2

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    iget p2, v6, Landroid/graphics/Point;->y:I

    goto :goto_3

    :cond_5
    iget p2, v0, Landroid/graphics/Rect;->top:I

    :goto_3
    move v7, p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v9

    iget p2, v6, Landroid/graphics/Point;->x:I

    iget v0, v6, Landroid/graphics/Point;->y:I

    const-string v2, "move Point("

    const-string v4, ", "

    const-string v10, ") -> Point("

    invoke-static {v2, v5, v4, v7, v10}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, "), changeWidth "

    invoke-static {v2, p2, v4, v0, v10}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string p2, " -> "

    const-string v0, ", diffPadding="

    invoke-static {v2, v8, p2, v9, v0}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setLockedToGrid(Z)V

    new-array p0, v3, [F

    fill-array-data p0, :array_0

    invoke-static {p0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    const-wide/16 p2, 0xe6

    invoke-virtual {p0, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance p2, Lhc/j0;

    move-object v3, p2

    move-object v4, v1

    move-object v10, p1

    invoke-direct/range {v3 .. v10}, Lhc/j0;-><init>(Lcom/honeyspace/ui/common/CellLayout$LayoutParams;ILandroid/graphics/Point;IIILandroid/view/View;)V

    invoke-virtual {p0, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p1, Lm6/s;

    const/16 p2, 0x9

    invoke-direct {p1, p2, v1}, Lm6/s;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object p0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->onDraw(Landroid/graphics/Canvas;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->u:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->u:Z

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lhc/p0;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lhc/p0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final onInterceptHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Lcom/honeyspace/ui/common/CellLayout;->onLayout(ZIIII)V

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p1

    sget-object p2, Lfa/d;->A:Lfa/d;

    invoke-static {p1, p2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p1

    new-instance p2, Lcn/f;

    invoke-direct {p2, p1}, Lcn/f;-><init>(Lcn/g;)V

    :goto_0
    invoke-virtual {p2}, Lcn/f;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->setCenterAlign(Lcom/honeyspace/ui/common/iconview/IconView;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final p(I)V
    .locals 12

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "makeEmptyCell() called with: position = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const-string v1, "viewModel"

    const/4 v2, 0x0

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v0

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setCellX(I)V

    invoke-virtual {p0, v4}, Lcom/honeyspace/ui/common/CellLayout;->setCellY(I)V

    new-instance v0, Lcom/honeyspace/ui/common/GridOccupancy;

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v3, :cond_17

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v5

    invoke-direct {v0, v3, v5}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setOccupied(Lcom/honeyspace/ui/common/GridOccupancy;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_16

    iget-boolean v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-eqz v3, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x3

    invoke-static {p0, v6, v6, v0, v2}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize$default(Lcom/honeyspace/ui/common/CellLayout;IIILjava/lang/Object;)V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l:Lhc/h0;

    if-eqz v0, :cond_5

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v3, :cond_4

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/2addr v3, v4

    invoke-static {v0, p0, v3}, Lhc/h0;->t(Lhc/h0;Landroid/view/ViewGroup;I)V

    goto :goto_1

    :cond_4
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    const-string p0, "adapter"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_6
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->C()V

    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {p0, v0, v6, v5, v2}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize$default(Lcom/honeyspace/ui/common/CellLayout;IIILjava/lang/Object;)V

    :goto_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v3

    invoke-static {v0, v3}, Lnm/l;->y0(Ljava/util/ArrayList;Ly0/b1;)V

    new-instance v3, Lhb/a0;

    const/16 v7, 0x8

    invoke-direct {v3, v7}, Lhb/a0;-><init>(I)V

    invoke-static {v0, v3}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    instance-of v8, v7, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-eqz v8, :cond_8

    check-cast v7, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    goto :goto_4

    :cond_8
    move-object v7, v2

    :goto_4
    if-eqz v7, :cond_7

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v8

    if-lt v8, p1, :cond_9

    move v8, v4

    goto :goto_5

    :cond_9
    move v8, v6

    :goto_5
    iget-object v9, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v9, :cond_13

    invoke-virtual {v9}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D()Z

    move-result v9

    if-eqz v9, :cond_12

    iget-object v9, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v9, :cond_11

    invoke-virtual {v9}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P()Z

    move-result v9

    if-eqz v9, :cond_12

    iget-object v9, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v9, :cond_10

    iget-boolean v9, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-nez v9, :cond_12

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    iget-object v10, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v10, :cond_f

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result v10

    if-lt v9, v10, :cond_12

    iget-object v9, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v9, :cond_e

    iget-object v9, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_a
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lfc/i;

    instance-of v11, v11, Lfc/d;

    if-eqz v11, :cond_a

    goto :goto_6

    :cond_b
    move-object v10, v2

    :goto_6
    check-cast v10, Lfc/i;

    if-eqz v10, :cond_12

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v9

    iget-object v11, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v11, :cond_d

    iget-object v11, v11, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v10

    sub-int/2addr v10, v4

    if-ne v9, v10, :cond_c

    move v8, v5

    :cond_c
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v9

    instance-of v9, v9, Lfc/d;

    if-eqz v9, :cond_12

    move v8, v6

    goto :goto_7

    :cond_d
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_e
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_f
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_10
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_11
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_12
    :goto_7
    invoke-virtual {v7}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v9

    add-int/2addr v9, v8

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v7

    invoke-virtual {p0, v9, v3, v7}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q(ILandroid/view/View;I)V

    goto/16 :goto_3

    :cond_13
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_14
    return-void

    :cond_15
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_16
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_17
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_18
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_19
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final q(ILandroid/view/View;I)V
    .locals 15

    move/from16 v6, p1

    move/from16 v7, p3

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v0

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v1

    const-string v2, "moveItem() (x="

    const-string v3, ",y="

    const-string v4, ") to (x="

    invoke-static {v2, v0, v3, v1, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") :: "

    invoke-static {v0, v6, v3, v7, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, p0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v9

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v10

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v11

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result v12

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result v13

    const/4 v14, 0x0

    invoke-virtual/range {v9 .. v14}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v0

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result v3

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result v4

    const/4 v5, 0x1

    move/from16 v1, p1

    move/from16 v2, p3

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    invoke-virtual {v8, v6}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setCellX(I)V

    invoke-virtual {v8, v7}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setCellY(I)V

    return-void
.end method

.method public final r(ZZ)V
    .locals 25

    move-object/from16 v8, p0

    if-nez p1, :cond_0

    iget-boolean v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v9, 0x0

    iput-boolean v9, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q:Z

    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l:Lhc/h0;

    const/4 v10, 0x0

    const-string v11, "adapter"

    if-eqz v0, :cond_2e

    iget-object v12, v0, Lhc/h0;->y:Ljava/util/ArrayList;

    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const-string v13, "viewModel"

    if-eqz v0, :cond_2d

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "notifyDataChanged "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", isTaskbarChild : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static/range {p0 .. p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    invoke-virtual {v1}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lfc/i;

    if-eqz v4, :cond_3

    check-cast v3, Lfc/i;

    goto :goto_1

    :cond_3
    move-object v3, v10

    :goto_1
    if-eqz v3, :cond_2

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lfc/i;

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    if-ne v7, v6, :cond_5

    const/4 v6, 0x1

    goto :goto_2

    :cond_5
    move v6, v9

    :goto_2
    if-eqz v6, :cond_4

    goto :goto_3

    :cond_6
    move-object v5, v10

    :goto_3
    check-cast v5, Lfc/i;

    if-nez v5, :cond_2

    new-instance v4, Lhc/k0;

    const/4 v5, -0x1

    invoke-direct {v4, v2, v3, v5, v5}, Lhc/k0;-><init>(Landroid/view/View;Lfc/i;II)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_7
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfc/i;

    invoke-virtual {v8, v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m(Lfc/i;)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_8

    iget-object v4, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l:Lhc/h0;

    if-eqz v4, :cond_9

    invoke-virtual {v4, v3}, Lhc/h0;->c(Lfc/i;)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_8

    new-instance v5, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v3}, Lfc/i;->c()I

    move-result v16

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x70

    const/16 v24, 0x0

    move-object v15, v5

    invoke-direct/range {v15 .. v24}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;-><init>(IIIILcom/honeyspace/ui/common/widget/ResizeResult;Landroid/graphics/Rect;ZILkotlin/jvm/internal/f;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v15

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v14

    invoke-virtual {v5, v6, v7, v15, v14}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setup(IIIZ)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Lhc/k0;

    invoke-virtual {v3}, Lfc/i;->c()I

    move-result v6

    invoke-direct {v5, v4, v3, v6, v9}, Lhc/k0;-><init>(Landroid/view/View;Lfc/i;II)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_a
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    if-nez v2, :cond_c

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v3

    if-nez v2, :cond_c

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    if-eq v2, v3, :cond_b

    goto :goto_5

    :cond_b
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/GridOccupancy;->clear()V

    goto :goto_9

    :cond_c
    :goto_5
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_d

    move v4, v3

    goto :goto_6

    :cond_d
    move v4, v2

    :goto_6
    invoke-virtual {v8, v4}, Lcom/honeyspace/ui/common/CellLayout;->setCellX(I)V

    invoke-virtual {v8, v3}, Lcom/honeyspace/ui/common/CellLayout;->setCellY(I)V

    new-instance v4, Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v6

    invoke-direct {v4, v5, v6}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    invoke-virtual {v8, v4}, Lcom/honeyspace/ui/common/CellLayout;->setOccupied(Lcom/honeyspace/ui/common/GridOccupancy;)V

    iget-object v4, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v4, :cond_2c

    iget-boolean v5, v4, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v5, :cond_e

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v4, v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v4

    goto :goto_7

    :cond_e
    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P()Z

    move-result v4

    :goto_7
    iget-object v3, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v3, :cond_2b

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D()Z

    move-result v3

    if-eqz v3, :cond_11

    if-eqz v4, :cond_11

    iget-object v3, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v3, :cond_10

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result v3

    if-ge v3, v2, :cond_11

    iget-object v2, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v2, :cond_f

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result v2

    invoke-virtual {v8, v2}, Lcom/honeyspace/ui/common/CellLayout;->setCellX(I)V

    goto :goto_8

    :cond_f
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_10
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_11
    :goto_8
    const/4 v2, 0x3

    invoke-static {v8, v9, v9, v2, v10}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize$default(Lcom/honeyspace/ui/common/CellLayout;IIILjava/lang/Object;)V

    :goto_9
    new-instance v2, Lhc/l0;

    invoke-direct {v2, v9, v9}, Lhc/l0;-><init>(II)V

    iget-object v3, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v3, :cond_2a

    iget-boolean v3, v3, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    const/4 v14, 0x2

    if-nez v3, :cond_12

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getContainerPadding()Lhc/l0;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->C()V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {v8, v3, v9, v14, v10}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize$default(Lcom/honeyspace/ui/common/CellLayout;IIILjava/lang/Object;)V

    goto :goto_a

    :cond_12
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    if-eqz v3, :cond_14

    iget-object v3, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v3, :cond_13

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lhc/k0;

    iget-object v3, v3, Lhc/k0;->b:Lfc/i;

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lhc/k0;

    iget-object v3, v3, Lhc/k0;->a:Landroid/view/View;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_a

    :cond_13
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_14
    :goto_a
    invoke-virtual {v8, v2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->k(Lhc/l0;)Lhc/l0;

    move-result-object v2

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_15
    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfc/i;

    invoke-virtual {v8, v4}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m(Lfc/i;)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_15

    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_16

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    const-string v7, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v6, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v4}, Lfc/i;->c()I

    move-result v4

    invoke-virtual {v6, v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setCellX(I)V

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    invoke-static {v4, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v4, v9}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setCellY(I)V

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    invoke-static {v4, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v10

    invoke-virtual {v4, v5, v6, v7, v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setup(IIIZ)V

    goto :goto_c

    :cond_16
    invoke-virtual {v5, v9}, Landroid/view/View;->setVisibility(I)V

    if-eqz p2, :cond_17

    new-instance v6, Landroid/graphics/Point;

    invoke-virtual {v4}, Lfc/i;->c()I

    move-result v4

    invoke-direct {v6, v4, v9}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v8, v5, v6, v2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o(Landroid/view/View;Landroid/graphics/Point;Lhc/l0;)Landroid/animation/ValueAnimator;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_17
    invoke-virtual {v4}, Lfc/i;->c()I

    move-result v4

    invoke-virtual {v8, v4, v5, v9}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q(ILandroid/view/View;I)V

    invoke-virtual {v8, v5}, Lcom/honeyspace/ui/common/CellLayout;->layoutChild(Landroid/view/View;)V

    :goto_c
    const/4 v10, 0x0

    goto/16 :goto_b

    :cond_18
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "removed : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lhc/k0;

    iget-object v3, v2, Lhc/k0;->b:Lfc/i;

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-virtual {v8, v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->j(I)Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    if-eqz v3, :cond_1a

    iget-object v4, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v5, 0x0

    if-eqz v4, :cond_19

    invoke-static {v4, v3, v9, v14, v5}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    goto :goto_e

    :cond_19
    const-string v0, "parentHoney"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1a
    :goto_e
    iget-object v2, v2, Lhc/k0;->a:Landroid/view/View;

    invoke-virtual {v8, v2}, Lcom/honeyspace/ui/common/CellLayout;->removeView(Landroid/view/View;)V

    goto :goto_d

    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Inserted : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_f
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lhc/k0;

    iget-object v1, v7, Lhc/k0;->a:Landroid/view/View;

    iget v2, v7, Lhc/k0;->c:I

    iget v3, v7, Lhc/k0;->d:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x18

    const/16 v17, 0x0

    move-object/from16 v0, p0

    move-object v9, v7

    move-object/from16 v7, v17

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/common/CellLayout;->addItem$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;IIIIILjava/lang/Object;)V

    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_20

    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v1, :cond_1d

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->S()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, v9, Lhc/k0;->b:Lfc/i;

    instance-of v0, v0, Lfc/g;

    if-eqz v0, :cond_1d

    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result v0

    if-nez v0, :cond_1d

    const/4 v0, 0x1

    goto :goto_10

    :cond_1c
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_1d
    const/4 v0, 0x0

    :goto_10
    if-eqz v0, :cond_1f

    iget-boolean v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->e:Z

    if-nez v0, :cond_1e

    goto :goto_11

    :cond_1e
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    neg-float v1, v1

    sget-object v2, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v3, v14, [F

    fill-array-data v3, :array_0

    iget-object v4, v9, Lhc/k0;->a:Landroid/view/View;

    invoke-static {v4, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    const-wide/16 v5, 0x1f4

    invoke-virtual {v2, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object v3, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    new-array v5, v14, [F

    const/4 v6, 0x0

    aput v1, v5, v6

    const/4 v6, 0x0

    const/4 v7, 0x1

    aput v6, v5, v7

    invoke-static {v4, v3, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    const-wide/16 v5, 0x320

    invoke-virtual {v3, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-instance v5, Lhc/r0;

    invoke-direct {v5, v8, v1, v4}, Lhc/r0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;FLandroid/view/View;)V

    invoke-virtual {v0, v5}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v1, Lhc/o0;

    invoke-direct {v1, v8, v14}, Lhc/o0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;I)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-array v1, v14, [Landroid/animation/Animator;

    const/4 v4, 0x0

    aput-object v2, v1, v4

    const/4 v2, 0x1

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_12

    :cond_1f
    :goto_11
    const/4 v2, 0x1

    :goto_12
    const/4 v9, 0x0

    goto/16 :goto_f

    :cond_20
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_21
    const/4 v2, 0x1

    invoke-static/range {p0 .. p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    invoke-virtual {v0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_22
    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lfc/i;

    if-eqz v4, :cond_23

    check-cast v3, Lfc/i;

    goto :goto_14

    :cond_23
    const/4 v3, 0x0

    :goto_14
    if-eqz v3, :cond_22

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_24
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_26

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lfc/i;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    if-ne v6, v7, :cond_25

    move v6, v2

    goto :goto_15

    :cond_25
    const/4 v6, 0x0

    :goto_15
    if-eqz v6, :cond_24

    goto :goto_16

    :cond_26
    const/4 v5, 0x0

    :goto_16
    check-cast v5, Lfc/i;

    if-eqz v5, :cond_22

    invoke-virtual {v1, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v3, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l:Lhc/h0;

    if-eqz v3, :cond_27

    invoke-virtual {v3, v1, v5}, Lhc/h0;->a(Landroid/view/View;Lfc/i;)V

    goto :goto_13

    :cond_27
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_28
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->u(Z)V

    goto :goto_17

    :cond_29
    const/4 v0, 0x0

    iget-object v1, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v1, v15}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    new-instance v2, Lhc/o0;

    invoke-direct {v2, v8, v0}, Lhc/o0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;I)V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    :goto_17
    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lhc/n0;

    const/4 v0, 0x0

    invoke-direct {v6, v8, v0}, Lhc/n0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_2a
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_2b
    move-object v0, v10

    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2c
    move-object v0, v10

    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2d
    move-object v0, v10

    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2e
    move-object v0, v10

    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final setAdapter(Lhc/h0;)V
    .locals 1

    const-string v0, "adapter"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l:Lhc/h0;

    return-void
.end method

.method public final setDragAnnouncer(Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->t:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    return-void
.end method

.method public final setDropAnimationRunning(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->j:Z

    return-void
.end method

.method public setEnabled(Z)V
    .locals 1

    invoke-super {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final setFolderStyle(Lcom/honeyspace/ui/common/model/FolderStyle;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->i:Lcom/honeyspace/ui/common/model/FolderStyle;

    return-void
.end method

.method public final setParentHoney(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 1

    const-string v0, "parentHoney"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m:Lcom/honeyspace/ui/common/entity/HoneyPot;

    return-void
.end method

.method public final setTaskbarController(Lcom/honeyspace/common/ui/taskbar/TaskbarController;)V
    .locals 1

    const-string v0, "controller"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->k:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    return-void
.end method

.method public final setUpShortcutFolderDropRunnable(Lum/e;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")V"
        }
    .end annotation

    const-string v0, "runnable"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p0, :cond_0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->r0:Lum/e;

    return-void

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final setViewCreated(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->e:Z

    return-void
.end method

.method public final setViewModel(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V
    .locals 1

    const-string v0, "viewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    return-void
.end method

.method public final t(Ljava/util/ArrayList;Z)V
    .locals 11

    const-string v0, "dragItems"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v0, 0x0

    if-eqz p0, :cond_10

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lfc/i;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    :goto_1
    if-eqz v5, :cond_0

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfc/i;

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v3, v4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/BaseItem;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lfc/i;

    invoke-virtual {v9}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v9

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_5

    move v9, v4

    goto :goto_5

    :cond_5
    move v9, v5

    :goto_5
    if-eqz v9, :cond_4

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_6
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lfc/i;

    invoke-virtual {v8}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    if-ne v8, v9, :cond_8

    move v8, v4

    goto :goto_6

    :cond_8
    move v8, v5

    :goto_6
    if-eqz v8, :cond_7

    goto :goto_7

    :cond_9
    move-object v7, v0

    :goto_7
    check-cast v7, Lfc/i;

    if-eqz v7, :cond_a

    invoke-virtual {v7}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    if-eqz v3, :cond_a

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    goto :goto_8

    :cond_a
    move-object v3, v0

    :goto_8
    if-nez v3, :cond_b

    goto :goto_3

    :cond_b
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_3

    :cond_c
    if-eqz p2, :cond_f

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_d

    goto :goto_9

    :cond_d
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/source/entity/BaseItem;

    instance-of p2, p2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p2, :cond_e

    move v5, v4

    :cond_f
    :goto_9
    iput-boolean v5, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o0:Z

    return-void

    :cond_10
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final u(Z)V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Ljc/s0;

    invoke-direct {v5, v0, v1}, Ljc/s0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->z()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragging()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->j:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->y(Z)V

    :cond_1
    return-void

    :cond_2
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final v(I)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getContainerPadding()Lhc/l0;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->f()Z

    move-result v3

    const-string v4, "viewModel"

    const/4 v5, 0x0

    if-nez v3, :cond_1

    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v6

    if-ge v3, v6, :cond_1

    invoke-virtual/range {p0 .. p1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->p(I)V

    goto :goto_0

    :cond_0
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getEmptyCellPosition()Landroid/graphics/Point;

    move-result-object v3

    iget v6, v3, Landroid/graphics/Point;->x:I

    if-ltz v6, :cond_14

    iget v6, v3, Landroid/graphics/Point;->y:I

    if-gez v6, :cond_2

    goto/16 :goto_a

    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "realtimeReorderAnimStart() position = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", emptyCell = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v6, :cond_3

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->t:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v6, :cond_3

    invoke-virtual {v6, v8, v7}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announce(IZ)V

    :cond_3
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-static/range {p0 .. p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v9

    invoke-static {v6, v9}, Lnm/l;->y0(Ljava/util/ArrayList;Ly0/b1;)V

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v9, :cond_13

    invoke-virtual {v9}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D()Z

    move-result v9

    if-eqz v9, :cond_5

    new-instance v9, Lcom/honeyspace/ui/common/GridOccupancy;

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v10, :cond_4

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v10

    invoke-direct {v9, v4, v10}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    invoke-virtual {v0, v9}, Lcom/honeyspace/ui/common/CellLayout;->setOccupied(Lcom/honeyspace/ui/common/GridOccupancy;)V

    goto :goto_1

    :cond_4
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_5
    new-instance v4, Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v9

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v10

    invoke-direct {v4, v9, v10}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/CellLayout;->setOccupied(Lcom/honeyspace/ui/common/GridOccupancy;)V

    :goto_1
    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v4}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v4

    if-eqz v4, :cond_6

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v4}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_6
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->i()I

    move-result v9

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v10, v8

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_12

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v12, v10, 0x1

    if-ltz v10, :cond_11

    check-cast v11, Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    instance-of v13, v10, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-eqz v13, :cond_7

    check-cast v10, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    goto :goto_3

    :cond_7
    move-object v10, v5

    :goto_3
    if-eqz v10, :cond_10

    instance-of v13, v11, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v13, :cond_8

    move-object v13, v11

    check-cast v13, Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_4

    :cond_8
    move-object v13, v5

    :goto_4
    if-eqz v13, :cond_9

    invoke-interface {v13}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v13

    if-eqz v13, :cond_9

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    sget-object v14, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v13, v14}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    goto :goto_5

    :cond_9
    move v13, v8

    :goto_5
    if-eqz v13, :cond_a

    invoke-virtual {v11, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_a
    iget v13, v3, Landroid/graphics/Point;->x:I

    new-instance v14, Lan/a;

    const/4 v15, -0x1

    invoke-direct {v14, v13, v1, v15}, Lan/a;-><init>(III)V

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v14, v13}, Lnm/m;->D0(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v13

    const/4 v14, 0x2

    if-eqz v13, :cond_c

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v13

    add-int/2addr v13, v7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v15

    if-ge v13, v15, :cond_c

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v13

    if-eq v13, v9, :cond_c

    new-instance v13, Landroid/graphics/Point;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v15

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v16

    add-int/lit8 v8, v16, 0x1

    if-ne v8, v9, :cond_b

    goto :goto_6

    :cond_b
    move v14, v7

    :goto_6
    add-int/2addr v15, v14

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v8

    invoke-direct {v13, v15, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->k(Lhc/l0;)Lhc/l0;

    move-result-object v8

    invoke-virtual {v0, v11, v13, v8}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o(Landroid/view/View;Landroid/graphics/Point;Lhc/l0;)Landroid/animation/ValueAnimator;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_c
    iget v8, v3, Landroid/graphics/Point;->x:I

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v13

    if-gt v8, v13, :cond_d

    if-gt v13, v1, :cond_d

    move v8, v7

    goto :goto_7

    :cond_d
    const/4 v8, 0x0

    :goto_7
    if-eqz v8, :cond_f

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v8

    sub-int/2addr v8, v7

    if-ltz v8, :cond_f

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v8

    if-eq v8, v9, :cond_f

    new-instance v8, Landroid/graphics/Point;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v13

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v15

    sub-int/2addr v15, v7

    if-ne v15, v9, :cond_e

    goto :goto_8

    :cond_e
    move v14, v7

    :goto_8
    sub-int/2addr v13, v14

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v10

    invoke-direct {v8, v13, v10}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->k(Lhc/l0;)Lhc/l0;

    move-result-object v10

    invoke-virtual {v0, v11, v8, v10}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o(Landroid/view/View;Landroid/graphics/Point;Lhc/l0;)Landroid/animation/ValueAnimator;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_f
    new-instance v8, Landroid/graphics/Point;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v13

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v10

    invoke-direct {v8, v13, v10}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->k(Lhc/l0;)Lhc/l0;

    move-result-object v10

    invoke-virtual {v0, v11, v8, v10}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o(Landroid/view/View;Landroid/graphics/Point;Lhc/l0;)Landroid/animation/ValueAnimator;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_10
    :goto_9
    move v10, v12

    const/4 v8, 0x0

    goto/16 :goto_2

    :cond_11
    invoke-static {}, Luh/a;->k0()V

    throw v5

    :cond_12
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->o:Landroid/animation/AnimatorSet;

    invoke-virtual {v1, v4}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    new-instance v2, Lhc/o0;

    invoke-direct {v2, v0, v7}, Lhc/o0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;I)V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :cond_13
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_14
    :goto_a
    const-string v1, "There is no empty space. Illegal access"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final x(Landroid/view/View;)V
    .locals 5

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const-string v1, "parentHoney"

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v4}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v4

    invoke-static {v4, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_1
    move-object v3, v2

    :goto_0
    check-cast v3, Lcom/honeyspace/sdk/Honey;

    if-eqz v3, :cond_3

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz p0, :cond_2

    const/4 p1, 0x0

    const/4 v0, 0x2

    invoke-static {p0, v3, p1, v0, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    :goto_1
    return-void

    :cond_4
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final y(Z)V
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v3, 0x0

    const-string v4, "viewModel"

    if-eqz v2, :cond_e

    iget-boolean v2, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v2, :cond_0

    return-void

    :cond_0
    invoke-static/range {p0 .. p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v2

    sget-object v5, Lfa/d;->C:Lfa/d;

    invoke-static {v2, v5}, Lcn/m;->E0(Lcn/j;Lum/c;)Lcn/c;

    move-result-object v2

    sget-object v5, Lfa/d;->B:Lfa/d;

    invoke-static {v2, v5}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v2

    sget-object v5, Lfa/d;->D:Lfa/d;

    invoke-static {v2, v5}, Lcn/m;->E0(Lcn/j;Lum/c;)Lcn/c;

    move-result-object v2

    invoke-virtual {v2}, Lcn/c;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    if-gt v5, v6, :cond_1

    const-string v1, "scaleIconSize() skip scale animation because folder is removing"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_2
    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->p:Landroid/animation/AnimatorSet;

    const/4 v5, 0x0

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v2

    if-ne v2, v6, :cond_3

    move v2, v6

    goto :goto_0

    :cond_3
    move v2, v5

    :goto_0
    if-eqz v2, :cond_4

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->p:Landroid/animation/AnimatorSet;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_4
    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfc/m;

    if-eqz v2, :cond_c

    new-instance v3, Lkotlin/jvm/internal/z;

    invoke-direct {v3}, Lkotlin/jvm/internal/z;-><init>()V

    new-instance v4, Landroid/graphics/Point;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v8

    invoke-direct {v4, v7, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v2, v4}, Lfc/m;->a(Landroid/graphics/Point;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v4

    iput-object v4, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-static/range {p0 .. p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v4

    sget-object v7, Lfa/d;->F:Lfa/d;

    invoke-static {v4, v7}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v4

    invoke-static {v4}, Lcn/m;->D0(Lcn/g;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v4, :cond_5

    iget-object v7, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v7, Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v4, v7}, Lcom/honeyspace/ui/common/iconview/IconView;->getAdjustedIconStyle(Lcom/honeyspace/sdk/source/entity/IconStyle;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v4

    iput-object v4, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    :cond_5
    iget-object v4, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v7, v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v4

    int-to-float v4, v4

    iget v8, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->v:F

    mul-float/2addr v4, v8

    float-to-int v8, v4

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x7ffe

    const/16 v24, 0x0

    invoke-static/range {v7 .. v24}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v4

    iput-object v4, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v4

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "scaleIconSize() change icon size to "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", animate="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v7, Lhc/q0;

    invoke-direct {v7, v2, v3, v0, v4}, Lhc/q0;-><init>(Lfc/m;Lkotlin/jvm/internal/z;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;I)V

    if-eqz v1, :cond_b

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->p:Landroid/animation/AnimatorSet;

    invoke-static/range {p0 .. p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    sget-object v2, Lfa/d;->G:Lfa/d;

    invoke-static {v1, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v1

    new-instance v2, Lcn/f;

    invoke-direct {v2, v1}, Lcn/f;-><init>(Lcn/g;)V

    :cond_6
    :goto_1
    invoke-virtual {v2}, Lcn/f;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {v2}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    int-to-float v3, v4

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->iconSize()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v3, v8

    const/4 v8, 0x2

    new-array v8, v8, [F

    const/high16 v9, 0x3f800000    # 1.0f

    aput v9, v8, v5

    aput v3, v8, v6

    invoke-static {v8}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getOrientation()I

    move-result v8

    if-ne v8, v6, :cond_7

    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/view/View;->setPivotX(F)V

    :cond_7
    new-instance v8, Lcom/honeyspace/ui/common/iconview/c;

    invoke-direct {v8, v1, v6}, Lcom/honeyspace/ui/common/iconview/c;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;I)V

    invoke-virtual {v3, v8}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->p:Landroid/animation/AnimatorSet;

    if-eqz v1, :cond_6

    new-array v8, v6, [Landroid/animation/Animator;

    aput-object v3, v8, v5

    invoke-virtual {v1, v8}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    goto :goto_1

    :cond_8
    new-instance v1, Lkotlin/jvm/internal/v;

    invoke-direct {v1}, Lkotlin/jvm/internal/v;-><init>()V

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->p:Landroid/animation/AnimatorSet;

    if-eqz v2, :cond_9

    new-instance v3, Lr8/j;

    const/4 v4, 0x5

    invoke-direct {v3, v4, v1, v0}, Lr8/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :cond_9
    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->p:Landroid/animation/AnimatorSet;

    if-eqz v2, :cond_a

    new-instance v3, Lr8/h;

    const/4 v4, 0x4

    invoke-direct {v3, v1, v7, v4, v0}, Lr8/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :cond_a
    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->p:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_2

    :cond_b
    invoke-virtual {v7}, Lhc/q0;->invoke()Ljava/lang/Object;

    :cond_c
    :goto_2
    return-void

    :cond_d
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_e
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final z()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v1, 0x0

    const-string v2, "viewModel"

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_4

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    invoke-virtual {v0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v4

    iget-object v5, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result v5

    if-gt v5, v4, :cond_1

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    return-void

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_1
    return-void

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
