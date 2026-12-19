.class public final Lnb/f;
.super Landroidx/recyclerview/widget/w0;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final h:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final i:Landroidx/lifecycle/MutableLiveData;

.field public final j:Lkotlinx/coroutines/flow/StateFlow;

.field public final k:Landroidx/lifecycle/LiveData;

.field public final l:Lnb/h;

.field public final m:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final n:Ljava/lang/String;

.field public final o:Ljava/util/ArrayList;

.field public p:I

.field public final q:Lmm/j;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Landroidx/lifecycle/MutableLiveData;Lkotlinx/coroutines/flow/MutableStateFlow;Landroidx/lifecycle/MutableLiveData;Lnb/h;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 2

    const-string v0, "honeyPot"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconStyle"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemWidth"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "isLoading"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "action"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lnb/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lnb/a;-><init>(I)V

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/w0;-><init>(Lnb/a;)V

    iput-object p1, p0, Lnb/f;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p2, p0, Lnb/f;->i:Landroidx/lifecycle/MutableLiveData;

    iput-object p3, p0, Lnb/f;->j:Lkotlinx/coroutines/flow/StateFlow;

    iput-object p4, p0, Lnb/f;->k:Landroidx/lifecycle/LiveData;

    iput-object p5, p0, Lnb/f;->l:Lnb/h;

    iput-object p6, p0, Lnb/f;->m:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string p1, "HistoryAdapter"

    iput-object p1, p0, Lnb/f;->n:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lnb/f;->o:Ljava/util/ArrayList;

    const/4 p1, 0x2

    iput p1, p0, Lnb/f;->p:I

    new-instance p1, Lr9/b;

    const/16 p2, 0x11

    invoke-direct {p1, p2, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lnb/f;->q:Lmm/j;

    return-void
.end method


# virtual methods
.method public final getItemCount()I
    .locals 1

    iget-object v0, p0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v0, v0, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget p0, p0, Lnb/f;->p:I

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lnb/f;->n:Ljava/lang/String;

    return-object p0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 19

    move-object/from16 v6, p0

    move-object/from16 v0, p1

    check-cast v0, Lnb/b;

    const-string v1, "holder"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v6, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v1, v1, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    move/from16 v3, p2

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Llb/a;

    iget-object v1, v7, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    iput-object v1, v0, Lnb/b;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v4, 0x0

    iget-object v5, v6, Lnb/f;->i:Landroidx/lifecycle/MutableLiveData;

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v2, :cond_1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-array v8, v8, [Ljava/lang/Object;

    sget-object v11, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v9

    invoke-virtual {v2, v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    aput-object v1, v8, v10

    invoke-static {v8}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    iget-object v1, v0, Lnb/b;->h:Lcom/honeyspace/sdk/Honey;

    if-eqz v1, :cond_0

    new-instance v5, Lcom/honeyspace/sdk/HoneyData;

    const/4 v13, -0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x8

    const/16 v18, 0x0

    move-object v12, v5

    invoke-direct/range {v12 .. v18}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v5}, Lcom/honeyspace/sdk/Honey;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    :cond_0
    iget-object v0, v0, Lnb/b;->h:Lcom/honeyspace/sdk/Honey;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    sget-object v1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V

    goto :goto_0

    :cond_1
    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    new-array v8, v8, [Ljava/lang/Object;

    sget-object v11, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v9

    invoke-virtual {v2, v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    aput-object v1, v8, v10

    invoke-static {v8}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    iget-object v1, v0, Lnb/b;->h:Lcom/honeyspace/sdk/Honey;

    if-eqz v1, :cond_2

    new-instance v5, Lcom/honeyspace/sdk/HoneyData;

    const/4 v13, -0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x8

    const/16 v18, 0x0

    move-object v12, v5

    invoke-direct/range {v12 .. v18}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v5}, Lcom/honeyspace/sdk/Honey;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    :cond_2
    iget-object v0, v0, Lnb/b;->h:Lcom/honeyspace/sdk/Honey;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lnb/e;

    invoke-direct {v14, v2, v6, v4}, Lnb/e;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lnb/f;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    move-object v4, v0

    :cond_3
    move-object v8, v4

    if-eqz v8, :cond_4

    move-object v11, v8

    check-cast v11, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v11, v10}, Lcom/honeyspace/ui/common/iconview/IconView;->setTaskbarIcon(Z)V

    new-instance v12, Lcom/honeyspace/search/plugin/honeyboard/a;

    const/4 v5, 0x5

    move-object v0, v12

    move-object/from16 v1, p0

    move-object v2, v8

    move/from16 v3, p2

    move-object v4, v7

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/search/plugin/honeyboard/a;-><init>(Lcom/honeyspace/common/log/LogTag;Landroid/view/View;ILjava/lang/Object;I)V

    invoke-virtual {v8, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/b;

    invoke-direct {v0, v6, v8, v7, v10}, Lcom/honeyspace/ui/common/quickoption/b;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v8, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {v11, v9}, Landroid/view/View;->setFocusable(Z)V

    :cond_4
    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 44

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "parent"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lnb/f;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    const v4, 0x7f0d0082

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v1, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v5

    new-instance v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object v9, v8

    new-instance v10, Landroidx/lifecycle/MutableLiveData;

    move-object v11, v10

    const/4 v13, 0x0

    invoke-direct {v10, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v10, Landroidx/lifecycle/MutableLiveData;

    move-object v12, v10

    invoke-direct {v10, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v10, Landroidx/lifecycle/MutableLiveData;

    move-object v14, v10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-direct {v10, v15}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v15, 0x0

    new-instance v10, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v16, v10

    new-instance v13, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object/from16 v26, v13

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v25, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x7fff

    const/16 v43, 0x0

    const/16 v34, 0x0

    invoke-direct/range {v26 .. v43}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    invoke-direct {v10, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    new-instance v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-object/from16 v23, v10

    invoke-static {v5}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object v5

    const-string v13, "semOf(0)"

    invoke-static {v5, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, ""

    invoke-direct {v10, v13, v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    const/16 v24, 0x0

    const/16 v26, 0x0

    const v27, 0x1dfa8

    const/16 v28, 0x0

    const/4 v10, -0x1

    const/4 v13, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v9 .. v28}, Lcom/honeyspace/sdk/source/entity/AppItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILkotlin/jvm/internal/f;)V

    const/4 v9, 0x1

    aput-object v8, v7, v9

    invoke-static {v7}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v7

    const/4 v8, -0x1

    invoke-virtual {v2, v4, v6, v8, v7}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lnb/c;

    invoke-direct {v9, v3, v2, v0, v5}, Lnb/c;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/Honey;Lnb/f;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    new-instance v1, Lnb/b;

    const-string v4, "view"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v3}, Lnb/b;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Lnb/b;->q(Lcom/honeyspace/sdk/Honey;)V

    iget-object v0, v0, Lnb/f;->o:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v1
.end method
