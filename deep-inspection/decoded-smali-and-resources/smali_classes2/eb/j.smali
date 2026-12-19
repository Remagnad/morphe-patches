.class public final Leb/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lhb/b;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/honeyspace/common/log/LogTag;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;I)V
    .locals 0

    iput p2, p0, Leb/j;->a:I

    iput-object p1, p0, Leb/j;->b:Lcom/honeyspace/common/log/LogTag;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcb/n;ZZ)V
    .locals 12

    iget v0, p0, Leb/j;->a:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    return-void

    :goto_0
    iget-object p0, p0, Leb/j;->b:Lcom/honeyspace/common/log/LogTag;

    check-cast p0, Leb/m2;

    invoke-virtual {p0}, Leb/m2;->r()V

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-virtual {p1}, Lcb/n;->e()I

    move-result v1

    invoke-virtual {p1}, Lcb/n;->g()Z

    move-result v2

    const/4 v3, 0x0

    iget-object v4, p0, Leb/m2;->e:Lhb/i0;

    invoke-virtual {v4, v1, v0, v2, v3}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v1, p0, Leb/m2;->q:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lcb/n;->e()I

    move-result p1

    iget v1, p0, Leb/m2;->v:I

    div-int/2addr p1, v1

    iget-object v2, p0, Leb/m2;->p:Ljava/util/ArrayList;

    invoke-static {v2}, Luh/a;->F(Ljava/util/List;)I

    move-result v3

    if-ge v3, p1, :cond_1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->notifyAddEmptyViewHolder(I)V

    :cond_1
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbb/i;

    iget-object v2, v2, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    iget-object v3, p0, Leb/m2;->s:Leb/r2;

    if-eqz v3, :cond_8

    instance-of v5, v0, Lcb/j;

    if-eqz v5, :cond_2

    move-object v5, v0

    check-cast v5, Lcb/j;

    invoke-virtual {v3, v5}, Leb/r2;->b(Lcb/j;)Landroid/view/View;

    move-result-object v3

    goto :goto_1

    :cond_2
    instance-of v5, v0, Lcb/k;

    if-eqz v5, :cond_3

    move-object v5, v0

    check-cast v5, Lcb/k;

    invoke-virtual {v3, v5}, Leb/r2;->c(Lcb/k;)Landroid/view/View;

    move-result-object v3

    goto :goto_1

    :cond_3
    instance-of v5, v0, Lcb/l;

    if-eqz v5, :cond_4

    move-object v5, v0

    check-cast v5, Lcb/l;

    invoke-virtual {v3, v5}, Leb/r2;->d(Lcb/l;)Landroid/view/View;

    move-result-object v3

    goto :goto_1

    :cond_4
    invoke-virtual {v3, v0}, Leb/r2;->a(Lcb/n;)Landroid/view/View;

    move-result-object v3

    :goto_1
    invoke-virtual {v0}, Lcb/n;->e()I

    move-result v5

    rem-int/2addr v5, v1

    if-eqz p2, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v6

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p2

    rem-int v7, v5, p2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p2

    div-int v8, v5, p2

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-virtual/range {v6 .. v11}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    :cond_5
    invoke-virtual {v2, v3, v5}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    invoke-virtual {v4}, Lhb/i0;->r0()Z

    move-result p2

    if-nez p2, :cond_6

    instance-of p2, v3, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    if-eqz p2, :cond_6

    check-cast v3, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    invoke-virtual {p0, v3, v0}, Leb/m2;->s(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Lcb/n;)V

    :cond_6
    invoke-virtual {v0}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p2

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object p2

    invoke-virtual {v0}, Lcb/n;->e()I

    move-result v0

    invoke-virtual {v4}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "addItem "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p3, :cond_7

    iget-object p0, p0, Leb/m2;->h:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    if-eqz p0, :cond_7

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->moveToPageImmediately(I)V

    :cond_7
    :goto_2
    return-void

    :cond_8
    const-string p0, "iconInflater"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Ljava/util/List;ZLum/a;)V
    .locals 7

    iget v0, p0, Leb/j;->a:I

    const-string v1, "items"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Leb/j;->b:Lcom/honeyspace/common/log/LogTag;

    check-cast p0, Leb/m2;

    iget-object v0, p0, Leb/m2;->t:Landroid/animation/AnimatorSet;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_1

    :cond_0
    move v0, v2

    :goto_1
    if-eqz v0, :cond_1

    iget-object v0, p0, Leb/m2;->t:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_1
    if-eqz p2, :cond_7

    new-instance p2, Landroid/animation/AnimatorSet;

    invoke-direct {p2}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcb/n;

    iget-object v3, p0, Leb/m2;->q:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcb/n;

    invoke-virtual {v5}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    invoke-virtual {v0}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    if-ne v5, v6, :cond_4

    move v5, v1

    goto :goto_3

    :cond_4
    move v5, v2

    :goto_3
    if-eqz v5, :cond_3

    goto :goto_4

    :cond_5
    const/4 v4, 0x0

    :goto_4
    check-cast v4, Lcb/n;

    if-eqz v4, :cond_2

    invoke-virtual {p0, v4}, Leb/m2;->n(Lcb/n;)Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v3, Li1/a;

    const/16 v4, 0xb

    invoke-direct {v3, v4, p0, v0}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getRemoveAnimation(Lum/a;)Landroid/animation/AnimatorSet;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_2

    :cond_6
    new-instance p1, Lm6/s;

    const/4 v0, 0x5

    invoke-direct {p1, v0, p0}, Lm6/s;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p1, Lr8/j;

    const/4 v0, 0x3

    invoke-direct {p1, v0, p0, p3}, Lr8/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p2}, Landroid/animation/AnimatorSet;->start()V

    iput-object p2, p0, Leb/m2;->t:Landroid/animation/AnimatorSet;

    goto :goto_5

    :cond_7
    invoke-interface {p3}, Lum/a;->invoke()Ljava/lang/Object;

    :goto_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
