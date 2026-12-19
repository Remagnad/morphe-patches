.class public final Lxf/p;
.super Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;
.source "SourceFile"


# static fields
.field public static final n:F


# instance fields
.field public final e:Lcom/honeyspace/ui/common/parser/DataParser;

.field public final h:Lcom/honeyspace/ui/common/model/SpaceDataInjector;

.field public final i:Lcom/honeyspace/sdk/database/SpaceDataExtractor;

.field public final j:Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;

.field public final k:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

.field public final l:Ljava/lang/String;

.field public m:Landroid/view/ViewGroup;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getLOW_END_OPTIMIZATION()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x3f7ae148    # 0.98f

    goto :goto_0

    :cond_0
    const v0, 0x3f7f7cee    # 0.998f

    :goto_0
    sput v0, Lxf/p;->n:F

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/ui/common/parser/DataParser;Lcom/honeyspace/ui/common/model/SpaceDataInjector;Lcom/honeyspace/sdk/database/SpaceDataExtractor;Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "dataParser"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceDataInjector"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceDataExtractor"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "googleApprovalDump"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appWidgetHostHolder"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;-><init>()V

    iput-object p1, p0, Lxf/p;->e:Lcom/honeyspace/ui/common/parser/DataParser;

    iput-object p2, p0, Lxf/p;->h:Lcom/honeyspace/ui/common/model/SpaceDataInjector;

    iput-object p3, p0, Lxf/p;->i:Lcom/honeyspace/sdk/database/SpaceDataExtractor;

    iput-object p4, p0, Lxf/p;->j:Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;

    iput-object p5, p0, Lxf/p;->k:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    const-string p1, "OneUiSpace"

    iput-object p1, p0, Lxf/p;->l:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Landroid/os/Bundle;Z)Lcom/honeyspace/sdk/Honey;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p4

    new-instance v8, Lcom/honeyspace/sdk/HoneyInfo;

    const/4 v3, 0x0

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRefPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/sdk/HoneyInfo;-><init>(Lcom/honeyspace/sdk/Honey;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/f;)V

    new-instance v2, Lcom/honeyspace/sdk/HoneyData;

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x6

    const/4 v15, 0x0

    move-object v9, v2

    move-object/from16 v13, p3

    invoke-direct/range {v9 .. v15}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v0, v8, v2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->createHoney(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;)Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    if-eqz v2, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "addScreen() honey : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " enableDrawMonitor="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v1, :cond_0

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->setEnableDrawingMonitor()V

    :cond_0
    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v0

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    return-object v2
.end method

