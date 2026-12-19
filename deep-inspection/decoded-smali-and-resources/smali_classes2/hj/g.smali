.class public final Lhj/g;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhj/z;


# direct methods
.method public synthetic constructor <init>(Lhj/z;I)V
    .locals 0

    iput p2, p0, Lhj/g;->e:I

    iput-object p1, p0, Lhj/g;->h:Lhj/z;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V
    .locals 2

    iget v0, p0, Lhj/g;->e:I

    iget-object p0, p0, Lhj/g;->h:Lhj/z;

    const-string v1, "item"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lhj/z;->y:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->x(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    :cond_0
    iget-boolean v0, p0, Lhj/z;->z:Z

    if-eqz v0, :cond_1

    iget-object p0, p0, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u(Ljava/util/List;)V

    :cond_1
    return-void

    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lhj/z;->A:Z

    if-eqz v0, :cond_2

    iget-object p0, p0, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u(Ljava/util/List;)V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lhj/g;->e:I

    iget-object v2, p0, Lhj/g;->h:Lhj/z;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_a

    :pswitch_0
    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {p0, p1}, Lhj/g;->a(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    return-object v0

    :pswitch_1
    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {p0, p1}, Lhj/g;->a(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    return-object v0

    :pswitch_2
    check-cast p1, Landroid/view/View;

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_8

    iget-object v0, v2, Lhj/z;->u:Lhj/m0;

    if-eqz v0, :cond_7

    iget-object v0, v0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v0, v0, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    const-string v5, "favoriteAdapter.currentList"

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v5}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getType()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    move v7, v3

    goto :goto_1

    :cond_2
    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    :goto_1
    if-eqz v7, :cond_3

    invoke-virtual {v5}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-static {v5, v6}, Lpi/h;->b(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/IconItem;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_3

    :cond_3
    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    invoke-virtual {v2, v5}, Lhj/z;->f(I)Lyi/i;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v5, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcb/n;

    invoke-virtual {v6}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-static {v6, v7}, Lpi/h;->b(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/IconItem;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v5, v3

    goto :goto_2

    :cond_5
    move v5, v4

    :goto_2
    if-eqz v5, :cond_1

    :goto_3
    move v0, v3

    goto :goto_4

    :cond_6
    move v0, v4

    :goto_4
    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setAdded(Z)V

    goto :goto_5

    :cond_7
    const-string p0, "favoriteAdapter"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    :goto_5
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    const-string v5, "dragOperator"

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    const-string v6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    iget-object v6, v2, Lhj/z;->p:Lhj/c0;

    if-eqz v6, :cond_a

    iget-object v5, v2, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v0, :cond_9

    move v7, v3

    goto :goto_6

    :cond_9
    move v7, v4

    :goto_6
    iget-object v5, v5, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->o:Lli/a;

    invoke-virtual {v5, v0, v7}, Lli/a;->a(Lcom/honeyspace/sdk/source/entity/ComponentKey;Z)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Lhj/c0;->j(Landroid/view/View;Landroid/content/ClipData;)V

    goto :goto_7

    :cond_a
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_b
    iget-object v0, v2, Lhj/z;->p:Lhj/c0;

    if-eqz v0, :cond_f

    iget-object v5, v2, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v5, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->o:Lli/a;

    invoke-virtual {v5, v1, v4}, Lli/a;->a(Lcom/honeyspace/sdk/source/entity/ComponentKey;Z)Landroid/content/ClipData;

    move-result-object v5

    invoke-virtual {v0, p1, v5}, Lhj/c0;->j(Landroid/view/View;Landroid/content/ClipData;)V

    :goto_7
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result p0

    if-nez p0, :cond_10

    iget-object p0, v2, Lhj/z;->q:Lhj/o0;

    if-eqz p0, :cond_e

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v0, :cond_c

    move-object v1, p1

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    :cond_c
    if-eqz v1, :cond_d

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_8

    :cond_d
    move v3, v4

    :goto_8
    invoke-virtual {p0, v3}, Lcom/honeyspace/common/ui/LongLongClickOperator;->setLongLongClickEnable(Z)V

    goto :goto_9

    :cond_e
    const-string p0, "panelContainerDragOperator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_f
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_10
    :goto_9
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :goto_a
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    sget p1, Lhj/z;->G:I

    invoke-virtual {v2, p0}, Lhj/z;->i(I)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
