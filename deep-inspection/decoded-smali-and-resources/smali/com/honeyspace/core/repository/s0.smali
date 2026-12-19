.class public final Lcom/honeyspace/core/repository/s0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneySystemSource;
.implements Lcom/honeyspace/sdk/source/OverviewEventSource;
.implements Lcom/honeyspace/sdk/source/TaskbarEventSource;


# instance fields
.field public final e:Lcom/honeyspace/core/repository/e1;

.field public final h:Lcom/honeyspace/core/repository/t2;

.field public final i:Lcom/honeyspace/core/repository/t0;

.field public final j:Lcom/honeyspace/core/repository/q1;

.field public final k:Lcom/honeyspace/core/repository/PredictionDataSourceImpl;

.field public final l:Lcom/honeyspace/sdk/source/RecentTaskDataSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/t0;Lcom/honeyspace/core/repository/q1;Lcom/honeyspace/core/repository/PredictionDataSourceImpl;Lcom/honeyspace/sdk/source/RecentTaskDataSource;Lcom/honeyspace/core/repository/e1;Lcom/honeyspace/core/repository/t2;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "iconSourceImpl"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageSourceImpl"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "predictionDataSourceImpl"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentTaskDataSourceImpl"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overviewEventTracker"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarEventTracker"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p5, p0, Lcom/honeyspace/core/repository/s0;->e:Lcom/honeyspace/core/repository/e1;

    iput-object p6, p0, Lcom/honeyspace/core/repository/s0;->h:Lcom/honeyspace/core/repository/t2;

    iput-object p1, p0, Lcom/honeyspace/core/repository/s0;->i:Lcom/honeyspace/core/repository/t0;

    iput-object p2, p0, Lcom/honeyspace/core/repository/s0;->j:Lcom/honeyspace/core/repository/q1;

    iput-object p3, p0, Lcom/honeyspace/core/repository/s0;->k:Lcom/honeyspace/core/repository/PredictionDataSourceImpl;

    iput-object p4, p0, Lcom/honeyspace/core/repository/s0;->l:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    return-void
.end method


# virtual methods
.method public final getIconSource()Lcom/honeyspace/sdk/source/IconSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/s0;->i:Lcom/honeyspace/core/repository/t0;

    return-object p0
.end method

.method public final getOverviewEvent()Lkotlinx/coroutines/flow/Flow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/s0;->e:Lcom/honeyspace/core/repository/e1;

    iget-object p0, p0, Lcom/honeyspace/core/repository/e1;->i:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public final getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/s0;->j:Lcom/honeyspace/core/repository/q1;

    return-object p0
.end method

.method public final getPredictionDataSource()Lcom/honeyspace/sdk/source/PredictionDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/s0;->k:Lcom/honeyspace/core/repository/PredictionDataSourceImpl;

    return-object p0
.end method

.method public final getRecentTaskDataSource()Lcom/honeyspace/sdk/source/RecentTaskDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/s0;->l:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    return-object p0
.end method

.method public final getTaskbarEvent()Lkotlinx/coroutines/flow/Flow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/s0;->h:Lcom/honeyspace/core/repository/t2;

    iget-object p0, p0, Lcom/honeyspace/core/repository/t2;->i:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public final invokeEvent(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/s0;->e:Lcom/honeyspace/core/repository/e1;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/e1;->invokeEvent(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
