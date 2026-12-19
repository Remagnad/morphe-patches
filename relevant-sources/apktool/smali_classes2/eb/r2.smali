.class public final Leb/r2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lhb/i0;

.field public final h:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final i:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final j:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final k:Ljava/lang/String;

.field public final l:Lfb/e;

.field public final m:Lfb/g;

.field public final n:Leb/s2;

.field public final o:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lhb/i0;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lz4/a;Leb/a2;Landroid/view/View;Leb/c2;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parentHoney"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Leb/r2;->e:Lhb/i0;

    iput-object p3, p0, Leb/r2;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p4, p0, Leb/r2;->i:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object p5, p0, Leb/r2;->j:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string p4, "OpenFolderIconInflater"

    iput-object p4, p0, Leb/r2;->k:Ljava/lang/String;

    new-instance p4, Leb/s2;

    invoke-direct {p4, p8, p2}, Leb/s2;-><init>(Landroid/view/View;Lhb/i0;)V

    iput-object p4, p0, Leb/r2;->n:Leb/s2;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object p3

    invoke-interface {p3}, Lcom/honeyspace/sdk/Honey;->getType()Ljava/lang/String;

    move-result-object p3

    sget-object p4, Lcom/honeyspace/sdk/HoneyType;->OVERLAY_APPS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    iput-boolean p3, p0, Leb/r2;->o:Z

    invoke-virtual {p2}, Lhb/i0;->r0()Z

    move-result p3

    if-eqz p3, :cond_0

    new-instance p3, Lt5/e;

    invoke-direct {p3, p1}, Lt5/e;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Leb/r2;->l:Lfb/e;

    new-instance p3, Lfb/b;

    invoke-direct {p3, p1, p2}, Lfb/b;-><init>(Landroid/content/Context;Lhb/i0;)V

    iput-object p3, p0, Leb/r2;->m:Lfb/g;

    goto :goto_0

    :cond_0
    new-instance p1, Lfb/c;

    new-instance p3, Lz4/a;

    const/4 p4, 0x3

    invoke-direct {p3, p4, p0}, Lz4/a;-><init>(ILjava/lang/Object;)V

    invoke-direct {p1, p2, p6, p3}, Lfb/c;-><init>(Lhb/i0;Lz4/a;Lz4/a;)V

    iput-object p1, p0, Leb/r2;->l:Lfb/e;

    new-instance p1, Lfb/d;

    invoke-direct {p1, p2, p7, p9}, Lfb/d;-><init>(Lhb/i0;Leb/a2;Leb/c2;)V

    iput-object p1, p0, Leb/r2;->m:Lfb/g;

    :goto_0
    return-void
.end method


