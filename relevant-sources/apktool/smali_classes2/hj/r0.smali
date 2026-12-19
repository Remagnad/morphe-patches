.class public final Lhj/r0;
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

.field public final m:Ljava/lang/String;

.field public n:Lni/a;

.field public o:Lum/c;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Landroidx/lifecycle/MutableLiveData;Lkotlinx/coroutines/flow/StateFlow;ZLcom/honeyspace/sdk/HoneySystemSource;)V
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

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lnb/a;-><init>(I)V

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/w0;-><init>(Lnb/a;)V

    iput-object p1, p0, Lhj/r0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p2, p0, Lhj/r0;->i:Landroidx/lifecycle/MutableLiveData;

    iput-object p3, p0, Lhj/r0;->j:Lkotlinx/coroutines/flow/StateFlow;

    iput-boolean p4, p0, Lhj/r0;->k:Z

    iput-object p5, p0, Lhj/r0;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string p1, "AppsEdge.RecentAdapter"

    iput-object p1, p0, Lhj/r0;->m:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhj/r0;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p1

    check-cast v2, Lhj/p0;

    const-string v3, "holder"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onBindViewHolder : pos="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v4, v0, Lhj/r0;->j:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lni/b;

    iget v5, v5, Lni/b;->b:I

    const/4 v6, -0x1

    invoke-direct {v3, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v5, v0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v5, v5, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    iget-object v5, v2, Lhj/p0;->i:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getType()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const v8, 0x3e99999a    # 0.3f

    const/4 v9, 0x0

    const/4 v10, 0x1

    iget-object v11, v0, Lhj/r0;->i:Landroidx/lifecycle/MutableLiveData;

    const/4 v12, 0x0

    const/4 v13, 0x2

    iget-boolean v14, v0, Lhj/r0;->k:Z

    iget-object v15, v2, Lhj/p0;->e:Landroid/view/View;

    if-eqz v5, :cond_1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    const-string v7, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem"

    invoke-static {v5, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    new-array v7, v13, [Ljava/lang/Object;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v7, v12

    invoke-virtual {v5, v11}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    aput-object v5, v7, v10

    invoke-static {v7}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v20

    iget-object v6, v0, Lhj/r0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v17, 0x0

    sget-object v7, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x0

    const/16 v21, 0x5

    const/16 v22, 0x0

    move-object/from16 v16, v6

    invoke-static/range {v16 .. v22}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v6

    if-eqz v6, :cond_3

    iput-object v6, v2, Lhj/p0;->h:Lcom/honeyspace/sdk/Honey;

    invoke-interface {v6}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_3

    if-eqz v14, :cond_0

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    move v7, v8

    :goto_0
    invoke-virtual {v6, v7}, Landroid/view/View;->setAlpha(F)V

    invoke-static {v15}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    new-instance v7, Lhj/q0;

    invoke-direct {v7, v5, v0, v9}, Lhj/q0;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lhj/r0;Lkotlin/coroutines/Continuation;)V

    const/16 v20, 0x3

    const/16 v21, 0x0

    move-object/from16 v19, v7

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    :cond_1
    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-array v6, v13, [Ljava/lang/Object;

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v12

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7, v11}, Lcom/honeyspace/sdk/source/entity/IconItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    aput-object v7, v6, v10

    invoke-static {v6}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v20

    iget-object v6, v0, Lhj/r0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v17, 0x0

    sget-object v7, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x0

    const/16 v21, 0x5

    const/16 v22, 0x0

    move-object/from16 v16, v6

    invoke-static/range {v16 .. v22}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v6

    if-eqz v6, :cond_3

    iput-object v6, v2, Lhj/p0;->h:Lcom/honeyspace/sdk/Honey;

    invoke-interface {v6}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_3

    sget-object v7, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v7, v5, v6}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V

    if-eqz v14, :cond_2

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    move v7, v8

    :goto_1
    invoke-virtual {v6, v7}, Landroid/view/View;->setAlpha(F)V

    :goto_2
    move-object v9, v6

    :cond_3
    if-eqz v9, :cond_5

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lni/b;

    iget v4, v4, Lni/b;->b:I

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-virtual {v9, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    if-eqz v14, :cond_4

    new-instance v4, Le2/a;

    const/16 v5, 0x1b

    invoke-direct {v4, v5, v0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v9, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Lt9/i;

    const/16 v5, 0x8

    invoke-direct {v4, v5, v0, v2}, Lt9/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v9, v4}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_4
    invoke-static {v15}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeAllViews(Landroid/view/View;)V

    invoke-static {v15, v9, v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v0, Lhj/r0;->o:Lum/c;

    if-eqz v0, :cond_5

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 1

    const-string v0, "parent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onCreateViewHolder : viewType="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lhj/r0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const p1, 0x7f0d001f

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    new-instance p1, Lhj/p0;

    const-string p2, "view"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, p0}, Lhj/p0;-><init>(Landroid/view/View;)V

    return-object p1
.end method

.method public final onViewRecycled(Landroidx/recyclerview/widget/t2;)V
    .locals 4

    check-cast p1, Lhj/p0;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lhj/p0;->i:Landroid/widget/FrameLayout;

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

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/k1;->onViewRecycled(Landroidx/recyclerview/widget/t2;)V

    iget-object p1, p1, Lhj/p0;->h:Lcom/honeyspace/sdk/Honey;

    if-eqz p1, :cond_1

    const/4 v0, 0x2

    iget-object p0, p0, Lhj/r0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    :cond_1
    return-void
.end method
