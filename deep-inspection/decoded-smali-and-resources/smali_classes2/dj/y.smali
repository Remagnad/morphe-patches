.class public final Ldj/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lfj/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:[Ljava/lang/String;

.field public final B:Z

.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

.field public final i:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

.field public final j:Lti/w;

.field public final k:Lui/b;

.field public final l:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

.field public final m:Lti/b0;

.field public final n:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final o:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final p:Lcom/honeyspace/ui/common/model/AppItemCreator;

.field public final q:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

.field public final r:Lkotlinx/coroutines/CoroutineScope;

.field public final s:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final t:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final u:Lgi/l;

.field public final v:Ljava/lang/String;

.field public final w:Lkotlinx/coroutines/flow/Flow;

.field public final x:[Ljava/lang/String;

.field public final y:[Ljava/lang/String;

.field public final z:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/source/RecentTaskDataSource;Lti/w;Lui/b;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;Lti/b0;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lgi/l;)V
    .locals 16
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    const-string v0, "context"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemDataCreator"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentTaskDataSource"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dbHelper"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemDao"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemFactory"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "oldDatabaseMigration"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItemCreator"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageSource"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "logger"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v0, p0

    iput-object v1, v0, Ldj/y;->e:Landroid/content/Context;

    iput-object v2, v0, Ldj/y;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iput-object v3, v0, Ldj/y;->i:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    iput-object v4, v0, Ldj/y;->j:Lti/w;

    iput-object v5, v0, Ldj/y;->k:Lui/b;

    iput-object v6, v0, Ldj/y;->l:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    iput-object v7, v0, Ldj/y;->m:Lti/b0;

    iput-object v8, v0, Ldj/y;->n:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v9, v0, Ldj/y;->o:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v10, v0, Ldj/y;->p:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iput-object v11, v0, Ldj/y;->q:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iput-object v12, v0, Ldj/y;->r:Lkotlinx/coroutines/CoroutineScope;

    iput-object v13, v0, Ldj/y;->s:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v14, v0, Ldj/y;->t:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v15, v0, Ldj/y;->u:Lgi/l;

    const-string v2, "AppsEdge.Repository"

    iput-object v2, v0, Ldj/y;->v:Ljava/lang/String;

    invoke-interface/range {p8 .. p8}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PackageSource;->getPackageUpdateEvent()Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    iput-object v2, v0, Ldj/y;->w:Lkotlinx/coroutines/flow/Flow;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f03000e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    const-string v3, "context.resources.getStr\u2026array.recent_block_array)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Ldj/y;->x:[Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f030007

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    const-string v3, "context.resources.getStr\u2026cated_package_array\n    )"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Ldj/y;->y:[Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f030003

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    const-string v2, "context.resources.getStr\u2026ged_component_array\n    )"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Ldj/y;->z:[Ljava/lang/String;

    sget-boolean v1, Lpi/g;->a:Z

    sget-boolean v1, Lpi/g;->a:Z

    if-eqz v1, :cond_0

    sget-object v1, Lti/g0;->h:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v1, Lti/g0;->g:[Ljava/lang/String;

    :goto_0
    iput-object v1, v0, Ldj/y;->A:[Ljava/lang/String;

    sget-object v1, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiSplit()Z

    move-result v1

    iput-boolean v1, v0, Ldj/y;->B:Z

    return-void
.end method

.method public static final a(Ldj/y;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Ldj/o;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ldj/o;

    iget v3, v2, Ldj/o;->t:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ldj/o;->t:I

    goto :goto_0

    :cond_0
    new-instance v2, Ldj/o;

    invoke-direct {v2, v0, v1}, Ldj/o;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Ldj/o;->r:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Ldj/o;->t:I

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    packed-switch v4, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget v0, v2, Ldj/o;->q:I

    iget v4, v2, Ldj/o;->p:I

    iget-object v5, v2, Ldj/o;->l:Ljava/lang/Object;

    check-cast v5, [Ljava/lang/String;

    iget-object v9, v2, Ldj/o;->k:Ljava/util/List;

    iget-object v10, v2, Ldj/o;->j:Ljava/util/List;

    iget-object v11, v2, Ldj/o;->i:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    iget-object v12, v2, Ldj/o;->h:Ljava/util/List;

    iget-object v13, v2, Ldj/o;->e:Ldj/y;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v15, v10

    move-object v14, v11

    move-object/from16 v23, v13

    move-object v13, v12

    move-object/from16 v12, v23

    goto/16 :goto_17

    :pswitch_1
    iget-object v0, v2, Ldj/o;->m:Ljava/lang/Object;

    check-cast v0, Ljava/util/Iterator;

    iget-object v4, v2, Ldj/o;->l:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, v2, Ldj/o;->k:Ljava/util/List;

    iget-object v9, v2, Ldj/o;->j:Ljava/util/List;

    iget-object v10, v2, Ldj/o;->i:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v2, Ldj/o;->h:Ljava/util/List;

    iget-object v12, v2, Ldj/o;->e:Ldj/y;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v15, v10

    move-object v14, v11

    move-object v13, v12

    goto/16 :goto_15

    :pswitch_2
    iget v0, v2, Ldj/o;->q:I

    iget v4, v2, Ldj/o;->p:I

    iget-object v9, v2, Ldj/o;->n:Ljava/lang/Object;

    check-cast v9, [Ljava/lang/String;

    iget-object v10, v2, Ldj/o;->m:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v2, Ldj/o;->l:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    iget-object v12, v2, Ldj/o;->k:Ljava/util/List;

    iget-object v13, v2, Ldj/o;->j:Ljava/util/List;

    iget-object v14, v2, Ldj/o;->i:Ljava/lang/Object;

    check-cast v14, Ljava/util/List;

    iget-object v15, v2, Ldj/o;->h:Ljava/util/List;

    iget-object v5, v2, Ldj/o;->e:Ldj/y;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/16 v18, 0x4

    move-object/from16 v23, v15

    move-object v15, v10

    move-object/from16 v10, v23

    move-object/from16 v24, v14

    move-object v14, v11

    move-object/from16 v11, v24

    move-object/from16 v25, v13

    move-object v13, v12

    move-object/from16 v12, v25

    goto/16 :goto_13

    :pswitch_3
    iget-object v0, v2, Ldj/o;->o:Lcom/honeyspace/ui/common/util/GroupTask;

    iget-object v4, v2, Ldj/o;->n:Ljava/lang/Object;

    check-cast v4, Ljava/util/Iterator;

    iget-object v5, v2, Ldj/o;->m:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v9, v2, Ldj/o;->l:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v2, Ldj/o;->k:Ljava/util/List;

    iget-object v11, v2, Ldj/o;->j:Ljava/util/List;

    iget-object v12, v2, Ldj/o;->i:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    iget-object v13, v2, Ldj/o;->h:Ljava/util/List;

    iget-object v14, v2, Ldj/o;->e:Ldj/y;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v23, v1

    move-object v1, v0

    move-object v0, v13

    move-object/from16 v13, v23

    goto/16 :goto_10

    :pswitch_4
    iget v0, v2, Ldj/o;->p:I

    iget-object v4, v2, Ldj/o;->i:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, v2, Ldj/o;->h:Ljava/util/List;

    iget-object v9, v2, Ldj/o;->e:Ldj/y;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_5
    iget v0, v2, Ldj/o;->p:I

    iget-object v4, v2, Ldj/o;->i:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/ui/common/util/GroupTask$Companion;

    iget-object v5, v2, Ldj/o;->h:Ljava/util/List;

    iget-object v9, v2, Ldj/o;->e:Ldj/y;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v23, v1

    move v1, v0

    move-object v0, v9

    move-object/from16 v9, v23

    goto :goto_4

    :pswitch_6
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object v1, Lki/a;->f:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v4, v0, Ldj/y;->o:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v4, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v7, :cond_2

    move v1, v7

    goto :goto_2

    :cond_2
    :goto_1
    move v1, v8

    :goto_2
    if-eqz v1, :cond_3

    const/16 v1, 0x8

    goto :goto_3

    :cond_3
    const/16 v1, 0xc

    :goto_3
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    sget-object v5, Lcom/honeyspace/ui/common/util/GroupTask;->Companion:Lcom/honeyspace/ui/common/util/GroupTask$Companion;

    iput-object v0, v2, Ldj/o;->e:Ldj/y;

    iput-object v4, v2, Ldj/o;->h:Ljava/util/List;

    iput-object v5, v2, Ldj/o;->i:Ljava/lang/Object;

    iput v1, v2, Ldj/o;->p:I

    iput v7, v2, Ldj/o;->t:I

    iget-object v9, v0, Ldj/y;->i:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    invoke-static {v9, v8, v2, v7, v6}, Lcom/honeyspace/sdk/source/RecentTaskDataSource$DefaultImpls;->getRecentTaskData$default(Lcom/honeyspace/sdk/source/RecentTaskDataSource;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_4

    goto/16 :goto_1e

    :cond_4
    move-object/from16 v23, v5

    move-object v5, v4

    move-object/from16 v4, v23

    :goto_4
    check-cast v9, Ljava/util/List;

    iget-object v10, v0, Ldj/y;->e:Landroid/content/Context;

    invoke-virtual {v4, v9, v10}, Lcom/honeyspace/ui/common/util/GroupTask$Companion;->convertTaskList(Ljava/util/List;Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    iput-object v0, v2, Ldj/o;->e:Ldj/y;

    iput-object v5, v2, Ldj/o;->h:Ljava/util/List;

    iput-object v4, v2, Ldj/o;->i:Ljava/lang/Object;

    iput v1, v2, Ldj/o;->p:I

    const/4 v9, 0x2

    iput v9, v2, Ldj/o;->t:I

    iget-object v9, v0, Ldj/y;->j:Lti/w;

    iget-object v9, v9, Lti/w;->e:Lui/b;

    check-cast v9, Lui/h;

    invoke-virtual {v9, v2}, Lui/h;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_5

    goto/16 :goto_1e

    :cond_5
    move-object/from16 v23, v9

    move-object v9, v0

    move v0, v1

    move-object/from16 v1, v23

    :goto_5
    check-cast v1, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v1, v11}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v10, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lui/i;

    iget-object v13, v9, Ldj/y;->l:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {v13, v12}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_6
    invoke-static {v10, v0}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {v14}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v14

    iget v14, v14, Lui/i;->c:I

    if-nez v14, :cond_8

    move v14, v7

    goto :goto_8

    :cond_8
    move v14, v8

    :goto_8
    if-eqz v14, :cond_7

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v12, v11}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v1, v13}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_9
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {v13}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_a
    invoke-static {v10, v0}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {v13}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v13

    iget v13, v13, Lui/i;->c:I

    const/4 v14, 0x4

    if-ne v13, v14, :cond_c

    move v13, v7

    goto :goto_b

    :cond_c
    move v13, v8

    :goto_b
    if-eqz v13, :cond_b

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_d
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v10, v11}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v0, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_c
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_11

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {v11}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getKey()Ljava/lang/String;

    move-result-object v11

    const-string v12, ";"

    filled-new-array {v12}, [Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_e
    :goto_d
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_10

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_f

    move v14, v7

    goto :goto_e

    :cond_f
    move v14, v8

    :goto_e
    if-eqz v14, :cond_e

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_10
    invoke-static {v12}, Lgi/q;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_11
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iget-object v13, v9, Ldj/y;->q:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v13}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v14

    invoke-static {v14}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v13}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems()Ljava/util/List;

    move-result-object v13

    invoke-static {v13}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object/from16 v23, v11

    move-object v11, v0

    move-object v0, v5

    move-object v5, v12

    move-object v12, v1

    move-object v1, v9

    move-object/from16 v9, v23

    :goto_f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_14

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v15, v13

    check-cast v15, Lcom/honeyspace/ui/common/util/GroupTask;

    const/16 v19, 0x1

    iput-object v1, v2, Ldj/o;->e:Ldj/y;

    iput-object v0, v2, Ldj/o;->h:Ljava/util/List;

    iput-object v12, v2, Ldj/o;->i:Ljava/lang/Object;

    iput-object v11, v2, Ldj/o;->j:Ljava/util/List;

    iput-object v10, v2, Ldj/o;->k:Ljava/util/List;

    iput-object v9, v2, Ldj/o;->l:Ljava/lang/Object;

    iput-object v5, v2, Ldj/o;->m:Ljava/lang/Object;

    iput-object v4, v2, Ldj/o;->n:Ljava/lang/Object;

    iput-object v15, v2, Ldj/o;->o:Lcom/honeyspace/ui/common/util/GroupTask;

    const/4 v13, 0x3

    iput v13, v2, Ldj/o;->t:I

    move-object v13, v1

    move-object v14, v15

    move-object/from16 v21, v15

    move-object v15, v12

    move-object/from16 v16, v11

    move-object/from16 v17, v10

    move-object/from16 v18, v5

    move-object/from16 v20, v2

    invoke-virtual/range {v13 .. v20}, Ldj/y;->g(Lcom/honeyspace/ui/common/util/GroupTask;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v3, :cond_12

    goto/16 :goto_1e

    :cond_12
    move-object v14, v1

    move-object/from16 v1, v21

    :goto_10
    check-cast v13, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-nez v13, :cond_13

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_13
    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_11
    move-object v1, v14

    goto :goto_f

    :cond_14
    iget-object v4, v1, Ldj/y;->A:[Ljava/lang/String;

    array-length v13, v4

    move-object v15, v5

    move-object v14, v9

    move-object v5, v1

    move-object v1, v4

    move v4, v8

    move-object/from16 v23, v10

    move-object v10, v0

    move v0, v13

    move-object/from16 v13, v23

    move-object/from16 v24, v12

    move-object v12, v11

    move-object/from16 v11, v24

    :goto_12
    if-ge v4, v0, :cond_17

    aget-object v16, v1, v4

    const/16 v17, 0x1

    iput-object v5, v2, Ldj/o;->e:Ldj/y;

    iput-object v10, v2, Ldj/o;->h:Ljava/util/List;

    iput-object v11, v2, Ldj/o;->i:Ljava/lang/Object;

    iput-object v12, v2, Ldj/o;->j:Ljava/util/List;

    iput-object v13, v2, Ldj/o;->k:Ljava/util/List;

    iput-object v14, v2, Ldj/o;->l:Ljava/lang/Object;

    iput-object v15, v2, Ldj/o;->m:Ljava/lang/Object;

    iput-object v1, v2, Ldj/o;->n:Ljava/lang/Object;

    iput-object v6, v2, Ldj/o;->o:Lcom/honeyspace/ui/common/util/GroupTask;

    iput v4, v2, Ldj/o;->p:I

    iput v0, v2, Ldj/o;->q:I

    const/4 v9, 0x4

    iput v9, v2, Ldj/o;->t:I

    move/from16 v18, v9

    move-object v9, v5

    move-object/from16 v19, v10

    move-object/from16 v10, v16

    move-object/from16 v16, v11

    move-object/from16 v20, v12

    move-object v12, v13

    move-object/from16 v21, v13

    move-object v13, v15

    move-object/from16 v22, v14

    move/from16 v14, v17

    move-object/from16 v17, v15

    move-object v15, v2

    invoke-virtual/range {v9 .. v15}, Ldj/y;->h(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_15

    goto/16 :goto_1e

    :cond_15
    move-object/from16 v11, v16

    move-object/from16 v15, v17

    move-object/from16 v10, v19

    move-object/from16 v12, v20

    move-object/from16 v13, v21

    move-object/from16 v14, v22

    move-object/from16 v23, v9

    move-object v9, v1

    move-object/from16 v1, v23

    :goto_13
    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v1, :cond_16

    invoke-interface {v10, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_16
    add-int/2addr v4, v7

    move-object v1, v9

    goto :goto_12

    :cond_17
    move-object/from16 v19, v10

    move-object/from16 v16, v11

    move-object/from16 v20, v12

    move-object/from16 v21, v13

    move-object/from16 v22, v14

    move-object/from16 v17, v15

    invoke-interface/range {v22 .. v22}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v13, v5

    move-object/from16 v15, v16

    move-object/from16 v4, v17

    move-object/from16 v14, v19

    move-object/from16 v1, v20

    move-object/from16 v5, v21

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lcom/honeyspace/ui/common/util/GroupTask;

    const/16 v16, 0x0

    iput-object v13, v2, Ldj/o;->e:Ldj/y;

    iput-object v14, v2, Ldj/o;->h:Ljava/util/List;

    iput-object v15, v2, Ldj/o;->i:Ljava/lang/Object;

    iput-object v1, v2, Ldj/o;->j:Ljava/util/List;

    iput-object v5, v2, Ldj/o;->k:Ljava/util/List;

    iput-object v4, v2, Ldj/o;->l:Ljava/lang/Object;

    iput-object v0, v2, Ldj/o;->m:Ljava/lang/Object;

    iput-object v6, v2, Ldj/o;->n:Ljava/lang/Object;

    iput-object v6, v2, Ldj/o;->o:Lcom/honeyspace/ui/common/util/GroupTask;

    const/4 v9, 0x5

    iput v9, v2, Ldj/o;->t:I

    move-object v9, v13

    move-object v11, v15

    move-object v12, v1

    move-object v8, v13

    move-object v13, v5

    move-object/from16 v19, v14

    move-object v14, v4

    move-object/from16 v17, v15

    move/from16 v15, v16

    move-object/from16 v16, v2

    invoke-virtual/range {v9 .. v16}, Ldj/y;->g(Lcom/honeyspace/ui/common/util/GroupTask;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_18

    goto/16 :goto_1e

    :cond_18
    move-object v13, v8

    move-object/from16 v15, v17

    move-object/from16 v14, v19

    move-object/from16 v23, v9

    move-object v9, v1

    move-object/from16 v1, v23

    :goto_15
    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v1, :cond_19

    invoke-interface {v14, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_19
    move-object v1, v9

    const/4 v8, 0x0

    goto :goto_14

    :cond_1a
    move-object v8, v13

    move-object/from16 v19, v14

    move-object/from16 v17, v15

    iget-object v0, v8, Ldj/y;->A:[Ljava/lang/String;

    array-length v1, v0

    move-object v15, v5

    move-object v12, v8

    move-object/from16 v14, v17

    move-object/from16 v13, v19

    move-object v5, v0

    move v0, v1

    move-object v1, v4

    const/4 v4, 0x0

    :goto_16
    if-ge v4, v0, :cond_1d

    aget-object v9, v5, v4

    const/16 v16, 0x0

    iput-object v12, v2, Ldj/o;->e:Ldj/y;

    iput-object v13, v2, Ldj/o;->h:Ljava/util/List;

    iput-object v14, v2, Ldj/o;->i:Ljava/lang/Object;

    iput-object v15, v2, Ldj/o;->j:Ljava/util/List;

    iput-object v1, v2, Ldj/o;->k:Ljava/util/List;

    iput-object v5, v2, Ldj/o;->l:Ljava/lang/Object;

    iput-object v6, v2, Ldj/o;->m:Ljava/lang/Object;

    iput-object v6, v2, Ldj/o;->n:Ljava/lang/Object;

    iput-object v6, v2, Ldj/o;->o:Lcom/honeyspace/ui/common/util/GroupTask;

    iput v4, v2, Ldj/o;->p:I

    iput v0, v2, Ldj/o;->q:I

    const/4 v8, 0x6

    iput v8, v2, Ldj/o;->t:I

    move-object v8, v12

    move-object v10, v14

    move-object v11, v15

    move-object/from16 v17, v12

    move-object v12, v1

    move-object/from16 v19, v13

    move/from16 v13, v16

    move-object/from16 v16, v14

    move-object v14, v2

    invoke-virtual/range {v8 .. v14}, Ldj/y;->h(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v3, :cond_1b

    goto/16 :goto_1e

    :cond_1b
    move-object v9, v1

    move-object v1, v8

    move-object/from16 v14, v16

    move-object/from16 v12, v17

    move-object/from16 v13, v19

    :goto_17
    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v1, :cond_1c

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1c
    add-int/2addr v4, v7

    move-object v1, v9

    goto :goto_16

    :cond_1d
    move-object/from16 v19, v13

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {v19 .. v19}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1e
    :goto_18
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_1f
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_20
    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    instance-of v4, v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    if-eqz v4, :cond_23

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_22

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_21

    goto :goto_1a

    :cond_21
    const/4 v2, 0x0

    goto :goto_1b

    :cond_22
    :goto_1a
    move v2, v7

    :goto_1b
    if-eqz v2, :cond_23

    move v2, v7

    goto :goto_1c

    :cond_23
    const/4 v2, 0x0

    :goto_1c
    if-nez v2, :cond_20

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_24
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v8, 0x0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v8, 0x1

    if-ltz v8, :cond_25

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v1, v8}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setPosition(I)V

    move v8, v2

    goto :goto_1d

    :cond_25
    invoke-static {}, Luh/a;->k0()V

    throw v6

    :cond_26
    :goto_1e
    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static i(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 4

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v1

    if-ne v0, v1, :cond_0

    return v2

    :cond_2
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final b(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p1, Ldj/a;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ldj/a;

    iget v1, v0, Ldj/a;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldj/a;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldj/a;

    invoke-direct {v0, p0, p1}, Ldj/a;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p1, v6, Ldj/a;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v6, Ldj/a;->i:I

    const/4 v9, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v9, :cond_1

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, p0, Ldj/y;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v2, -0x1

    new-instance v3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    const-string p0, ""

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v7, 0xc

    const/4 v8, 0x0

    iput v9, v6, Ldj/a;->i:I

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    move-object v1, p1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1c

    const/4 v7, 0x0

    new-instance p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->setPosition(I)V

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->setStartPos(I)V

    invoke-virtual {p0, v9}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->setDummy(Z)V

    return-object p0
.end method

.method public final c(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p4, Ldj/b;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Ldj/b;

    iget v1, v0, Ldj/b;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldj/b;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldj/b;

    invoke-direct {v0, p0, p4}, Ldj/b;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Ldj/b;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldj/b;->i:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    if-eqz p3, :cond_4

    iget-object p4, p0, Ldj/y;->l:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {p4, p3}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItemData(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)Lui/i;

    move-result-object p4

    invoke-virtual {p3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_5

    if-nez p4, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p3

    invoke-interface {p3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p3

    iput p3, p4, Lui/i;->a:I

    goto :goto_1

    :cond_4
    const/4 p4, 0x0

    :cond_5
    :goto_1
    iput v3, v0, Ldj/b;->i:I

    iget-object p0, p0, Ldj/y;->j:Lti/w;

    invoke-virtual {p0, p1, p2, p4, v0}, Lti/w;->f(IILui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v1, :cond_6

    return-object v1

    :cond_6
    :goto_2
    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public final d(Lui/i;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p3, Ldj/c;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Ldj/c;

    iget v1, v0, Ldj/c;->p:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldj/c;->p:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldj/c;

    invoke-direct {v0, p0, p3}, Ldj/c;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Ldj/c;->n:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldj/c;->p:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    const/4 v5, 0x2

    const/4 v6, 0x3

    if-eqz v2, :cond_4

    if-eq v2, v4, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v6, :cond_1

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p0, v0, Ldj/c;->m:I

    iget-object p1, v0, Ldj/c;->l:Ljava/util/Iterator;

    iget-object p2, v0, Ldj/c;->k:Ljava/lang/Iterable;

    iget-object v2, v0, Ldj/c;->j:Lkotlin/jvm/internal/x;

    iget-object v7, v0, Ldj/c;->i:Ljava/util/List;

    iget-object v8, v0, Ldj/c;->h:Lui/i;

    iget-object v9, v0, Ldj/c;->e:Ldj/y;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    iget p2, v0, Ldj/c;->m:I

    iget-object p1, v0, Ldj/c;->h:Lui/i;

    iget-object p0, v0, Ldj/c;->e:Ldj/y;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p3, p1, Lui/i;->a:I

    iput-object p0, v0, Ldj/c;->e:Ldj/y;

    iput-object p1, v0, Ldj/c;->h:Lui/i;

    iput p2, v0, Ldj/c;->m:I

    iput v4, v0, Ldj/c;->p:I

    iget-object v2, p0, Ldj/y;->j:Lti/w;

    invoke-virtual {v2, p3, v0}, Lti/w;->m(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_5

    return-object v1

    :cond_5
    :goto_1
    check-cast p3, Ljava/util/List;

    new-instance v2, Lkotlin/jvm/internal/x;

    invoke-direct {v2}, Lkotlin/jvm/internal/x;-><init>()V

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object v9, p0

    move-object v8, p1

    move p0, p2

    move-object p2, p3

    move-object p1, v7

    move-object v7, p2

    :cond_6
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {p3}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v10

    iget v10, v10, Lui/i;->f:I

    if-ne v10, p0, :cond_6

    iget-object v10, v9, Ldj/y;->j:Lti/w;

    invoke-virtual {p3}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p3

    iget p3, p3, Lui/i;->a:I

    iput-object v9, v0, Ldj/c;->e:Ldj/y;

    iput-object v8, v0, Ldj/c;->h:Lui/i;

    iput-object v7, v0, Ldj/c;->i:Ljava/util/List;

    iput-object v2, v0, Ldj/c;->j:Lkotlin/jvm/internal/x;

    iput-object p2, v0, Ldj/c;->k:Ljava/lang/Iterable;

    iput-object p1, v0, Ldj/c;->l:Ljava/util/Iterator;

    iput p0, v0, Ldj/c;->m:I

    iput v5, v0, Ldj/c;->p:I

    invoke-virtual {v10, p3, v0}, Lti/w;->i(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_7

    return-object v1

    :cond_7
    :goto_3
    iget p3, v2, Lkotlin/jvm/internal/x;->e:I

    add-int/2addr p3, v4

    iput p3, v2, Lkotlin/jvm/internal/x;->e:I

    goto :goto_2

    :cond_8
    iget p0, v2, Lkotlin/jvm/internal/x;->e:I

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result p1

    if-ne p0, p1, :cond_9

    iget-object p0, v9, Ldj/y;->j:Lti/w;

    iget p1, v8, Lui/i;->a:I

    const/4 p2, 0x0

    iput-object p2, v0, Ldj/c;->e:Ldj/y;

    iput-object p2, v0, Ldj/c;->h:Lui/i;

    iput-object p2, v0, Ldj/c;->i:Ljava/util/List;

    iput-object p2, v0, Ldj/c;->j:Lkotlin/jvm/internal/x;

    iput-object p2, v0, Ldj/c;->k:Ljava/lang/Iterable;

    iput-object p2, v0, Ldj/c;->l:Ljava/util/Iterator;

    iput v6, v0, Ldj/c;->p:I

    invoke-virtual {p0, p1, v0}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_9

    return-object v1

    :cond_9
    :goto_4
    return-object v3
.end method

.method public final e(Landroid/content/ComponentName;Ljava/lang/Integer;Ljava/util/List;)Ljava/lang/String;
    .locals 3

    const-string p0, ""

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "component.packageName"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "it.componentName.flattenToShortString()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-object p0
.end method

.method public final f(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p3, Ldj/j;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Ldj/j;

    iget v1, v0, Ldj/j;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldj/j;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldj/j;

    invoke-direct {v0, p0, p3}, Ldj/j;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p3, v6, Ldj/j;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v6, Ldj/j;->i:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v3, p3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p3

    const-string v1, "key.componentName.packageName"

    invoke-static {p3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v3, p3, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p3

    if-eqz p3, :cond_3

    iget-object v1, p0, Ldj/y;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 p0, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v7, 0xc

    const/4 v8, 0x0

    iput v2, v6, Ldj/j;->i:I

    move v2, p0

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    move-object v1, p3

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x14

    const/4 v7, 0x0

    new-instance p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    return-object p0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method public final g(Lcom/honeyspace/ui/common/util/GroupTask;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    move-object/from16 v3, p7

    instance-of v4, v3, Ldj/k;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Ldj/k;

    iget v5, v4, Ldj/k;->l:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Ldj/k;->l:I

    goto :goto_0

    :cond_0
    new-instance v4, Ldj/k;

    invoke-direct {v4, v0, v3}, Ldj/k;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v3, v4, Ldj/k;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    iget v6, v4, Ldj/k;->l:I

    const/4 v7, 0x1

    if-eqz v6, :cond_2

    if-ne v6, v7, :cond_1

    iget-object v0, v4, Ldj/k;->i:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v1, v4, Ldj/k;->h:Ljava/util/List;

    iget-object v2, v4, Ldj/k;->e:Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-static {v3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_16

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v3}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->hasMultipleTasks()Z

    move-result v3

    const/4 v6, 0x0

    if-eqz v3, :cond_21

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v4

    const/4 v8, 0x3

    if-nez v4, :cond_3

    const/4 v4, 0x2

    goto :goto_1

    :cond_3
    move v4, v8

    :goto_1
    if-ne v4, v8, :cond_9

    if-eqz v1, :cond_6

    and-int/lit8 v1, v3, 0x10

    if-eqz v1, :cond_4

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v9

    invoke-static {v9}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v10

    invoke-static {v10}, Lgi/k;->j(Ljava/lang/Object;)V

    move v11, v8

    goto :goto_2

    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v10

    invoke-static {v10}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 v11, 0x5

    :goto_2
    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_5

    move-object/from16 v16, v10

    move-object v10, v1

    move-object/from16 v1, v16

    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getTopTaskPercent()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellLeftTaskPercent()F

    move-result v12

    goto/16 :goto_6

    :cond_6
    and-int/lit8 v1, v3, 0x8

    if-eqz v1, :cond_7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v9

    invoke-static {v9}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v10

    const/4 v11, 0x2

    goto :goto_3

    :cond_7
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v10

    invoke-static {v10}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 v11, 0x4

    :goto_3
    and-int/lit8 v3, v3, 0x10

    if-eqz v3, :cond_8

    invoke-static {v10}, Lgi/k;->j(Ljava/lang/Object;)V

    move-object/from16 v16, v10

    move-object v10, v1

    move-object/from16 v1, v16

    :cond_8
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLeftTaskPercent()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellTopTaskPercent()F

    move-result v12

    goto :goto_6

    :cond_9
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v9

    invoke-static {v9}, Lgi/k;->j(Ljava/lang/Object;)V

    if-eqz v1, :cond_a

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/SplitBounds;->getTopTaskPercent()F

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v10

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellTopTaskPercent()F

    move-result v10

    move v11, v8

    move v12, v10

    move v10, v1

    goto :goto_5

    :cond_a
    iget-boolean v1, v0, Ldj/y;->B:Z

    if-eqz v1, :cond_b

    const/4 v1, 0x2

    goto :goto_4

    :cond_b
    move v1, v8

    :goto_4
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v10

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLeftTaskPercent()F

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellLeftTaskPercent()F

    move-result v11

    move v12, v11

    move v11, v1

    :goto_5
    move-object v1, v3

    move v3, v10

    move-object v10, v6

    :goto_6
    iget-object v13, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v13}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v13

    iget-object v14, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v14, v14, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v0, v13, v14, v2}, Ldj/y;->e(Landroid/content/ComponentName;Ljava/lang/Integer;Ljava/util/List;)Ljava/lang/String;

    move-result-object v13

    iget-object v14, v9, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v14}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v14

    iget-object v15, v9, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v15, v15, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v0, v14, v15, v2}, Ldj/y;->e(Landroid/content/ComponentName;Ljava/lang/Integer;Ljava/util/List;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    const/4 v5, 0x0

    if-nez v15, :cond_c

    move v15, v7

    goto :goto_7

    :cond_c
    move v15, v5

    :goto_7
    const-string v7, ";"

    if-nez v15, :cond_16

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    if-nez v15, :cond_d

    const/4 v15, 0x1

    goto :goto_8

    :cond_d
    move v15, v5

    :goto_8
    if-eqz v15, :cond_e

    goto/16 :goto_e

    :cond_e
    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v1, v1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    iget-object v9, v9, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v9, v9, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-ne v4, v8, :cond_15

    if-eqz v10, :cond_f

    iget-object v4, v10, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v4, :cond_f

    invoke-virtual {v4}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    goto :goto_9

    :cond_f
    move-object v4, v6

    :goto_9
    if-eqz v10, :cond_10

    iget-object v8, v10, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v8, :cond_10

    iget v8, v8, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    goto :goto_a

    :cond_10
    move-object v8, v6

    :goto_a
    invoke-virtual {v0, v4, v8, v2}, Ldj/y;->e(Landroid/content/ComponentName;Ljava/lang/Integer;Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_11

    const/4 v2, 0x1

    goto :goto_b

    :cond_11
    move v2, v5

    :goto_b
    if-eqz v2, :cond_12

    goto :goto_e

    :cond_12
    if-eqz v10, :cond_13

    iget-object v2, v10, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v2, :cond_13

    invoke-virtual {v2}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v2, :cond_13

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v2

    goto :goto_c

    :cond_13
    move-object v2, v6

    :goto_c
    if-eqz v10, :cond_14

    iget-object v4, v10, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v4, :cond_14

    iget v4, v4, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_d

    :cond_14
    move-object v4, v6

    :goto_d
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_15
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getPairRecentItem() info="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_f

    :cond_16
    :goto_e
    const-string v1, ""

    :goto_f
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_17

    const/4 v2, 0x1

    goto :goto_10

    :cond_17
    move v2, v5

    :goto_10
    if-eqz v2, :cond_18

    return-object v6

    :cond_18
    if-eqz p6, :cond_1e

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_19
    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_1a

    const/4 v7, 0x1

    goto :goto_12

    :cond_1a
    move v7, v5

    :goto_12
    if-eqz v7, :cond_19

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_1b
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1d

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    sget-object v4, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->COMPONENT3:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v4

    if-ge v2, v4, :cond_1c

    goto :goto_13

    :cond_1c
    invoke-static {v3}, Lgi/q;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, p3

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    goto :goto_14

    :cond_1d
    :goto_13
    move v2, v5

    :goto_14
    if-eqz v2, :cond_1e

    return-object v6

    :cond_1e
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    new-instance v3, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;

    iget-object v0, v0, Ldj/y;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v4, -0x1

    invoke-virtual {v0, v4, v1}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createPairItem(ILjava/lang/String;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v0

    invoke-direct {v3, v0, v5, v5, v2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;IZLcom/honeyspace/ui/common/util/SplitBounds;)V

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;->getTaskIds()[Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v1, v1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v5

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;->getTaskIds()[Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v1

    if-eqz v1, :cond_1f

    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v1, :cond_1f

    iget v1, v1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    goto :goto_15

    :cond_1f
    move v1, v4

    :goto_15
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;->getTaskIds()[Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v1

    if-eqz v1, :cond_20

    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v1, :cond_20

    iget v4, v1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    :cond_20
    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    goto/16 :goto_18

    :cond_21
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v3

    iget-object v3, v3, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v3}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v7, v0, Ldj/y;->x:[Ljava/lang/String;

    invoke-static {v3, v7}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    return-object v6

    :cond_22
    new-instance v3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v7

    iget-object v7, v7, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v7}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v7

    const-string v8, "groupTask.task1.key.component"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v8, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v9

    iget-object v9, v9, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v9, v9, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-virtual {v8, v9}, Lcom/honeyspace/common/utils/SemWrapper;->semOf(I)Landroid/os/UserHandle;

    move-result-object v8

    invoke-direct {v3, v7, v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_23

    return-object v6

    :cond_23
    if-eqz p6, :cond_24

    move-object/from16 v7, p2

    invoke-static {v7, v3}, Ldj/y;->i(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v7

    if-eqz v7, :cond_24

    return-object v6

    :cond_24
    move-object/from16 v6, p1

    iput-object v6, v4, Ldj/k;->e:Lcom/honeyspace/ui/common/util/GroupTask;

    iput-object v1, v4, Ldj/k;->h:Ljava/util/List;

    iput-object v3, v4, Ldj/k;->i:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    const/4 v7, 0x1

    iput v7, v4, Ldj/k;->l:I

    invoke-virtual {v0, v3, v2, v4}, Ldj/y;->f(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_25

    return-object v5

    :cond_25
    move-object v2, v6

    move-object/from16 v16, v3

    move-object v3, v0

    move-object/from16 v0, v16

    :goto_16
    move-object v4, v3

    check-cast v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v4, :cond_26

    goto :goto_17

    :cond_26
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v0

    iget-object v0, v0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v0, v0, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {v4, v0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->setTaskId(I)V

    :goto_17
    check-cast v3, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    :goto_18
    return-object v3
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ldj/y;->v:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p6, Ldj/n;

    if-eqz v0, :cond_0

    move-object v0, p6

    check-cast v0, Ldj/n;

    iget v1, v0, Ldj/n;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldj/n;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldj/n;

    invoke-direct {v0, p0, p6}, Ldj/n;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p6, v0, Ldj/n;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldj/n;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Ldj/n;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object p3, v0, Ldj/n;->e:Ljava/util/List;

    invoke-static {p6}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p6}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object p1

    const/4 p6, 0x0

    if-eqz p1, :cond_6

    new-instance v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result v4

    invoke-static {v4}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object v4

    const-string v5, "semOf(UserHandle.semGetMyUserId())"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, p1, v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {p3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return-object p6

    :cond_3
    if-eqz p5, :cond_4

    invoke-static {p2, v2}, Ldj/y;->i(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result p1

    if-eqz p1, :cond_4

    return-object p6

    :cond_4
    iput-object p3, v0, Ldj/n;->e:Ljava/util/List;

    iput-object v2, v0, Ldj/n;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v3, v0, Ldj/n;->k:I

    invoke-virtual {p0, v2, p4, v0}, Ldj/y;->f(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p6

    if-ne p6, v1, :cond_5

    return-object v1

    :cond_5
    move-object p0, v2

    :goto_1
    move-object p1, p6

    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    return-object p6
.end method

.method public final j(Lui/i;Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    instance-of v3, v2, Ldj/u;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ldj/u;

    iget v4, v3, Ldj/u;->m:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Ldj/u;->m:I

    goto :goto_0

    :cond_0
    new-instance v3, Ldj/u;

    invoke-direct {v3, v0, v2}, Ldj/u;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Ldj/u;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Ldj/u;->m:I

    sget-object v6, Lmm/n;->a:Lmm/n;

    const-string v7, "delete item due to non exist component "

    const/4 v8, -0x1

    packed-switch v5, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v3, Ldj/u;->h:Lui/i;

    iget-object v1, v3, Ldj/u;->e:Ldj/y;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_a

    :pswitch_1
    iget-object v0, v3, Ldj/u;->h:Lui/i;

    iget-object v1, v3, Ldj/u;->e:Ldj/y;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_2
    iget-object v0, v3, Ldj/u;->j:Ljava/util/Iterator;

    iget-object v1, v3, Ldj/u;->i:Lkotlin/jvm/internal/z;

    iget-object v5, v3, Ldj/u;->h:Lui/i;

    iget-object v9, v3, Ldj/u;->e:Ldj/y;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v2, v1

    move-object v1, v5

    move-object v5, v0

    move-object v0, v9

    goto/16 :goto_8

    :pswitch_3
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_4
    iget-object v0, v3, Ldj/u;->h:Lui/i;

    iget-object v1, v3, Ldj/u;->e:Ldj/y;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v17, v1

    move-object v1, v0

    move-object/from16 v0, v17

    goto/16 :goto_2

    :pswitch_5
    iget-object v0, v3, Ldj/u;->h:Lui/i;

    iget-object v1, v3, Ldj/u;->e:Ldj/y;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v17, v1

    move-object v1, v0

    move-object/from16 v0, v17

    goto :goto_1

    :pswitch_6
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-interface/range {p3 .. p3}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const/4 v5, 0x1

    xor-int/2addr v2, v5

    iget-object v9, v0, Ldj/y;->j:Lti/w;

    if-eqz v2, :cond_2

    iget v2, v1, Lui/i;->b:I

    if-eq v2, v8, :cond_2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v10, p3

    invoke-interface {v10, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    iget v2, v1, Lui/i;->a:I

    iput-object v0, v3, Ldj/u;->e:Ldj/y;

    iput-object v1, v3, Ldj/u;->h:Lui/i;

    iput v5, v3, Ldj/u;->m:I

    invoke-virtual {v9, v2, v3}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_1

    return-object v4

    :cond_1
    :goto_1
    iget-object v2, v0, Ldj/y;->u:Lgi/l;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "delete Item due to wrong container id "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Ldj/y;->v:Ljava/lang/String;

    invoke-virtual {v2, v0, v1}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v6

    :cond_2
    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    new-instance v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v11, v1, Lui/i;->e:Ljava/lang/String;

    iget v12, v1, Lui/i;->f:I

    invoke-direct {v10, v11, v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    iput-object v10, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    iget-object v11, v0, Ldj/y;->y:[Ljava/lang/String;

    invoke-static {v10, v11}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    iget v2, v1, Lui/i;->b:I

    if-ne v2, v8, :cond_3

    iget v2, v1, Lui/i;->a:I

    iput-object v0, v3, Ldj/u;->e:Ldj/y;

    iput-object v1, v3, Ldj/u;->h:Lui/i;

    const/4 v5, 0x2

    iput v5, v3, Ldj/u;->m:I

    invoke-virtual {v9, v2, v3}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_4

    return-object v4

    :cond_3
    iget v2, v1, Lui/i;->a:I

    iput-object v0, v3, Ldj/u;->e:Ldj/y;

    iput-object v1, v3, Ldj/u;->h:Lui/i;

    const/4 v5, 0x3

    iput v5, v3, Ldj/u;->m:I

    invoke-virtual {v9, v2, v3}, Lti/w;->i(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_4

    return-object v4

    :cond_4
    :goto_2
    iget-object v2, v0, Ldj/y;->u:Lgi/l;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "delete Item due to deprecated pkg "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Ldj/y;->v:Ljava/lang/String;

    invoke-virtual {v2, v0, v1}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v6

    :cond_5
    iget-object v10, v0, Ldj/y;->z:[Ljava/lang/String;

    array-length v11, v10

    const/4 v13, 0x0

    :goto_3
    if-ge v13, v11, :cond_a

    aget-object v14, v10, v13

    invoke-static {v14}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v15

    if-nez v15, :cond_6

    goto :goto_5

    :cond_6
    sget-boolean v16, Lpi/g;->a:Z

    if-eqz v16, :cond_7

    invoke-virtual {v15}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v12, "com.sec.android.app.myfiles"

    invoke-static {v5, v12}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_9

    :cond_7
    invoke-virtual {v15}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    iget-object v12, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-static {v5, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, v1, Lui/i;->e:Ljava/lang/String;

    invoke-static {v5, v14}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    const-string v0, "cnStr"

    invoke-static {v14, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v14, v1, Lui/i;->e:Ljava/lang/String;

    const/4 v0, 0x4

    iput v0, v3, Ldj/u;->m:I

    invoke-virtual {v9, v1, v3}, Lti/w;->s(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_8

    return-object v4

    :cond_8
    :goto_4
    return-object v6

    :cond_9
    :goto_5
    add-int/lit8 v13, v13, 0x1

    const/4 v5, 0x1

    goto :goto_3

    :cond_a
    iget-object v5, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    move-object/from16 v9, p2

    invoke-interface {v9, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    return-object v6

    :cond_b
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p2 .. p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_c
    :goto_6
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_e

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v12

    iget-object v13, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v13, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/ComponentName;->getShortClassName()Ljava/lang/String;

    move-result-object v11

    iget-object v12, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/ComponentName;->getShortClassName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_d

    const/4 v11, 0x1

    goto :goto_7

    :cond_d
    const/4 v11, 0x0

    :goto_7
    if-eqz v11, :cond_c

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_e
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_f
    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_10

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v9, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "it.componentName.flattenToShortString()"

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v9, v1, Lui/i;->e:Ljava/lang/String;

    iget-object v9, v0, Ldj/y;->j:Lti/w;

    iput-object v0, v3, Ldj/u;->e:Ldj/y;

    iput-object v1, v3, Ldj/u;->h:Lui/i;

    iput-object v2, v3, Ldj/u;->i:Lkotlin/jvm/internal/z;

    iput-object v5, v3, Ldj/u;->j:Ljava/util/Iterator;

    const/4 v10, 0x5

    iput v10, v3, Ldj/u;->m:I

    invoke-virtual {v9, v1, v3}, Lti/w;->s(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v4, :cond_f

    return-object v4

    :cond_10
    iget-object v5, v0, Ldj/y;->n:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v5}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v5

    iget-object v2, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-interface {v5, v2}, Lcom/honeyspace/sdk/source/PackageSource;->isComponentExist(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v2

    if-nez v2, :cond_14

    iget v2, v1, Lui/i;->b:I

    const/4 v5, 0x0

    iget-object v9, v0, Ldj/y;->j:Lti/w;

    if-ne v2, v8, :cond_12

    iget v2, v1, Lui/i;->a:I

    iput-object v0, v3, Ldj/u;->e:Ldj/y;

    iput-object v1, v3, Ldj/u;->h:Lui/i;

    iput-object v5, v3, Ldj/u;->i:Lkotlin/jvm/internal/z;

    iput-object v5, v3, Ldj/u;->j:Ljava/util/Iterator;

    const/4 v5, 0x6

    iput v5, v3, Ldj/u;->m:I

    invoke-virtual {v9, v2, v3}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_11

    return-object v4

    :cond_11
    move-object/from16 v17, v1

    move-object v1, v0

    move-object/from16 v0, v17

    :goto_9
    iget-object v2, v1, Ldj/y;->u:Lgi/l;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v1, Ldj/y;->v:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b

    :cond_12
    iget v2, v1, Lui/i;->a:I

    iput-object v0, v3, Ldj/u;->e:Ldj/y;

    iput-object v1, v3, Ldj/u;->h:Lui/i;

    iput-object v5, v3, Ldj/u;->i:Lkotlin/jvm/internal/z;

    iput-object v5, v3, Ldj/u;->j:Ljava/util/Iterator;

    const/4 v5, 0x7

    iput v5, v3, Ldj/u;->m:I

    invoke-virtual {v9, v2, v3}, Lti/w;->i(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_13

    return-object v4

    :cond_13
    move-object/from16 v17, v1

    move-object v1, v0

    move-object/from16 v0, v17

    :goto_a
    iget-object v2, v1, Ldj/y;->u:Lgi/l;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v1, Ldj/y;->v:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    :goto_b
    return-object v6

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p1, Ldj/v;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ldj/v;

    iget v1, v0, Ldj/v;->m:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldj/v;->m:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldj/v;

    invoke-direct {v0, p0, p1}, Ldj/v;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Ldj/v;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldj/v;->m:I

    const/4 v3, 0x3

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eqz v2, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v6, :cond_2

    if-eq v2, v3, :cond_2

    if-ne v2, v4, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    iget-object p0, v0, Ldj/v;->j:Ljava/util/Iterator;

    iget-object v2, v0, Ldj/v;->i:Ljava/util/List;

    iget-object v5, v0, Ldj/v;->h:Ljava/util/List;

    iget-object v7, v0, Ldj/v;->e:Ldj/y;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_3
    iget-object p0, v0, Ldj/v;->h:Ljava/util/List;

    iget-object v2, v0, Ldj/v;->e:Ldj/y;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v12, v2

    move-object v2, p0

    move-object p0, v12

    goto :goto_2

    :cond_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p1, "updateDbByValidation"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Ldj/y;->q:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v7

    invoke-static {v7}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-object v7, Lcom/honeyspace/sdk/database/field/HiddenType;->GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-interface {v2, v7}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems(Lcom/honeyspace/sdk/database/field/HiddenType;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iput-object p0, v0, Ldj/v;->e:Ldj/y;

    iput-object p1, v0, Ldj/v;->h:Ljava/util/List;

    iput v5, v0, Ldj/v;->m:I

    iget-object v2, p0, Ldj/y;->j:Lti/w;

    invoke-virtual {v2, v0}, Lti/w;->k(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    return-object v1

    :cond_5
    move-object v12, v2

    move-object v2, p1

    move-object p1, v12

    :goto_2
    check-cast p1, Ljava/util/List;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_6
    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lui/i;

    iget v10, v10, Lui/i;->c:I

    if-ne v10, v6, :cond_7

    move v10, v5

    goto :goto_4

    :cond_7
    const/4 v10, 0x0

    :goto_4
    if-eqz v10, :cond_6

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    new-instance v5, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v7, v8}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lui/i;

    iget v8, v8, Lui/i;->a:I

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_9
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v7, p0

    move-object p0, p1

    move-object v12, v5

    move-object v5, v2

    move-object v2, v12

    :cond_a
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    sget-object v8, Lmm/n;->a:Lmm/n;

    if-eqz p1, :cond_11

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lui/i;

    iget v9, p1, Lui/i;->c:I

    if-eqz v9, :cond_10

    if-eq v9, v6, :cond_c

    if-eq v9, v4, :cond_b

    goto :goto_6

    :cond_b
    iput-object v7, v0, Ldj/v;->e:Ldj/y;

    iput-object v5, v0, Ldj/v;->h:Ljava/util/List;

    iput-object v2, v0, Ldj/v;->i:Ljava/util/List;

    iput-object p0, v0, Ldj/v;->j:Ljava/util/Iterator;

    iput v3, v0, Ldj/v;->m:I

    invoke-virtual {v7, p1, v5, v0}, Ldj/y;->m(Lui/i;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_a

    return-object v1

    :cond_c
    iput-object v7, v0, Ldj/v;->e:Ldj/y;

    iput-object v5, v0, Ldj/v;->h:Ljava/util/List;

    iput-object v2, v0, Ldj/v;->i:Ljava/util/List;

    iput-object p0, v0, Ldj/v;->j:Ljava/util/Iterator;

    iput v4, v0, Ldj/v;->m:I

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v9, p1, Lui/i;->b:I

    const/4 v10, -0x1

    if-eq v9, v10, :cond_d

    iput v10, p1, Lui/i;->b:I

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "folder container id is updated "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v7, Ldj/y;->u:Lgi/l;

    iget-object v11, v7, Ldj/y;->v:Ljava/lang/String;

    invoke-virtual {v10, v11, v9}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget v9, p1, Lui/i;->h:I

    const/4 v10, 0x5

    if-ne v9, v10, :cond_e

    iget v9, p1, Lui/i;->i:I

    iput v9, p1, Lui/i;->h:I

    const/16 v9, 0x8

    iput v9, p1, Lui/i;->i:I

    :cond_e
    iget-object v9, v7, Ldj/y;->j:Lti/w;

    invoke-virtual {v9, p1, v0}, Lti/w;->s(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    if-ne p1, v9, :cond_f

    move-object v8, p1

    :cond_f
    if-ne v8, v1, :cond_a

    return-object v1

    :cond_10
    iput-object v7, v0, Ldj/v;->e:Ldj/y;

    iput-object v5, v0, Ldj/v;->h:Ljava/util/List;

    iput-object v2, v0, Ldj/v;->i:Ljava/util/List;

    iput-object p0, v0, Ldj/v;->j:Ljava/util/Iterator;

    iput v6, v0, Ldj/v;->m:I

    invoke-virtual {v7, p1, v5, v2, v0}, Ldj/y;->j(Lui/i;Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_a

    return-object v1

    :cond_11
    return-object v8
.end method

.method public final l(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p2, Ldj/w;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ldj/w;

    iget v1, v0, Ldj/w;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldj/w;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldj/w;

    invoke-direct {v0, p0, p2}, Ldj/w;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Ldj/w;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldj/w;->l:I

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x4

    const/4 v6, 0x3

    if-eqz v2, :cond_4

    if-eq v2, v3, :cond_3

    if-eq v2, v4, :cond_2

    if-eq v2, v6, :cond_2

    if-ne v2, v5, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    iget p0, v0, Ldj/w;->i:I

    iget-object p1, v0, Ldj/w;->h:Ljava/util/Iterator;

    iget-object v2, v0, Ldj/w;->e:Ldj/y;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    iget p1, v0, Ldj/w;->i:I

    iget-object p0, v0, Ldj/w;->e:Ldj/y;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p0, v0, Ldj/w;->e:Ldj/y;

    iput p1, v0, Ldj/w;->i:I

    iput v3, v0, Ldj/w;->l:I

    iget-object p2, p0, Ldj/y;->j:Lti/w;

    invoke-virtual {p2, v0}, Lti/w;->k(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move-object v2, p0

    move p0, p1

    move-object p1, p2

    :cond_6
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    sget-object v7, Lmm/n;->a:Lmm/n;

    if-eqz p2, :cond_14

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lui/i;

    iget v8, p2, Lui/i;->c:I

    if-eqz v8, :cond_10

    if-eq v8, v4, :cond_f

    if-eq v8, v5, :cond_7

    goto :goto_3

    :cond_7
    iput-object v2, v0, Ldj/w;->e:Ldj/y;

    iput-object p1, v0, Ldj/w;->h:Ljava/util/Iterator;

    iput p0, v0, Ldj/w;->i:I

    iput v6, v0, Ldj/w;->l:I

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, p2, Lui/i;->j:Ljava/lang/String;

    const/4 v9, 0x0

    const/4 v10, 0x0

    if-eqz v8, :cond_8

    :try_start_0
    const-string v11, ";"

    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    goto :goto_4

    :catch_0
    move-exception v8

    goto :goto_6

    :cond_8
    move-object v8, v9

    :goto_4
    if-eqz v8, :cond_9

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    :cond_9
    invoke-static {v9}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    sget-object v11, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->COMPONENT1:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v12

    if-ge v9, v12, :cond_a

    goto :goto_7

    :cond_a
    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v9

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v11

    invoke-interface {v8, v9, v11}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_c

    move v11, v3

    goto :goto_5

    :cond_c
    move v11, v10

    :goto_5
    if-nez v11, :cond_b

    const-string v11, ":"

    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_b

    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v9, p0, :cond_b

    move v10, v3

    goto :goto_7

    :goto_6
    invoke-virtual {v8}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "checkAndDeleteRemoveUserItem: index out of range "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_d
    :goto_7
    if-eqz v10, :cond_e

    iget p2, p2, Lui/i;->a:I

    iget-object v8, v2, Ldj/y;->j:Lti/w;

    invoke-virtual {v8, p2, v0}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    if-ne p2, v8, :cond_e

    move-object v7, p2

    :cond_e
    if-ne v7, v1, :cond_6

    return-object v1

    :cond_f
    iput-object v2, v0, Ldj/w;->e:Ldj/y;

    iput-object p1, v0, Ldj/w;->h:Ljava/util/Iterator;

    iput p0, v0, Ldj/w;->i:I

    iput v5, v0, Ldj/w;->l:I

    invoke-virtual {v2, p2, p0, v0}, Ldj/y;->d(Lui/i;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_6

    return-object v1

    :cond_10
    iput-object v2, v0, Ldj/w;->e:Ldj/y;

    iput-object p1, v0, Ldj/w;->h:Ljava/util/Iterator;

    iput p0, v0, Ldj/w;->i:I

    iput v4, v0, Ldj/w;->l:I

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v8, p2, Lui/i;->f:I

    if-eq v8, p0, :cond_11

    goto :goto_9

    :cond_11
    iget v8, p2, Lui/i;->b:I

    const/4 v9, -0x1

    iget-object v10, v2, Ldj/y;->j:Lti/w;

    if-ne v8, v9, :cond_12

    iget p2, p2, Lui/i;->a:I

    invoke-virtual {v10, p2, v0}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    if-ne p2, v8, :cond_13

    goto :goto_8

    :cond_12
    iget p2, p2, Lui/i;->a:I

    invoke-virtual {v10, p2, v0}, Lti/w;->i(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    if-ne p2, v8, :cond_13

    :goto_8
    move-object v7, p2

    :cond_13
    :goto_9
    if-ne v7, v1, :cond_6

    return-object v1

    :cond_14
    return-object v7
.end method

.method public final m(Lui/i;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p3

    const-string v3, ":"

    instance-of v4, v0, Ldj/x;

    if-eqz v4, :cond_0

    move-object v4, v0

    check-cast v4, Ldj/x;

    iget v5, v4, Ldj/x;->k:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Ldj/x;->k:I

    goto :goto_0

    :cond_0
    new-instance v4, Ldj/x;

    invoke-direct {v4, v1, v0}, Ldj/x;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v4, Ldj/x;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    iget v6, v4, Ldj/x;->k:I

    sget-object v7, Lmm/n;->a:Lmm/n;

    const/4 v8, 0x2

    const/4 v9, 0x3

    const/4 v10, 0x4

    const/4 v11, 0x1

    if-eqz v6, :cond_4

    if-eq v6, v11, :cond_3

    if-eq v6, v8, :cond_2

    if-eq v6, v9, :cond_2

    if-ne v6, v10, :cond_1

    iget-object v1, v4, Ldj/x;->h:Lui/i;

    iget-object v2, v4, Ldj/x;->e:Ldj/y;

    :try_start_0
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_c

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v1, v4, Ldj/x;->h:Lui/i;

    iget-object v2, v4, Ldj/x;->e:Ldj/y;

    :try_start_1
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_9

    :cond_3
    iget-object v1, v4, Ldj/x;->h:Lui/i;

    iget-object v2, v4, Ldj/x;->e:Ldj/y;

    :try_start_2
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_5

    :catch_0
    move-exception v0

    move-object v1, v2

    goto/16 :goto_a

    :catch_1
    move-exception v0

    move-object/from16 v20, v2

    move-object v2, v1

    move-object/from16 v1, v20

    goto/16 :goto_b

    :cond_4
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_3
    iget-object v0, v2, Lui/i;->j:Ljava/lang/String;

    if-eqz v0, :cond_14

    const-string v6, ";"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v12

    sget-object v0, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->ORIENTATION:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v6

    invoke-virtual {v12, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v13, 0x0

    if-eqz v6, :cond_6

    if-eq v6, v11, :cond_5

    move v0, v13

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v0

    const-string v6, "2"

    invoke-virtual {v12, v0, v6}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_6
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v0

    const-string v6, "3"

    invoke-virtual {v12, v0, v6}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :goto_1
    move v0, v11

    :goto_2
    sget-object v6, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->COMPONENT1:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v6

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v14
    :try_end_3
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_2

    :goto_3
    iget-object v15, v1, Ldj/y;->j:Lti/w;

    if-ge v6, v14, :cond_13

    :try_start_4
    invoke-virtual {v12, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/CharSequence;

    invoke-interface/range {v16 .. v16}, Ljava/lang/CharSequence;->length()I

    move-result v16

    if-nez v16, :cond_7

    move/from16 v16, v11

    goto :goto_4

    :cond_7
    move/from16 v16, v13

    :goto_4
    if-nez v16, :cond_12

    invoke-virtual {v12, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v10, v16

    check-cast v10, Ljava/lang/CharSequence;

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_11

    new-instance v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-interface {v9, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v13, v17

    check-cast v13, Ljava/lang/String;

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-direct {v10, v13, v9}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    iget-object v9, v1, Ldj/y;->y:[Ljava/lang/String;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v9}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    iget v0, v2, Lui/i;->a:I

    iput-object v1, v4, Ldj/x;->e:Ldj/y;

    iput-object v2, v4, Ldj/x;->h:Lui/i;

    iput v11, v4, Ldj/x;->k:I

    invoke-virtual {v15, v0, v4}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_8

    return-object v5

    :cond_8
    :goto_5
    return-object v7

    :catch_2
    move-exception v0

    goto/16 :goto_a

    :catch_3
    move-exception v0

    goto/16 :goto_b

    :cond_9
    move-object/from16 v9, p2

    invoke-interface {v9, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_11

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p2 .. p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_6
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_c

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v19, v11

    check-cast v19, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual/range {v19 .. v19}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-virtual/range {v19 .. v19}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/ComponentName;->getShortClassName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/ComponentName;->getShortClassName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a

    const/4 v8, 0x1

    goto :goto_7

    :cond_a
    const/4 v8, 0x0

    :goto_7
    if-eqz v8, :cond_b

    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    move-object/from16 v9, p2

    const/4 v8, 0x2

    const/4 v11, 0x1

    goto :goto_6

    :cond_c
    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_10

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v9, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v11

    invoke-direct {v9, v0, v11}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;I)V

    iget-object v0, v1, Ldj/y;->n:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v0

    invoke-interface {v0, v9}, Lcom/honeyspace/sdk/source/PackageSource;->isComponentExist(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v6, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    goto :goto_8

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " is invalid"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v0, v2, Lui/i;->b:I

    const/4 v3, -0x1

    if-ne v0, v3, :cond_e

    iget v0, v2, Lui/i;->a:I

    iput-object v1, v4, Ldj/x;->e:Ldj/y;

    iput-object v2, v4, Ldj/x;->h:Lui/i;

    const/4 v8, 0x2

    iput v8, v4, Ldj/x;->k:I

    invoke-virtual {v15, v0, v4}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_f

    return-object v5

    :cond_e
    iget v0, v2, Lui/i;->a:I

    iput-object v1, v4, Ldj/x;->e:Ldj/y;

    iput-object v2, v4, Ldj/x;->h:Lui/i;

    const/4 v9, 0x3

    iput v9, v4, Ldj/x;->k:I

    invoke-virtual {v15, v0, v4}, Lti/w;->i(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_f

    return-object v5

    :cond_f
    :goto_9
    return-object v7

    :cond_10
    const/4 v8, 0x2

    :cond_11
    const/4 v9, 0x3

    :cond_12
    add-int/lit8 v6, v6, 0x1

    const/4 v10, 0x4

    const/4 v11, 0x1

    const/4 v13, 0x0

    goto/16 :goto_3

    :cond_13
    if-eqz v0, :cond_15

    const-string v13, ";"

    const/4 v14, 0x0

    const/4 v0, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x3e

    move-object v3, v15

    move-object v15, v0

    invoke-static/range {v12 .. v17}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lui/i;->j:Ljava/lang/String;

    iput-object v1, v4, Ldj/x;->e:Ldj/y;

    iput-object v2, v4, Ldj/x;->h:Lui/i;

    const/4 v0, 0x4

    iput v0, v4, Ldj/x;->k:I

    invoke-virtual {v3, v2, v4}, Lti/w;->s(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_2

    if-ne v0, v5, :cond_15

    return-object v5

    :cond_14
    return-object v7

    :goto_a
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "updatePairItem error "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_c

    :goto_b
    iget-object v2, v2, Lui/i;->j:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "updatePairItem: intent="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_15
    :goto_c
    return-object v7
.end method