# virtual methods
.method public final a(Lcb/n;)Landroid/view/View;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    iget-object v3, v0, Leb/r2;->e:Lhb/i0;

    iget-object v4, v3, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    const/16 v22, 0x0

    if-eqz v4, :cond_0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x7fff

    const/16 v21, 0x0

    invoke-static/range {v4 .. v21}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object/from16 v4, v22

    :goto_0
    invoke-direct {v2, v4}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Lcb/n;->f()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual/range {p1 .. p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5, v2}, Lcom/honeyspace/sdk/source/entity/IconItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    iget-object v2, v3, Lhb/i0;->e0:Landroidx/lifecycle/MutableLiveData;

    invoke-interface {v5, v2}, Lcom/honeyspace/sdk/source/entity/IconItem;->setMultiSelectMode(Landroidx/lifecycle/MutableLiveData;)V

    iget-object v2, v3, Lhb/i0;->f0:Landroidx/lifecycle/MutableLiveData;

    invoke-interface {v5, v2}, Lcom/honeyspace/sdk/source/entity/IconItem;->setShowMinusButton(Landroidx/lifecycle/MutableLiveData;)V

    const/4 v7, 0x1

    aput-object v5, v4, v7

    invoke-static {v4}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v12

    iget-object v8, v0, Leb/r2;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v9, 0x0

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v11

    const/4 v13, 0x1

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-interface {v4}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v4

    iget-boolean v5, v0, Leb/r2;->o:Z

    if-eqz v5, :cond_1

    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual/range {p1 .. p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v5, v8}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isPromisedState(Lcom/honeyspace/sdk/source/entity/IconState;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4, v6}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setEnabled(Z)V

    :cond_1
    new-instance v5, Lv1/d;

    const/16 v6, 0xf

    invoke-direct {v5, v6, v0, v1}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3}, Lhb/i0;->r0()Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v3}, Lhb/i0;->O0()Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v3, Landroidx/picker/widget/f;

    invoke-direct {v3, v7, v0, v1}, Landroidx/picker/widget/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_2
    new-instance v3, Lt9/i;

    const/4 v5, 0x3

    invoke-direct {v3, v5, v0, v1}, Lt9/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    instance-of v2, v4, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v2, :cond_3

    move-object/from16 v22, v4

    check-cast v22, Lcom/honeyspace/ui/common/iconview/IconView;

    :cond_3
    move-object/from16 v2, v22

    if-nez v2, :cond_4

    goto :goto_1

    :cond_4
    new-instance v3, Lp8/t;

    const/16 v5, 0x8

    invoke-direct {v3, v0, v4, v5, v1}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->setMinusButtonCallback(Lum/a;)V

    :cond_5
    :goto_1
    iget-object v2, v0, Leb/r2;->n:Leb/s2;

    invoke-virtual {v4, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    invoke-virtual/range {p1 .. p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "inflateAndAddAppIcon "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ".getType()"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v4

    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "HoneyIcon is null..."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b(Lcb/j;)Landroid/view/View;
    .locals 4

    iget-object v0, p1, Lcb/j;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "inflateAndAddAppIcon "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ".getType()"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Leb/r2;->a(Lcb/n;)Landroid/view/View;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V

    return-object p0
.end method

.method public final c(Lcb/k;)Landroid/view/View;
    .locals 8

    iget-object v0, p1, Lcb/k;->e:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "inflateAndAddAppIcon "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ".getType()"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Leb/r2;->a(Lcb/n;)Landroid/view/View;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    invoke-virtual {v1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Leb/p2;

    const/4 v1, 0x0

    invoke-direct {v5, p1, v0, p0, v1}, Leb/p2;-><init>(Lcb/k;Landroid/view/View;Leb/r2;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v0
.end method

.method public final d(Lcb/l;)Landroid/view/View;
    .locals 8

    invoke-virtual {p0, p1}, Leb/r2;->a(Lcb/n;)Landroid/view/View;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    invoke-virtual {v1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Leb/q2;

    const/4 v1, 0x0

    invoke-direct {v5, p1, p0, v0, v1}, Leb/q2;-><init>(Lcb/l;Leb/r2;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v0
.end method

.method public final e(Landroid/view/View;Lcb/n;)V
    .locals 4

    invoke-virtual {p2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-virtual {p2}, Lcb/n;->e()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "clicked "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " rank: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Leb/r2;->e:Lhb/i0;

    invoke-virtual {v0}, Lhb/i0;->e0()Z

    move-result v0

    iget-object v1, p0, Leb/r2;->l:Lfb/e;

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    instance-of v2, v0, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v2, :cond_0

    new-instance v0, Leb/b2;

    const/4 v2, 0x1

    invoke-direct {v0, v2, p0}, Leb/b2;-><init>(ILjava/lang/Object;)V

    invoke-interface {v1, p1, p2, v0}, Lfb/e;->d(Landroid/view/View;Lcb/n;Leb/b2;)V

    goto :goto_0

    :cond_0
    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v0, :cond_1

    new-instance v0, Lla/f;

    const/4 v2, 0x2

    invoke-direct {v0, v2, p0, p1}, Lla/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, p1, p2, v0}, Lfb/e;->c(Landroid/view/View;Lcb/n;Lla/f;)V

    goto :goto_0

    :cond_1
    invoke-interface {v1, p1, p2}, Lfb/e;->a(Landroid/view/View;Lcb/n;)V

    :goto_0
    return-void

    :cond_2
    invoke-interface {v1, p1, p2}, Lfb/e;->a(Landroid/view/View;Lcb/n;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Leb/r2;->k:Ljava/lang/String;

    return-object p0
.end method
