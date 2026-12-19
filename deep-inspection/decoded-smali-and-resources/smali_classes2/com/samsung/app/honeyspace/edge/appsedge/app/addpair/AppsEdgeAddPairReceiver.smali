.class public final Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;
.super Lt4/c;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic n:I


# instance fields
.field public dbHelper:Lti/w;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public iconItemDataCreator:Lcom/honeyspace/ui/common/model/IconItemDataCreator;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final j:Ljava/lang/String;

.field public final k:Lkotlinx/coroutines/CoroutineScope;

.field public l:Lci/b;

.field public logger:Lgi/l;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public m:Landroid/widget/Toast;

.field public mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public oldDatabaseMigration:Lti/b0;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public preferencesHelper:Lwi/a;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public settingUtils:Lpi/k;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lt4/c;-><init>(I)V

    const-string v1, "AppsEdge.AppsEdgeAddPairReceiver"

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->j:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v1, v0, v1}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->k:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public static final b(Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Lci/c;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lci/c;

    iget v4, v3, Lci/c;->o:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lci/c;->o:I

    goto :goto_0

    :cond_0
    new-instance v3, Lci/c;

    invoke-direct {v3, v0, v2}, Lci/c;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lci/c;->m:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Lci/c;->o:I

    sget-object v6, Lmm/n;->a:Lmm/n;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    packed-switch v5, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget v0, v3, Lci/c;->l:I

    iget-object v1, v3, Lci/c;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v3, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_1
    iget v0, v3, Lci/c;->l:I

    iget-object v1, v3, Lci/c;->j:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v5, v3, Lci/c;->i:Ljava/lang/String;

    iget-object v7, v3, Lci/c;->h:Ljava/lang/Object;

    check-cast v7, Landroid/content/Context;

    iget-object v9, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v2, v7

    move-object v7, v9

    goto/16 :goto_5

    :pswitch_2
    iget v0, v3, Lci/c;->l:I

    iget-object v1, v3, Lci/c;->i:Ljava/lang/String;

    iget-object v5, v3, Lci/c;->h:Ljava/lang/Object;

    check-cast v5, Landroid/content/Context;

    iget-object v7, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_3
    iget v0, v3, Lci/c;->l:I

    iget-object v1, v3, Lci/c;->k:Landroid/content/Context;

    iget-object v5, v3, Lci/c;->j:Ljava/lang/Object;

    check-cast v5, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    iget-object v7, v3, Lci/c;->i:Ljava/lang/String;

    iget-object v9, v3, Lci/c;->h:Ljava/lang/Object;

    check-cast v9, Landroid/content/Context;

    iget-object v10, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v22, v2

    move-object v2, v1

    move-object v1, v7

    move-object/from16 v7, v22

    goto/16 :goto_3

    :pswitch_4
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :pswitch_5
    iget-object v0, v3, Lci/c;->i:Ljava/lang/String;

    iget-object v1, v3, Lci/c;->h:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    iget-object v5, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v22, v2

    move-object v2, v0

    move-object v0, v5

    :goto_1
    move-object/from16 v5, v22

    goto :goto_2

    :pswitch_6
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "addPairItem pairInfo="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez v1, :cond_1

    const-string v1, "addPairItem : pairInfo is null"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->e()Lti/w;

    move-result-object v2

    iput-object v0, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    move-object/from16 v5, p1

    iput-object v5, v3, Lci/c;->h:Ljava/lang/Object;

    iput-object v1, v3, Lci/c;->i:Ljava/lang/String;

    iput v9, v3, Lci/c;->o:I

    iget-object v2, v2, Lti/w;->e:Lui/b;

    check-cast v2, Lui/h;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v10, "SELECT COUNT(position) FROM item WHERE container_id == -1"

    invoke-static {v7, v10}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v10

    new-instance v11, Landroid/os/CancellationSignal;

    invoke-direct {v11}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v12, Lui/e;

    const/4 v13, 0x7

    invoke-direct {v12, v2, v10, v13}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object v2, v2, Lui/h;->a:Lf3/d0;

    invoke-static {v2, v11, v12, v3}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_2

    goto/16 :goto_8

    :cond_2
    move-object/from16 v22, v2

    move-object v2, v1

    move-object v1, v5

    goto :goto_1

    :goto_2
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    const/16 v10, 0x16

    if-lt v5, v10, :cond_3

    const-string v2, "addPairItem() max size"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    new-array v5, v9, [Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v5, v7

    const v7, 0x7f13015a

    invoke-virtual {v2, v7, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "context.resources.getStr\u2026, FAVORITE_APP_MAX_COUNT)"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v8, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    iput-object v8, v3, Lci/c;->h:Ljava/lang/Object;

    iput-object v8, v3, Lci/c;->i:Ljava/lang/String;

    const/4 v5, 0x2

    iput v5, v3, Lci/c;->o:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->d(Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_a

    goto/16 :goto_8

    :cond_3
    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->e()Lti/w;

    move-result-object v7

    iput-object v0, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    iput-object v1, v3, Lci/c;->h:Ljava/lang/Object;

    iput-object v2, v3, Lci/c;->i:Ljava/lang/String;

    iput-object v0, v3, Lci/c;->j:Ljava/lang/Object;

    iput-object v1, v3, Lci/c;->k:Landroid/content/Context;

    iput v5, v3, Lci/c;->l:I

    const/4 v9, 0x3

    iput v9, v3, Lci/c;->o:I

    invoke-virtual {v7, v3}, Lti/w;->n(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v4, :cond_4

    goto/16 :goto_8

    :cond_4
    move-object v10, v0

    move-object v9, v1

    move v0, v5

    move-object v5, v10

    move-object v1, v2

    move-object v2, v9

    :goto_3
    check-cast v7, Ljava/util/List;

    iput-object v10, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    iput-object v9, v3, Lci/c;->h:Ljava/lang/Object;

    iput-object v1, v3, Lci/c;->i:Ljava/lang/String;

    iput-object v8, v3, Lci/c;->j:Ljava/lang/Object;

    iput-object v8, v3, Lci/c;->k:Landroid/content/Context;

    iput v0, v3, Lci/c;->l:I

    const/4 v11, 0x4

    iput v11, v3, Lci/c;->o:I

    invoke-virtual {v5, v2, v7, v1, v3}, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->c(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_5

    goto/16 :goto_8

    :cond_5
    move-object v5, v9

    move-object v7, v10

    :goto_4
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_6

    goto/16 :goto_7

    :cond_6
    iget-object v2, v7, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->iconItemDataCreator:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    if-eqz v2, :cond_d

    const/4 v9, -0x1

    invoke-virtual {v2, v9, v1}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createPairItem(ILjava/lang/String;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->isValid()Z

    move-result v9

    if-nez v9, :cond_7

    const-string v0, "addPairItem() is invalid.."

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_7
    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->e()Lti/w;

    move-result-object v9

    new-instance v10, Lui/i;

    const/4 v12, 0x0

    const/4 v13, 0x4

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x1f3

    move-object v11, v10

    move v14, v0

    move-object/from16 v20, v1

    invoke-direct/range {v11 .. v21}, Lui/i;-><init>(IIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;I)V

    iput-object v7, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    iput-object v5, v3, Lci/c;->h:Ljava/lang/Object;

    iput-object v1, v3, Lci/c;->i:Ljava/lang/String;

    iput-object v2, v3, Lci/c;->j:Ljava/lang/Object;

    iput v0, v3, Lci/c;->l:I

    const/4 v11, 0x5

    iput v11, v3, Lci/c;->o:I

    invoke-virtual {v9, v10, v3}, Lti/w;->q(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v4, :cond_8

    goto :goto_8

    :cond_8
    move-object/from16 v22, v5

    move-object v5, v1

    move-object v1, v2

    move-object/from16 v2, v22

    :goto_5
    iget-object v9, v7, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz v9, :cond_c

    new-instance v10, Lci/d;

    invoke-direct {v10, v7, v2, v1, v8}, Lci/d;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lkotlin/coroutines/Continuation;)V

    iput-object v7, v3, Lci/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    iput-object v5, v3, Lci/c;->h:Ljava/lang/Object;

    iput-object v8, v3, Lci/c;->i:Ljava/lang/String;

    iput-object v8, v3, Lci/c;->j:Ljava/lang/Object;

    iput v0, v3, Lci/c;->l:I

    const/4 v1, 0x6

    iput v1, v3, Lci/c;->o:I

    invoke-static {v9, v10, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_9

    goto :goto_8

    :cond_9
    move-object v1, v5

    move-object v3, v7

    :goto_6
    iget-object v2, v3, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->logger:Lgi/l;

    if-eqz v2, :cond_b

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "addPairItem() item="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", pos="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v3, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->j:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    :goto_7
    move-object v4, v6

    :goto_8
    return-object v4

    :cond_b
    const-string v0, "logger"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_c
    const-string v0, "mainDispatcher"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_d
    const-string v0, "iconItemDataCreator"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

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


# virtual methods
.method public final c(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p4, Lci/e;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lci/e;

    iget v1, v0, Lci/e;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lci/e;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Lci/e;

    invoke-direct {v0, p0, p4}, Lci/e;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lci/e;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lci/e;->l:I

    const/4 v3, 0x1

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eqz v2, :cond_4

    if-eq v2, v3, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lci/e;->i:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iget-object p3, v0, Lci/e;->h:Ljava/lang/String;

    iget-object p1, v0, Lci/e;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    :try_start_0
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v7, p0

    move-object p0, p1

    goto/16 :goto_2

    :catch_0
    move-exception p0

    goto/16 :goto_4

    :cond_3
    :goto_1
    iget-object p0, v0, Lci/e;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    :try_start_1
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_3

    :cond_4
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p4, ";"

    filled-new-array {p4}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p3, v2}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lgi/q;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v6

    :try_start_2
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getKey()Ljava/lang/String;

    move-result-object v8

    filled-new-array {p4}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    invoke-static {v8}, Lgi/q;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    invoke-static {p2, p4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2
    :try_end_2
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_1

    const-string p4, "context.resources.getStr\u2026                        )"

    if-eqz p2, :cond_6

    :try_start_3
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addPairItem() item is already added "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f130062

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p0, v0, Lci/e;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    iput v3, v0, Lci/e;->l:I

    invoke-virtual {p0, p1, p2, v0}, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->d(Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_8

    return-object v1

    :cond_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addPairItem() item is update "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f130057

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p0, v0, Lci/e;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    iput-object p3, v0, Lci/e;->h:Ljava/lang/String;

    iput-object v7, v0, Lci/e;->i:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput v5, v0, Lci/e;->l:I

    invoke-virtual {p0, p1, p2, v0}, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->d(Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_7

    return-object v1

    :cond_7
    :goto_2
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->e()Lti/w;

    move-result-object p1

    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p2

    iput-object p3, p2, Lui/i;->j:Ljava/lang/String;

    iput-object p0, v0, Lci/e;->e:Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    const/4 p3, 0x0

    iput-object p3, v0, Lci/e;->h:Ljava/lang/String;

    iput-object p3, v0, Lci/e;->i:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput v4, v0, Lci/e;->l:I

    invoke-virtual {p1, p2, v0}, Lti/w;->s(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_8

    return-object v1

    :cond_8
    :goto_3
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_3
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3 .. :try_end_3} :catch_1

    return-object p0

    :catch_1
    move-exception p1

    move-object v10, p1

    move-object p1, p0

    move-object p0, v10

    :goto_4
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "checkDuplicatedItems - "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_9
    const/4 p0, 0x0

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public final d(Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    new-instance v2, Lci/f;

    invoke-direct {v2, p0, p1, p2, v1}, Lci/f;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_1
    const-string p0, "mainDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final e()Lti/w;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->dbHelper:Lti/w;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "dbHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    invoke-super {p0, p1, p2}, Lt4/c;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onReceive: action="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->k:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v0, 0x0

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    new-instance v4, Lci/g;

    invoke-direct {v4, p0, p1, p2, v0}, Lci/g;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;Landroid/content/Context;Landroid/content/Intent;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    const-string p0, "ioDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method
