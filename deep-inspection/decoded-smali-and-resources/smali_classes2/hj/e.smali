.class public final Lhj/e;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public final synthetic e:Lhj/z;


# direct methods
.method public constructor <init>(Lhj/z;)V
    .locals 0

    iput-object p1, p0, Lhj/e;->e:Lhj/z;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p1

    check-cast v0, Landroid/view/View;

    move-object/from16 v1, p2

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const-string v3, "view"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const v3, 0x7f1300f0

    const/4 v4, 0x0

    move-object/from16 v5, p0

    iget-object v5, v5, Lhj/e;->e:Lhj/z;

    if-eqz v2, :cond_1

    if-eqz v1, :cond_1

    iget-object v0, v5, Lhj/z;->n:Lej/a;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lej/a;->m:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    goto :goto_0

    :cond_0
    move-object v0, v4

    :goto_0
    invoke-static {v5, v0, v3}, Lhj/z;->a(Lhj/z;Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;I)V

    iget-object v0, v5, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    iget-object v6, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->s:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v7, 0x0

    new-instance v8, Ljj/e;

    invoke-direct {v8, v0, v1, v4}, Ljj/e;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto/16 :goto_13

    :cond_1
    if-nez v1, :cond_2

    iget-object v0, v5, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->t()V

    goto/16 :goto_13

    :cond_2
    instance-of v2, v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;

    if-eqz v2, :cond_3

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    invoke-static {v5, v0}, Lhj/z;->d(Lhj/z;I)V

    goto/16 :goto_13

    :cond_3
    iget-boolean v2, v5, Lhj/z;->j:Z

    if-eqz v2, :cond_20

    iget-object v2, v5, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "performClick : item="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v2, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->DISABLED:Lcom/honeyspace/sdk/source/entity/IconState;

    if-ne v3, v5, :cond_4

    const-string v0, "performClick : disabled"

    invoke-static {v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_13

    :cond_4
    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->APP_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eq v3, v5, :cond_7

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->APP_TIMER_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    if-eq v3, v5, :cond_7

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    instance-of v5, v3, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v5, :cond_5

    goto :goto_1

    :cond_5
    move-object v3, v4

    :goto_1
    if-eqz v3, :cond_6

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconState;->isGrayOrDimState()Z

    move-result v3

    if-ne v3, v7, :cond_6

    move v3, v7

    goto :goto_2

    :cond_6
    move v3, v6

    :goto_2
    if-eqz v3, :cond_7

    const-string v0, "performClick : grayOrDimState"

    invoke-static {v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_13

    :cond_7
    iget-object v3, v2, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->m:Lgi/a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    instance-of v8, v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v9, v3, Lgi/a;->e:Landroid/content/Context;

    if-eqz v8, :cond_8

    check-cast v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3, v5}, Lgi/a;->b(Lcom/honeyspace/sdk/source/entity/AppItem;)Landroid/content/Intent;

    move-result-object v3

    goto/16 :goto_c

    :cond_8
    instance-of v8, v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v8, :cond_15

    check-cast v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v8, v3, Lgi/a;->m:Lpi/k;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lki/a;->j:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v8, v8, Lpi/k;->a:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v8, v10}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v8

    invoke-interface {v8}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    if-nez v8, :cond_9

    goto :goto_3

    :cond_9
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v7, :cond_a

    move v8, v7

    goto :goto_4

    :cond_a
    :goto_3
    move v8, v6

    :goto_4
    const/high16 v10, 0x10000000

    if-eqz v8, :cond_b

    goto :goto_6

    :cond_b
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_c
    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    sget-object v13, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v14

    invoke-virtual {v13, v9, v14}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiWindow(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v13

    if-nez v13, :cond_c

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getLabel()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_d
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_e

    :goto_6
    move v3, v7

    goto/16 :goto_9

    :cond_e
    iget-object v3, v3, Lgi/a;->n:Lgi/b;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9}, Lgi/b;->a(Landroid/content/Context;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getData()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    const/4 v12, 0x3

    if-ne v11, v12, :cond_f

    move v11, v7

    goto :goto_7

    :cond_f
    move v11, v6

    :goto_7
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ne v12, v7, :cond_10

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    new-array v12, v7, [Ljava/lang/Object;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    aput-object v8, v12, v6

    const v8, 0x7f1300ad

    invoke-virtual {v11, v8, v12}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "{\n            context.re\u2026p_one, apps[0])\n        }"

    invoke-static {v8, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_8

    :cond_10
    const/4 v13, 0x2

    if-ne v12, v13, :cond_11

    if-eqz v11, :cond_11

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    new-array v12, v13, [Ljava/lang/Object;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    aput-object v13, v12, v6

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    aput-object v8, v12, v7

    const v8, 0x7f1300ae

    invoke-virtual {v11, v8, v12}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "{\n            context.re\u2026ps[0], apps[1])\n        }"

    invoke-static {v8, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_8

    :cond_11
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v11, 0x7f1300ac

    invoke-virtual {v8, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-string v11, "{\n            context.re\u2026e_pair_app_all)\n        }"

    invoke-static {v8, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_8
    new-instance v11, Landroid/content/Intent;

    invoke-direct {v11}, Landroid/content/Intent;-><init>()V

    const-string v12, "com.samsung.app.honeyspace.edge.appsedge.app.DeletePairAppActivity"

    invoke-virtual {v11, v9, v12}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v11, v10}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v12, "message"

    invoke-virtual {v11, v12, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v8, "itemInfo"

    invoke-virtual {v11, v8, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v9, v11}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    move v3, v6

    :goto_9
    if-eqz v3, :cond_15

    move-object v3, v1

    check-cast v3, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v3

    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    const-string v11, "com.samsung.app.honeyspace.edge.appsedge.action.LAUNCH_MULTI_ITEM"

    invoke-virtual {v8, v11}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v11, "com.samsung.app.honeyspace.edge.appsedge.app.AppLauncherService"

    invoke-virtual {v8, v9, v11}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v8, v10}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v10, "activity_launch_multi"

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getData()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v10, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v5, "isActivity"

    invoke-virtual {v8, v5, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v5, "launch_pair_app"

    invoke-virtual {v8, v5, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-eqz v3, :cond_14

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v5

    const-string v10, "isRecentItem"

    invoke-virtual {v8, v10, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v10, "leftTopTaskId"

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLeftTopTaskId()I

    move-result v11

    invoke-virtual {v8, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v10, "rightBottomTaskId"

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getRightBottomTaskId()I

    move-result v11

    invoke-virtual {v8, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v10, "cellTaskId"

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellTaskId()I

    move-result v11

    invoke-virtual {v8, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v10, "appsStackedVertically"

    invoke-virtual {v8, v10, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v10, "cellPosition"

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v11

    invoke-virtual {v8, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    if-eqz v5, :cond_12

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getTopTaskPercent()F

    move-result v10

    goto :goto_a

    :cond_12
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLeftTaskPercent()F

    move-result v10

    :goto_a
    const-string v11, "dividerRatio"

    invoke-virtual {v8, v11, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    if-eqz v5, :cond_13

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellLeftTaskPercent()F

    move-result v3

    goto :goto_b

    :cond_13
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellTopTaskPercent()F

    move-result v3

    :goto_b
    const-string v5, "cellDividerRatio"

    invoke-virtual {v8, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    :cond_14
    move-object v3, v8

    goto :goto_c

    :cond_15
    move-object v3, v4

    :goto_c
    if-nez v3, :cond_16

    move-object v3, v4

    goto :goto_d

    :cond_16
    const/high16 v5, 0xa000000

    invoke-static {v9, v6, v3, v5}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    :goto_d
    if-nez v3, :cond_17

    const-string v0, "performClick : pendingIntent is null"

    invoke-static {v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_13

    :cond_17
    iget-object v5, v2, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->v:Lhj/w;

    if-eqz v5, :cond_1f

    iget-object v4, v5, Lhj/w;->a:Ln8/b;

    invoke-virtual {v4, v0, v3}, Ln8/b;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lki/a;->g:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v2, v2, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v2, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_18

    goto :goto_e

    :cond_18
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v7, :cond_19

    move v6, v7

    :cond_19
    :goto_e
    instance-of v0, v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    if-eqz v0, :cond_1c

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result v2

    xor-int/2addr v2, v7

    sget-object v3, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    invoke-static {}, Lpi/c;->a()Ljava/lang/String;

    move-result-object v8

    const-string v9, "EG_2001"

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "cn.packageName"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "detail"

    invoke-interface {v13, v15, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v2, :cond_1a

    const-string v2, "Recent"

    goto :goto_f

    :cond_1a
    const-string v2, "Apps edge"

    :goto_f
    const-string v4, "source"

    invoke-interface {v13, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v14, 0xc

    const/4 v2, 0x0

    move-object v7, v3

    move-object/from16 p1, v1

    move-object v1, v15

    move-object v15, v2

    invoke-static/range {v7 .. v15}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    invoke-static {}, Lpi/c;->a()Ljava/lang/String;

    move-result-object v8

    const-string v9, "EG_2011"

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v13, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v6, :cond_1b

    const-string v0, "Tap_Tap"

    goto :goto_10

    :cond_1b
    const-string v0, "Touch and hold_Tap"

    :goto_10
    invoke-interface {v13, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v14, 0xc

    const/4 v15, 0x0

    move-object v7, v3

    invoke-static/range {v7 .. v15}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result v0

    if-nez v0, :cond_22

    invoke-static {}, Lpi/c;->a()Ljava/lang/String;

    move-result-object v8

    const-string v9, "EG_2013"

    const-string v10, "a"

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x18

    const/4 v15, 0x0

    move-object v7, v3

    invoke-static/range {v7 .. v15}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    goto/16 :goto_13

    :cond_1c
    move-object v0, v1

    instance-of v1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;

    if-eqz v1, :cond_22

    sget-object v8, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    invoke-static {}, Lpi/c;->a()Ljava/lang/String;

    move-result-object v9

    const-string v10, "EG_2008"

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-static {v2}, Ldn/n;->s0(Ljava/lang/CharSequence;)Z

    move-result v4

    xor-int/2addr v4, v7

    if-eqz v4, :cond_1d

    const-string v4, "&"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1d
    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_11

    :cond_1e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v1, "detail.toString()"

    invoke-static {v11, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x18

    const/16 v16, 0x0

    invoke-static/range {v8 .. v16}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result v0

    if-nez v0, :cond_22

    sget-object v1, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    invoke-static {}, Lpi/c;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "EG_2013"

    const-string v4, "b"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x18

    const/4 v9, 0x0

    invoke-static/range {v1 .. v9}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    goto :goto_13

    :cond_1f
    const-string v0, "panelClient"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_20
    move-object v0, v1

    iget-object v1, v5, Lhj/z;->n:Lej/a;

    if-eqz v1, :cond_21

    iget-object v1, v1, Lej/a;->m:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    goto :goto_12

    :cond_21
    move-object v1, v4

    :goto_12
    invoke-static {v5, v1, v3}, Lhj/z;->a(Lhj/z;Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;I)V

    iget-object v1, v5, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    iget-object v6, v1, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->s:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v7, 0x0

    new-instance v8, Ljj/e;

    invoke-direct {v8, v1, v0, v4}, Ljj/e;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_22
    :goto_13
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
