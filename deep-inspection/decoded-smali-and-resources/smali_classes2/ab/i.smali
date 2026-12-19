.class public final Lab/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldb/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final h:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public final i:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final j:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

.field public final k:Landroid/content/Context;

.field public final l:Lcom/honeyspace/ui/common/model/AppItemCreator;

.field public final m:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final n:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

.field public final o:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final p:Lkotlinx/coroutines/CoroutineScope;

.field public final q:Lcom/honeyspace/ui/common/model/StkOperator;

.field public final r:Lcom/honeyspace/sdk/database/DataSanitizer;

.field public final s:Lcom/honeyspace/sdk/source/AppTimerDataSource;

.field public final t:Ljava/lang/String;

.field public final u:Lkotlinx/coroutines/flow/Flow;

.field public v:Ljava/util/List;

.field public w:Ljava/util/List;

.field public final x:Lkotlinx/coroutines/flow/Flow;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/sdk/source/BadgeDataSource;Landroid/content/Context;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/ui/common/model/HiddenEventOperator;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/sdk/database/DataSanitizer;Lcom/honeyspace/sdk/source/AppTimerDataSource;)V
    .locals 16
    .param p6    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            "Lcom/honeyspace/sdk/source/HoneySpacePackageSource;",
            "Lcom/honeyspace/sdk/source/BadgeDataSource;",
            "Landroid/content/Context;",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            "Lcom/honeyspace/ui/common/model/HiddenEventOperator<",
            "Lcb/j;",
            ">;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/honeyspace/ui/common/model/StkOperator;",
            "Lcom/honeyspace/sdk/database/DataSanitizer;",
            "Lcom/honeyspace/sdk/source/AppTimerDataSource;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move-object/from16 v10, p12

    move-object/from16 v11, p13

    move-object/from16 v12, p14

    move-object/from16 v13, p15

    const-string v14, "honeySystemSource"

    invoke-static {v1, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "spaceInfo"

    invoke-static {v2, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "honeyDataSource"

    invoke-static {v3, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "honeySpacePackageSource"

    invoke-static {v4, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "badgeDataSource"

    move-object/from16 v15, p5

    invoke-static {v15, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "context"

    invoke-static {v5, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "appItemCreator"

    invoke-static {v6, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "shortcutDataSource"

    invoke-static {v7, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "hiddenEventOperator"

    invoke-static {v8, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "ioDispatcher"

    invoke-static {v9, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "defaultDispatcher"

    move-object/from16 v15, p11

    invoke-static {v15, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "scope"

    invoke-static {v10, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "stkOperator"

    invoke-static {v11, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "dataSanitizer"

    invoke-static {v12, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "appTimerDataSource"

    invoke-static {v13, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lab/i;->e:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v2, v0, Lab/i;->h:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v3, v0, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v4, v0, Lab/i;->j:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iput-object v5, v0, Lab/i;->k:Landroid/content/Context;

    iput-object v6, v0, Lab/i;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iput-object v7, v0, Lab/i;->m:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v8, v0, Lab/i;->n:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    iput-object v9, v0, Lab/i;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v10, v0, Lab/i;->p:Lkotlinx/coroutines/CoroutineScope;

    iput-object v11, v0, Lab/i;->q:Lcom/honeyspace/ui/common/model/StkOperator;

    iput-object v12, v0, Lab/i;->r:Lcom/honeyspace/sdk/database/DataSanitizer;

    iput-object v13, v0, Lab/i;->s:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    const-string v2, "FolderRepositoryImpl"

    iput-object v2, v0, Lab/i;->t:Ljava/lang/String;

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PackageSource;->getPackageUpdateEvent()Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    iput-object v1, v0, Lab/i;->u:Lkotlinx/coroutines/flow/Flow;

    sget-object v1, Lnm/o;->e:Lnm/o;

    iput-object v1, v0, Lab/i;->v:Ljava/util/List;

    iput-object v1, v0, Lab/i;->w:Ljava/util/List;

    invoke-interface/range {p5 .. p5}, Lcom/honeyspace/sdk/source/BadgeDataSource;->getCounter()Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    iput-object v1, v0, Lab/i;->x:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method

.method public static final h(Lab/i;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Lab/d;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lab/d;

    iget v3, v2, Lab/d;->l:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lab/d;->l:I

    goto :goto_0

    :cond_0
    new-instance v2, Lab/d;

    invoke-direct {v2, v0, v1}, Lab/d;-><init>(Lab/i;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v13, v2

    iget-object v1, v13, Lab/d;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v3, v13, Lab/d;->l:I

    const/4 v15, 0x1

    if-eqz v3, :cond_2

    if-ne v3, v15, :cond_1

    iget-object v0, v13, Lab/d;->i:Ljava/util/List;

    iget-object v2, v13, Lab/d;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v3, v13, Lab/d;->e:Lab/i;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v4, v1

    move-object v1, v2

    move-object v2, v0

    move v0, v15

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v4, v0, Lab/i;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const-string v5, "folder"

    iget-object v6, v0, Lab/i;->v:Ljava/util/List;

    iget-object v7, v0, Lab/i;->w:Ljava/util/List;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/16 v14, 0x170

    iput-object v0, v13, Lab/d;->e:Lab/i;

    move-object/from16 v1, p1

    iput-object v1, v13, Lab/d;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v3, p2

    iput-object v3, v13, Lab/d;->i:Ljava/util/List;

    iput v15, v13, Lab/d;->l:I

    const/16 v16, 0x0

    move-object/from16 v3, p1

    move v0, v15

    move-object/from16 v15, v16

    invoke-static/range {v3 .. v15}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lum/c;ZZZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_3

    goto :goto_3

    :cond_3
    move-object/from16 v2, p2

    move-object v4, v3

    move-object/from16 v3, p0

    :goto_1
    check-cast v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    sget-object v5, Lmm/n;->a:Lmm/n;

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    sget-object v6, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isPromisedState(I)Z

    move-result v6

    if-eqz v6, :cond_5

    iget-object v6, v3, Lab/i;->v:Ljava/util/List;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    sget-object v6, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v7

    invoke-virtual {v1, v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    iget-object v3, v3, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_5
    new-instance v3, Lcb/j;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v1

    invoke-direct {v3, v1, v4, v0}, Lcb/j;-><init>(ILcom/honeyspace/sdk/source/entity/AppItem;Z)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    move-object v2, v5

    :goto_3
    return-object v2
.end method

.method public static final i(Lab/i;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Lab/e;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lab/e;

    iget v1, v0, Lab/e;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lab/e;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Lab/e;

    invoke-direct {v0, p0, p3}, Lab/e;-><init>(Lab/i;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v7, v0

    iget-object p3, v7, Lab/e;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v7, Lab/e;->l:I

    const/4 v8, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v8, :cond_1

    iget-object p2, v7, Lab/e;->i:Ljava/util/List;

    iget-object p1, v7, Lab/e;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object p0, v7, Lab/e;->e:Lab/i;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, p0, Lab/i;->k:Landroid/content/Context;

    iget-object v3, p0, Lab/i;->m:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v4, p0, Lab/i;->s:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object p3, p0, Lab/i;->e:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p3}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v5

    new-instance v6, La2/c;

    const/16 p3, 0x12

    invoke-direct {v6, p3, p0, p1}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object p0, v7, Lab/e;->e:Lab/i;

    iput-object p1, v7, Lab/e;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object p2, v7, Lab/e;->i:Ljava/util/List;

    iput v8, v7, Lab/e;->l:I

    move-object v1, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/sdk/source/PackageSource;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    check-cast p3, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-nez p3, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isValid()Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance p0, Lcb/k;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result p1

    invoke-direct {p0, p1, p3, v8}, Lcb/k;-><init>(ILcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    iget-object p0, p0, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string p2, "invalid shortcut in folder"

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    :goto_2
    return-object v0
.end method

.method public static final j(Lab/i;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-nez v2, :cond_0

    const-string v0, "pair apps intent is null in folder"

    invoke-interface {v3, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v2

    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v5

    if-ne v2, v5, :cond_1

    goto :goto_0

    :cond_1
    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v19

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    move-object v14, v2

    invoke-direct {v2, v4}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-object v5, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x1efe

    const/16 v21, 0x0

    invoke-direct/range {v5 .. v21}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->isValid()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    iget-object v5, v0, Lab/i;->e:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v5}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v8

    invoke-static {v7, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    :goto_2
    check-cast v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->isSuspended()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    iget-object v5, v0, Lab/i;->s:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    invoke-interface {v5, v6}, Lcom/honeyspace/sdk/source/AppTimerDataSource;->getIconState(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    new-instance v0, Lcb/l;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v1

    const/4 v3, 0x1

    invoke-direct {v0, v2, v1, v3}, Lcb/l;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;IZ)V

    move-object/from16 v1, p2

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    const-string v0, "invalid pair apps in folder"

    invoke-interface {v3, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public static final k(Lab/i;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz v2, :cond_4

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    move v2, v5

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    if-ne v2, v5, :cond_1

    move v4, v5

    :cond_1
    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v20, v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    new-instance v2, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-object v6, v2

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v7

    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    move-object v8, v4

    new-instance v9, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v0, v0, Lab/i;->k:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v10

    invoke-direct {v9, v0, v10}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-direct {v4, v9}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    move-object v9, v0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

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

    sget-object v0, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v21

    const/16 v22, 0x0

    const v23, 0x9ff8

    const/16 v24, 0x0

    invoke-direct/range {v6 .. v24}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcb/m;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v1

    invoke-direct {v0, v1, v2, v5}, Lcb/m;-><init>(ILcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V

    move-object/from16 v1, p2

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    const-string v0, "invalid shortcut in folder"

    invoke-interface {v3, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    :goto_1
    const-string v0, "shortcut intent is null or empty in folder"

    invoke-interface {v3, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    :goto_2
    return-void
.end method


# virtual methods
.method public final a(ILjava/util/ArrayList;)V
    .locals 1

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcb/n;

    invoke-virtual {p0, v0, p1}, Lab/i;->b(Lcb/n;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final b(Lcb/n;I)V
    .locals 3

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    iget-object p0, p0, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcb/n;->e()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-virtual {v0, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2, p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    invoke-virtual {v2, v1}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    :cond_1
    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p2

    instance-of p2, p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->toStringWithoutUserInfo()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setComponent(Ljava/lang/String;)V

    :cond_2
    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void
.end method

.method public final c(Lcb/n;Ljava/lang/String;)V
    .locals 6

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    iget-object v1, p0, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, Lab/i;->h:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lab/i;->q:Lcom/honeyspace/ui/common/model/StkOperator;

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/model/StkOperator;->isStk(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3, p1, v0}, Lcom/honeyspace/ui/common/model/StkOperator;->backupStkPosition(Lcom/honeyspace/sdk/HoneyType;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_1
    const-string p1, "(folder) "

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object p1

    sget-object p2, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne p1, p2, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result p1

    iget-object v0, p0, Lab/i;->p:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lab/g;

    const/4 p2, 0x0

    invoke-direct {v3, p1, p0, p2}, Lab/g;-><init>(ILab/i;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    return-void
.end method

.method public final d(ILjava/lang/String;)V
    .locals 7

    const-string v0, "title"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lab/i;->p:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lab/i;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lab/h;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, p2, v0}, Lab/h;-><init>(Lab/i;ILjava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final e()I
    .locals 0

    iget-object p0, p0, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result p0

    return p0
.end method

.method public final f(III)V
    .locals 10

    iget-object v0, p0, Lab/i;->p:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lab/i;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v9, Lab/f;

    const/4 v8, 0x0

    move-object v3, v9

    move-object v4, p0

    move v5, p1

    move v6, p2

    move v7, p3

    invoke-direct/range {v3 .. v8}, Lab/f;-><init>(Lab/i;IIILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final g(Lcb/n;I)V
    .locals 36

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "item"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v2, v1, Lcb/j;

    const/4 v3, 0x0

    iget-object v4, v0, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz v2, :cond_2

    move-object v2, v1

    check-cast v2, Lcb/j;

    invoke-virtual {v2}, Lcb/j;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcb/j;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->toStringWithoutUserInfo()Ljava/lang/String;

    move-result-object v11

    invoke-virtual/range {p1 .. p1}, Lcb/n;->e()I

    move-result v23

    sget-object v27, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v2}, Lcb/j;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v18

    invoke-virtual {v2}, Lcb/j;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v1

    invoke-interface {v4, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v1

    move-object v13, v1

    goto :goto_0

    :cond_0
    move-object v13, v3

    :goto_0
    invoke-virtual {v2}, Lcb/j;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :goto_1
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v19

    new-instance v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v6, v1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const v34, 0x7cee7ac

    const/16 v35, 0x0

    move/from16 v28, p2

    invoke-direct/range {v6 .. v35}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    goto/16 :goto_3

    :cond_2
    instance-of v2, v1, Lcb/m;

    if-eqz v2, :cond_4

    move-object v2, v1

    check-cast v2, Lcb/m;

    invoke-virtual {v2}, Lcb/m;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getId()I

    move-result v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcb/m;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2}, Lcb/m;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_3

    sget-object v6, Lcom/honeyspace/ui/common/util/BitmapUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/BitmapUtils;

    invoke-virtual {v6, v5}, Lcom/honeyspace/ui/common/util/BitmapUtils;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v5

    move-object v13, v5

    goto :goto_2

    :cond_3
    move-object v13, v3

    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcb/n;->e()I

    move-result v23

    invoke-virtual {v2}, Lcb/m;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->toString()Ljava/lang/String;

    move-result-object v10

    sget-object v27, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v2}, Lcb/m;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v18

    new-instance v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v6, v1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const v34, 0x7cef7b0

    const/16 v35, 0x0

    move/from16 v28, p2

    invoke-direct/range {v6 .. v35}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    goto/16 :goto_3

    :cond_4
    instance-of v2, v1, Lcb/k;

    if-eqz v2, :cond_5

    move-object v2, v1

    check-cast v2, Lcb/k;

    invoke-virtual {v2}, Lcb/k;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getId()I

    move-result v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcb/k;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcb/n;->e()I

    move-result v23

    invoke-virtual {v2}, Lcb/k;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->toString()Ljava/lang/String;

    move-result-object v10

    sget-object v27, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v2}, Lcb/k;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v18

    new-instance v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v6, v1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const v34, 0x7cef7f0

    const/16 v35, 0x0

    move/from16 v28, p2

    invoke-direct/range {v6 .. v35}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    goto :goto_3

    :cond_5
    instance-of v2, v1, Lcb/l;

    if-eqz v2, :cond_7

    move-object v2, v1

    check-cast v2, Lcb/l;

    invoke-virtual {v2}, Lcb/l;->j()Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getId()I

    move-result v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcb/l;->j()Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcb/n;->e()I

    move-result v23

    invoke-virtual {v2}, Lcb/l;->j()Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->toString()Ljava/lang/String;

    move-result-object v10

    sget-object v27, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    new-instance v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v6, v1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const v34, 0x7cefff0

    const/16 v35, 0x0

    move/from16 v28, p2

    invoke-direct/range {v6 .. v35}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    :goto_3
    invoke-interface {v4, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v2

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v2, v4, :cond_6

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v1

    iget-object v4, v0, Lab/i;->p:Lkotlinx/coroutines/CoroutineScope;

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lab/g;

    invoke-direct {v7, v1, v0, v3}, Lab/g;-><init>(ILab/i;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_6
    return-void

    :cond_7
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0
.end method

.method public final get(I)Lkotlinx/coroutines/flow/Flow;
    .locals 2

    new-instance v0, Lab/b;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lab/b;-><init>(ILab/i;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    new-instance p1, Lab/c;

    invoke-direct {p1, v1}, Lab/c;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->catch(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method

.method public final getPackageUpdateEvent()Lkotlinx/coroutines/flow/Flow;
    .locals 0

    iget-object p0, p0, Lab/i;->u:Lkotlinx/coroutines/flow/Flow;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lab/i;->t:Ljava/lang/String;

    return-object p0
.end method
