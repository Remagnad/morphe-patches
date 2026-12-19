.class public final Lcom/honeyspace/core/repository/PredictionDataSourceImpl$initPredicationData$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/app/prediction/AppPredictor$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->initPredicationData(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/core/repository/PredictionDataSourceImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/PredictionDataSourceImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl$initPredicationData$2;->this$0:Lcom/honeyspace/core/repository/PredictionDataSourceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTargetsAvailable(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/app/prediction/AppTarget;",
            ">;)V"
        }
    .end annotation

    const-string v0, "targets"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl$initPredicationData$2;->this$0:Lcom/honeyspace/core/repository/PredictionDataSourceImpl;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "TYPE_RECOMMENDED_WIDGETS updated: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl$initPredicationData$2;->this$0:Lcom/honeyspace/core/repository/PredictionDataSourceImpl;

    invoke-static {p0}, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;->access$getAppTargets$p(Lcom/honeyspace/core/repository/PredictionDataSourceImpl;)Ljava/util/Map;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
