.class public final Lcom/honeyspace/core/repository/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/database/DenyIconDataSource;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/data/db/IconDB;

.field public final h:Lkotlinx/coroutines/CoroutineScope;

.field public final i:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final j:Landroid/content/Context;

.field public final k:Ljava/lang/String;

.field public l:Ljava/util/List;

.field public final m:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Lcom/honeyspace/data/db/IconDB;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Landroid/content/Context;)V
    .locals 6
    .param p4    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "database"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/core/repository/o;->e:Lcom/honeyspace/data/db/IconDB;

    iput-object p2, p0, Lcom/honeyspace/core/repository/o;->h:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/core/repository/o;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p4, p0, Lcom/honeyspace/core/repository/o;->j:Landroid/content/Context;

    const-string p1, "DenyIconDataSourceImpl"

    iput-object p1, p0, Lcom/honeyspace/core/repository/o;->k:Ljava/lang/String;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/core/repository/m;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/honeyspace/core/repository/m;-><init>(Lcom/honeyspace/core/repository/o;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p2

    move-object v1, p3

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/core/repository/o;->m:Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/core/repository/o;->m:Lkotlinx/coroutines/Job;

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/honeyspace/core/repository/n;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/honeyspace/core/repository/n;-><init>(Lcom/honeyspace/core/repository/o;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x1

    invoke-static {v1, v0, p0, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final addDenyListIconToDb(Lcom/honeyspace/sdk/database/entity/DenyIconData;)V
    .locals 9

    const-string v0, "denyIconData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/o;->a()V

    iget-object v0, p0, Lcom/honeyspace/core/repository/o;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lcom/honeyspace/core/repository/o;->l:Ljava/util/List;

    if-eqz v2, :cond_0

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    iget-object v3, p0, Lcom/honeyspace/core/repository/o;->h:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lcom/honeyspace/core/repository/o;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/core/repository/k;

    invoke-direct {v6, p0, p1, v1}, Lcom/honeyspace/core/repository/k;-><init>(Lcom/honeyspace/core/repository/o;Lcom/honeyspace/sdk/database/entity/DenyIconData;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    :try_start_1
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_1
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final clearDenyListIconDb()V
    .locals 9

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/o;->a()V

    iget-object v0, p0, Lcom/honeyspace/core/repository/o;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lcom/honeyspace/core/repository/o;->l:Ljava/util/List;

    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/List;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    iget-object v3, p0, Lcom/honeyspace/core/repository/o;->h:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lcom/honeyspace/core/repository/o;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/core/repository/l;

    invoke-direct {v6, p0, v1}, Lcom/honeyspace/core/repository/l;-><init>(Lcom/honeyspace/core/repository/o;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    :try_start_1
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_1
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getDenyIconData(Ljava/lang/String;)Lcom/honeyspace/sdk/database/entity/DenyIconData;
    .locals 4

    const-string v0, "componentName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/o;->a()V

    iget-object v0, p0, Lcom/honeyspace/core/repository/o;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lcom/honeyspace/core/repository/o;->l:Ljava/util/List;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/DenyIconData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/DenyIconData;->getComponentName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v1, v2

    :cond_1
    check-cast v1, Lcom/honeyspace/sdk/database/entity/DenyIconData;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :cond_2
    :try_start_1
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_3
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/o;->k:Ljava/lang/String;

    return-object p0
.end method
