.class public final Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;
.super Lcom/honeyspace/ui/common/CellLayout;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;


# static fields
.field public static final synthetic t:I


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public i:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field public j:I

.field public k:Lkotlinx/coroutines/Job;

.field public l:I

.field public m:Lkotlinx/coroutines/Job;

.field public n:Lcom/honeyspace/ui/common/iconview/IconView;

.field public o:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

.field public p:Landroid/graphics/Point;

.field public q:Lkotlinx/coroutines/Job;

.field public r:Z

.field public s:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "ApplistCellLayout"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->e:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    iput p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->l:I

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    return-void
.end method

.method public static final c(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Ljava/util/List;Ljava/util/List;)V
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n1:Lma/d;

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    check-cast v1, Lka/y1;

    invoke-virtual {v1, v0}, Lka/y1;->m(I)V

    goto :goto_0

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_1

    :cond_3
    return-void
.end method


# virtual methods
.method public final calculateCellSize(II)V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k1:Z

    if-eqz v1, :cond_1

    invoke-super {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize(II)V

    return-void

    :cond_1
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    const/4 v2, 0x0

    if-eqz v1, :cond_f

    iget-object v1, v1, Lha/q;->p:Lha/n;

    if-eqz v1, :cond_f

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->N0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const-string v3, "viewModel"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_3

    iget-boolean v6, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L0:Z

    if-eqz v6, :cond_2

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v6, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {v0, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v5

    goto :goto_1

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    :goto_0
    move v0, v4

    :goto_1
    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_9

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->K0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->I0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_5

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v6, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {v0, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_5
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_6
    move v0, v5

    goto :goto_3

    :cond_7
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_8
    :goto_2
    move v0, v4

    :goto_3
    if-eqz v0, :cond_c

    goto :goto_4

    :cond_9
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_a
    :goto_4
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "context"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->K(Landroid/content/Context;)I

    move-result v0

    if-eq v0, v4, :cond_b

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_c

    :cond_b
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_d

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v0, :cond_c

    iget-object v0, v0, Lha/q;->p:Lha/n;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lha/n;->K()I

    move-result v5

    :cond_c
    invoke-virtual {v1}, Lha/n;->f()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setCellLayoutWidth(I)V

    invoke-virtual {v1}, Lha/n;->e()I

    move-result v0

    sub-int/2addr v0, v5

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setCellLayoutHeight(I)V

    sget-object v2, Lmm/n;->a:Lmm/n;

    goto :goto_5

    :cond_d
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_e
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_f
    :goto_5
    if-nez v2, :cond_10

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->setCellLayoutWidth(I)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/CellLayout;->setCellLayoutHeight(I)V

    :cond_10
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellLayoutWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p2

    div-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->setCellWidth(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellLayoutHeight()I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result p2

    div-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->setCellHeight(I)V

    return-void
.end method

.method public final d(I)V
    .locals 10

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v4

    rem-int v4, p1, v4

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    rem-int v3, p1, v3

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v4

    div-int/2addr p1, v4

    invoke-direct {v2, v3, p1}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x70

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->checkAndUpdateDragOutlinePosition$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;Landroid/content/Context;Landroid/graphics/Point;IIIIZILjava/lang/Object;)V

    return-void
.end method

.method public final e()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->n:Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "clearFolderBg "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/IconView;->setFolderBackground(ZLum/a;)V

    iput-object v2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->n:Lcom/honeyspace/ui/common/iconview/IconView;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_0

    iput v1, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    goto :goto_0

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    :goto_0
    return-void
.end method

.method public final f()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m:Lkotlinx/coroutines/Job;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->n:Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->g(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_1

    iput v2, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    return-void

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final g(Lcom/honeyspace/ui/common/iconview/IconView;Z)V
    .locals 13

    const-string v0, "viewModel"

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v2, :cond_0

    iget v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    if-nez p2, :cond_4

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v2, :cond_3

    iget v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    if-nez v2, :cond_4

    :cond_2
    return-void

    :cond_3
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v2, :cond_9

    iget-object v0, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;

    if-eqz v0, :cond_8

    if-eqz p2, :cond_5

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->n:Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->e()V

    :cond_5
    if-eqz p1, :cond_6

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "context"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x2

    const/4 v9, 0x0

    invoke-static {v0, v8, v9, v6, v1}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColoredBg$default(Lcom/honeyspace/ui/common/model/FolderStyle;Landroid/content/Context;IILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v10

    invoke-virtual {v0, v9}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColor(I)I

    move-result v9

    const/4 v0, 0x0

    const/16 v11, 0x20

    const/4 v12, 0x0

    move v6, v7

    move-object v7, v8

    move v8, v10

    move v10, v0

    invoke-static/range {v4 .. v12}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->createBackgroundBitmap$default(Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;Landroid/content/Context;ILandroid/graphics/Bitmap;ZIZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v2, p2}, Lcom/honeyspace/ui/common/iconview/IconView;->setFolderBackground(Landroid/graphics/drawable/Drawable;Z)V

    :cond_6
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "drawFolderBg "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p2, :cond_7

    goto :goto_1

    :cond_7
    move-object p1, v1

    :goto_1
    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->n:Lcom/honeyspace/ui/common/iconview/IconView;

    return-void

    :cond_8
    const-string p0, "folderStyle"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public getPageIndex()I
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    if-eqz v1, :cond_0

    check-cast p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v2, 0x1

    if-ge p3, v2, :cond_0

    move p3, v2

    :cond_0
    invoke-static {p1, p3}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object p3

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {p3, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v2

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p0, p3, p2, v2, v1}, Lcom/honeyspace/ui/common/CellLayout;->createDropView(Landroid/graphics/drawable/Drawable;Landroid/view/DragEvent;I[I)Landroid/widget/ImageView;

    move-result-object p3

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    const-string v4, "rootView"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-static {v3, p3, v4}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public final i(Landroid/view/DragEvent;)Landroid/graphics/Point;
    .locals 5

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.View"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result p0

    new-instance v2, Landroid/graphics/Point;

    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v4

    mul-float/2addr v4, v1

    add-float/2addr v4, v3

    float-to-int v1, v4

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result p1

    mul-float/2addr p1, p0

    add-float/2addr p1, v0

    float-to-int p0, p1

    invoke-direct {v2, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v2
.end method

.method public final initAccessibilityMoveOperator(Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 7

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v5

    if-eqz v5, :cond_1

    new-instance v0, Lka/r;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v3

    iget-object v6, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v6, :cond_0

    move-object v1, v0

    move-object v2, p1

    move-object v4, p0

    invoke-direct/range {v1 .. v6}, Lka/r;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setAccessibilityMoveOperator(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;)V

    goto :goto_0

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final j(Landroid/graphics/Point;)I
    .locals 4

    const-string v0, "point"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget v2, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    mul-int/2addr v3, v2

    add-int/2addr v3, v1

    if-le v0, v3, :cond_1

    iget v0, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p0

    mul-int/2addr p0, p1

    add-int/2addr p0, v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result p0

    mul-int/2addr p0, v0

    add-int/lit8 p0, p0, -0x1

    if-le p1, p0, :cond_2

    goto :goto_0

    :cond_2
    move p0, p1

    :goto_0
    return p0
.end method

.method public final k(Landroid/view/DragEvent;Landroid/graphics/Point;)V
    .locals 29

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v0, p2

    iget v1, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ACTION_DROP "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    const/4 v3, 0x1

    const/4 v8, 0x0

    if-eqz v2, :cond_0

    invoke-static {v2, v8, v3, v8}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v8, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    iget-object v2, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_1

    invoke-static {v2, v8, v3, v8}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1
    iput-object v8, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m:Lkotlinx/coroutines/Job;

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v2

    const-string v9, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo"

    invoke-static {v2, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    const/4 v4, 0x0

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v2

    iget-object v5, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const-string v10, "viewModel"

    if-eqz v5, :cond_23

    iget v11, v5, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    if-eqz v11, :cond_1a

    if-eq v11, v3, :cond_2

    move-object/from16 v28, v9

    goto/16 :goto_10

    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v5

    float-to-int v5, v5

    iget v11, v0, Landroid/graphics/Point;->x:I

    sub-int/2addr v5, v11

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v11

    float-to-int v11, v11

    iget v0, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr v11, v0

    invoke-virtual {v6, v5, v11}, Lcom/honeyspace/ui/common/CellLayout;->findCellCoordinate(II)Landroid/graphics/Point;

    move-result-object v11

    iget v0, v11, Landroid/graphics/Point;->x:I

    iget v5, v11, Landroid/graphics/Point;->y:I

    invoke-virtual {v6, v0, v5}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v0

    const-string v12, "ACTION_DROP - drop to folder failed "

    if-eqz v0, :cond_19

    instance-of v5, v0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v5, :cond_18

    instance-of v5, v2, Lcom/honeyspace/ui/common/iconview/IconView;

    if-nez v5, :cond_3

    goto/16 :goto_b

    :cond_3
    move-object v5, v0

    check-cast v5, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_17

    iget-object v2, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v2, :cond_16

    invoke-interface {v5}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v13

    invoke-static {v13, v3, v2, v4}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->r0(IILcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Z)V

    iget-object v2, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v2, :cond_15

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F()Z

    move-result v2

    if-eqz v2, :cond_10

    sget-object v2, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getMaxCountInPreview()I

    move-result v2

    instance-of v13, v5, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    const/16 v14, 0xa

    if-eqz v13, :cond_6

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v3

    const-string v13, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier"

    invoke-static {v3, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->getDrawIconCount()I

    move-result v3

    sub-int/2addr v2, v3

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v0, v14}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v3, v13}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    invoke-virtual {v6, v0, v7, v2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;

    move-result-object v13

    invoke-interface {v5}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v14, "dropToExistFolder targetView="

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconDropAnim(Ljava/util/List;)Landroid/animation/ValueAnimator;

    move-result-object v14

    iget-object v0, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_5

    invoke-static {v0, v2, v4}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->q(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;IZ)V

    new-instance v10, Lka/x;

    move-object v0, v10

    move-object/from16 v1, p0

    move-object v4, v13

    invoke-direct/range {v0 .. v5}, Lka/x;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;ILjava/util/ArrayList;Ljava/util/ArrayList;Lcom/honeyspace/ui/common/iconview/IconView;)V

    invoke-virtual {v14, v10}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v14}, Landroid/animation/ValueAnimator;->start()V

    move-object/from16 v28, v9

    move-object/from16 v19, v11

    goto/16 :goto_9

    :cond_5
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_6
    new-instance v13, Ljava/util/ArrayList;

    invoke-static {v0, v14}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v14

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_7

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v15}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_7
    sub-int/2addr v2, v3

    invoke-virtual {v6, v0, v7, v2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;

    move-result-object v14

    invoke-interface {v5}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v15, "dropToCreateFolder targetView="

    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v1

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    invoke-static {v15, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v15}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v15

    const/16 v18, 0x1

    const/16 v19, 0x1

    const/16 v20, 0x0

    move/from16 v16, v1

    move/from16 v17, v2

    invoke-virtual/range {v15 .. v20}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    iget-object v15, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v15, :cond_f

    invoke-virtual {v15, v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D(I)Lha/e;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v10, v15, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v10}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v10

    invoke-virtual {v0}, Lha/e;->d()I

    move-result v8

    invoke-virtual {v0}, Lha/e;->e()I

    move-result v4

    invoke-virtual {v0}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-virtual {v15, v8, v4, v10, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T(IIILcom/honeyspace/sdk/source/entity/BaseItem;)Lha/d;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v7, "createFolderByDrop target: "

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, "  folderId: "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v15, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v7, v15, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l0:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-object/from16 p2, v8

    iget-object v8, v15, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->q0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v21, v20

    check-cast v21, Lha/e;

    invoke-virtual/range {v21 .. v21}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v21

    move-object/from16 v22, v8

    invoke-interface/range {v21 .. v21}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    move-object/from16 v28, v9

    invoke-interface/range {v19 .. v19}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    if-ne v8, v9, :cond_8

    const/4 v8, 0x1

    goto :goto_4

    :cond_8
    const/4 v8, 0x0

    :goto_4
    if-eqz v8, :cond_9

    goto :goto_5

    :cond_9
    move-object/from16 v8, v22

    move-object/from16 v9, v28

    goto :goto_3

    :cond_a
    move-object/from16 v28, v9

    const/16 v20, 0x0

    :goto_5
    move-object/from16 v8, v20

    check-cast v8, Lha/e;

    if-eqz v8, :cond_b

    new-instance v9, Ljava/lang/StringBuilder;

    move-object/from16 v19, v11

    const-string v11, "createFolderByDrop source: "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v15, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_b
    move-object/from16 v19, v11

    :goto_6
    move-object/from16 v8, p2

    move-object/from16 v11, v19

    move-object/from16 v9, v28

    goto :goto_2

    :cond_c
    move-object/from16 v28, v9

    move-object/from16 v19, v11

    invoke-virtual {v15, v3, v0, v4, v10}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G0(Lha/d;Lha/e;Ljava/util/ArrayList;I)V

    iget-object v4, v15, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v4, v3}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4, v0}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v15}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n0()V

    const/4 v3, 0x1

    new-array v3, v3, [Lha/e;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-static {v3}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v22

    sget-object v23, Lnm/o;->e:Lnm/o;

    const/16 v24, 0x0

    const/16 v25, 0x1

    const/16 v26, 0x0

    const/16 v27, 0x70

    move-object/from16 v21, v15

    invoke-static/range {v21 .. v27}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Ljava/util/List;ZZZI)V

    invoke-virtual {v7}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v15}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->S()V

    goto :goto_7

    :cond_d
    move-object/from16 v28, v9

    move-object/from16 v19, v11

    :goto_7
    invoke-virtual {v5, v14}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconDropAnim(Ljava/util/List;)Landroid/animation/ValueAnimator;

    move-result-object v7

    invoke-virtual {v6, v1, v2}, Lcom/honeyspace/ui/common/CellLayout;->getFolderChildAt(II)Lcom/honeyspace/ui/common/iconview/FolderIconView;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    move-object v2, v0

    goto :goto_8

    :cond_e
    const/4 v2, 0x0

    :goto_8
    new-instance v8, Lka/w;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object v3, v5

    move-object v4, v13

    move-object v5, v14

    invoke-direct/range {v0 .. v5}, Lka/w;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Lcom/honeyspace/ui/common/iconview/FolderIconView;Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-virtual {v7, v8}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v7}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_9

    :cond_f
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_10
    move-object v0, v8

    move-object/from16 v28, v9

    move-object/from16 v19, v11

    iget-object v1, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->n:Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 v2, 0x0

    invoke-virtual {v6, v1, v2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->g(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    invoke-interface {v5}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v1

    instance-of v2, v5, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v2, :cond_12

    iget-object v2, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v2, :cond_11

    const/4 v3, 0x1

    invoke-static {v2, v1, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->q(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;IZ)V

    goto :goto_9

    :cond_11
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_12
    iget-object v0, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_14

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    iget-object v0, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_13

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v20

    const/16 v21, 0x0

    const/16 v22, 0x0

    new-instance v2, Lma/p;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lma/p;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;ILkotlin/coroutines/Continuation;)V

    const/16 v24, 0x3

    const/16 v25, 0x0

    move-object/from16 v23, v2

    invoke-static/range {v20 .. v25}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_9
    const/4 v0, 0x0

    goto :goto_a

    :cond_13
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_14
    const/4 v0, 0x0

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_15
    move-object v0, v8

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_16
    move-object v0, v8

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_17
    move-object v0, v8

    move-object/from16 v28, v9

    move-object/from16 v19, v11

    :goto_a
    iput-object v0, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->n:Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_c

    :cond_18
    :goto_b
    move-object/from16 v28, v9

    move-object/from16 v19, v11

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->f()V

    :goto_c
    sget-object v8, Lmm/n;->a:Lmm/n;

    goto :goto_d

    :cond_19
    move-object/from16 v28, v9

    move-object/from16 v19, v11

    const/4 v8, 0x0

    :goto_d
    if-nez v8, :cond_1f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->f()V

    goto/16 :goto_10

    :cond_1a
    move-object/from16 v28, v9

    invoke-virtual {v5}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F()Z

    move-result v1

    if-nez v1, :cond_1c

    iget-object v1, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_1b

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v2

    iget v3, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v4

    iget v5, v0, Landroid/graphics/Point;->x:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v5

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    sub-float/2addr v5, v0

    invoke-virtual {v1, v4, v2, v3, v5}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->y(FIIF)V

    goto :goto_f

    :cond_1b
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_1c
    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    iget v2, v0, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    iget v3, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr v2, v3

    invoke-virtual {v6, v1, v2}, Lcom/honeyspace/ui/common/CellLayout;->findCellCoordinate(II)Landroid/graphics/Point;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j(Landroid/graphics/Point;)I

    move-result v1

    iget v2, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    if-eq v2, v1, :cond_1e

    iput v1, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    iget-object v2, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v2, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v3

    const/16 v4, 0xc

    const/4 v5, 0x0

    invoke-static {v2, v1, v3, v5, v4}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->t0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;IIII)V

    goto :goto_e

    :cond_1d
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_1e
    :goto_e
    iget-object v1, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_22

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v2

    iget v3, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v4

    iget v5, v0, Landroid/graphics/Point;->x:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v5

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    sub-float/2addr v5, v0

    invoke-virtual {v1, v4, v2, v3, v5}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->y(FIIF)V

    :goto_f
    iget-object v0, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_21

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x0:Lcom/honeyspace/sdk/HoneyState;

    instance-of v0, v0, Lcom/honeyspace/sdk/PopupFolderMode;

    if-eqz v0, :cond_1f

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lka/t;

    const/4 v0, 0x0

    invoke-direct {v10, v6, v0}, Lka/t;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1f
    :goto_10
    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, v28

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDropCallback()Lum/e;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/ui/common/drag/DropTarget$AppsList;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$AppsList;

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-interface {v0, v2, v3}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->s:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    :cond_20
    return-void

    :cond_21
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_22
    const/4 v0, 0x0

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_23
    move-object v0, v8

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final l(Landroid/view/DragEvent;Landroid/graphics/Point;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const-string v3, "viewModel"

    const/4 v4, 0x0

    if-eqz v2, :cond_19

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x0:Lcom/honeyspace/sdk/HoneyState;

    instance-of v2, v2, Lcom/honeyspace/sdk/PopupFolderMode;

    if-eqz v2, :cond_0

    return-void

    :cond_0
    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->p:Landroid/graphics/Point;

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    invoke-virtual/range {p0 .. p1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->i(Landroid/view/DragEvent;)Landroid/graphics/Point;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v7

    iget v8, v2, Landroid/graphics/Point;->x:I

    iget v9, v6, Landroid/graphics/Point;->x:I

    sub-int/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-gt v8, v7, :cond_1

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget v6, v6, Landroid/graphics/Point;->y:I

    sub-int/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v7, :cond_3

    :cond_1
    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->q:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_2

    invoke-static {v2, v4, v5, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_2
    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->q:Lkotlinx/coroutines/Job;

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->p:Landroid/graphics/Point;

    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    iget v6, v1, Landroid/graphics/Point;->x:I

    sub-int/2addr v2, v6

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v6

    float-to-int v6, v6

    iget v7, v1, Landroid/graphics/Point;->y:I

    sub-int/2addr v6, v7

    invoke-virtual {v0, v2, v6}, Lcom/honeyspace/ui/common/CellLayout;->findCellCoordinate(II)Landroid/graphics/Point;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j(Landroid/graphics/Point;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithRank(I)Landroid/view/View;

    move-result-object v6

    iget v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->l:I

    const/4 v8, 0x2

    const/4 v9, 0x0

    if-eq v7, v2, :cond_8

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v7

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->s:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-nez v7, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v7

    if-eqz v7, :cond_4

    new-instance v10, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v11

    invoke-direct {v10, v7, v0, v11}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iput-object v10, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->s:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    :cond_4
    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->s:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v7, :cond_5

    new-instance v10, Landroid/graphics/Point;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v11

    rem-int v11, v2, v11

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v12

    div-int v12, v2, v12

    invoke-direct {v10, v11, v12}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v7, v10}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->enterNewCell(Landroid/graphics/Point;)V

    :cond_5
    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    if-eqz v7, :cond_6

    invoke-static {v7, v4, v5, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_6
    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m:Lkotlinx/coroutines/Job;

    if-eqz v7, :cond_7

    invoke-static {v7, v4, v5, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_7
    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m:Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v7

    invoke-static {v7, v9, v5, v4}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideCurrentOutline$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;ZILjava/lang/Object;)V

    if-nez v6, :cond_8

    iget-boolean v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->r:Z

    if-eqz v7, :cond_8

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->d(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v7

    if-eqz v7, :cond_8

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->s:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v7, :cond_8

    invoke-static {v7, v9, v9, v8, v4}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announce$default(Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;IZILjava/lang/Object;)V

    :cond_8
    if-eqz v6, :cond_16

    check-cast v6, Lcom/honeyspace/ui/common/iconview/IconView;

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    if-nez v7, :cond_9

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lka/z;

    invoke-direct {v13, v0, v2, v4}, Lka/z;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;ILkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    :cond_9
    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v7

    const-string v10, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo"

    invoke-static {v7, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v7

    new-instance v10, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v7, v11}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_a
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_b
    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    instance-of v12, v11, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v12, :cond_b

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_c
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    xor-int/2addr v7, v5

    if-eqz v7, :cond_d

    goto/16 :goto_3

    :cond_d
    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v7

    iget v10, v1, Landroid/graphics/Point;->x:I

    int-to-float v10, v10

    sub-float/2addr v7, v10

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v10

    iget v11, v1, Landroid/graphics/Point;->y:I

    int-to-float v11, v11

    sub-float/2addr v10, v11

    invoke-virtual {v6, v7, v10}, Lcom/honeyspace/ui/common/iconview/IconView;->isDrawBgBounds(FF)Z

    move-result v7

    if-eqz v7, :cond_13

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    if-eqz v7, :cond_e

    invoke-static {v7, v4, v5, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_e
    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->n:Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v7, :cond_f

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_f

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->n:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0, v7, v9}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->g(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    :cond_f
    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m:Lkotlinx/coroutines/Job;

    if-nez v7, :cond_10

    instance-of v7, v6, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v7, :cond_10

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lka/y;

    invoke-direct {v13, v0, v6, v4}, Lka/y;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Lcom/honeyspace/ui/common/iconview/IconView;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m:Lkotlinx/coroutines/Job;

    :cond_10
    invoke-virtual {v0, v6, v5}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->g(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v6, :cond_12

    iput v5, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v6

    if-eqz v6, :cond_14

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->s:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v6, :cond_11

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->foderingChecked()V

    :cond_11
    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->s:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v6, :cond_14

    invoke-static {v6, v5, v9, v8, v4}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announce$default(Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;IZILjava/lang/Object;)V

    goto :goto_2

    :cond_12
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_13
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->f()V

    :cond_14
    :goto_2
    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v5, :cond_15

    iget v3, v5, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "onDragIconCell "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_3
    sget-object v3, Lmm/n;->a:Lmm/n;

    goto :goto_4

    :cond_15
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_16
    move-object v3, v4

    :goto_4
    if-nez v3, :cond_17

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    if-nez v3, :cond_17

    iget v3, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    if-eq v2, v3, :cond_17

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lka/z;

    invoke-direct {v12, v0, v2, v4}, Lka/z;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;ILkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    :cond_17
    iput v2, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->l:I

    iget v1, v1, Landroid/graphics/Point;->x:I

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v2

    if-ge v1, v2, :cond_18

    move-object/from16 v1, p1

    invoke-static {v0, v1, v4, v8, v4}, Lcom/honeyspace/ui/common/CellLayout;->pullNextPage$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/DragEvent;Landroid/graphics/Point;ILjava/lang/Object;)Lmm/n;

    :cond_18
    return-void

    :cond_19
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method public final m(I)V
    .locals 4

    iget v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    if-eq v0, p1, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0xc

    invoke-static {v0, p1, v1, v2, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->t0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;IIII)V

    goto :goto_0

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    iput p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    return-void
.end method

.method public final onDrag(Landroid/view/DragEvent;Landroid/graphics/Point;)V
    .locals 2

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "diffPoint"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    invoke-virtual {p1}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k(Landroid/view/DragEvent;Landroid/graphics/Point;)V

    goto :goto_0

    .line 93
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->l(Landroid/view/DragEvent;Landroid/graphics/Point;)V

    :goto_0
    return-void
.end method

.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getAction()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    const/4 v4, 0x1

    const/4 v5, -0x1

    const-string v6, "viewModel"

    const/4 v7, 0x0

    if-nez v3, :cond_1

    goto/16 :goto_8

    .line 2
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v4, :cond_14

    .line 3
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_2

    goto/16 :goto_e

    .line 4
    :cond_2
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v3

    .line 5
    instance-of v8, v3, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v8, :cond_13

    .line 6
    check-cast v3, Lcom/honeyspace/ui/common/drag/DragInfo;

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3, v8}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    sget-object v9, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-virtual {v3, v9}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    goto/16 :goto_7

    .line 7
    :cond_3
    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->o:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-nez v9, :cond_4

    .line 8
    sget-object v9, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v9, v0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v9

    iput-object v9, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->o:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    :cond_4
    const-string v9, "ACTION_DRAG_STARTED"

    .line 9
    invoke-static {v0, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 10
    iput v5, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    .line 11
    iput v5, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->l:I

    .line 12
    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->p:Landroid/graphics/Point;

    .line 13
    iput-boolean v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->r:Z

    .line 14
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getX()F

    move-result v5

    const/4 v9, 0x0

    cmpl-float v5, v5, v9

    if-ltz v5, :cond_5

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getX()F

    move-result v5

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v9

    int-to-float v9, v9

    cmpg-float v5, v5, v9

    if-lez v5, :cond_7

    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ne v5, v4, :cond_6

    move v5, v4

    goto :goto_1

    :cond_6
    move v5, v7

    :goto_1
    if-eqz v5, :cond_29

    .line 15
    :cond_7
    invoke-virtual {v3, v8}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 16
    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->o:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-nez v8, :cond_9

    .line 17
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v8

    .line 18
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_8
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/ui/common/drag/DragItem;

    .line 19
    invoke-virtual {v9}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v9

    if-eqz v9, :cond_8

    invoke-static {v9}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_2

    .line 20
    :cond_9
    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v8, :cond_12

    .line 21
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v6

    .line 22
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v6, v10}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 23
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 24
    check-cast v10, Lcom/honeyspace/ui/common/drag/DragItem;

    .line 25
    invoke-virtual {v10}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v10

    .line 26
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 27
    :cond_a
    invoke-virtual {v8, v9, v5}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E0(Ljava/util/List;Z)V

    if-eqz v5, :cond_b

    .line 28
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getX()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getY()F

    move-result v6

    float-to-int v6, v6

    invoke-virtual {v0, v5, v6}, Lcom/honeyspace/ui/common/CellLayout;->findCellCoordinate(II)Landroid/graphics/Point;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j(Landroid/graphics/Point;)I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m(I)V

    .line 29
    :cond_b
    sget-object v5, Lcom/honeyspace/sdk/AppScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Select;

    invoke-virtual {v3, v5}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_29

    .line 30
    sget-object v5, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v5

    if-eqz v5, :cond_11

    .line 31
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v5

    .line 32
    instance-of v6, v5, Ljava/util/Collection;

    if-eqz v6, :cond_c

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c

    goto :goto_6

    .line 33
    :cond_c
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/common/drag/DragItem;

    .line 34
    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v6

    instance-of v8, v6, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v8, :cond_e

    check-cast v6, Lcom/honeyspace/sdk/source/entity/FolderItem;

    goto :goto_4

    :cond_e
    move-object v6, v2

    :goto_4
    if-eqz v6, :cond_f

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->isLocked()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    if-eqz v6, :cond_f

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    goto :goto_5

    :cond_f
    move v6, v7

    :goto_5
    if-eqz v6, :cond_d

    move v7, v4

    :cond_10
    :goto_6
    if-nez v7, :cond_29

    .line 35
    :cond_11
    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->i(Landroid/view/DragEvent;)Landroid/graphics/Point;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->p:Landroid/graphics/Point;

    .line 36
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 37
    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lka/v;

    invoke-direct {v8, v0, v1, v2}, Lka/v;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;ILkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    .line 38
    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->q:Lkotlinx/coroutines/Job;

    goto/16 :goto_f

    .line 39
    :cond_12
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_13
    :goto_7
    const-string v1, "not valid type"

    .line 40
    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_e

    :cond_14
    :goto_8
    if-nez v3, :cond_15

    goto :goto_9

    .line 41
    :cond_15
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v9, :cond_16

    .line 42
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->l(Landroid/view/DragEvent;Landroid/graphics/Point;)V

    goto/16 :goto_f

    :cond_16
    :goto_9
    if-nez v3, :cond_17

    goto :goto_a

    .line 43
    :cond_17
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x3

    if-ne v8, v9, :cond_18

    .line 44
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k(Landroid/view/DragEvent;Landroid/graphics/Point;)V

    goto/16 :goto_f

    :cond_18
    :goto_a
    const-string v8, " "

    if-nez v3, :cond_19

    goto/16 :goto_c

    .line 45
    :cond_19
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const/4 v10, 0x5

    if-ne v9, v10, :cond_1f

    .line 46
    iget v3, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->j:I

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v7

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "ACTION_DRAG_ENTERED "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 47
    iput-boolean v4, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->r:Z

    .line 48
    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v3, :cond_1e

    .line 49
    iget v3, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    if-ne v3, v4, :cond_1a

    .line 50
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->f()V

    .line 51
    :cond_1a
    iput v5, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->l:I

    .line 52
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v3, :cond_1b

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragInfo;

    goto :goto_b

    :cond_1b
    move-object v1, v2

    :goto_b
    if-eqz v1, :cond_29

    .line 53
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    xor-int/2addr v3, v4

    if-eqz v3, :cond_29

    .line 54
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v7

    .line 55
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    const-string v3, "context"

    invoke-static {v8, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v9

    .line 57
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v10

    .line 58
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v11

    .line 59
    new-instance v12, Lka/u;

    invoke-direct {v12, v0}, Lka/u;-><init>(Ljava/lang/Object;)V

    .line 60
    new-instance v1, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    .line 61
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    const-string v3, "context.resources"

    invoke-static {v14, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_1d

    .line 63
    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v0, :cond_1c

    .line 64
    iget-object v2, v0, Lha/q;->r:Lcom/honeyspace/sdk/source/entity/IconStyle;

    :cond_1c
    move-object v15, v2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const v20, 0x7f060029

    const/16 v21, 0x0

    const/16 v22, 0xbc

    const/16 v23, 0x0

    move-object v13, v1

    .line 65
    invoke-direct/range {v13 .. v23}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;-><init>(Landroid/content/res/Resources;Lcom/honeyspace/sdk/source/entity/IconStyle;ZIILjava/lang/Integer;IZILkotlin/jvm/internal/f;)V

    const/4 v14, 0x0

    const/16 v15, 0x40

    const/16 v16, 0x0

    .line 66
    invoke-static/range {v7 .. v16}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->createDragOutline$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;Landroid/content/Context;Landroid/view/View;IILum/a;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;ZILjava/lang/Object;)V

    goto/16 :goto_f

    .line 67
    :cond_1d
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    .line 68
    :cond_1e
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1f
    :goto_c
    if-nez v3, :cond_20

    goto :goto_d

    .line 69
    :cond_20
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v9, 0x6

    if-ne v5, v9, :cond_23

    .line 70
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getX()F

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "ACTION_DRAG_EXITED "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 71
    iput-boolean v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->r:Z

    .line 72
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_22

    .line 73
    iget v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    if-ne v1, v4, :cond_21

    .line 74
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->f()V

    .line 75
    :cond_21
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v1

    invoke-static {v1, v7, v4, v2}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideCurrentOutline$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;ZILjava/lang/Object;)V

    .line 76
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v1

    if-eqz v1, :cond_29

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->s:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    goto :goto_f

    .line 77
    :cond_22
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_23
    :goto_d
    if-nez v3, :cond_24

    goto :goto_e

    .line 78
    :cond_24
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x4

    if-ne v1, v3, :cond_28

    const-string v1, "ACTION_DRAG_ENDED"

    .line 79
    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 80
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_25

    invoke-static {v1, v2, v4, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 81
    :cond_25
    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->k:Lkotlinx/coroutines/Job;

    .line 82
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_26

    invoke-static {v1, v2, v4, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 83
    :cond_26
    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->m:Lkotlinx/coroutines/Job;

    .line 84
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->q:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_27

    invoke-static {v1, v2, v4, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 85
    :cond_27
    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->q:Lkotlinx/coroutines/Job;

    .line 86
    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->p:Landroid/graphics/Point;

    .line 87
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->clearDragOutline()V

    .line 88
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->e()V

    .line 89
    iput-boolean v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->r:Z

    .line 90
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v1

    if-eqz v1, :cond_29

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->s:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    goto :goto_f

    :cond_28
    :goto_e
    move v4, v7

    :cond_29
    :goto_f
    return v4
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v1, 0x0

    const-string v2, "viewModel"

    if-eqz v0, :cond_7

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$CleanUp;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$CleanUp;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v3

    goto :goto_0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    move v0, v4

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result v1

    goto :goto_1

    :cond_2
    move v1, v4

    :goto_1
    if-eqz v0, :cond_3

    if-eqz v1, :cond_4

    :cond_3
    move v4, v3

    :cond_4
    if-eqz v4, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "block touch inIconClickableState:"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " isScrolling:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_5
    if-eqz v4, :cond_6

    return v3

    :cond_6
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->getPageIndex()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - pageIndex:"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", visibility:"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", alpha:"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
