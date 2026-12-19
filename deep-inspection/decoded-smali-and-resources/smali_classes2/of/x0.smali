.class public final Lof/x0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

.field public final h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/util/ArrayList;

.field public final k:Landroid/graphics/Rect;

.field public final l:Ljava/util/Stack;

.field public final m:I

.field public final n:I

.field public final o:Lcom/honeyspace/ui/common/GridOccupancy;

.field public final p:[I

.field public final q:[I

.field public final r:[I

.field public final s:[I


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
    .locals 1

    const-string v0, "cellLayout"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lof/x0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iput-object p2, p0, Lof/x0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const-string p2, "WorkspaceDragOperation"

    iput-object p2, p0, Lof/x0;->i:Ljava/lang/String;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lof/x0;->j:Ljava/util/ArrayList;

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lof/x0;->k:Landroid/graphics/Rect;

    new-instance p2, Ljava/util/Stack;

    invoke-direct {p2}, Ljava/util/Stack;-><init>()V

    iput-object p2, p0, Lof/x0;->l:Ljava/util/Stack;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p2

    iput p2, p0, Lof/x0;->m:I

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result p1

    iput p1, p0, Lof/x0;->n:I

    new-instance v0, Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-direct {v0, p2, p1}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    iput-object v0, p0, Lof/x0;->o:Lcom/honeyspace/ui/common/GridOccupancy;

    const/4 p1, 0x2

    new-array p2, p1, [I

    iput-object p2, p0, Lof/x0;->p:[I

    new-array p2, p1, [I

    iput-object p2, p0, Lof/x0;->q:[I

    new-array p2, p1, [I

    iput-object p2, p0, Lof/x0;->r:[I

    new-array p1, p1, [I

    iput-object p1, p0, Lof/x0;->s:[I

    return-void
.end method


# virtual methods
.method public final a(Llf/i0;Landroid/graphics/Rect;[ILof/w0;)Z
    .locals 11

    iget-object p4, p4, Lof/w0;->a:Landroid/util/ArrayMap;

    invoke-virtual {p4, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object p4, p0, Lof/x0;->o:Lcom/honeyspace/ui/common/GridOccupancy;

    const/4 v0, 0x0

    invoke-virtual {p4, p1, v0}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    const/4 v1, 0x1

    invoke-virtual {p4, p2, v1}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Landroid/graphics/Rect;Z)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v3

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v5

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v6

    invoke-virtual {p4}, Lcom/honeyspace/ui/common/GridOccupancy;->getCells()[[Z

    move-result-object v8

    const/4 v9, 0x0

    iget-object v10, p0, Lof/x0;->q:[I

    move-object v2, p0

    move-object v7, p3

    invoke-virtual/range {v2 .. v10}, Lof/x0;->f(IIII[I[[Z[[Z[I)V

    iget-object p0, p0, Lof/x0;->q:[I

    aget p2, p0, v0

    if-ltz p2, :cond_0

    aget p3, p0, v1

    if-ltz p3, :cond_0

    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellX(I)V

    aget p0, p0, v1

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellY(I)V

    move v0, v1

    :cond_0
    invoke-virtual {p4, p1, v1}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    return v0
.end method

.method public final b(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILof/w0;)Z
    .locals 17

    move-object/from16 v9, p0

    move-object/from16 v0, p4

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v10, 0x1

    if-nez v1, :cond_0

    return v10

    :cond_0
    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11}, Landroid/graphics/Rect;-><init>()V

    move-object/from16 v12, p1

    invoke-virtual {v0, v12, v11}, Lof/w0;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;)V

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v13, 0x0

    iget-object v14, v9, Lof/x0;->o:Lcom/honeyspace/ui/common/GridOccupancy;

    iget-object v15, v0, Lof/w0;->a:Landroid/util/ArrayMap;

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/i0;

    invoke-virtual {v15, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/CellAndSpan;

    if-eqz v2, :cond_1

    invoke-virtual {v14, v2, v13}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    iget v1, v11, Landroid/graphics/Rect;->top:I

    iget v2, v11, Landroid/graphics/Rect;->left:I

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/i0;

    invoke-virtual {v15, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v6

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v7

    const/4 v8, 0x1

    move-object v3, v0

    invoke-virtual/range {v3 .. v8}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    goto :goto_1

    :cond_3
    move-object/from16 v3, p2

    invoke-virtual {v14, v3, v10}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Landroid/graphics/Rect;Z)V

    iget v1, v11, Landroid/graphics/Rect;->left:I

    iget v2, v11, Landroid/graphics/Rect;->top:I

    invoke-virtual {v11}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v11}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/GridOccupancy;->getCells()[[Z

    move-result-object v6

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/GridOccupancy;->getCells()[[Z

    move-result-object v7

    iget-object v8, v9, Lof/x0;->q:[I

    move-object/from16 v0, p0

    move-object/from16 v5, p3

    invoke-virtual/range {v0 .. v8}, Lof/x0;->f(IIII[I[[Z[[Z[I)V

    iget-object v0, v9, Lof/x0;->q:[I

    aget v1, v0, v13

    if-ltz v1, :cond_5

    aget v0, v0, v10

    if-ltz v0, :cond_5

    iget v2, v11, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v2

    iget v2, v11, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v2

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/i0;

    invoke-virtual {v15, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellX(I)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v4

    add-int/2addr v4, v0

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellY(I)V

    goto :goto_2

    :cond_4
    move v13, v10

    :cond_5
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    invoke-virtual {v15, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/CellAndSpan;

    if-eqz v1, :cond_6

    invoke-virtual {v14, v1, v10}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    goto :goto_3

    :cond_7
    return v13
.end method

.method public final c(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z
    .locals 4

    const/4 v0, 0x0

    aget v1, p3, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x1

    aget v3, p3, v2

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    add-int/2addr v3, v1

    if-le v3, v2, :cond_4

    aget v1, p3, v2

    aput v0, p3, v2

    invoke-virtual/range {p0 .. p5}, Lof/x0;->i(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z

    move-result v3

    if-eqz v3, :cond_0

    return v2

    :cond_0
    aput v1, p3, v2

    aget v1, p3, v0

    aput v0, p3, v0

    invoke-virtual/range {p0 .. p5}, Lof/x0;->i(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v2

    :cond_1
    aput v1, p3, v0

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v0

    aget v1, p3, v2

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v2

    aput v0, p3, v2

    invoke-virtual/range {p0 .. p5}, Lof/x0;->i(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    aput v1, p3, v2

    aget v1, p3, v0

    aput v0, p3, v0

    invoke-virtual/range {p0 .. p5}, Lof/x0;->i(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    aput v1, p3, v0

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v0

    aget p0, p3, v2

    mul-int/lit8 p0, p0, -0x1

    aput p0, p3, v2

    goto :goto_0

    :cond_4
    invoke-virtual/range {p0 .. p5}, Lof/x0;->i(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    aget v1, p3, v0

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v0

    aget v1, p3, v2

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v2

    invoke-virtual/range {p0 .. p5}, Lof/x0;->i(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    aget v1, p3, v0

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v0

    aget v3, p3, v2

    mul-int/lit8 v3, v3, -0x1

    aput v3, p3, v2

    aput v1, p3, v2

    aput v3, p3, v0

    invoke-virtual/range {p0 .. p5}, Lof/x0;->i(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z

    move-result v1

    if-eqz v1, :cond_7

    return v2

    :cond_7
    aget v1, p3, v0

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v0

    aget v1, p3, v2

    mul-int/lit8 v1, v1, -0x1

    aput v1, p3, v2

    invoke-virtual/range {p0 .. p5}, Lof/x0;->i(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z

    move-result p0

    if-eqz p0, :cond_8

    return v2

    :cond_8
    aget p0, p3, v0

    mul-int/lit8 p0, p0, -0x1

    aput p0, p3, v0

    aget p1, p3, v2

    mul-int/lit8 p1, p1, -0x1

    aput p1, p3, v2

    aput p0, p3, v2

    aput p1, p3, v0

    :goto_0
    return v0
.end method

.method public final d(IIII)Landroid/graphics/Rect;
    .locals 2

    iget-object v0, p0, Lof/x0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v1

    if-eqz v1, :cond_0

    iget p0, p0, Lof/x0;->m:I

    sub-int/2addr p0, p1

    sub-int p1, p0, p3

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v1

    mul-int/2addr v1, p1

    add-int/2addr v1, p0

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result p1

    mul-int/2addr p1, p2

    add-int/2addr p1, p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result p0

    mul-int/2addr p0, p3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result p2

    mul-int/2addr p2, p4

    new-instance p3, Landroid/graphics/Rect;

    add-int/2addr p0, v1

    add-int/2addr p2, p1

    invoke-direct {p3, v1, p1, p0, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p3
.end method

.method public final e(FF[I)V
    .locals 8

    const/4 v0, 0x0

    aput v0, p3, v0

    const/4 v1, 0x1

    aput v0, p3, v1

    const/4 v2, 0x0

    cmpg-float v2, p1, v2

    if-nez v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-eqz v2, :cond_1

    const-string p1, "computeDirectionVector - deltaX is 0"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    div-float p0, p2, p1

    float-to-double v2, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->atan(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    cmpl-double p0, v4, v6

    if-lez p0, :cond_2

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p0

    float-to-int p0, p0

    aput p0, p3, v0

    :cond_2
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    cmpl-double p0, p0, v6

    if-lez p0, :cond_3

    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p0

    float-to-int p0, p0

    aput p0, p3, v1

    :cond_3
    return-void
.end method

.method public final f(IIII[I[[Z[[Z[I)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    if-nez p8, :cond_0

    const/4 v3, 0x2

    new-array v3, v3, [I

    goto :goto_0

    :cond_0
    move-object/from16 v3, p8

    :goto_0
    add-int/lit8 v4, v2, -0x1

    iget v5, v0, Lof/x0;->n:I

    sub-int/2addr v5, v4

    const/4 v6, 0x0

    const/high16 v7, -0x80000000

    move v8, v6

    const v9, 0x7f7fffff    # Float.MAX_VALUE

    :goto_1
    if-ge v8, v5, :cond_8

    add-int/lit8 v11, v1, -0x1

    iget v12, v0, Lof/x0;->m:I

    sub-int/2addr v12, v11

    move v11, v6

    :goto_2
    if-ge v11, v12, :cond_7

    move v13, v6

    :goto_3
    if-ge v13, v1, :cond_4

    move v14, v6

    :goto_4
    if-ge v14, v2, :cond_3

    add-int v15, v11, v13

    aget-object v15, p6, v15

    add-int v16, v8, v14

    aget-boolean v15, v15, v16

    if-eqz v15, :cond_2

    if-eqz p7, :cond_1

    aget-object v15, p7, v13

    aget-boolean v15, v15, v14

    if-eqz v15, :cond_2

    :cond_1
    move/from16 v17, v11

    goto :goto_5

    :cond_2
    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :cond_4
    sub-int v13, v11, p1

    int-to-double v14, v13

    sub-int v4, v8, p2

    move/from16 v17, v11

    int-to-double v10, v4

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    double-to-float v10, v10

    int-to-float v11, v13

    int-to-float v4, v4

    iget-object v13, v0, Lof/x0;->p:[I

    invoke-virtual {v0, v11, v4, v13}, Lof/x0;->e(FF[I)V

    aget v4, p5, v6

    aget v11, v13, v6

    mul-int/2addr v4, v11

    const/4 v11, 0x1

    aget v14, p5, v11

    aget v13, v13, v11

    mul-int/2addr v14, v13

    add-int/2addr v14, v4

    invoke-static {v10, v9}, Ljava/lang/Float;->compare(FF)I

    move-result v4

    if-ltz v4, :cond_5

    invoke-static {v10, v9}, Ljava/lang/Float;->compare(FF)I

    move-result v4

    if-nez v4, :cond_6

    if-le v14, v7, :cond_6

    :cond_5
    aput v17, v3, v6

    const/4 v4, 0x1

    aput v8, v3, v4

    move v9, v10

    move v7, v14

    :cond_6
    :goto_5
    add-int/lit8 v11, v17, 0x1

    goto :goto_2

    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_8
    const v4, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v0, v9, v4

    if-nez v0, :cond_9

    const/4 v11, 0x1

    goto :goto_6

    :cond_9
    move v11, v6

    :goto_6
    if-eqz v11, :cond_a

    const/4 v0, -0x1

    aput v0, v3, v6

    const/4 v1, 0x1

    aput v0, v3, v1

    :cond_a
    return-void
.end method

.method public final g(Llf/x;[ILof/w0;I)Lof/w0;
    .locals 21

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move/from16 v0, p4

    iget v1, v7, Llf/x;->h:I

    iget-object v2, v6, Lof/x0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U(I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    iget-object v5, v9, Lof/w0;->a:Landroid/util/ArrayMap;

    const/4 v10, -0x1

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->d()I

    move-result v11

    if-eq v11, v10, :cond_0

    invoke-virtual {v3}, Llf/i0;->e()I

    move-result v11

    if-eq v11, v10, :cond_0

    if-eq v0, v10, :cond_1

    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v10

    if-eq v10, v0, :cond_0

    :cond_1
    invoke-virtual {v3}, Llf/i0;->d()I

    move-result v10

    invoke-virtual {v3}, Llf/i0;->getSpanX()I

    move-result v11

    add-int/2addr v11, v10

    iget v10, v6, Lof/x0;->n:I

    iget v12, v6, Lof/x0;->m:I

    if-gt v11, v12, :cond_2

    invoke-virtual {v3}, Llf/i0;->e()I

    move-result v11

    invoke-virtual {v3}, Llf/i0;->getSpanY()I

    move-result v13

    add-int/2addr v13, v11

    if-gt v13, v10, :cond_2

    new-instance v4, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-virtual {v3}, Llf/i0;->d()I

    move-result v10

    invoke-virtual {v3}, Llf/i0;->e()I

    move-result v11

    invoke-virtual {v3}, Llf/i0;->getSpanX()I

    move-result v12

    invoke-virtual {v3}, Llf/i0;->getSpanY()I

    move-result v13

    invoke-direct {v4, v10, v11, v12, v13}, Lcom/honeyspace/ui/common/CellAndSpan;-><init>(IIII)V

    invoke-virtual {v5, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/honeyspace/ui/common/CellAndSpan;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0xf

    const/16 v20, 0x0

    move-object v14, v4

    invoke-direct/range {v14 .. v20}, Lcom/honeyspace/ui/common/CellAndSpan;-><init>(IIIIILkotlin/jvm/internal/f;)V

    iget-object v5, v9, Lof/w0;->b:Landroid/util/ArrayMap;

    invoke-virtual {v5, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, v9, Lof/w0;->c:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v0

    invoke-virtual {v3}, Llf/i0;->d()I

    move-result v1

    invoke-virtual {v3}, Llf/i0;->e()I

    move-result v2

    invoke-virtual {v3}, Llf/i0;->getSpanX()I

    move-result v5

    invoke-virtual {v3}, Llf/i0;->getSpanY()I

    move-result v3

    const-string v7, "item index is out of range: id="

    const-string v8, " ("

    const-string v11, ","

    invoke-static {v7, v0, v8, v1, v11}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), span=("

    invoke-static {v0, v2, v1, v5, v11}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v1, "), count=("

    const-string v2, ", "

    invoke-static {v0, v3, v1, v12, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v4, v9, Lof/w0;->d:Z

    return-object v9

    :cond_3
    iget-object v11, v6, Lof/x0;->j:Ljava/util/ArrayList;

    const-string v12, "item"

    iget-object v13, v6, Lof/x0;->k:Landroid/graphics/Rect;

    if-ne v0, v10, :cond_10

    iget-object v0, v7, Llf/x;->c:Landroid/graphics/Point;

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget v3, v7, Llf/x;->d:I

    iget v4, v7, Llf/x;->e:I

    if-ltz v1, :cond_18

    if-gez v0, :cond_4

    goto/16 :goto_9

    :cond_4
    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    add-int/2addr v3, v1

    add-int/2addr v4, v0

    invoke-virtual {v13, v1, v0, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v10, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m1:Llf/i0;

    if-eqz v10, :cond_5

    invoke-virtual {v5, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/honeyspace/ui/common/CellAndSpan;

    if-eqz v14, :cond_5

    invoke-virtual {v14, v1}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellX(I)V

    invoke-virtual {v14, v0}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellY(I)V

    :cond_5
    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k1:Ljava/util/ArrayList;

    new-instance v14, Landroid/graphics/Rect;

    invoke-direct {v14, v1, v0, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v5}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/i0;

    instance-of v4, v2, Ljava/util/Collection;

    if-eqz v4, :cond_6

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Llf/i0;

    invoke-virtual {v15}, Llf/i0;->getId()I

    move-result v15

    move-object/from16 p4, v1

    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v1

    if-ne v15, v1, :cond_7

    const/4 v1, 0x1

    goto :goto_3

    :cond_7
    const/4 v1, 0x0

    :goto_3
    if-eqz v1, :cond_8

    const/4 v1, 0x1

    goto :goto_5

    :cond_8
    move-object/from16 v1, p4

    goto :goto_2

    :cond_9
    :goto_4
    move-object/from16 p4, v1

    const/4 v1, 0x0

    :goto_5
    if-nez v1, :cond_a

    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v4

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v15

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v16

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v17

    move-object/from16 v18, v2

    add-int v2, v17, v16

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v16

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v1

    add-int v1, v1, v16

    invoke-virtual {v0, v4, v15, v2, v1}, Landroid/graphics/Rect;->set(IIII)V

    invoke-static {v14, v0}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_a
    move-object/from16 v18, v2

    :cond_b
    :goto_6
    move-object/from16 v1, p4

    move-object/from16 v2, v18

    goto :goto_1

    :cond_c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v2, v6, Lof/x0;->k:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    move-object v1, v11

    move-object/from16 v3, p2

    move-object v4, v10

    move-object/from16 v5, p3

    invoke-virtual/range {v0 .. v5}, Lof/x0;->c(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_8

    :cond_d
    invoke-virtual {v6, v11, v13, v8, v9}, Lof/x0;->b(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILof/w0;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_8

    :cond_e
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    invoke-static {v1, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v1, v13, v8, v9}, Lof/x0;->a(Llf/i0;Landroid/graphics/Rect;[ILof/w0;)Z

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_9

    :cond_10
    iget-object v0, v7, Llf/x;->c:Landroid/graphics/Point;

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget v3, v7, Llf/x;->d:I

    iget v4, v7, Llf/x;->e:I

    if-ltz v1, :cond_18

    if-gez v0, :cond_11

    goto/16 :goto_9

    :cond_11
    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    add-int/2addr v3, v1

    add-int/2addr v4, v0

    invoke-virtual {v13, v1, v0, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v10, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n1:Llf/i0;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v1, v0, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v5}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    invoke-virtual {v5, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/CellAndSpan;

    new-instance v4, Landroid/graphics/Rect;

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v14

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v15

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v16

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v17

    move-object/from16 p4, v0

    add-int v0, v17, v16

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v16

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v3

    add-int v3, v3, v16

    invoke-direct {v4, v14, v15, v0, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {v2, v4}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_12
    move-object/from16 v0, p4

    goto :goto_7

    :cond_13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v2, v6, Lof/x0;->k:Landroid/graphics/Rect;

    move-object/from16 v0, p0

    move-object v1, v11

    move-object/from16 v3, p2

    move-object v4, v10

    move-object/from16 v5, p3

    invoke-virtual/range {v0 .. v5}, Lof/x0;->c(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_8

    :cond_14
    invoke-virtual {v6, v11, v13, v8, v9}, Lof/x0;->b(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILof/w0;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_8

    :cond_15
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    invoke-static {v1, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v1, v13, v8, v9}, Lof/x0;->a(Llf/i0;Landroid/graphics/Rect;[ILof/w0;)Z

    move-result v1

    if-nez v1, :cond_16

    goto :goto_9

    :cond_17
    :goto_8
    const/4 v0, 0x1

    goto :goto_a

    :cond_18
    :goto_9
    const/4 v0, 0x0

    :goto_a
    if-nez v0, :cond_19

    const/4 v0, 0x0

    iput-boolean v0, v9, Lof/w0;->d:Z

    goto :goto_b

    :cond_19
    const/4 v0, 0x1

    iput-boolean v0, v9, Lof/w0;->d:Z

    new-instance v0, Lcom/honeyspace/ui/common/CellAndSpan;

    iget-object v1, v7, Llf/x;->c:Landroid/graphics/Point;

    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v3, v7, Llf/x;->d:I

    iget v4, v7, Llf/x;->e:I

    invoke-direct {v0, v2, v1, v3, v4}, Lcom/honeyspace/ui/common/CellAndSpan;-><init>(IIII)V

    :goto_b
    return-object v9
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lof/x0;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final h(I)V
    .locals 2

    iget-object v0, p0, Lof/x0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X(I)Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initTempPlacement page="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " temp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lof/x0;->o:Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/common/GridOccupancy;->copyTo(Lcom/honeyspace/ui/common/GridOccupancy;)V

    return-void
.end method

.method public final i(Ljava/util/ArrayList;Landroid/graphics/Rect;[ILlf/i0;Lof/w0;)Z
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p5

    new-instance v3, Lof/v0;

    iget v4, v0, Lof/x0;->m:I

    iget v5, v0, Lof/x0;->n:I

    move-object/from16 v6, p1

    invoke-direct {v3, v6, v2, v4, v5}, Lof/v0;-><init>(Ljava/util/ArrayList;Lof/w0;II)V

    iget-boolean v7, v3, Lof/v0;->k:Z

    iget-object v8, v3, Lof/v0;->c:Ljava/util/ArrayList;

    iget-object v9, v3, Lof/v0;->e:Landroid/graphics/Rect;

    iget-object v10, v3, Lof/v0;->d:Lof/w0;

    if-eqz v7, :cond_0

    invoke-virtual {v10, v8, v9}, Lof/w0;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;)V

    :cond_0
    const/4 v7, 0x0

    aget v11, p3, v7

    const/4 v15, 0x1

    if-gez v11, :cond_1

    iget v11, v9, Landroid/graphics/Rect;->right:I

    iget v1, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v11, v1

    move v1, v15

    goto :goto_0

    :cond_1
    if-lez v11, :cond_2

    iget v1, v1, Landroid/graphics/Rect;->right:I

    iget v11, v9, Landroid/graphics/Rect;->left:I

    sub-int v11, v1, v11

    const/4 v1, 0x4

    goto :goto_0

    :cond_2
    aget v11, p3, v15

    if-gez v11, :cond_3

    iget v11, v9, Landroid/graphics/Rect;->bottom:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v11, v1

    const/4 v1, 0x2

    goto :goto_0

    :cond_3
    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    iget v11, v9, Landroid/graphics/Rect;->top:I

    sub-int v11, v1, v11

    const/16 v1, 0x8

    :goto_0
    if-gtz v11, :cond_4

    return v7

    :cond_4
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    iget-object v13, v0, Lof/x0;->o:Lcom/honeyspace/ui/common/GridOccupancy;

    iget-object v14, v2, Lof/w0;->a:Landroid/util/ArrayMap;

    if-eqz v16, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v12, v16

    check-cast v12, Llf/i0;

    invoke-virtual {v14, v12}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/ui/common/CellAndSpan;

    if-eqz v12, :cond_5

    invoke-virtual {v13, v12, v7}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    goto :goto_1

    :cond_6
    invoke-virtual {v14}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    iget-object v12, v2, Lof/w0;->b:Landroid/util/ArrayMap;

    if-eqz v6, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Llf/i0;

    invoke-virtual {v14, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lgi/k;->j(Ljava/lang/Object;)V

    move-object/from16 v17, v16

    check-cast v17, Lcom/honeyspace/ui/common/CellAndSpan;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0xf

    const/16 v23, 0x0

    invoke-static/range {v17 .. v23}, Lcom/honeyspace/ui/common/CellAndSpan;->copy$default(Lcom/honeyspace/ui/common/CellAndSpan;IIIIILjava/lang/Object;)Lcom/honeyspace/ui/common/CellAndSpan;

    move-result-object v7

    invoke-virtual {v12, v6, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v7, 0x0

    goto :goto_2

    :cond_7
    iget-object v0, v3, Lof/v0;->l:Lof/u0;

    iput v1, v0, Lof/u0;->e:I

    iget-object v6, v10, Lof/w0;->c:Ljava/util/ArrayList;

    invoke-static {v6, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :goto_3
    if-lez v11, :cond_27

    iget-object v0, v2, Lof/w0;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    iget-object v7, v10, Lof/w0;->a:Landroid/util/ArrayMap;

    if-eqz v6, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Llf/i0;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_1e

    move-object/from16 v15, p4

    if-eq v6, v15, :cond_1e

    invoke-virtual {v7, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/honeyspace/ui/common/CellAndSpan;

    move-object/from16 p0, v0

    iget v0, v3, Lof/v0;->j:I

    and-int/2addr v0, v1

    iget-object v2, v3, Lof/v0;->i:[I

    iget-object v15, v3, Lof/v0;->g:[I

    move-object/from16 v19, v12

    iget-object v12, v3, Lof/v0;->h:[I

    move/from16 v20, v5

    iget-object v5, v3, Lof/v0;->f:[I

    if-ne v0, v1, :cond_14

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    move/from16 v21, v4

    const/4 v4, 0x0

    :goto_5
    if-ge v4, v0, :cond_13

    move/from16 p1, v0

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/CellAndSpan;

    move-object/from16 v22, v9

    const/4 v9, 0x1

    if-eq v1, v9, :cond_f

    const/4 v9, 0x2

    if-eq v1, v9, :cond_c

    const/4 v9, 0x4

    if-eq v1, v9, :cond_a

    const/16 v9, 0x8

    if-eq v1, v9, :cond_8

    move-object/from16 p2, v7

    move-object/from16 v24, v10

    goto/16 :goto_a

    :cond_8
    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v9

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v23

    add-int v9, v23, v9

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v23

    move-object/from16 v24, v10

    move/from16 v10, v23

    :goto_6
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v23

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v25

    move-object/from16 p2, v7

    add-int v7, v25, v23

    if-ge v10, v7, :cond_12

    aget v7, v2, v10

    if-le v9, v7, :cond_9

    aput v9, v2, v10

    :cond_9
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v7, p2

    goto :goto_6

    :cond_a
    move-object/from16 p2, v7

    move-object/from16 v24, v10

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v7

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v9

    add-int/2addr v9, v7

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v7

    :goto_7
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v10

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v23

    add-int v10, v23, v10

    if-ge v7, v10, :cond_12

    aget v10, v15, v7

    if-le v9, v10, :cond_b

    aput v9, v15, v7

    :cond_b
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_c
    move-object/from16 p2, v7

    move-object/from16 v24, v10

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v7

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v9

    :goto_8
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v10

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v23

    add-int v10, v23, v10

    if-ge v9, v10, :cond_12

    aget v10, v12, v9

    if-lt v7, v10, :cond_d

    if-gez v10, :cond_e

    :cond_d
    aput v7, v12, v9

    :cond_e
    add-int/lit8 v9, v9, 0x1

    goto :goto_8

    :cond_f
    move-object/from16 p2, v7

    move-object/from16 v24, v10

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v7

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v9

    :goto_9
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v10

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v23

    add-int v10, v23, v10

    if-ge v9, v10, :cond_12

    aget v10, v5, v9

    if-lt v7, v10, :cond_10

    if-gez v10, :cond_11

    :cond_10
    aput v7, v5, v9

    :cond_11
    add-int/lit8 v9, v9, 0x1

    goto :goto_9

    :cond_12
    :goto_a
    add-int/lit8 v4, v4, 0x1

    move/from16 v0, p1

    move-object/from16 v7, p2

    move-object/from16 v9, v22

    move-object/from16 v10, v24

    goto/16 :goto_5

    :cond_13
    move-object/from16 v22, v9

    move-object/from16 v24, v10

    iget v0, v3, Lof/v0;->j:I

    not-int v4, v1

    and-int/2addr v0, v4

    iput v0, v3, Lof/v0;->j:I

    goto :goto_b

    :cond_14
    move/from16 v21, v4

    move-object/from16 v22, v9

    move-object/from16 v24, v10

    :goto_b
    if-eqz v18, :cond_1d

    const/4 v0, 0x1

    if-eq v1, v0, :cond_1b

    const/4 v0, 0x2

    if-eq v1, v0, :cond_19

    const/4 v0, 0x4

    if-eq v1, v0, :cond_17

    const/16 v0, 0x8

    if-eq v1, v0, :cond_15

    goto/16 :goto_11

    :cond_15
    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v0

    :goto_c
    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v4

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v5

    add-int/2addr v5, v4

    if-ge v0, v5, :cond_1d

    aget v4, v2, v0

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v5

    if-ne v4, v5, :cond_16

    goto :goto_10

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_17
    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v0

    :goto_d
    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v2

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v4

    add-int/2addr v4, v2

    if-ge v0, v4, :cond_1d

    aget v2, v15, v0

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v4

    if-ne v2, v4, :cond_18

    goto :goto_10

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_19
    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v0

    :goto_e
    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v2

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v4

    add-int/2addr v4, v2

    if-ge v0, v4, :cond_1d

    aget v2, v12, v0

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v4

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v5

    add-int/2addr v5, v4

    if-ne v2, v5, :cond_1a

    goto :goto_10

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_1b
    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v0

    :goto_f
    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v2

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v4

    add-int/2addr v4, v2

    if-ge v0, v4, :cond_1d

    aget v2, v5, v0

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v4

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v7

    add-int/2addr v7, v4

    if-ne v2, v7, :cond_1c

    :goto_10
    const/4 v0, 0x1

    goto :goto_12

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_1d
    :goto_11
    const/4 v0, 0x0

    :goto_12
    if-eqz v0, :cond_1f

    const-string v0, "v"

    invoke-static {v6, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Lof/v0;->a()V

    invoke-virtual {v14, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/CellAndSpan;

    if-eqz v0, :cond_1f

    const/4 v2, 0x0

    invoke-virtual {v13, v0, v2}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    goto :goto_13

    :cond_1e
    move-object/from16 p0, v0

    move/from16 v21, v4

    move/from16 v20, v5

    move-object/from16 v22, v9

    move-object/from16 v24, v10

    move-object/from16 v19, v12

    :cond_1f
    const/4 v2, 0x0

    :goto_13
    move-object/from16 v0, p0

    move-object/from16 v2, p5

    move-object/from16 v12, v19

    move/from16 v5, v20

    move/from16 v4, v21

    move-object/from16 v9, v22

    move-object/from16 v10, v24

    const/4 v15, 0x1

    goto/16 :goto_4

    :cond_20
    move/from16 v21, v4

    move/from16 v20, v5

    move-object/from16 p2, v7

    move-object/from16 v22, v9

    move-object/from16 v24, v10

    move-object/from16 v19, v12

    const/4 v2, 0x0

    add-int/lit8 v11, v11, -0x1

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Llf/i0;

    move-object/from16 v5, p2

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/CellAndSpan;

    if-eqz v4, :cond_25

    const/4 v6, 0x1

    if-eq v1, v6, :cond_24

    const/4 v7, 0x2

    if-eq v1, v7, :cond_23

    const/4 v9, 0x4

    if-eq v1, v9, :cond_22

    const/16 v10, 0x8

    if-eq v1, v10, :cond_21

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v12

    add-int/2addr v12, v6

    invoke-virtual {v4, v12}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellY(I)V

    goto :goto_15

    :cond_21
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v12

    add-int/2addr v12, v6

    invoke-virtual {v4, v12}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellY(I)V

    goto :goto_15

    :cond_22
    const/16 v10, 0x8

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v12

    add-int/2addr v12, v6

    invoke-virtual {v4, v12}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellX(I)V

    goto :goto_15

    :cond_23
    const/4 v9, 0x4

    const/16 v10, 0x8

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v12

    sub-int/2addr v12, v6

    invoke-virtual {v4, v12}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellY(I)V

    goto :goto_15

    :cond_24
    const/4 v7, 0x2

    const/4 v9, 0x4

    const/16 v10, 0x8

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v12

    sub-int/2addr v12, v6

    invoke-virtual {v4, v12}, Lcom/honeyspace/ui/common/CellAndSpan;->setCellX(I)V

    goto :goto_15

    :cond_25
    const/4 v7, 0x2

    const/4 v9, 0x4

    const/16 v10, 0x8

    :goto_15
    move-object/from16 p2, v5

    goto :goto_14

    :cond_26
    const/4 v7, 0x2

    const/4 v9, 0x4

    const/16 v10, 0x8

    invoke-virtual {v3}, Lof/v0;->a()V

    move-object/from16 v2, p5

    move-object/from16 v12, v19

    move/from16 v5, v20

    move/from16 v4, v21

    move-object/from16 v9, v22

    move-object/from16 v10, v24

    const/4 v15, 0x1

    goto/16 :goto_3

    :cond_27
    move/from16 v21, v4

    move/from16 v20, v5

    move-object/from16 v22, v9

    move-object/from16 v24, v10

    move-object/from16 v19, v12

    const/4 v2, 0x0

    iget-boolean v0, v3, Lof/v0;->k:Z

    if-eqz v0, :cond_28

    move-object/from16 v0, v22

    move-object/from16 v1, v24

    invoke-virtual {v1, v8, v0}, Lof/w0;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;)V

    goto :goto_16

    :cond_28
    move-object/from16 v0, v22

    :goto_16
    iget v1, v0, Landroid/graphics/Rect;->left:I

    if-ltz v1, :cond_29

    iget v1, v0, Landroid/graphics/Rect;->right:I

    move/from16 v3, v21

    if-gt v1, v3, :cond_29

    iget v1, v0, Landroid/graphics/Rect;->top:I

    if-ltz v1, :cond_29

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move/from16 v1, v20

    if-gt v0, v1, :cond_29

    const/4 v7, 0x1

    goto :goto_18

    :cond_29
    invoke-virtual/range {v19 .. v19}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    move-object/from16 v3, v19

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    move-object/from16 v18, v4

    check-cast v18, Lcom/honeyspace/ui/common/CellAndSpan;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0xf

    const/16 v24, 0x0

    invoke-static/range {v18 .. v24}, Lcom/honeyspace/ui/common/CellAndSpan;->copy$default(Lcom/honeyspace/ui/common/CellAndSpan;IIIIILjava/lang/Object;)Lcom/honeyspace/ui/common/CellAndSpan;

    move-result-object v4

    invoke-virtual {v14, v1, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v19, v3

    goto :goto_17

    :cond_2a
    move v7, v2

    :goto_18
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    invoke-virtual {v14, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 v2, 0x1

    invoke-virtual {v13, v1, v2}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    goto :goto_19

    :cond_2b
    return v7
.end method

.method public final j(Landroid/graphics/Rect;Llf/x;I)V
    .locals 6

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, p1, Landroid/graphics/Rect;->left:I

    iget v3, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-virtual {p0, v2, v3, v4, v5}, Lof/x0;->d(IIII)Landroid/graphics/Rect;

    move-result-object v2

    iget v3, v2, Landroid/graphics/Rect;->left:I

    iput v3, p1, Landroid/graphics/Rect;->left:I

    iget v3, v2, Landroid/graphics/Rect;->top:I

    iput v3, p1, Landroid/graphics/Rect;->top:I

    iget v3, v2, Landroid/graphics/Rect;->right:I

    iput v3, p1, Landroid/graphics/Rect;->right:I

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    iput v2, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    iget v3, p2, Llf/x;->a:I

    sub-int/2addr v2, v3

    iget v3, p2, Llf/x;->d:I

    div-int/2addr v2, v3

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    iget v3, p2, Llf/x;->b:I

    sub-int/2addr p1, v3

    iget v3, p2, Llf/x;->e:I

    div-int/2addr p1, v3

    const/4 v4, 0x0

    iget v5, p0, Lof/x0;->m:I

    if-eq v0, v5, :cond_0

    iget p2, p2, Llf/x;->d:I

    if-ne p2, v5, :cond_1

    :cond_0
    move v2, v4

    :cond_1
    iget p2, p0, Lof/x0;->n:I

    if-eq v1, p2, :cond_2

    if-ne v3, p2, :cond_3

    :cond_2
    move p1, v4

    :cond_3
    iget-object p2, p0, Lof/x0;->r:[I

    const/4 v0, 0x1

    if-nez v2, :cond_4

    if-nez p1, :cond_4

    aput v0, p2, v4

    aput v4, p2, v0

    goto :goto_0

    :cond_4
    int-to-float v1, v2

    int-to-float p1, p1

    invoke-virtual {p0, v1, p1, p2}, Lof/x0;->e(FF[I)V

    :goto_0
    const/4 p1, 0x2

    iget-object p0, p0, Lof/x0;->s:[I

    if-eq p3, p1, :cond_6

    const/4 p1, 0x3

    if-eq p3, p1, :cond_5

    goto :goto_1

    :cond_5
    aget p1, p0, v4

    aput p1, p2, v4

    aget p0, p0, v0

    aput p0, p2, v0

    goto :goto_1

    :cond_6
    aget p1, p2, v4

    aput p1, p0, v4

    aget p1, p2, v0

    aput p1, p0, v0

    :goto_1
    return-void
.end method
