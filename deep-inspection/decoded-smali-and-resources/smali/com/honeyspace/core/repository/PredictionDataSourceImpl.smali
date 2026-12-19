.class public final Lcom/honeyspace/core/repository/PredictionDataSourceImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/PredictionDataSource;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private apm:Landroid/app/prediction/AppPredictionManager;

.field private appTargets:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Landroid/app/prediction/AppTarget;",
            ">;>;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private predictors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/app/prediction/AppPredictor;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->context:Landroid/content/Context;

    const-string v0, "PredictionDataSourceImpl"

    iput-object v0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->tag:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->appTargets:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->predictors:Ljava/util/Map;

    const-class v0, Landroid/app/prediction/AppPredictionManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/prediction/AppPredictionManager;

    iput-object p1, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->apm:Landroid/app/prediction/AppPredictionManager;

    return-void
.end method

.method public static final synthetic access$getAppTargets$p(Lcom/honeyspace/core/repository/PredictionDataSourceImpl;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->appTargets:Ljava/util/Map;

    return-object p0
.end method

.method private final initPredicationData(I)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->apm:Landroid/app/prediction/AppPredictionManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "apm!!.createAppPredictio\u2026d()\n                    )"

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invalid type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->predictors:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->apm:Landroid/app/prediction/AppPredictionManager;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    new-instance v2, Landroid/app/prediction/AppPredictionContext$Builder;

    iget-object v3, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/app/prediction/AppPredictionContext$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "widgets"

    invoke-virtual {v2, v3}, Landroid/app/prediction/AppPredictionContext$Builder;->setUiSurface(Ljava/lang/String;)Landroid/app/prediction/AppPredictionContext$Builder;

    move-result-object v2

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v2, v3}, Landroid/app/prediction/AppPredictionContext$Builder;->setExtras(Landroid/os/Bundle;)Landroid/app/prediction/AppPredictionContext$Builder;

    move-result-object v2

    const/16 v3, 0x14

    invoke-virtual {v2, v3}, Landroid/app/prediction/AppPredictionContext$Builder;->setPredictedTargetCount(I)Landroid/app/prediction/AppPredictionContext$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/prediction/AppPredictionContext$Builder;->build()Landroid/app/prediction/AppPredictionContext;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/prediction/AppPredictionManager;->createAppPredictionSession(Landroid/app/prediction/AppPredictionContext;)Landroid/app/prediction/AppPredictor;

    move-result-object v1

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v2, Lcom/honeyspace/core/repository/PredictionDataSourceImpl$initPredicationData$2;

    invoke-direct {v2, p0}, Lcom/honeyspace/core/repository/PredictionDataSourceImpl$initPredicationData$2;-><init>(Lcom/honeyspace/core/repository/PredictionDataSourceImpl;)V

    check-cast v2, Landroid/app/prediction/AppPredictor$Callback;

    invoke-virtual {v1, v0, v2}, Landroid/app/prediction/AppPredictor;->registerPredictionUpdates(Ljava/util/concurrent/Executor;Landroid/app/prediction/AppPredictor$Callback;)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->predictors:Ljava/util/Map;

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->predictors:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->apm:Landroid/app/prediction/AppPredictionManager;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    new-instance v2, Landroid/app/prediction/AppPredictionContext$Builder;

    iget-object v3, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/app/prediction/AppPredictionContext$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "suggested"

    invoke-virtual {v2, v3}, Landroid/app/prediction/AppPredictionContext$Builder;->setUiSurface(Ljava/lang/String;)Landroid/app/prediction/AppPredictionContext$Builder;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/app/prediction/AppPredictionContext$Builder;->setPredictedTargetCount(I)Landroid/app/prediction/AppPredictionContext$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/prediction/AppPredictionContext$Builder;->build()Landroid/app/prediction/AppPredictionContext;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/prediction/AppPredictionManager;->createAppPredictionSession(Landroid/app/prediction/AppPredictionContext;)Landroid/app/prediction/AppPredictor;

    move-result-object v1

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v2, Lcom/honeyspace/core/repository/PredictionDataSourceImpl$initPredicationData$1;

    invoke-direct {v2, p0}, Lcom/honeyspace/core/repository/PredictionDataSourceImpl$initPredicationData$1;-><init>(Lcom/honeyspace/core/repository/PredictionDataSourceImpl;)V

    check-cast v2, Landroid/app/prediction/AppPredictor$Callback;

    invoke-virtual {v1, v0, v2}, Landroid/app/prediction/AppPredictor;->registerPredictionUpdates(Ljava/util/concurrent/Executor;Landroid/app/prediction/AppPredictor$Callback;)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->predictors:Ljava/util/Map;

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_0
    return-void
.end method

.method private final makeAppTarget(Landroid/content/ComponentName;)Landroid/app/prediction/AppTarget;
    .locals 3

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "app:"

    invoke-static {v1, v0}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/app/prediction/AppTarget$Builder;

    new-instance v2, Landroid/app/prediction/AppTargetId;

    invoke-direct {v2, v0}, Landroid/app/prediction/AppTargetId;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0, p0}, Landroid/app/prediction/AppTarget$Builder;-><init>(Landroid/app/prediction/AppTargetId;Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/app/prediction/AppTarget$Builder;->setClassName(Ljava/lang/String;)Landroid/app/prediction/AppTarget$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/prediction/AppTarget$Builder;->build()Landroid/app/prediction/AppTarget;

    move-result-object p0

    const-string p1, "Builder(AppTargetId(id),\u2026ame(cn.className).build()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getPredictionData(I)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/app/prediction/AppTarget;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->appTargets:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-nez p0, :cond_0

    sget-object p0, Lnm/o;->e:Lnm/o;

    :cond_0
    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public initAllPredictionData()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->initPredicationData(I)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->initPredicationData(I)V

    return-void
.end method

.method public sendSuggestedAppsLaunchTarget(Landroid/content/ComponentName;)V
    .locals 2

    const-string v0, "cn"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->makeAppTarget(Landroid/content/ComponentName;)Landroid/app/prediction/AppTarget;

    move-result-object p1

    new-instance v0, Landroid/app/prediction/AppTargetEvent$Builder;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Landroid/app/prediction/AppTargetEvent$Builder;-><init>(Landroid/app/prediction/AppTarget;I)V

    invoke-virtual {v0}, Landroid/app/prediction/AppTargetEvent$Builder;->build()Landroid/app/prediction/AppTargetEvent;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->predictors:Ljava/util/Map;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/prediction/AppPredictor;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/app/prediction/AppPredictor;->notifyAppTargetEvent(Landroid/app/prediction/AppTargetEvent;)V

    :cond_0
    return-void
.end method

.method public updateAllPredictionData()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->updatePredictionData(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->updatePredictionData(I)V

    return-void
.end method

.method public updatePredictionData(I)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->predictors:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "requestPredictionUpdate "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->predictors:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/prediction/AppPredictor;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/prediction/AppPredictor;->requestPredictionUpdate()V

    :cond_1
    return-void
.end method
