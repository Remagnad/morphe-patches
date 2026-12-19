.class public final Leb/i2;
.super Landroidx/databinding/ObservableList$OnListChangedCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Leb/m2;


# direct methods
.method public constructor <init>(Leb/m2;)V
    .locals 0

    iput-object p1, p0, Leb/i2;->a:Leb/m2;

    invoke-direct {p0}, Landroidx/databinding/ObservableList$OnListChangedCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChanged(Landroidx/databinding/ObservableList;)V
    .locals 0

    return-void
.end method

.method public final onItemRangeChanged(Landroidx/databinding/ObservableList;II)V
    .locals 0

    return-void
.end method

.method public final onItemRangeInserted(Landroidx/databinding/ObservableList;II)V
    .locals 12

    if-eqz p1, :cond_16

    invoke-static {p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iget-object p0, p0, Leb/i2;->a:Leb/m2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhb/c;

    iget-object v4, p0, Leb/m2;->q:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcb/n;

    invoke-virtual {v6}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    iget v8, v0, Lhb/c;->a:I

    if-ne v7, v8, :cond_2

    invoke-virtual {v6}, Lcb/n;->e()I

    move-result v6

    iget v7, v0, Lhb/c;->b:I

    if-eq v6, v7, :cond_2

    move v6, v2

    goto :goto_1

    :cond_2
    move v6, v3

    :goto_1
    if-eqz v6, :cond_1

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    :goto_2
    move-object v8, v5

    check-cast v8, Lcb/n;

    if-eqz v8, :cond_0

    invoke-virtual {v8}, Lcb/n;->e()I

    move-result v4

    iget v5, p0, Leb/m2;->v:I

    div-int v9, v4, v5

    iget v4, v0, Lhb/c;->b:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "update position "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " from: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v8}, Leb/m2;->n(Lcb/n;)Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v7

    if-eqz v7, :cond_0

    iget v4, v0, Lhb/c;->b:I

    invoke-virtual {v8, v4}, Lcb/n;->i(I)V

    iget-object v4, p0, Leb/m2;->h:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    if-eqz v4, :cond_0

    invoke-virtual {v8}, Lcb/n;->e()I

    move-result v6

    div-int v10, v6, v5

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-ne v9, v4, :cond_b

    iget-boolean v0, v0, Lhb/c;->d:Z

    if-nez v0, :cond_4

    goto/16 :goto_5

    :cond_4
    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v7, v11}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v0, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v7, v11}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    iget-object v0, p0, Leb/m2;->p:Ljava/util/ArrayList;

    if-eq v9, v10, :cond_a

    invoke-virtual {v8}, Lcb/n;->e()I

    move-result v4

    rem-int/2addr v4, v5

    if-ge v9, v10, :cond_5

    move v6, v1

    goto :goto_3

    :cond_5
    move v6, v2

    :goto_3
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbb/i;

    iget-object v0, v0, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {v0, v7}, Lcom/honeyspace/ui/common/CellLayout;->getRank(Landroid/view/View;)I

    move-result v0

    if-ne v6, v1, :cond_6

    add-int/lit8 v1, v5, -0x1

    if-ne v0, v1, :cond_6

    if-eqz v4, :cond_8

    :cond_6
    if-ne v6, v2, :cond_7

    if-nez v0, :cond_7

    add-int/lit8 v5, v5, -0x1

    if-ne v4, v5, :cond_7

    goto :goto_4

    :cond_7
    move v2, v3

    :cond_8
    :goto_4
    if-eqz v2, :cond_9

    new-instance v0, Leb/d2;

    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Leb/d2;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcb/n;IILandroid/graphics/Rect;)V

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_9
    invoke-virtual {p0, v7, v9, v10, v4}, Leb/m2;->q(Lcom/honeyspace/ui/common/iconview/IconView;III)V

    goto/16 :goto_0

    :cond_a
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbb/i;

    iget-object v0, v0, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {v0, v7}, Lcom/honeyspace/ui/common/CellLayout;->removeView(Landroid/view/View;)V

    new-instance v0, Leb/d2;

    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Leb/d2;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcb/n;IILandroid/graphics/Rect;)V

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_b
    :goto_5
    invoke-virtual {v8}, Lcb/n;->e()I

    move-result v0

    invoke-virtual {p0, v7, v9, v10, v0}, Leb/m2;->q(Lcom/honeyspace/ui/common/iconview/IconView;III)V

    goto/16 :goto_0

    :cond_c
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_d

    goto/16 :goto_b

    :cond_d
    iget-object p1, p0, Leb/m2;->l:Landroid/content/Context;

    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p1

    if-ne p1, v2, :cond_e

    move p1, v2

    goto :goto_6

    :cond_e
    move p1, v3

    :goto_6
    iget-object v0, p0, Leb/m2;->u:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->end()V

    :cond_f
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v4, 0xe6

    invoke-virtual {v0, v4, v5}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    iput-object v0, p0, Leb/m2;->u:Landroid/animation/AnimatorSet;

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_10
    :goto_7
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Leb/d2;

    iget-object v4, v0, Leb/d2;->a:Landroid/view/View;

    iget v5, v0, Leb/d2;->c:I

    iget v6, v0, Leb/d2;->d:I

    if-ge v5, v6, :cond_11

    move v5, v1

    goto :goto_8

    :cond_11
    move v5, v2

    :goto_8
    if-lez v5, :cond_12

    move v5, v2

    goto :goto_9

    :cond_12
    move v5, v3

    :goto_9
    xor-int/2addr v5, p1

    if-eqz v5, :cond_13

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v5

    neg-int v5, v5

    goto :goto_a

    :cond_13
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v5

    :goto_a
    int-to-float v5, v5

    new-array v6, v2, [Landroid/animation/PropertyValuesHolder;

    sget-object v7, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    new-array v8, v2, [F

    aput v5, v8, v3

    invoke-static {v7, v8}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v5

    aput-object v5, v6, v3

    invoke-static {v4, v6}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v5

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance v6, Ly0/h1;

    invoke-direct {v6, v4, p0, v0}, Ly0/h1;-><init>(Landroid/view/View;Leb/m2;Leb/d2;)V

    invoke-virtual {v5, v6}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object v0, p0, Leb/m2;->u:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_10

    invoke-virtual {v0, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_7

    :cond_14
    iget-object p1, p0, Leb/m2;->u:Landroid/animation/AnimatorSet;

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    :cond_15
    :goto_b
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Leb/d2;

    iget v1, p2, Leb/d2;->d:I

    iget-object p3, p2, Leb/d2;->b:Lcb/n;

    invoke-virtual {p3}, Lcb/n;->e()I

    move-result v2

    iget-object v3, p2, Leb/d2;->a:Landroid/view/View;

    iget-object p2, p2, Leb/d2;->e:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result p3

    int-to-float v4, p3

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result p2

    int-to-float v5, p2

    const/4 v6, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Leb/m2;->f(IILandroid/view/View;FFZ)V

    goto :goto_c

    :cond_16
    return-void
.end method

.method public final onItemRangeMoved(Landroidx/databinding/ObservableList;III)V
    .locals 0

    return-void
.end method

.method public final onItemRangeRemoved(Landroidx/databinding/ObservableList;II)V
    .locals 0

    return-void
.end method
