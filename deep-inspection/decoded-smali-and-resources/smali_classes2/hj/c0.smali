.class public final Lhj/c0;
.super Lcom/honeyspace/common/ui/LongLongClickOperator;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final synthetic B:I


# instance fields
.field public final A:Landroid/os/Handler;

.field public final e:Landroid/content/Context;

.field public final h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

.field public final i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

.field public final j:Ljava/lang/String;

.field public k:I

.field public l:I

.field public m:I

.field public n:Lhj/t;

.field public o:Lkotlinx/coroutines/Job;

.field public p:I

.field public q:Z

.field public r:Z

.field public s:Z

.field public t:Z

.field public u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

.field public v:I

.field public final w:Lmm/j;

.field public x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

.field public final y:Ljava/util/ArrayList;

.field public z:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/common/ui/LongLongClickOperator;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    iput-object p1, p0, Lhj/c0;->e:Landroid/content/Context;

    iput-object p2, p0, Lhj/c0;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    iput-object p3, p0, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    const-string p1, "AppsEdge.FavoriteDrag"

    iput-object p1, p0, Lhj/c0;->j:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lhj/c0;->k:I

    iput p1, p0, Lhj/c0;->l:I

    iput p1, p0, Lhj/c0;->m:I

    const/4 p2, 0x2

    iput p2, p0, Lhj/c0;->p:I

    const/4 p2, 0x1

    iput-boolean p2, p0, Lhj/c0;->r:Z

    iput p1, p0, Lhj/c0;->v:I

    new-instance p1, Lhj/a0;

    invoke-direct {p1, p0, p2}, Lhj/a0;-><init>(Lhj/c0;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lhj/c0;->w:Lmm/j;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lhj/c0;->y:Ljava/util/ArrayList;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lhj/c0;->A:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 3

    const-string v0, "cancelReorder"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lhj/c0;->o:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    iput-object v1, p0, Lhj/c0;->o:Lkotlinx/coroutines/Job;

    return v2

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final b(Z)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget v2, v0, Lhj/c0;->v:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    return-void

    :cond_0
    iget-object v4, v0, Lhj/c0;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    invoke-virtual {v4, v2}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;->e(I)Landroid/view/View;

    move-result-object v2

    instance-of v4, v2, Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_0

    :cond_1
    move-object v2, v5

    :goto_0
    iget-object v4, v0, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    iget-object v6, v4, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v6

    move v9, v6

    goto :goto_1

    :cond_2
    move v9, v3

    :goto_1
    iget-object v4, v4, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;

    if-eqz v4, :cond_5

    if-eq v9, v3, :cond_3

    if-eqz v2, :cond_3

    new-instance v6, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v7, v0, Lhj/c0;->e:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    sget-object v7, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    iget-object v8, v0, Lhj/c0;->e:Landroid/content/Context;

    const/4 v10, 0x0

    const/4 v11, 0x2

    invoke-static {v4, v8, v10, v11, v5}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColoredBg$default(Lcom/honeyspace/ui/common/model/FolderStyle;Landroid/content/Context;IILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v5

    iget-object v11, v0, Lhj/c0;->w:Lmm/j;

    invoke-virtual {v11}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v11

    invoke-virtual {v4, v10}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColor(I)I

    move-result v12

    const/4 v13, 0x0

    const/16 v14, 0x20

    const/4 v4, 0x0

    move-object v10, v5

    move-object v5, v15

    move-object v15, v4

    invoke-static/range {v7 .. v15}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->createBackgroundBitmap$default(Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;Landroid/content/Context;ILandroid/graphics/Bitmap;ZIZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-direct {v6, v5, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v6, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->setFolderBackground(Landroid/graphics/drawable/Drawable;Z)V

    :cond_3
    if-nez v1, :cond_4

    iput v3, v0, Lhj/c0;->v:I

    :cond_4
    return-void

    :cond_5
    const-string v0, "folderStyle"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method public final c()I
    .locals 6

    iget-object p0, p0, Lhj/c0;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_4

    invoke-virtual {p0, v2}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;->e(I)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    goto :goto_1

    :cond_0
    move-object v3, v4

    :goto_1
    instance-of v5, v3, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v5, :cond_1

    move-object v4, v3

    check-cast v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    :cond_1
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    goto :goto_2

    :cond_2
    move v4, v1

    :goto_2
    if-eqz v4, :cond_3

    return v2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const/4 p0, -0x1

    return p0
.end method

.method public final d()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    return-void
.end method

.method public final e()V
    .locals 5

    iget-object p0, p0, Lhj/c0;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    invoke-virtual {p0, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;->e(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    goto :goto_1

    :cond_0
    move-object v2, v3

    :goto_1
    instance-of v4, v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v4, :cond_1

    move-object v3, v2

    check-cast v3, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    :cond_1
    if-eqz v3, :cond_2

    invoke-virtual {v3, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setPosition(I)V

    invoke-virtual {v3, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setStartPos(I)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final f()V
    .locals 8

    iget-object v0, p0, Lhj/c0;->y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object p0, p0, Lhj/c0;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v5

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v6

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v7

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    invoke-direct {v4, v5, v6, v7, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final g(I)Z
    .locals 1

    iget-object p0, p0, Lhj/c0;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;->e(I)Landroid/view/View;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, p1

    :goto_0
    instance-of v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v0, :cond_1

    move-object p1, p0

    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    :cond_1
    const/4 p0, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isDummy()Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    const/4 p0, 0x1

    :cond_3
    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhj/c0;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 3

    iget-object p0, p0, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x3f400000    # 0.75f

    mul-float/2addr p0, v0

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, p0

    const/4 v2, 0x2

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v1, v0

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr p1, p0

    div-float/2addr p1, v2

    add-float/2addr p1, v0

    add-float v0, p1, p0

    add-float/2addr p0, v1

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, p1, v1, v0, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result p0

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result p1

    invoke-virtual {v2, p0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final i(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setDragItem : item="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, p0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result p1

    iput-boolean p1, p0, Lhj/c0;->r:Z

    const/4 p1, -0x1

    iput p1, p0, Lhj/c0;->k:I

    iput p1, p0, Lhj/c0;->m:I

    iput p1, p0, Lhj/c0;->l:I

    invoke-virtual {p0}, Lhj/c0;->e()V

    invoke-virtual {p0}, Lhj/c0;->f()V

    return-void
.end method

.method public final j(Landroid/view/View;Landroid/content/ClipData;)V
    .locals 5

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz v0, :cond_0

    const-string p1, "startDrag : dragView is not null"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    iput-object v0, p0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "startDrag : item="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz v0, :cond_6

    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    iput-object p1, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    iget-object v0, p0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isAdded()Z

    move-result v0

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lhj/c0;->s:Z

    iget-object v0, p0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_3

    goto :goto_2

    :cond_3
    move v3, v1

    :goto_2
    invoke-virtual {p0, v3}, Lcom/honeyspace/common/ui/LongLongClickOperator;->setLongLongClickEnable(Z)V

    new-instance v0, Lla/k;

    invoke-direct {v0, p1, p0}, Lla/k;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;Lhj/c0;)V

    iget-object v3, p0, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    iget-object v3, v3, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getType()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_4
    move-object v3, v2

    :goto_3
    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 v1, 0x100

    :cond_5
    const v3, 0x100200

    or-int/2addr v1, v3

    invoke-virtual {p1, p2, v0, v2, v1}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result p1

    if-nez p1, :cond_6

    iput-object v2, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    :cond_6
    return-void
.end method

.method public final k(II)V
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startReorder : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-ne p1, p2, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lhj/c0;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lhj/b0;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p2, p1, v0}, Lhj/b0;-><init>(Lhj/c0;IILkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lhj/c0;->o:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final l(Z)V
    .locals 7

    iget-object v0, p0, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz p1, :cond_c

    iget-object p1, p0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result p1

    if-ne p1, v1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    if-nez p1, :cond_4

    iget-object p1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->getIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v3

    :cond_2
    if-nez v3, :cond_3

    goto/16 :goto_d

    :cond_3
    const p0, 0x3ecccccd    # 0.4f

    invoke-virtual {v3, p0}, Landroid/view/View;->setAlpha(F)V

    goto/16 :goto_d

    :cond_4
    :goto_1
    iget-object p1, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->getIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object p1

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;->getOutlineBitmap(I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v4

    invoke-static {v0, v3, v4, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    const-string v0, "createScaledBitmap(this, width, height, filter)"

    invoke-static {v3, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_5
    iget-object v0, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    sget-object v4, Lcom/honeyspace/ui/common/iconview/IconView;->Companion:Lcom/honeyspace/ui/common/iconview/IconView$Companion;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v6

    iget-object p0, p0, Lhj/c0;->e:Landroid/content/Context;

    invoke-virtual {v4, p0, v5, v6, v1}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getIconCenterPosition(Landroid/content/Context;IILcom/honeyspace/sdk/source/entity/IconStyle;)Landroid/graphics/Point;

    move-result-object p0

    if-eqz v3, :cond_b

    if-nez p0, :cond_6

    goto :goto_5

    :cond_6
    invoke-virtual {v0, v2}, Landroid/view/View;->setWillNotDraw(Z)V

    iput-object v3, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->h:Landroid/graphics/Bitmap;

    new-instance v1, Landroid/graphics/Rect;

    iget v3, p0, Landroid/graphics/Point;->x:I

    iget-object v4, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->h:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    goto :goto_2

    :cond_7
    move v4, v2

    :goto_2
    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    iget v4, p0, Landroid/graphics/Point;->y:I

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->h:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    goto :goto_3

    :cond_8
    move v5, v2

    :goto_3
    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v4, v5

    iget v5, p0, Landroid/graphics/Point;->x:I

    iget-object v6, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->h:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_9

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    goto :goto_4

    :cond_9
    move v6, v2

    :goto_4
    div-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v5

    iget p0, p0, Landroid/graphics/Point;->y:I

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->h:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_a

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    :cond_a
    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, p0

    invoke-direct {v1, v3, v4, v6, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->i:Landroid/graphics/Rect;

    :cond_b
    :goto_5
    const/4 p0, 0x4

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_d

    :cond_c
    iget-object p1, p0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result p1

    if-ne p1, v1, :cond_d

    move p1, v1

    goto :goto_6

    :cond_d
    move p1, v2

    :goto_6
    if-nez p1, :cond_13

    iget-object p1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_a

    :cond_e
    iget-object p1, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->getIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object p1

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    goto :goto_7

    :cond_f
    move-object p1, v3

    :goto_7
    const v0, 0x3e99999a    # 0.3f

    invoke-static {p1, v0}, Lgi/k;->c(Ljava/lang/Float;F)Z

    move-result p1

    if-nez p1, :cond_12

    iget-object p1, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->getIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object p1

    goto :goto_8

    :cond_10
    move-object p1, v3

    :goto_8
    if-nez p1, :cond_11

    goto :goto_9

    :cond_11
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_12
    :goto_9
    iput-object v3, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    goto :goto_d

    :cond_13
    :goto_a
    iget-boolean p1, p0, Lhj/c0;->z:Z

    if-eqz p1, :cond_14

    iget-object p1, p0, Lhj/c0;->A:Landroid/os/Handler;

    new-instance v0, Lcom/honeyspace/ui/common/widget/a;

    const/16 v1, 0x16

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_d

    :cond_14
    iget-object p1, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz p1, :cond_16

    invoke-virtual {p1, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    iget-object v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->h:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_15
    iput-object v3, p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->h:Landroid/graphics/Bitmap;

    :cond_16
    iget-object p1, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->getIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object p1

    goto :goto_b

    :cond_17
    move-object p1, v3

    :goto_b
    if-nez p1, :cond_18

    goto :goto_c

    :cond_18
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_c
    iput-object v3, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    :cond_19
    :goto_d
    return-void
.end method