.method public final c(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p4, Lxf/e;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lxf/e;

    iget v1, v0, Lxf/e;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lxf/e;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Lxf/e;

    invoke-direct {v0, p0, p4}, Lxf/e;-><init>(Lxf/p;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lxf/e;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lxf/e;->i:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    :try_start_0
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_1
    const-string p4, "OneUiSpace addScreens"

    invoke-static {p4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iput v4, v0, Lxf/e;->i:I

    invoke-virtual {p0, p1, p2, p3}, Lxf/p;->d(Landroid/view/ViewGroup;[BLandroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v3, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object v3

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public final compose(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    instance-of v5, v4, Lxf/g;

    if-eqz v5, :cond_0

    move-object v5, v4

    check-cast v5, Lxf/g;

    iget v6, v5, Lxf/g;->m:I

    const/high16 v7, -0x80000000

    and-int v8, v6, v7

    if-eqz v8, :cond_0

    sub-int/2addr v6, v7

    iput v6, v5, Lxf/g;->m:I

    goto :goto_0

    :cond_0
    new-instance v5, Lxf/g;

    invoke-direct {v5, v0, v4}, Lxf/g;-><init>(Lxf/p;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v4, v5, Lxf/g;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    iget v7, v5, Lxf/g;->m:I

    sget-object v8, Lmm/n;->a:Lmm/n;

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-eqz v7, :cond_4

    if-eq v7, v11, :cond_3

    if-eq v7, v10, :cond_2

    if-ne v7, v9, :cond_1

    invoke-static {v4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    iget-object v0, v5, Lxf/g;->j:Landroid/os/Bundle;

    iget-object v1, v5, Lxf/g;->i:[B

    iget-object v2, v5, Lxf/g;->h:Landroid/view/ViewGroup;

    iget-object v3, v5, Lxf/g;->e:Lxf/p;

    :try_start_0
    invoke-static {v4}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v15, v0

    move-object v13, v1

    move-object v14, v2

    move-object v12, v3

    goto :goto_1

    :cond_4
    invoke-static {v4}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object v1, v0, Lxf/p;->m:Landroid/view/ViewGroup;

    :try_start_1
    const-string v4, "OneUiSpace compose"

    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iput-object v0, v5, Lxf/g;->e:Lxf/p;

    iput-object v1, v5, Lxf/g;->h:Landroid/view/ViewGroup;

    iput-object v2, v5, Lxf/g;->i:[B

    iput-object v3, v5, Lxf/g;->j:Landroid/os/Bundle;

    iput v11, v5, Lxf/g;->m:I

    invoke-super {v0, v1, v2, v3, v5}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->compose(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v4, v6, :cond_5

    return-object v6

    :cond_5
    move-object v12, v0

    move-object v14, v1

    move-object v13, v2

    move-object v15, v3

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllHoneyGroupData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    new-instance v2, Lxf/i;

    const/16 v16, 0x0

    move-object v11, v2

    invoke-direct/range {v11 .. v16}, Lxf/i;-><init>(Lxf/p;[BLandroid/view/ViewGroup;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)V

    iput-object v1, v5, Lxf/g;->e:Lxf/p;

    iput-object v1, v5, Lxf/g;->h:Landroid/view/ViewGroup;

    iput-object v1, v5, Lxf/g;->i:[B

    iput-object v1, v5, Lxf/g;->j:Landroid/os/Bundle;

    iput v10, v5, Lxf/g;->m:I

    invoke-static {v0, v2, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_6

    return-object v6

    :cond_6
    :goto_2
    return-object v8

    :cond_7
    :try_start_2
    const-string v0, "fillDefaultData"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iget-object v0, v12, Lxf/p;->e:Lcom/honeyspace/ui/common/parser/DataParser;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->fillDefaultData()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    iput-object v1, v5, Lxf/g;->e:Lxf/p;

    iput-object v1, v5, Lxf/g;->h:Landroid/view/ViewGroup;

    iput-object v1, v5, Lxf/g;->i:[B

    iput-object v1, v5, Lxf/g;->j:Landroid/os/Bundle;

    iput v9, v5, Lxf/g;->m:I

    invoke-virtual {v12, v14, v13, v15, v5}, Lxf/p;->c(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_8

    return-object v6

    :cond_8
    :goto_3
    return-object v8

    :catchall_0
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :catchall_1
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
.end method

.method public final configurationChanged(Landroid/content/Context;Landroid/content/res/Configuration;IZ)V
    .locals 14

    move-object v2, p0

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    const-string v0, "uiContext"

    move-object v1, p1

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "newConfig"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->isUIModeChanged(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->onUiModeChanged(Landroid/content/Context;)V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneys()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v7, v3, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v7, :cond_1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    const/4 v3, 0x1

    if-eqz v6, :cond_3

    iget v7, v4, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v8, 0x5

    if-ne v7, v8, :cond_3

    move v7, v3

    goto :goto_1

    :cond_3
    move v7, v0

    :goto_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v8

    sget-object v9, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->GESTURE:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {v8, v9}, Lcom/honeyspace/sdk/HoneySystemController;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result v8

    if-nez v8, :cond_5

    if-eqz v7, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v8

    goto :goto_3

    :cond_5
    :goto_2
    sget-object v8, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    :goto_3
    if-eqz v7, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v7

    sget-object v9, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {v7, v9}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_6
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v11}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v11

    if-ne v11, v8, :cond_7

    move v11, v3

    goto :goto_5

    :cond_7
    move v11, v0

    :goto_5
    if-eqz v11, :cond_8

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    new-instance v1, Lmm/f;

    invoke-direct {v1, v7, v9}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1}, Lmm/f;->a()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-virtual {v1}, Lmm/f;->b()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Ljava/util/List;

    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-le v7, v3, :cond_a

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "configurationChanged() : CurrentScreen size is over 1. "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_a
    iget-object v7, v2, Lxf/p;->k:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->refreshHost()V

    const-string v7, "null cannot be cast to non-null type com.honeyspace.sdk.Honey"

    invoke-static {v1, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v7}, Lcom/honeyspace/sdk/Honey;->setEnableDrawingMonitor()V

    invoke-interface {v1, v4, v5, v6}, Lcom/honeyspace/sdk/ConfigurationHandler;->configurationChanged(Landroid/content/res/Configuration;IZ)V

    const/4 v7, 0x0

    invoke-static {v1, v0, v3, v7}, Lcom/honeyspace/sdk/BackgroundEffectOperator$DefaultImpls;->checkAndUpdateBackgroundEffect$default(Lcom/honeyspace/sdk/BackgroundEffectOperator;ZILjava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "configurationChanged() firstScreen = "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v3

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneySpaceScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getMainDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v10

    const/4 v11, 0x0

    new-instance v12, Lxf/l;

    const/4 v13, 0x0

    const/4 v7, 0x0

    move-object v0, v12

    move-object v2, p0

    move-object v3, v8

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    invoke-direct/range {v0 .. v7}, Lxf/l;-><init>(Lcom/honeyspace/sdk/HoneyScreen;Lxf/p;Ljava/util/List;Landroid/content/res/Configuration;IZLkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    move-object v2, v9

    move-object v3, v10

    move-object v4, v11

    move-object v5, v12

    move-object v7, v13

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_b
    return-void
.end method

.method public final d(Landroid/view/ViewGroup;[BLandroid/os/Bundle;)V
    .locals 11

    if-eqz p2, :cond_0

    iget-object v0, p0, Lxf/p;->h:Lcom/honeyspace/ui/common/model/SpaceDataInjector;

    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/common/model/SpaceDataInjector;->injectSpaceData([B)V

    :cond_0
    iget-object p2, p0, Lxf/p;->k:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->refreshHost()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p2

    invoke-interface {p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllScreens()Ljava/util/List;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "compose() screenList : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lcom/honeyspace/sdk/HoneyType;->HOME_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v5, 0x1

    if-le v3, v5, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "compose() : HomeScreen size is over 1. "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    if-eqz v2, :cond_a

    iget-object v0, p0, Lxf/p;->m:Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    move v0, v5

    goto :goto_1

    :cond_4
    move v0, v1

    :goto_1
    if-eqz v0, :cond_6

    iget-object v0, p0, Lxf/p;->m:Landroid/view/ViewGroup;

    const-string v3, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v0, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    const-string v3, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v0, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->semIsResumed()Z

    move-result v0

    if-eqz v0, :cond_6

    move v0, v5

    goto :goto_3

    :cond_6
    move v0, v1

    :goto_3
    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getLastScreenType()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getScreen(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p0, p1, v2, p3, v5}, Lxf/p;->b(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Landroid/os/Bundle;Z)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    goto :goto_4

    :cond_7
    invoke-virtual {p0, p1, v2, p3, v5}, Lxf/p;->b(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Landroid/os/Bundle;Z)Lcom/honeyspace/sdk/Honey;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {p0, p1, v0, p3, v1}, Lxf/p;->b(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Landroid/os/Bundle;Z)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    :goto_4
    if-nez v0, :cond_8

    goto :goto_5

    :cond_8
    move-object v2, v0

    goto :goto_6

    :cond_9
    :goto_5
    invoke-virtual {p0, p1, v2, p3, v5}, Lxf/p;->b(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Landroid/os/Bundle;Z)Lcom/honeyspace/sdk/Honey;

    move-result-object p3

    move-object v2, p3

    :goto_6
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->goToLastInnerMode()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneySpaceScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getMainDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    const/4 v8, 0x0

    new-instance v9, Lxf/f;

    const/4 v7, 0x0

    move-object v1, v9

    move-object v3, p0

    move-object v5, p2

    move-object v6, p1

    invoke-direct/range {v1 .. v7}, Lxf/f;-><init>(Lcom/honeyspace/sdk/Honey;Lxf/p;Ljava/util/List;Ljava/lang/String;Landroid/view/ViewGroup;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x2

    const/4 v10, 0x0

    move-object v5, p3

    move-object v6, v0

    move-object v7, v8

    move-object v8, v9

    move v9, p0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_8

    :cond_a
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_7
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {p0, p1, v0, p3, v1}, Lxf/p;->b(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Landroid/os/Bundle;Z)Lcom/honeyspace/sdk/Honey;

    goto :goto_7

    :cond_b
    :goto_8
    return-void
.end method

.method public final dump(Ljava/lang/String;Ljava/io/PrintWriter;ZLjava/util/List;)V
    .locals 1

    const-string v0, "prefix"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "writer"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeys"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p3, :cond_0

    iget-object p0, p0, Lxf/p;->j:Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;

    invoke-virtual {p0, p1, p2, p4}, Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;->dump(Ljava/lang/String;Ljava/io/PrintWriter;Ljava/util/List;)V

    goto :goto_2

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_1
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    instance-of v0, p4, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v0, :cond_1

    invoke-interface {p0, p4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 p4, 0x0

    invoke-virtual {p3, p1, p2, p4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->dump(Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    goto :goto_1

    :cond_3
    :goto_2
    return-void
.end method

.method public final extractSpaceData(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lxf/p;->i:Lcom/honeyspace/sdk/database/SpaceDataExtractor;

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/database/SpaceDataExtractor;->extract(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getRootView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lxf/p;->m:Landroid/view/ViewGroup;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lxf/p;->l:Ljava/lang/String;

    return-object p0
.end method

.method public final onCreate()V
    .locals 3

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->onCreate()V

    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->clearIconMap()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v0

    const-string v1, "OverviewToggleOnHomeTop"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lxf/o;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lxf/o;-><init>(Lxf/p;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneySpaceScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method
