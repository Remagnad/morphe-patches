.class public final Lpf/u;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public i:Landroid/content/pm/LauncherActivityInfo;

.field public j:Ljava/util/Iterator;

.field public k:Ljava/lang/Object;

.field public l:I

.field public final synthetic m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final synthetic n:Landroid/content/pm/LauncherActivityInfo;

.field public final synthetic o:Lcom/honeyspace/sdk/source/entity/ComponentKey;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Landroid/content/pm/LauncherActivityInfo;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpf/u;->m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object p2, p0, Lpf/u;->n:Landroid/content/pm/LauncherActivityInfo;

    iput-object p3, p0, Lpf/u;->o:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lpf/u;

    iget-object v0, p0, Lpf/u;->n:Landroid/content/pm/LauncherActivityInfo;

    iget-object v1, p0, Lpf/u;->o:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object p0, p0, Lpf/u;->m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-direct {p1, p0, v0, v1, p2}, Lpf/u;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Landroid/content/pm/LauncherActivityInfo;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpf/u;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpf/u;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpf/u;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lpf/u;->l:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    const-string v8, "info.componentName.packageName"

    const/4 v9, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v9, :cond_3

    if-eq v2, v7, :cond_2

    if-eq v2, v6, :cond_1

    if-ne v2, v5, :cond_0

    iget-object v2, v0, Lpf/u;->j:Ljava/util/Iterator;

    iget-object v7, v0, Lpf/u;->i:Landroid/content/pm/LauncherActivityInfo;

    iget-object v10, v0, Lpf/u;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v11, v0, Lpf/u;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v14, v5

    move-object v5, v10

    move-object v10, v2

    move-object v2, v11

    goto/16 :goto_4

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Lpf/u;->k:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    iget-object v7, v0, Lpf/u;->j:Ljava/util/Iterator;

    iget-object v10, v0, Lpf/u;->i:Landroid/content/pm/LauncherActivityInfo;

    iget-object v11, v0, Lpf/u;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v12, v0, Lpf/u;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v5, v11

    move-object v11, v12

    move-object/from16 v12, p1

    goto/16 :goto_5

    :cond_2
    iget-object v2, v0, Lpf/u;->j:Ljava/util/Iterator;

    iget-object v10, v0, Lpf/u;->i:Landroid/content/pm/LauncherActivityInfo;

    iget-object v11, v0, Lpf/u;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v12, v0, Lpf/u;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    iget-object v2, v0, Lpf/u;->k:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;

    iget-object v10, v0, Lpf/u;->j:Ljava/util/Iterator;

    iget-object v11, v0, Lpf/u;->i:Landroid/content/pm/LauncherActivityInfo;

    iget-object v12, v0, Lpf/u;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v13, v0, Lpf/u;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v14, p1

    goto/16 :goto_1

    :cond_4
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lpf/u;->m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v10, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iget-object v11, v0, Lpf/u;->n:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v11}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v10, v12}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->isExistOnHome(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a

    iget-object v10, v0, Lpf/u;->o:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v12

    iget-object v13, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    invoke-interface {v13, v12}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->getHomeItems(Ljava/lang/String;)Ljava/util/List;

    move-result-object v12

    if-eqz v12, :cond_a

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "addPostPositionItem : "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v2, v14}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getItemType()I

    move-result v14

    if-eqz v14, :cond_6

    if-eq v14, v9, :cond_5

    goto/16 :goto_3

    :cond_5
    iget-object v14, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    invoke-virtual {v14, v13}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->addWidgetItem(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V

    goto/16 :goto_3

    :cond_6
    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getResultState()Z

    move-result v14

    if-eqz v14, :cond_7

    return-object v3

    :cond_7
    iget-object v14, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    iput-object v2, v0, Lpf/u;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v10, v0, Lpf/u;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v11, v0, Lpf/u;->i:Landroid/content/pm/LauncherActivityInfo;

    iput-object v12, v0, Lpf/u;->j:Ljava/util/Iterator;

    iput-object v13, v0, Lpf/u;->k:Ljava/lang/Object;

    iput v9, v0, Lpf/u;->l:I

    check-cast v14, Ljf/q;

    invoke-virtual {v14, v10, v0}, Ljf/q;->u(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v1, :cond_8

    return-object v1

    :cond_8
    move-object/from16 v16, v13

    move-object v13, v2

    move-object/from16 v2, v16

    move-object/from16 v17, v12

    move-object v12, v10

    move-object/from16 v10, v17

    :goto_1
    check-cast v14, Llf/b0;

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v5, "addAppItem : "

    invoke-direct {v15, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v13, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v13, v14, v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/b0;Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V

    invoke-virtual {v11}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v13, v0, Lpf/u;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v12, v0, Lpf/u;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v11, v0, Lpf/u;->i:Landroid/content/pm/LauncherActivityInfo;

    iput-object v10, v0, Lpf/u;->j:Ljava/util/Iterator;

    iput-object v4, v0, Lpf/u;->k:Ljava/lang/Object;

    iput v7, v0, Lpf/u;->l:I

    invoke-static {v13, v2, v14, v5, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/lang/String;Llf/b0;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/jvm/internal/SuspendLambda;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_9

    return-object v1

    :cond_9
    move-object v2, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    :goto_2
    move-object/from16 v16, v12

    move-object v12, v2

    move-object/from16 v2, v16

    move-object/from16 v17, v11

    move-object v11, v10

    move-object/from16 v10, v17

    :goto_3
    const/4 v5, 0x4

    goto/16 :goto_0

    :cond_a
    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    if-eqz v2, :cond_10

    iget-object v2, v0, Lpf/u;->m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v5, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iget-object v7, v0, Lpf/u;->n:Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v7}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5, v10}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->isExistOnFrontHome(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_10

    iget-object v5, v0, Lpf/u;->o:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v10

    iget-object v11, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    invoke-interface {v11, v10}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->getFrontHomeItems(Ljava/lang/String;)Ljava/util/List;

    move-result-object v10

    if-eqz v10, :cond_10

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "addPostPositionItem(front) : "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v2, v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getItemType()I

    move-result v12

    if-eqz v12, :cond_c

    if-eq v12, v9, :cond_b

    goto :goto_4

    :cond_b
    iget-object v12, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    invoke-virtual {v12, v11}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->addWidgetItem(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    goto :goto_4

    :cond_c
    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getResultState()Z

    move-result v12

    if-eqz v12, :cond_d

    return-object v3

    :cond_d
    iget-object v12, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    iput-object v2, v0, Lpf/u;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v5, v0, Lpf/u;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v7, v0, Lpf/u;->i:Landroid/content/pm/LauncherActivityInfo;

    iput-object v10, v0, Lpf/u;->j:Ljava/util/Iterator;

    iput-object v11, v0, Lpf/u;->k:Ljava/lang/Object;

    iput v6, v0, Lpf/u;->l:I

    check-cast v12, Ljf/q;

    invoke-virtual {v12, v5, v0}, Ljf/q;->u(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v1, :cond_e

    return-object v1

    :cond_e
    move-object/from16 v16, v11

    move-object v11, v2

    move-object/from16 v2, v16

    move-object/from16 v17, v10

    move-object v10, v7

    move-object/from16 v7, v17

    :goto_5
    check-cast v12, Llf/b0;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "addAppItem(front) : "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v13}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v11, v12, v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/b0;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    invoke-virtual {v10}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v13, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v11, v0, Lpf/u;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v5, v0, Lpf/u;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v10, v0, Lpf/u;->i:Landroid/content/pm/LauncherActivityInfo;

    iput-object v7, v0, Lpf/u;->j:Ljava/util/Iterator;

    iput-object v4, v0, Lpf/u;->k:Ljava/lang/Object;

    const/4 v14, 0x4

    iput v14, v0, Lpf/u;->l:I

    invoke-static {v11, v2, v12, v13, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/lang/String;Llf/b0;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/jvm/internal/SuspendLambda;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_f

    return-object v1

    :cond_f
    move-object v2, v11

    move-object/from16 v16, v10

    move-object v10, v7

    move-object/from16 v7, v16

    goto/16 :goto_4

    :cond_10
    return-object v3
.end method
