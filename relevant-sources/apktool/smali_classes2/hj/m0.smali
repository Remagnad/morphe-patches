.class public final Lhj/m0;
.super Landroidx/recyclerview/widget/w0;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final h:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final i:Landroidx/lifecycle/MutableLiveData;

.field public final j:Lkotlinx/coroutines/flow/StateFlow;

.field public final k:Z

.field public final l:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final m:Ljava/util/ArrayList;

.field public final n:Ljava/lang/String;

.field public o:Lni/a;

.field public p:Z

.field public q:Lcom/honeyspace/sdk/Honey;

.field public r:Lum/c;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Landroidx/lifecycle/MutableLiveData;Lkotlinx/coroutines/flow/StateFlow;ZLcom/honeyspace/sdk/HoneySystemSource;Ljava/util/ArrayList;)V
    .locals 2

    const-string v0, "honeyPot"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconStyle"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemLayout"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lnb/a;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lnb/a;-><init>(I)V

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/w0;-><init>(Lnb/a;)V

    iput-object p1, p0, Lhj/m0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p2, p0, Lhj/m0;->i:Landroidx/lifecycle/MutableLiveData;

    iput-object p3, p0, Lhj/m0;->j:Lkotlinx/coroutines/flow/StateFlow;

    iput-boolean p4, p0, Lhj/m0;->k:Z

    iput-object p5, p0, Lhj/m0;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p6, p0, Lhj/m0;->m:Ljava/util/ArrayList;

    if-eqz p4, :cond_0

    const-string p1, "Panel"

    goto :goto_0

    :cond_0
    const-string p1, "Setting"

    :goto_0
    const-string p2, "AppsEdge"

    const-string p3, ".FavoriteAdapter"

    invoke-static {p2, p1, p3}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lhj/m0;->n:Ljava/lang/String;

    return-void
.end method

