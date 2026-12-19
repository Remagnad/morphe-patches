.class public final Ljb/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lmb/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final i:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

.field public final j:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final k:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final l:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

.field public final m:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

.field public final n:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/sdk/source/RecentTaskDataSource;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconItemDataCreator"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentTaskDataSource"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljb/d;->e:Landroid/content/Context;

    iput-object p2, p0, Ljb/d;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p3, p0, Ljb/d;->i:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iput-object p4, p0, Ljb/d;->j:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p5, p0, Ljb/d;->k:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object p6, p0, Ljb/d;->l:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iput-object p7, p0, Ljb/d;->m:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    const-string p1, "HistoryRepositoryImpl"

    iput-object p1, p0, Ljb/d;->n:Ljava/lang/String;

    return-void
.end method

.method public static f(Ljava/util/List;)Ljava/lang/String;
    .locals 7

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    sget-object v1, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->COMPONENT1:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v2

    const-string v3, ""

    if-le v0, v2, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    sget-object v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->COMPONENT2:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v4

    if-le v0, v4, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    sget-object v4, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->ORIENTATION:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v5

    if-le v0, v5, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    sget-object v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->COUNT:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v6

    if-gt v0, v6, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v2

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v4

    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "3"

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    sget-object v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->COMPONENT3:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v6

    if-gt v4, v6, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v3

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v3, p0

    check-cast v3, Ljava/lang/String;

    :cond_2
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_1
    return-object v3
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 2

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljb/d;->k:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    :goto_0
    iget-object p0, p0, Ljb/d;->j:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-interface {p0, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1
    sget-object p0, Lnm/o;->e:Lnm/o;

    return-object p0
.end method

.method public final b(Landroid/content/ComponentName;Ljava/lang/Integer;Ljava/util/List;)Ljava/lang/String;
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

.method public final c(Lcom/honeyspace/ui/common/util/GroupTask;Ljava/util/List;)Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v4

    const/4 v5, 0x2

    const/4 v6, 0x3

    if-nez v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, v6

    :goto_0
    if-ne v4, v6, :cond_6

    if-eqz v2, :cond_3

    and-int/lit8 v2, v3, 0x10

    if-eqz v2, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v8

    invoke-static {v8}, Lgi/k;->j(Ljava/lang/Object;)V

    move v9, v6

    goto :goto_1

    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v8

    invoke-static {v8}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 v9, 0x5

    :goto_1
    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    move-object/from16 v17, v8

    move-object v8, v2

    move-object/from16 v2, v17

    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getTopTaskPercent()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v10

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellLeftTaskPercent()F

    move-result v10

    move/from16 v17, v9

    move-object v9, v8

    move/from16 v8, v17

    goto/16 :goto_6

    :cond_3
    and-int/lit8 v2, v3, 0x8

    if-eqz v2, :cond_4

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v8

    invoke-static {v8}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v9

    move-object/from16 v17, v8

    move v8, v5

    move-object/from16 v5, v17

    goto :goto_3

    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v9

    invoke-static {v9}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 v8, 0x4

    :goto_3
    and-int/lit8 v3, v3, 0x10

    if-eqz v3, :cond_5

    invoke-static {v9}, Lgi/k;->j(Ljava/lang/Object;)V

    goto :goto_4

    :cond_5
    move-object/from16 v17, v9

    move-object v9, v2

    move-object/from16 v2, v17

    :goto_4
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLeftTaskPercent()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v10

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellTopTaskPercent()F

    move-result v10

    goto :goto_6

    :cond_6
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    if-eqz v2, :cond_7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getTopTaskPercent()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellTopTaskPercent()F

    move-result v10

    move-object v5, v3

    move-object v9, v8

    move v3, v2

    move v8, v6

    goto :goto_5

    :cond_7
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLeftTaskPercent()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellLeftTaskPercent()F

    move-result v10

    move-object v9, v8

    move v8, v5

    move-object v5, v3

    move v3, v2

    :goto_5
    const/4 v2, 0x0

    :goto_6
    iget-object v11, v9, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v11}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v11

    iget-object v12, v9, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v12, v12, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v0, v11, v12, v1}, Ljb/d;->b(Landroid/content/ComponentName;Ljava/lang/Integer;Ljava/util/List;)Ljava/lang/String;

    move-result-object v11

    iget-object v12, v5, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v12}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v12

    iget-object v13, v5, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v13, v13, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v0, v12, v13, v1}, Ljb/d;->b(Landroid/content/ComponentName;Ljava/lang/Integer;Ljava/util/List;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-nez v13, :cond_8

    move v13, v14

    goto :goto_7

    :cond_8
    move v13, v15

    :goto_7
    const-string v16, ""

    if-nez v13, :cond_12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_9

    move v13, v14

    goto :goto_8

    :cond_9
    move v13, v15

    :goto_8
    if-eqz v13, :cond_a

    goto/16 :goto_e

    :cond_a
    iget-object v9, v9, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v9, v9, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    iget-object v5, v5, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v5, v5, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ";"

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    if-ne v4, v6, :cond_11

    if-eqz v2, :cond_b

    iget-object v4, v2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    goto :goto_9

    :cond_b
    const/4 v4, 0x0

    :goto_9
    if-eqz v2, :cond_c

    iget-object v6, v2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v6, :cond_c

    iget v6, v6, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_a

    :cond_c
    const/4 v6, 0x0

    :goto_a
    invoke-virtual {v0, v4, v6, v1}, Ljb/d;->b(Landroid/content/ComponentName;Ljava/lang/Integer;Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_d

    goto :goto_b

    :cond_d
    move v14, v15

    :goto_b
    if-eqz v14, :cond_e

    return-object v16

    :cond_e
    if-eqz v2, :cond_f

    iget-object v1, v2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    goto :goto_c

    :cond_f
    const/4 v1, 0x0

    :goto_c
    if-eqz v2, :cond_10

    iget-object v2, v2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v2, :cond_10

    iget v2, v2, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_d

    :cond_10
    const/4 v2, 0x0

    :goto_d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_11
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getPairRecentItem() info="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v5

    :cond_12
    :goto_e
    return-object v16
.end method

.method public final d(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p3, Ljb/a;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Ljb/a;

    iget v1, v0, Ljb/a;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ljb/a;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Ljb/a;

    invoke-direct {v0, p0, p3}, Ljb/a;-><init>(Ljb/d;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p3, v6, Ljb/a;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v6, Ljb/a;->i:I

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

    iget-object v1, p0, Ljb/d;->i:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 p0, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v7, 0xc

    const/4 v8, 0x0

    iput v2, v6, Ljb/a;->i:I

    move v2, p0

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    check-cast p3, Lcom/honeyspace/sdk/source/entity/IconItem;

    new-instance p0, Llb/a;

    invoke-direct {p0, p3}, Llb/a;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    return-object p0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method public final e(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Ljb/b;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ljb/b;

    iget v3, v2, Ljb/b;->n:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ljb/b;->n:I

    goto :goto_0

    :cond_0
    new-instance v2, Ljb/b;

    invoke-direct {v2, v0, v1}, Ljb/b;-><init>(Ljb/d;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Ljb/b;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Ljb/b;->n:I

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x2

    if-eqz v4, :cond_4

    if-eq v4, v8, :cond_3

    if-eq v4, v9, :cond_2

    if-ne v4, v5, :cond_1

    iget-object v0, v2, Ljb/b;->k:Lcom/honeyspace/ui/common/util/GroupTask;

    iget-object v4, v2, Ljb/b;->j:Ljava/util/Iterator;

    iget-object v9, v2, Ljb/b;->i:Ljava/util/List;

    iget-object v10, v2, Ljb/b;->h:Ljava/util/List;

    iget-object v11, v2, Ljb/b;->e:Ljb/d;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v8, v6

    move/from16 v19, v5

    move-object v5, v1

    move/from16 v1, v19

    goto/16 :goto_19

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Ljb/b;->h:Ljava/util/List;

    iget-object v4, v2, Ljb/b;->e:Ljb/d;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    iget-object v0, v2, Ljb/b;->e:Ljb/d;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object v0, v2, Ljb/b;->e:Ljb/d;

    iput v8, v2, Ljb/b;->n:I

    iget-object v1, v0, Ljb/d;->m:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    invoke-static {v1, v6, v2, v8, v7}, Lcom/honeyspace/sdk/source/RecentTaskDataSource$DefaultImpls;->getRecentTaskData$default(Lcom/honeyspace/sdk/source/RecentTaskDataSource;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_5

    return-object v3

    :cond_5
    :goto_1
    check-cast v1, Ljava/util/List;

    iget-object v4, v0, Ljb/d;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance v10, Ljb/c;

    invoke-direct {v10, v0, v7}, Ljb/c;-><init>(Ljb/d;Lkotlin/coroutines/Continuation;)V

    iput-object v0, v2, Ljb/b;->e:Ljb/d;

    iput-object v1, v2, Ljb/b;->h:Ljava/util/List;

    iput v9, v2, Ljb/b;->n:I

    invoke-static {v4, v10, v2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_6

    return-object v3

    :cond_6
    move-object/from16 v19, v4

    move-object v4, v0

    move-object v0, v1

    move-object/from16 v1, v19

    :goto_2
    check-cast v1, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "rawTasks : "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    sget-object v10, Lcom/honeyspace/ui/common/util/GroupTask;->Companion:Lcom/honeyspace/ui/common/util/GroupTask$Companion;

    iget-object v11, v4, Ljb/d;->e:Landroid/content/Context;

    invoke-virtual {v10, v0, v11}, Lcom/honeyspace/ui/common/util/GroupTask$Companion;->convertTaskList(Ljava/util/List;Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iget-object v11, v4, Ljb/d;->l:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v12

    invoke-static {v12}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-object v12, Lcom/honeyspace/sdk/database/field/HiddenType;->GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-interface {v11, v12}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems(Lcom/honeyspace/sdk/database/field/HiddenType;)Ljava/util/List;

    move-result-object v11

    invoke-static {v11}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/util/GroupTask;->hasMultipleTasks()Z

    move-result v14

    if-nez v14, :cond_a

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :cond_7
    :goto_4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_11

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v15}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v16

    if-eqz v16, :cond_7

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v7

    iget-object v7, v7, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v7}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static/range {v16 .. v16}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v16

    if-eqz v16, :cond_8

    invoke-virtual/range {v16 .. v16}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v8, v16

    goto :goto_5

    :cond_8
    const/4 v8, 0x0

    :goto_5
    invoke-static {v7, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v7

    iget-object v7, v7, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v7, v7, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-virtual {v15}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v8

    if-ne v7, v8, :cond_9

    goto/16 :goto_a

    :cond_9
    const/4 v7, 0x0

    const/4 v8, 0x1

    goto :goto_4

    :cond_a
    invoke-virtual {v4, v13, v10}, Ljb/d;->c(Lcom/honeyspace/ui/common/util/GroupTask;Ljava/util/List;)Ljava/lang/String;

    move-result-object v7

    const-string v8, ";"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v14

    invoke-static {v7, v14}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_6
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_e

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v18, v5

    check-cast v18, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual/range {v18 .. v18}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v18

    if-eqz v18, :cond_c

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->length()I

    move-result v18

    if-nez v18, :cond_b

    goto :goto_7

    :cond_b
    move/from16 v18, v6

    goto :goto_8

    :cond_c
    :goto_7
    const/16 v18, 0x1

    :goto_8
    if-nez v18, :cond_d

    invoke-virtual {v14, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    const/4 v5, 0x3

    goto :goto_6

    :cond_e
    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_11

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_10

    invoke-static {v7}, Ljb/d;->f(Ljava/util/List;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lgi/k;->j(Ljava/lang/Object;)V

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v14, v6}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Ljb/d;->f(Ljava/util/List;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v15, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    goto :goto_a

    :cond_f
    const/4 v6, 0x0

    goto :goto_9

    :cond_10
    :goto_a
    const/4 v5, 0x1

    goto :goto_b

    :cond_11
    const/4 v5, 0x0

    :goto_b
    if-nez v5, :cond_1e

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget-object v5, v5, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v5}, Landroid/content/Intent;->getFlags()I

    move-result v5

    const/high16 v6, 0x800000

    and-int/2addr v5, v6

    if-ne v5, v6, :cond_12

    goto :goto_c

    :cond_12
    invoke-virtual {v13}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v5

    if-nez v5, :cond_13

    goto :goto_d

    :cond_13
    invoke-virtual {v13}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v5, v5, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget-object v5, v5, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v5}, Landroid/content/Intent;->getFlags()I

    move-result v5

    and-int/2addr v5, v6

    if-ne v5, v6, :cond_14

    goto :goto_c

    :cond_14
    invoke-virtual {v13}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v5

    if-eqz v5, :cond_15

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v5, v5, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget-object v5, v5, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v5}, Landroid/content/Intent;->getFlags()I

    move-result v5

    and-int/2addr v5, v6

    if-ne v5, v6, :cond_15

    :goto_c
    const/4 v5, 0x1

    goto :goto_e

    :cond_15
    :goto_d
    const/4 v5, 0x0

    :goto_e
    if-nez v5, :cond_1c

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/util/GroupTask;->hasMultipleTasks()Z

    move-result v6

    if-nez v6, :cond_19

    iget v6, v5, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v6}, Lcom/samsung/android/knox/SemPersonaManager;->isSecureFolderId(I)Z

    move-result v6

    const-string v7, " , "

    if-eqz v6, :cond_16

    iget v6, v5, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-virtual {v5}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getPackageName()Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v13, "SecureFolderApp : "

    invoke-direct {v8, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v8, 0x0

    goto :goto_10

    :cond_16
    iget v6, v5, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v6}, Lcom/samsung/android/knox/SemPersonaManager;->isKnoxId(I)Z

    move-result v6

    if-eqz v6, :cond_17

    const-string v6, "persist.sys.knox.device_owner"

    const/4 v8, 0x0

    invoke-static {v6, v8}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_18

    const/4 v6, 0x1

    goto :goto_f

    :cond_17
    const/4 v8, 0x0

    :cond_18
    move v6, v8

    :goto_f
    if-eqz v6, :cond_1a

    iget v6, v5, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-virtual {v5}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getPackageName()Ljava/lang/String;

    move-result-object v5

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "SeparatedApp : "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_10
    const/4 v5, 0x1

    goto :goto_11

    :cond_19
    const/4 v8, 0x0

    :cond_1a
    move v5, v8

    :goto_11
    if-eqz v5, :cond_1b

    goto :goto_12

    :cond_1b
    move v5, v8

    goto :goto_13

    :cond_1c
    const/4 v8, 0x0

    :goto_12
    const/4 v5, 0x1

    :goto_13
    if-eqz v5, :cond_1d

    goto :goto_14

    :cond_1d
    move v5, v8

    goto :goto_15

    :cond_1e
    const/4 v8, 0x0

    :goto_14
    const/4 v5, 0x1

    :goto_15
    if-nez v5, :cond_1f

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1f
    move v6, v8

    const/4 v5, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x1

    goto/16 :goto_3

    :cond_20
    move v8, v6

    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v11, v4

    move-object v4, v0

    move-object/from16 v19, v10

    move-object v10, v9

    move-object/from16 v9, v19

    :cond_21
    :goto_16
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/util/GroupTask;

    iput-object v11, v2, Ljb/b;->e:Ljb/d;

    iput-object v10, v2, Ljb/b;->h:Ljava/util/List;

    iput-object v9, v2, Ljb/b;->i:Ljava/util/List;

    iput-object v4, v2, Ljb/b;->j:Ljava/util/Iterator;

    iput-object v0, v2, Ljb/b;->k:Lcom/honeyspace/ui/common/util/GroupTask;

    const/4 v1, 0x3

    iput v1, v2, Ljb/b;->n:I

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/GroupTask;->hasMultipleTasks()Z

    move-result v5

    if-eqz v5, :cond_24

    invoke-virtual {v11, v0, v9}, Ljb/d;->c(Lcom/honeyspace/ui/common/util/GroupTask;Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_22

    const/4 v6, 0x1

    goto :goto_17

    :cond_22
    move v6, v8

    :goto_17
    if-eqz v6, :cond_23

    const/4 v5, 0x0

    goto :goto_18

    :cond_23
    new-instance v6, Llb/a;

    iget-object v7, v11, Ljb/d;->i:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v12, -0x1

    invoke-virtual {v7, v12, v5}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createPairItem(ILjava/lang/String;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v5

    invoke-direct {v6, v5}, Llb/a;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    move-object v5, v6

    goto :goto_18

    :cond_24
    new-instance v5, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v6

    iget-object v6, v6, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v6}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    const-string v7, "groupTask.task1.key.component"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v7, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v12

    iget-object v12, v12, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v12, v12, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-virtual {v7, v12}, Lcom/honeyspace/common/utils/SemWrapper;->semOf(I)Landroid/os/UserHandle;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-virtual {v11, v5, v9, v2}, Ljb/d;->d(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    :goto_18
    if-ne v5, v3, :cond_25

    return-object v3

    :cond_25
    :goto_19
    check-cast v5, Llb/a;

    if-eqz v5, :cond_2c

    invoke-interface {v10, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2c

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_26
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_29

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v12, v7

    check-cast v12, Llb/a;

    iget-object v12, v12, Llb/a;->h:Lcom/honeyspace/ui/common/util/GroupTask;

    if-eqz v12, :cond_27

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/GroupTask;->getTasks()Ljava/util/List;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/honeyspace/ui/common/util/GroupTask;->isTaskEquals(Ljava/util/List;)Z

    move-result v12

    const/4 v13, 0x1

    if-ne v12, v13, :cond_28

    move v12, v13

    goto :goto_1a

    :cond_27
    const/4 v13, 0x1

    :cond_28
    move v12, v8

    :goto_1a
    if-eqz v12, :cond_26

    goto :goto_1b

    :cond_29
    const/4 v13, 0x1

    const/4 v7, 0x0

    :goto_1b
    if-eqz v7, :cond_2a

    move v6, v13

    goto :goto_1c

    :cond_2a
    move v6, v8

    :goto_1c
    if-nez v6, :cond_21

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/GroupTask;->hasMultipleTasks()Z

    move-result v6

    if-nez v6, :cond_2b

    invoke-virtual {v5}, Llb/a;->a()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_21

    :cond_2b
    invoke-virtual {v5, v0}, Llb/a;->c(Lcom/honeyspace/ui/common/util/GroupTask;)V

    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "Add History Item : "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_2c
    const/4 v13, 0x1

    goto/16 :goto_16

    :cond_2d
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "result : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v10
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ljb/d;->n:Ljava/lang/String;

    return-object p0
.end method
