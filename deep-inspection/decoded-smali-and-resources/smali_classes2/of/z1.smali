.class public final Lof/z1;
.super Lof/o1;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lof/n2;


# direct methods
.method public synthetic constructor <init>(Lof/n2;I)V
    .locals 0

    iput p2, p0, Lof/z1;->a:I

    iput-object p1, p0, Lof/z1;->b:Lof/n2;

    invoke-direct {p0}, Lof/o1;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Llf/i0;Z)V
    .locals 7

    invoke-virtual {p1}, Llf/i0;->c()I

    move-result v0

    iget-object p0, p0, Lof/z1;->b:Lof/n2;

    invoke-virtual {p0, v0}, Lof/n2;->q(I)Lkf/k;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result v2

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v3

    invoke-virtual {p1}, Llf/i0;->getSpanX()I

    move-result v4

    invoke-virtual {p1}, Llf/i0;->getSpanY()I

    move-result v5

    move v6, p2

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    sget-object p2, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-nez p2, :cond_1

    invoke-virtual {p1}, Llf/i0;->c()I

    move-result p2

    invoke-virtual {p1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "markCells failed by invalid pageId ="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final onItemRangeChanged(Landroidx/databinding/ObservableList;II)V
    .locals 2

    iget p3, p0, Lof/z1;->a:I

    packed-switch p3, :pswitch_data_0

    return-void

    :pswitch_0
    if-eqz p1, :cond_3

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Llf/i0;

    if-eqz p1, :cond_3

    iget-boolean p2, p1, Llf/i0;->l:Z

    if-eqz p2, :cond_3

    iget-object p0, p0, Lof/z1;->b:Lof/n2;

    iget-object p0, p0, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    const/4 p3, 0x1

    if-eqz p2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Llf/i0;

    invoke-virtual {v0}, Llf/i0;->getId()I

    move-result v0

    invoke-virtual {p1}, Llf/i0;->getId()I

    move-result v1

    if-ne v0, v1, :cond_1

    move v0, p3

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    :goto_1
    check-cast p2, Llf/i0;

    if-eqz p2, :cond_3

    iput-boolean p3, p2, Llf/i0;->l:Z

    :cond_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onItemRangeInserted(Landroidx/databinding/ObservableList;II)V
    .locals 24

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    iget v3, v0, Lof/z1;->a:I

    const/4 v4, 0x0

    iget-object v5, v0, Lof/z1;->b:Lof/n2;

    const/4 v6, 0x0

    const/4 v7, 0x1

    packed-switch v3, :pswitch_data_0

    move-object v1, v6

    goto/16 :goto_19

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "reorderCallback, onItemRangeInserted "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_f

    invoke-static/range {p1 .. p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/i0;

    iget-object v3, v5, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Llf/i0;

    invoke-virtual {v2}, Llf/i0;->getId()I

    move-result v10

    invoke-virtual {v9}, Llf/i0;->getId()I

    move-result v9

    if-ne v10, v9, :cond_2

    move v9, v7

    goto :goto_1

    :cond_2
    move v9, v4

    :goto_1
    if-eqz v9, :cond_1

    goto :goto_2

    :cond_3
    move-object v8, v6

    :goto_2
    check-cast v8, Llf/i0;

    if-eqz v8, :cond_0

    invoke-virtual {v8}, Llf/i0;->c()I

    move-result v3

    invoke-virtual {v5, v3}, Lof/n2;->q(I)Lkf/k;

    move-result-object v3

    if-nez v3, :cond_4

    invoke-virtual {v8}, Llf/i0;->c()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateChildrenPosition failed pageId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_4
    invoke-virtual {v8}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v9

    instance-of v10, v9, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v10, :cond_5

    invoke-virtual {v8}, Llf/i0;->d()I

    move-result v9

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v10

    if-ne v9, v10, :cond_6

    invoke-virtual {v8}, Llf/i0;->e()I

    move-result v9

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v10

    if-ne v9, v10, :cond_6

    invoke-virtual {v8}, Llf/i0;->c()I

    move-result v9

    invoke-virtual {v2}, Llf/i0;->c()I

    move-result v10

    if-eq v9, v10, :cond_7

    goto :goto_3

    :cond_5
    instance-of v9, v9, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v9, :cond_7

    invoke-virtual {v8}, Llf/i0;->d()I

    move-result v9

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v10

    if-ne v9, v10, :cond_6

    invoke-virtual {v8}, Llf/i0;->e()I

    move-result v9

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v10

    if-ne v9, v10, :cond_6

    invoke-virtual {v8}, Llf/i0;->getSpanX()I

    move-result v9

    invoke-virtual {v2}, Llf/i0;->getSpanX()I

    move-result v10

    if-ne v9, v10, :cond_6

    invoke-virtual {v8}, Llf/i0;->getSpanY()I

    move-result v9

    invoke-virtual {v2}, Llf/i0;->getSpanY()I

    move-result v10

    if-ne v9, v10, :cond_6

    invoke-virtual {v8}, Llf/i0;->c()I

    move-result v9

    invoke-virtual {v2}, Llf/i0;->c()I

    move-result v10

    if-eq v9, v10, :cond_7

    :cond_6
    :goto_3
    move v9, v7

    goto :goto_4

    :cond_7
    move v9, v4

    :goto_4
    if-eqz v9, :cond_b

    invoke-virtual {v8}, Llf/i0;->c()I

    move-result v3

    invoke-virtual {v5, v3}, Lof/n2;->q(I)Lkf/k;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v3, v3, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v8}, Llf/i0;->getId()I

    move-result v9

    invoke-virtual {v3, v9}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithId(I)Landroid/view/View;

    move-result-object v11

    if-eqz v11, :cond_0

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    instance-of v9, v2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v9, :cond_8

    invoke-virtual {v2}, Llf/i0;->getSpanX()I

    move-result v9

    invoke-virtual {v2}, Llf/i0;->getSpanY()I

    move-result v10

    move/from16 v17, v9

    move/from16 v18, v10

    goto :goto_5

    :cond_8
    move/from16 v17, v7

    move/from16 v18, v17

    :goto_5
    invoke-virtual {v11, v3}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    instance-of v9, v11, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v9, :cond_a

    move-object v9, v11

    check-cast v9, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getResizeResult()Lcom/honeyspace/ui/common/widget/ResizeResult;

    move-result-object v9

    if-eqz v9, :cond_9

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getScaleToResize()F

    move-result v9

    goto :goto_6

    :cond_9
    const/high16 v9, 0x3f800000    # 1.0f

    :goto_6
    iget v10, v3, Landroid/graphics/Rect;->top:I

    iget v12, v3, Landroid/graphics/Rect;->bottom:I

    int-to-float v13, v10

    sub-int/2addr v12, v10

    int-to-float v10, v12

    mul-float/2addr v10, v9

    add-float/2addr v10, v13

    float-to-int v10, v10

    iput v10, v3, Landroid/graphics/Rect;->bottom:I

    iget v10, v3, Landroid/graphics/Rect;->left:I

    iget v12, v3, Landroid/graphics/Rect;->right:I

    int-to-float v13, v10

    sub-int/2addr v12, v10

    int-to-float v10, v12

    mul-float/2addr v10, v9

    add-float/2addr v10, v13

    float-to-int v9, v10

    iput v9, v3, Landroid/graphics/Rect;->right:I

    :cond_a
    invoke-virtual {v11}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    const-string v10, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v9, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Landroid/view/ViewGroup;

    invoke-virtual {v9, v11, v3}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    invoke-virtual {v8}, Llf/i0;->c()I

    move-result v9

    invoke-virtual {v5, v9}, Lof/n2;->q(I)Lkf/k;

    move-result-object v9

    invoke-static {v9}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v9, v9, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v9, v11}, Lcom/honeyspace/ui/common/CellLayout;->removeView(Landroid/view/View;)V

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v9

    invoke-virtual {v8, v9}, Llf/i0;->g(I)V

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v9

    invoke-virtual {v8, v9}, Llf/i0;->h(I)V

    invoke-virtual {v2}, Llf/i0;->c()I

    move-result v9

    invoke-virtual {v8, v9}, Llf/i0;->f(I)V

    new-instance v9, Llf/l;

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerX()I

    move-result v12

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result v13

    invoke-virtual {v8}, Llf/i0;->d()I

    move-result v14

    invoke-virtual {v8}, Llf/i0;->e()I

    move-result v15

    invoke-virtual {v2}, Llf/i0;->c()I

    move-result v16

    iget-boolean v2, v2, Llf/i0;->i:Z

    move-object v10, v9

    move/from16 v19, v2

    invoke-direct/range {v10 .. v19}, Llf/l;-><init>(Landroid/view/View;IIIIIIIZ)V

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_b
    iget-object v3, v3, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v8}, Llf/i0;->getId()I

    move-result v8

    invoke-virtual {v3, v8}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithId(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_0

    instance-of v8, v3, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v8, :cond_0

    iget-boolean v2, v2, Llf/i0;->i:Z

    if-eqz v2, :cond_c

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->isRunningBounceAnimation()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/iconview/IconView;->startBounceAnimation(Z)V

    goto/16 :goto_0

    :cond_c
    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->stopBounceAnimation()V

    goto/16 :goto_0

    :cond_d
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/l;

    iget v2, v1, Llf/l;->f:I

    invoke-virtual {v5, v2}, Lof/n2;->q(I)Lkf/k;

    move-result-object v2

    if-nez v2, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "updateChildrenPosition failed updated pageId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v1, Llf/l;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_8

    :cond_e
    iget-object v6, v2, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iget-object v7, v1, Llf/l;->a:Landroid/view/View;

    iget v2, v1, Llf/l;->b:I

    int-to-float v8, v2

    iget v2, v1, Llf/l;->c:I

    int-to-float v9, v2

    iget v10, v1, Llf/l;->d:I

    iget v11, v1, Llf/l;->e:I

    iget v12, v1, Llf/l;->g:I

    iget v13, v1, Llf/l;->h:I

    iget-boolean v14, v1, Llf/l;->i:Z

    invoke-virtual/range {v6 .. v14}, Lcom/honeyspace/ui/common/CellLayout;->addViewToCellWithAnimation(Landroid/view/View;FFIIIIZ)V

    iget-object v1, v1, Llf/l;->a:Landroid/view/View;

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7

    :cond_f
    :goto_8
    return-void

    :pswitch_1
    if-eqz p1, :cond_14

    const-string v0, "draggedItemsCallback"

    invoke-static {v5, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static/range {p1 .. p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    iget-object v2, v5, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Llf/i0;

    invoke-virtual {v1}, Llf/i0;->getId()I

    move-result v9

    invoke-virtual {v8}, Llf/i0;->getId()I

    move-result v8

    if-ne v9, v8, :cond_12

    move v8, v7

    goto :goto_a

    :cond_12
    move v8, v4

    :goto_a
    if-eqz v8, :cond_11

    goto :goto_b

    :cond_13
    move-object v3, v6

    :goto_b
    check-cast v3, Llf/i0;

    if-eqz v3, :cond_10

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v2

    invoke-virtual {v3, v2}, Llf/i0;->g(I)V

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v2

    invoke-virtual {v3, v2}, Llf/i0;->h(I)V

    invoke-virtual {v1}, Llf/i0;->getSpanX()I

    move-result v2

    invoke-virtual {v3, v2}, Llf/i0;->setSpanX(I)V

    invoke-virtual {v1}, Llf/i0;->getSpanY()I

    move-result v2

    invoke-virtual {v3, v2}, Llf/i0;->setSpanY(I)V

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result v1

    invoke-virtual {v3, v1}, Llf/i0;->f(I)V

    goto :goto_9

    :cond_14
    return-void

    :pswitch_2
    iget-object v3, v5, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-boolean v8, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q1:Z

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "boostUpdateAppWidgetOptions start : "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v8, Ljava/util/LinkedHashSet;

    invoke-direct {v8}, Ljava/util/LinkedHashSet;-><init>()V

    iget-boolean v9, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q1:Z

    if-eqz v9, :cond_20

    if-eqz p1, :cond_20

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move v11, v4

    :goto_c
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_19

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v13, v11, 0x1

    if-ltz v11, :cond_18

    move-object v14, v12

    check-cast v14, Llf/i0;

    if-lt v11, v1, :cond_15

    move v14, v7

    goto :goto_d

    :cond_15
    move v14, v4

    :goto_d
    add-int v15, v1, v2

    if-ge v11, v15, :cond_16

    move v11, v7

    goto :goto_e

    :cond_16
    move v11, v4

    :goto_e
    and-int/2addr v11, v14

    if-eqz v11, :cond_17

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_17
    move v11, v13

    goto :goto_c

    :cond_18
    invoke-static {}, Luh/a;->k0()V

    throw v6

    :cond_19
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1a
    :goto_f
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    instance-of v12, v11, Llf/h0;

    if-eqz v12, :cond_1a

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_1b
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1c
    :goto_10
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_20

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Llf/h0;

    iget v11, v10, Llf/h0;->r:I

    invoke-virtual {v3, v11}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z(I)I

    move-result v11

    iget-object v12, v5, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v13

    invoke-interface {v13}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    if-eq v11, v13, :cond_1e

    iget-object v13, v5, Lof/n2;->y:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v13}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result v13

    if-eqz v13, :cond_1d

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v12

    invoke-interface {v12}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    add-int/2addr v12, v7

    if-ne v11, v12, :cond_1d

    goto :goto_11

    :cond_1d
    move v11, v4

    goto :goto_12

    :cond_1e
    :goto_11
    move v11, v7

    :goto_12
    if-eqz v11, :cond_1c

    iget v11, v10, Llf/h0;->r:I

    invoke-virtual {v5, v11}, Lof/n2;->q(I)Lkf/k;

    move-result-object v11

    if-eqz v11, :cond_1f

    iget-object v11, v11, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz v11, :cond_1f

    iget-object v12, v5, Lof/n2;->m:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget v13, v10, Llf/h0;->n:I

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    const-string v11, "cellLayout.context"

    invoke-static {v14, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v15, v10, Llf/h0;->p:I

    iget v11, v10, Llf/h0;->q:I

    new-instance v7, Landroid/graphics/Point;

    iget-object v6, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lgi/k;->j(Ljava/lang/Object;)V

    move-object/from16 v4, v16

    check-cast v4, Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v6, Landroid/graphics/Point;

    iget v6, v6, Landroid/graphics/Point;->y:I

    invoke-direct {v7, v4, v6}, Landroid/graphics/Point;-><init>(II)V

    sget-object v18, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v19, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x180

    const/16 v23, 0x0

    move/from16 v16, v11

    move-object/from16 v17, v7

    invoke-static/range {v12 .. v23}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->updateWidgetSizeRanges$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;ILandroid/content/Context;IILandroid/graphics/Point;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;Landroid/graphics/Point;ILjava/lang/Object;)V

    :cond_1f
    iget v4, v10, Llf/h0;->n:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto/16 :goto_10

    :cond_20
    const-string v4, "boostUpdateAppWidgetOptions end"

    invoke-static {v5, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q1:Z

    if-eqz p1, :cond_2e

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v6, 0x0

    :goto_13
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_25

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v9, v6, 0x1

    if-ltz v6, :cond_24

    move-object v10, v7

    check-cast v10, Llf/i0;

    if-lt v6, v1, :cond_21

    const/4 v10, 0x1

    goto :goto_14

    :cond_21
    const/4 v10, 0x0

    :goto_14
    add-int v11, v1, v2

    if-ge v6, v11, :cond_22

    const/4 v6, 0x1

    goto :goto_15

    :cond_22
    const/4 v6, 0x0

    :goto_15
    and-int/2addr v6, v10

    if-eqz v6, :cond_23

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    move v6, v9

    goto :goto_13

    :cond_24
    invoke-static {}, Luh/a;->k0()V

    const/4 v1, 0x0

    throw v1

    :cond_25
    const/4 v1, 0x0

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_26
    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/i0;

    iget-object v4, v5, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-virtual {v3}, Llf/i0;->a()Llf/i0;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    instance-of v4, v3, Llf/h0;

    sget-object v6, Lmm/n;->a:Lmm/n;

    iget-object v7, v5, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v9, v5, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const-string v10, ", "

    if-eqz v4, :cond_29

    check-cast v3, Llf/h0;

    iget v4, v3, Llf/h0;->n:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    iget v11, v3, Llf/h0;->r:I

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "bindWidget() item= "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v13, v3, Llf/h0;->o:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " , id="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v13, v3, Llf/h0;->m:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v5, v11}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v11, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v11, v9}, Lcom/honeyspace/common/utils/BnrUtils;->isFirstRestore(Landroid/content/Context;)Z

    move-result v9

    if-nez v9, :cond_27

    sget-object v9, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v9

    iget v11, v3, Llf/h0;->v:I

    if-ne v11, v9, :cond_27

    invoke-static {v3}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const-string v6, "bindWidget failed by firstRestore fail"

    invoke-virtual {v7, v6, v4}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B0(Ljava/lang/String;Ljava/util/List;)V

    iget v4, v3, Llf/h0;->r:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "bindWidget failed by firstRestore fail ="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_27
    iget v7, v3, Llf/h0;->r:I

    invoke-virtual {v5, v7}, Lof/n2;->q(I)Lkf/k;

    move-result-object v7

    if-eqz v7, :cond_28

    iget-object v12, v7, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz v12, :cond_28

    iget-object v11, v0, Lof/z1;->b:Lof/n2;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v16, 0x8

    move-object v13, v3

    invoke-static/range {v11 .. v16}, Lof/n2;->f(Lof/n2;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Llf/h0;Ljava/lang/Boolean;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;I)V

    goto :goto_17

    :cond_28
    move-object v6, v1

    :goto_17
    if-nez v6, :cond_26

    iget v4, v3, Llf/h0;->r:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "bindWidget failed by invalid pageId ="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_29
    instance-of v4, v3, Llf/g0;

    if-eqz v4, :cond_2c

    check-cast v3, Llf/g0;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v11, "onItemRangeInserted bindStackedWidget : "

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v11, v3, Llf/g0;->m:I

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v4, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v4, v9}, Lcom/honeyspace/common/utils/BnrUtils;->isFirstRestore(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_2a

    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v4

    iget v9, v3, Llf/g0;->v:I

    if-ne v9, v4, :cond_2a

    invoke-static {v3}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const-string v6, "bindStackedWidget failed by firstRestore fail"

    invoke-virtual {v7, v6, v4}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B0(Ljava/lang/String;Ljava/util/List;)V

    iget v4, v3, Llf/g0;->p:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "bindStackedWidget failed by firstRestore fail ="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_2a
    iget v4, v3, Llf/g0;->p:I

    invoke-virtual {v5, v4}, Lof/n2;->q(I)Lkf/k;

    move-result-object v4

    if-eqz v4, :cond_2b

    iget-object v4, v4, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz v4, :cond_2b

    invoke-virtual {v5, v3, v4}, Lof/n2;->d(Llf/g0;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V

    goto :goto_18

    :cond_2b
    move-object v6, v1

    :goto_18
    if-nez v6, :cond_26

    iget v4, v3, Llf/g0;->p:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "bindStackedWidget failed by invalid pageId ="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_2c
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "onItemRangeInserted bindItem "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {v5, v4}, Lof/n2;->q(I)Lkf/k;

    move-result-object v4

    if-eqz v4, :cond_2d

    iget-object v4, v4, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz v4, :cond_2d

    invoke-virtual {v5, v4, v3}, Lof/n2;->r(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Llf/i0;)V

    goto/16 :goto_16

    :cond_2d
    invoke-virtual {v3}, Llf/i0;->c()I

    move-result v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "bindItem failed by invalid pageId ="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_2e
    return-void

    :goto_19
    if-eqz p1, :cond_33

    invoke-static/range {p1 .. p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2f
    :goto_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/i0;

    iget-object v4, v5, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_30
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_32

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v8

    invoke-virtual {v7}, Llf/i0;->getId()I

    move-result v7

    if-ne v8, v7, :cond_31

    const/4 v7, 0x1

    goto :goto_1b

    :cond_31
    const/4 v7, 0x0

    :goto_1b
    if-eqz v7, :cond_30

    goto :goto_1c

    :cond_32
    move-object v6, v1

    :goto_1c
    check-cast v6, Llf/i0;

    if-eqz v6, :cond_2f

    const/4 v4, 0x0

    invoke-virtual {v0, v6, v4}, Lof/z1;->a(Llf/i0;Z)V

    invoke-virtual {v3}, Llf/i0;->d()I

    move-result v7

    invoke-virtual {v6, v7}, Llf/i0;->g(I)V

    invoke-virtual {v3}, Llf/i0;->e()I

    move-result v7

    invoke-virtual {v6, v7}, Llf/i0;->h(I)V

    invoke-virtual {v3}, Llf/i0;->getSpanX()I

    move-result v7

    invoke-virtual {v6, v7}, Llf/i0;->setSpanX(I)V

    invoke-virtual {v3}, Llf/i0;->getSpanY()I

    move-result v7

    invoke-virtual {v6, v7}, Llf/i0;->setSpanY(I)V

    invoke-virtual {v3}, Llf/i0;->c()I

    move-result v3

    invoke-virtual {v6, v3}, Llf/i0;->f(I)V

    const/4 v3, 0x1

    invoke-virtual {v0, v6, v3}, Lof/z1;->a(Llf/i0;Z)V

    goto :goto_1a

    :cond_33
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onItemRangeRemoved(Landroidx/databinding/ObservableList;II)V
    .locals 9

    iget p2, p0, Lof/z1;->a:I

    iget-object p0, p0, Lof/z1;->b:Lof/n2;

    packed-switch p2, :pswitch_data_0

    :pswitch_0
    return-void

    :pswitch_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "reorderCallback, onItemRangeRemoved "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :pswitch_2
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Llf/i0;

    invoke-virtual {p3}, Llf/i0;->getId()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lof/n2;->A:Ljava/util/ArrayList;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Llf/i0;

    invoke-virtual {v2}, Llf/i0;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :goto_2
    if-nez v1, :cond_1

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-static {p3}, Lnm/m;->C0(Ljava/lang/Iterable;)Ly0/b1;

    move-result-object p1

    invoke-virtual {p1}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Llf/i0;

    invoke-virtual {p2}, Llf/i0;->getId()I

    move-result p3

    invoke-virtual {p2}, Llf/i0;->c()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onItemRangeRemoved id = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", screen = "

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p2}, Llf/i0;->c()I

    move-result p3

    invoke-virtual {p0, p3}, Lof/n2;->q(I)Lkf/k;

    move-result-object p3

    const/4 v0, 0x0

    if-eqz p3, :cond_5

    iget-object p3, p3, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    move-object v2, p3

    goto :goto_4

    :cond_5
    move-object v2, v0

    :goto_4
    if-nez v2, :cond_6

    goto :goto_3

    :cond_6
    instance-of p3, p2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz p3, :cond_8

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result p3

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result v3

    invoke-virtual {p2}, Llf/i0;->getSpanX()I

    move-result v4

    invoke-virtual {p2}, Llf/i0;->getSpanY()I

    move-result v5

    invoke-virtual {v2, p3, v3}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_7

    sget-object v7, Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;->INSTANCE:Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;

    invoke-virtual {v7, v6}, Lcom/honeyspace/ui/common/animation/ItemRemoveAnimationCreator;->createItemRemoveAnimation(Landroid/view/View;)Landroid/view/animation/AnimationSet;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_7
    invoke-virtual {v2, p3, v3, v4, v5}, Lcom/honeyspace/ui/common/CellLayout;->removeItem(IIII)V

    goto :goto_5

    :cond_8
    iget-boolean p3, p2, Llf/i0;->l:Z

    if-eqz p3, :cond_9

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result p3

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result v3

    invoke-virtual {v2, p3, v3}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object p3

    instance-of p3, p3, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz p3, :cond_9

    new-instance p3, Landroid/animation/AnimatorSet;

    invoke-direct {p3}, Landroid/animation/AnimatorSet;-><init>()V

    new-instance v0, Lof/y1;

    const/4 v3, 0x1

    invoke-direct {v0, p0, v3}, Lof/y1;-><init>(Lof/n2;I)V

    invoke-virtual {p3, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lof/y1;

    invoke-direct {v0, p0, v1}, Lof/y1;-><init>(Lof/n2;I)V

    invoke-virtual {p3, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result v0

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result v3

    invoke-virtual {v2, v0, v3}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v0

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v0, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    new-instance v3, Lp8/t;

    const/16 v4, 0xd

    invoke-direct {v3, v2, p2, v4, p0}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getRemoveAnimation(Lum/a;)Landroid/animation/AnimatorSet;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {p3}, Landroid/animation/AnimatorSet;->start()V

    goto/16 :goto_3

    :cond_9
    invoke-virtual {p2}, Llf/i0;->d()I

    move-result v3

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xc

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/ui/common/CellLayout;->removeItem$default(Lcom/honeyspace/ui/common/CellLayout;IIIIILjava/lang/Object;)V

    :goto_5
    iget-object p3, p0, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p2

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p2

    invoke-virtual {p0, p2}, Lof/n2;->g(I)Lcom/honeyspace/sdk/Honey;

    move-result-object p2

    if-eqz p2, :cond_4

    const/4 p3, 0x2

    iget-object v2, p0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {v2, p2, v1, p3, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    goto/16 :goto_3

    :cond_a
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