.method public static final c(Lhj/m0;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/view/View;)Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;
    .locals 7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;

    iget-object v0, p0, Lhj/m0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lhj/m0;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v3

    iget-object p0, p0, Lhj/m0;->i:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    move v4, p0

    move-object v0, v6

    move-object v2, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;ILandroid/view/View;)V

    return-object v6
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhj/m0;->n:Ljava/lang/String;

    return-object p0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 30

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p1

    check-cast v2, Lhj/j0;

    const-string v3, "holder"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onBindViewHolder : pos="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v4, v0, Lhj/m0;->j:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lni/b;

    iget v4, v4, Lni/b;->b:I

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v4, v0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v4, v4, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    iget-object v5, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v2, Lhj/j0;->i:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isDummy()Z

    move-result v7

    iget-object v8, v0, Lhj/m0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v7, :cond_0

    new-instance v0, Landroid/view/View;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v5}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v5, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_9

    :cond_0
    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isEmpty()Z

    move-result v7

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x1

    const-string v12, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    iget-object v13, v0, Lhj/m0;->i:Landroidx/lifecycle/MutableLiveData;

    const/4 v14, 0x2

    iget-boolean v15, v0, Lhj/m0;->k:Z

    if-eqz v7, :cond_5

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-static {v1, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-array v7, v14, [Ljava/lang/Object;

    sget-object v12, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v7, v6

    invoke-interface {v1, v13}, Lcom/honeyspace/sdk/source/entity/IconItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v12

    new-instance v14, Lhj/a;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v13, :cond_1

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v13

    goto :goto_0

    :cond_1
    move v13, v6

    :goto_0
    invoke-direct {v14, v8, v13, v15}, Lhj/a;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v12, v14}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    new-instance v8, Landroidx/lifecycle/MutableLiveData;

    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v8, v12}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v8}, Lcom/honeyspace/sdk/source/entity/IconItem;->setShowMinusButton(Landroidx/lifecycle/MutableLiveData;)V

    aput-object v1, v7, v11

    invoke-static {v7}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v20

    iget-object v7, v0, Lhj/m0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v17, 0x0

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v18

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v19

    const/16 v21, 0x1

    const/16 v22, 0x0

    move-object/from16 v16, v7

    invoke-static/range {v16 .. v22}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v1

    if-eqz v1, :cond_2

    iput-object v1, v2, Lhj/j0;->h:Lcom/honeyspace/sdk/Honey;

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v10

    :cond_2
    if-eqz v10, :cond_17

    if-eqz v15, :cond_3

    new-instance v1, Lhj/h0;

    invoke-direct {v1, v0, v6}, Lhj/h0;-><init>(Lhj/m0;I)V

    invoke-virtual {v10, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    iget-boolean v0, v0, Lhj/m0;->p:Z

    if-eqz v0, :cond_4

    iget-object v0, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_4
    iget-object v0, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    invoke-virtual {v10, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v5}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v5, v10, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_9

    :cond_5
    iget-object v7, v0, Lhj/m0;->m:Ljava/util/ArrayList;

    if-nez v7, :cond_6

    goto :goto_3

    :cond_6
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v6

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v17, v9, 0x1

    if-ltz v9, :cond_8

    check-cast v16, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual/range {v16 .. v16}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v11

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    if-ne v11, v6, :cond_7

    invoke-virtual {v7, v9, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_7
    move/from16 v9, v17

    const/4 v6, 0x0

    const/4 v11, 0x1

    goto :goto_2

    :cond_8
    invoke-static {}, Luh/a;->k0()V

    throw v10

    :cond_9
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3
    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getType()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    const/4 v8, 0x1

    goto :goto_4

    :cond_a
    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    :goto_4
    const/16 v9, 0xe

    if-eqz v8, :cond_13

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getType()Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v11}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-static {v6, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-array v7, v14, [Ljava/lang/Object;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x0

    aput-object v8, v7, v11

    invoke-virtual {v6, v13}, Lcom/honeyspace/sdk/source/entity/AppItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    const/4 v8, 0x1

    aput-object v6, v7, v8

    invoke-static {v7}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v24

    iget-object v7, v0, Lhj/m0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v21, 0x0

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v23

    const/16 v25, 0x1

    const/16 v26, 0x0

    move-object/from16 v20, v7

    invoke-static/range {v20 .. v26}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v7

    if-eqz v7, :cond_e

    iput-object v7, v2, Lhj/j0;->h:Lcom/honeyspace/sdk/Honey;

    invoke-interface {v7}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_e

    sget-object v8, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v8, v6, v7}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V

    :cond_b
    :goto_5
    move-object v10, v7

    goto :goto_7

    :cond_c
    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    const-string v8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem"

    invoke-static {v6, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    new-array v8, v14, [Ljava/lang/Object;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x0

    aput-object v7, v8, v11

    invoke-virtual {v6, v13}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    if-nez v15, :cond_d

    new-instance v7, Lhj/l0;

    invoke-direct {v7, v6, v0, v10}, Lhj/l0;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lhj/m0;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x1

    invoke-static {v10, v7, v11, v10}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_d
    const/4 v11, 0x1

    :goto_6
    aput-object v6, v8, v11

    invoke-static {v8}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v24

    iget-object v7, v0, Lhj/m0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v21, 0x0

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getId()I

    move-result v23

    const/16 v25, 0x1

    const/16 v26, 0x0

    move-object/from16 v20, v7

    invoke-static/range {v20 .. v26}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v7

    if-eqz v7, :cond_e

    iput-object v7, v2, Lhj/j0;->h:Lcom/honeyspace/sdk/Honey;

    invoke-interface {v7}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_e

    if-eqz v15, :cond_b

    iget-object v8, v2, Lhj/j0;->e:Landroid/view/View;

    invoke-static {v8}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v20

    const/16 v21, 0x0

    const/16 v22, 0x0

    new-instance v8, Lhj/k0;

    invoke-direct {v8, v6, v0, v7, v10}, Lhj/k0;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lhj/m0;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/16 v24, 0x3

    const/16 v25, 0x0

    move-object/from16 v23, v8

    invoke-static/range {v20 .. v25}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_5

    :cond_e
    :goto_7
    if-eqz v10, :cond_17

    invoke-virtual {v4, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setPosition(I)V

    invoke-virtual {v10, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v1, Lhj/h0;

    const/4 v6, 0x1

    invoke-direct {v1, v0, v6}, Lhj/h0;-><init>(Lhj/m0;I)V

    invoke-virtual {v10, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lhj/i0;

    const/4 v6, 0x0

    invoke-direct {v1, v0, v2, v6}, Lhj/i0;-><init>(Lhj/m0;Lhj/j0;I)V

    invoke-virtual {v10, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    if-nez v15, :cond_f

    move-object v1, v10

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    new-instance v6, Lp8/t;

    invoke-direct {v6, v0, v1, v9, v4}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v6}, Lcom/honeyspace/ui/common/iconview/IconView;->setMinusButtonCallback(Lum/a;)V

    :cond_f
    invoke-virtual {v5}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v5, v10, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v1, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_8

    :cond_10
    const/4 v3, 0x0

    iget-object v1, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_8
    invoke-virtual {v10, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v0, Lhj/m0;->r:Lum/c;

    if-eqz v0, :cond_11

    invoke-interface {v0, v4}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v15, :cond_12

    goto/16 :goto_9

    :cond_12
    new-instance v1, Ls2/a0;

    const/16 v2, 0xa

    invoke-direct {v1, v2, v0}, Ls2/a0;-><init>(ILjava/lang/Object;)V

    invoke-static {v10, v1}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    goto/16 :goto_9

    :cond_13
    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_17

    iget-object v6, v0, Lhj/m0;->r:Lum/c;

    if-eqz v6, :cond_14

    invoke-interface {v6, v4}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    const-string v8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v6, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/sdk/source/entity/FolderItem;

    new-array v8, v14, [Ljava/lang/Object;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x0

    aput-object v7, v8, v11

    invoke-virtual {v6, v13}, Lcom/honeyspace/sdk/source/entity/FolderItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    sget-object v22, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    new-instance v7, Landroidx/datastore/preferences/protobuf/g;

    invoke-direct {v7, v14}, Landroidx/datastore/preferences/protobuf/g;-><init>(I)V

    const/16 v24, 0x6

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x70

    const/16 v29, 0x0

    new-instance v11, Lcom/honeyspace/sdk/source/entity/FolderOption;

    move-object/from16 v20, v11

    move-object/from16 v21, v6

    move-object/from16 v23, v7

    invoke-direct/range {v20 .. v29}, Lcom/honeyspace/sdk/source/entity/FolderOption;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZILkotlin/jvm/internal/f;)V

    const/4 v7, 0x1

    aput-object v11, v8, v7

    invoke-static {v8}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v24

    iget-object v7, v0, Lhj/m0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v21, 0x0

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->EDGE_FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v23

    const/16 v25, 0x1

    const/16 v26, 0x0

    move-object/from16 v20, v7

    invoke-static/range {v20 .. v26}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v6

    if-eqz v6, :cond_15

    iput-object v6, v2, Lhj/j0;->h:Lcom/honeyspace/sdk/Honey;

    move-object v7, v6

    check-cast v7, Lyi/i;

    iget-object v8, v0, Lhj/m0;->o:Lni/a;

    invoke-virtual {v7}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v10

    iput-object v8, v10, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->X0:Lni/a;

    invoke-virtual {v7}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v7

    iput-boolean v15, v7, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    iget-object v7, v7, Lhb/i0;->f0:Landroidx/lifecycle/MutableLiveData;

    xor-int/lit8 v8, v15, 0x1

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-interface {v6}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v10

    :cond_15
    if-eqz v10, :cond_17

    invoke-virtual {v4, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setPosition(I)V

    invoke-virtual {v10, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v1, Lhj/h0;

    invoke-direct {v1, v0, v14}, Lhj/h0;-><init>(Lhj/m0;I)V

    invoke-virtual {v10, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lhj/i0;

    const/4 v6, 0x1

    invoke-direct {v1, v0, v2, v6}, Lhj/i0;-><init>(Lhj/m0;Lhj/j0;I)V

    invoke-virtual {v10, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    if-nez v15, :cond_16

    move-object v1, v10

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    new-instance v2, Lp8/t;

    invoke-direct {v2, v0, v1, v9, v4}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/iconview/IconView;->setMinusButtonCallback(Lum/a;)V

    :cond_16
    invoke-virtual {v5}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v5, v10, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_17
    :goto_9
    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 0

    const-string p2, "parent"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "onCreateViewHolder"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lhj/m0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const p1, 0x7f0d001f

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    new-instance p1, Lhj/j0;

    const-string p2, "view"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, p0}, Lhj/j0;-><init>(Landroid/view/View;)V

    return-object p1
.end method

.method public final onViewRecycled(Landroidx/recyclerview/widget/t2;)V
    .locals 6

    check-cast p1, Lhj/j0;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/k1;->onViewRecycled(Landroidx/recyclerview/widget/t2;)V

    iget-object v0, p1, Lhj/j0;->i:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onViewRecycled : item="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p1, Lhj/j0;->h:Lcom/honeyspace/sdk/Honey;

    if-eqz p1, :cond_4

    instance-of v0, p1, Lyi/i;

    const/4 v1, 0x0

    const/4 v3, 0x2

    iget-object v4, p0, Lhj/m0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v0, :cond_3

    invoke-virtual {v4, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->contains(Lcom/honeyspace/sdk/Honey;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, p1

    check-cast v0, Lyi/i;

    invoke-virtual {v0}, Leb/o0;->p()Leb/w2;

    move-result-object v5

    invoke-virtual {v5}, Leb/w2;->i()Z

    move-result v5

    if-eqz v5, :cond_2

    iput-object p1, p0, Lhj/m0;->q:Lcom/honeyspace/sdk/Honey;

    new-instance v1, Lpf/e0;

    invoke-direct {v1, v3, p0, p1}, Lpf/e0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, v0, Lyi/i;->A:Lum/a;

    goto :goto_1

    :cond_2
    invoke-static {v4, p1, v1, v3, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v4, p1, v1, v3, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    :cond_4
    :goto_1
    return-void
.end method
