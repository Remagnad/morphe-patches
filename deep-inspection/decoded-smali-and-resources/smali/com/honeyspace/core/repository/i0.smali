.class public final Lcom/honeyspace/core/repository/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/database/HoneyDataSource;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lv8/i;

.field public final h:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lv8/i;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "dataCache"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    const-string p1, "HoneyDataSourceImpl"

    iput-object p1, p0, Lcom/honeyspace/core/repository/i0;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final clearAll(Ljava/lang/String;)V
    .locals 9

    const-string v0, "reason"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lv8/i;->o:Lv8/a;

    const/4 v3, 0x0

    iput v3, v2, Lv8/a;->a:I

    iget-object v2, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->clear()V

    iget-object v2, p0, Lv8/i;->p:Lv8/a;

    iput v3, v2, Lv8/a;->a:I

    iget-object v2, p0, Lv8/i;->m:Ljava/util/List;

    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/util/List;->clear()V

    iget-object v2, p0, Lv8/i;->q:Lv8/a;

    iput v3, v2, Lv8/a;->a:I

    iget-object v2, p0, Lv8/i;->n:Ljava/util/List;

    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/List;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    iget-object v3, p0, Lv8/i;->h:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lv8/i;->i:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v5, 0x0

    new-instance v6, Lv8/b;

    invoke-direct {v6, p0, p1, v1}, Lv8/b;-><init>(Lv8/i;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    :try_start_1
    const-string p0, "multiPositions"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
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

.method public final close()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    iget-object p0, p0, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {p0}, Lf3/d0;->d()V

    return-void
.end method

.method public final deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V
    .locals 4

    const-string v0, "itemData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reason"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "deleteItem : "

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v1, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    monitor-enter v1

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v3, p0, Lv8/i;->n:Ljava/util/List;

    if-eqz v3, :cond_0

    invoke-interface {v3, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const-string p0, "multiPositions"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    monitor-exit v1

    const-string v0, "item"

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v1

    new-instance v2, Lp8/t;

    const/4 v3, 0x2

    invoke-direct {v2, p0, p2, v3, p1}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    const/4 p1, 0x3

    invoke-virtual {p0, p1, v0, v1, v2}, Lv8/i;->e(ILjava/lang/String;ILum/a;)V

    return-void

    :cond_2
    :try_start_1
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_3
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final deleteItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;Ljava/lang/String;)V
    .locals 4

    const-string v0, "itemGroupData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reason"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "deleteItemGroup : "

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v1, p0, Lv8/i;->m:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    monitor-enter v1

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lv8/i;->m:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    const-string v0, "item_group"

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    new-instance v2, Lp8/t;

    const/4 v3, 0x3

    invoke-direct {v2, p0, p2, v3, p1}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p0, v3, v0, v1, v2}, Lv8/i;->e(ILjava/lang/String;ILum/a;)V

    return-void

    :cond_0
    :try_start_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final deleteMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;Ljava/lang/String;)V
    .locals 4

    const-string v0, "multiDisplayPosition"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reason"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "deleteMultiDisplayPosition : "

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v1, p0, Lv8/i;->n:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    monitor-enter v1

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lv8/i;->n:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    const-string v0, "multi_display_position"

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getId()I

    move-result v1

    new-instance v2, Lp8/t;

    const/4 v3, 0x4

    invoke-direct {v2, p0, p2, v3, p1}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    const/4 p1, 0x3

    invoke-virtual {p0, p1, v0, v1, v2}, Lv8/i;->e(ILjava/lang/String;ILum/a;)V

    :goto_0
    return-void

    :cond_1
    :try_start_1
    const-string p0, "multiPositions"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_2
    const-string p0, "multiPositions"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final getAllHoneyData()Ljava/util/List;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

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

.method public final getAllHoneyGroupData()Ljava/util/List;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v0, p0, Lv8/i;->m:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lv8/i;->m:Ljava/util/List;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_0
    :try_start_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getAllScreens()Ljava/util/List;
    .locals 2

    const/16 v0, -0xa

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0, v0, v1}, Lv8/i;->c(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getHiddenAppList()Ljava/util/List;
    .locals 5

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz p0, :cond_3

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-static {v1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_3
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

    :cond_4
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 4

    .line 1
    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    .line 2
    invoke-virtual {p0}, Lv8/i;->g()V

    .line 3
    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    monitor-enter v0

    .line 4
    :try_start_0
    iget-object p0, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz p0, :cond_0

    .line 5
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    .line 6
    new-instance v2, Lf3/c;

    const/4 v3, 0x1

    invoke-direct {v2, p1, v3}, Lf3/c;-><init>(II)V

    new-instance p1, Lu4/o0;

    const/16 v3, 0xa

    invoke-direct {p1, v3, v2}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 7
    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    const-string p1, "id: Int): ItemData? {\n  \u2026             .findFirst()"

    .line 8
    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-virtual {p0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 10
    check-cast p0, Lcom/honeyspace/sdk/database/entity/ItemData;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    monitor-exit v0

    return-object p0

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

    .line 12
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getHoneyData(ILjava/lang/String;)Ljava/util/List;
    .locals 8

    const-string v0, "component"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    invoke-virtual {p0}, Lv8/i;->g()V

    .line 41
    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    monitor-enter v0

    .line 42
    :try_start_0
    iget-object p0, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz p0, :cond_7

    .line 43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 44
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    .line 45
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_5

    .line 46
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v4

    const/4 v6, 0x1

    if-eq v4, p1, :cond_4

    .line 47
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v4

    sget-object v7, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v4, v7, :cond_1

    goto :goto_1

    .line 48
    :cond_1
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 49
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerId()I

    move-result v3

    if-ne v3, p1, :cond_2

    move v3, v6

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v5

    :goto_2
    if-eqz v3, :cond_3

    goto :goto_3

    :cond_3
    move v3, v5

    goto :goto_4

    :cond_4
    :goto_3
    move v3, v6

    :goto_4
    if-eqz v3, :cond_5

    move v5, v6

    :cond_5
    if-eqz v5, :cond_0

    .line 50
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 51
    :cond_6
    invoke-static {v1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    monitor-exit v0

    return-object p0

    :cond_7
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

    :cond_8
    const-string p0, "items"

    .line 53
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;
    .locals 9

    const-string v0, "containerType"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    invoke-virtual {p0}, Lv8/i;->g()V

    .line 26
    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    monitor-enter v0

    .line 27
    :try_start_0
    iget-object p0, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz p0, :cond_9

    .line 28
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 29
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    .line 30
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, p2, :cond_1

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v5

    if-eq v5, p1, :cond_7

    .line 31
    :cond_1
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v5

    sget-object v7, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/4 v8, 0x0

    if-ne v5, v7, :cond_2

    goto :goto_3

    .line 32
    :cond_2
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 33
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerId()I

    move-result v5

    if-ne v5, p2, :cond_3

    move v5, v6

    goto :goto_1

    :cond_3
    move v5, v8

    :goto_1
    if-eqz v5, :cond_5

    .line 34
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v4

    goto :goto_2

    :cond_4
    move-object v4, v1

    :goto_2
    if-ne v4, p1, :cond_5

    move v4, v6

    goto :goto_4

    :cond_5
    :goto_3
    move v4, v8

    :goto_4
    if-eqz v4, :cond_6

    goto :goto_5

    :cond_6
    move v6, v8

    :cond_7
    :goto_5
    if-eqz v6, :cond_0

    .line 35
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 36
    :cond_8
    invoke-static {v2}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    monitor-exit v0

    return-object p0

    :cond_9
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

    :cond_a
    const-string p0, "items"

    .line 38
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getHoneyData(Lcom/honeyspace/sdk/database/field/ItemType;)Ljava/util/List;
    .locals 4

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    invoke-virtual {p0}, Lv8/i;->g()V

    .line 15
    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    monitor-enter v0

    .line 16
    :try_start_0
    iget-object p0, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz p0, :cond_3

    .line 17
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 18
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    .line 19
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v3

    if-ne v3, p1, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_0

    .line 20
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 21
    :cond_2
    invoke-static {v1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    monitor-exit v0

    return-object p0

    :cond_3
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

    :cond_4
    const-string p0, "items"

    .line 23
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getHoneyDeepShortcutData(Ljava/lang/String;)Ljava/util/List;
    .locals 5

    const-string v0, "intent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz p0, :cond_5

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_5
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

    :cond_6
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0, p1}, Lv8/i;->b(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p0

    return-object p0
.end method

.method public final getHoneyGroupData(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;
    .locals 5

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayType"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    invoke-virtual {p0}, Lv8/i;->g()V

    .line 5
    iget-object v0, p0, Lv8/i;->m:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    monitor-enter v0

    .line 6
    :try_start_0
    iget-object p0, p0, Lv8/i;->m:Ljava/util/List;

    if-eqz p0, :cond_3

    .line 7
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    .line 8
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v4

    if-ne v4, p2, :cond_1

    .line 9
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v4

    if-ne v4, p3, :cond_1

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    if-ne v3, p4, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_0

    move-object v1, v2

    .line 10
    :cond_2
    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    monitor-exit v0

    return-object v1

    :cond_3
    :try_start_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_4
    const-string p0, "itemGroups"

    .line 12
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;
    .locals 1

    const-string v0, "displayType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0, p1, p2}, Lv8/i;->c(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;
    .locals 1

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0, p1, p2}, Lv8/i;->d(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getHoneyGroupDataById(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;
    .locals 5

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayType"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v0, p0, Lv8/i;->m:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lv8/i;->m:Ljava/util/List;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v4

    if-ne v4, p2, :cond_1

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    if-ne v4, p3, :cond_1

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    if-ne v3, p4, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_0

    move-object v1, v2

    :cond_2
    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :cond_3
    :try_start_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_4
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getMultiDisplayPosition(I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    iget-object v0, p0, Lv8/i;->n:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lv8/i;->n:Ljava/util/List;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v2, Lf3/c;

    const/4 v3, 0x2

    invoke-direct {v2, p1, v3}, Lf3/c;-><init>(II)V

    new-instance p1, Lu4/o0;

    const/16 v3, 0xb

    invoke-direct {p1, v3, v2}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    const-string p1, "itemDataId: Int): MultiD\u2026             .findFirst()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_0
    :try_start_1
    const-string p0, "multiPositions"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_1
    const-string p0, "multiPositions"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getNewHoneyGroupId()I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object p0, p0, Lv8/i;->p:Lv8/a;

    iget v0, p0, Lv8/a;->a:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lv8/a;->a:I

    return v0
.end method

.method public final getNewHoneyId()I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object p0, p0, Lv8/i;->o:Lv8/a;

    iget v0, p0, Lv8/a;->a:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lv8/a;->a:I

    return v0
.end method

.method public final getNewMultiDisplayPositionId()I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object p0, p0, Lv8/i;->q:Lv8/a;

    iget v0, p0, Lv8/a;->a:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lv8/a;->a:I

    return v0
.end method

.method public final getScreen(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0, p1}, Lv8/i;->b(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p0

    return-object p0
.end method

.method public final getScreen(Ljava/lang/String;)Ljava/util/List;
    .locals 1

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0, p1, v0}, Lv8/i;->d(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final getUnhiddenAppList()Ljava/util/List;
    .locals 6

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz p0, :cond_3

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v4, v5, :cond_1

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-ne v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-static {v1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_3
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

    :cond_4
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V
    .locals 4

    const-string v0, "itemData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "insertItem : "

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v1, p0, Lv8/i;->l:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    monitor-enter v1

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv8/i;->o:Lv8/a;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Lv8/a;->a(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    const-string v0, "item"

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v1

    new-instance v2, Lv8/c;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p1, v3}, Lv8/c;-><init>(Lv8/i;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v0, v1, v2}, Lv8/i;->e(ILjava/lang/String;ILum/a;)V

    return-void

    :cond_0
    :try_start_1
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_1
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final insertItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V
    .locals 4

    const-string v0, "itemGroupData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "insertItemGroup : "

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v1, p0, Lv8/i;->m:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    monitor-enter v1

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lv8/i;->m:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv8/i;->p:Lv8/a;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Lv8/a;->a(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    const-string v0, "item_group"

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    new-instance v2, Lv8/d;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p1, v3}, Lv8/d;-><init>(Lv8/i;Lcom/honeyspace/sdk/database/entity/ItemGroupData;I)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v0, v1, v2}, Lv8/i;->e(ILjava/lang/String;ILum/a;)V

    return-void

    :cond_0
    :try_start_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V
    .locals 8

    const-string v0, "multiDisplayPosition"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v0, p0, Lv8/i;->n:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lv8/i;->l:Ljava/util/List;

    if-eqz v2, :cond_6

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v6

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getItemId()I

    move-result v7

    if-ne v6, v7, :cond_2

    move v6, v4

    goto :goto_0

    :cond_2
    move v6, v5

    :goto_0
    if-eqz v6, :cond_1

    goto :goto_1

    :cond_3
    move-object v3, v1

    :goto_1
    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v2

    if-nez v2, :cond_4

    invoke-virtual {v3, p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->setMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insertMultiDisplayPosition : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, p0, Lv8/i;->n:Ljava/util/List;

    if-eqz v2, :cond_5

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lv8/i;->q:Lv8/a;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lv8/a;->a(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    const-string v0, "multi_display_position"

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getId()I

    move-result v1

    new-instance v2, Lv8/e;

    invoke-direct {v2, p0, p1, v5}, Lv8/e;-><init>(Lv8/i;Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;I)V

    invoke-virtual {p0, v4, v0, v1, v2}, Lv8/i;->e(ILjava/lang/String;ILum/a;)V

    :goto_2
    return-void

    :cond_5
    :try_start_1
    const-string p0, "multiPositions"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_7
    const-string p0, "multiPositions"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V
    .locals 7

    const-string v0, "itemData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "updateItem : "

    invoke-virtual {v0}, Lv8/i;->g()V

    iget-object v2, v0, Lv8/i;->l:Ljava/util/List;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    monitor-enter v2

    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lv8/i;->l:Ljava/util/List;

    if-eqz v1, :cond_2

    new-instance v4, Landroidx/compose/ui/platform/e;

    const/16 v5, 0x13

    invoke-direct {v4, v5, p1}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    new-instance v5, Lu4/o0;

    const/16 v6, 0xd

    invoke-direct {v5, v6, v4}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {v1, v5}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    iget-object v1, v0, Lv8/i;->l:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lv8/i;->o:Lv8/a;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Lv8/a;->a(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    const-string v1, "item"

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    new-instance v3, Lv8/c;

    const/4 v4, 0x1

    invoke-direct {v3, v0, p1, v4}, Lv8/c;-><init>(Lv8/i;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    const/4 v4, 0x2

    invoke-virtual {v0, v4, v1, v2, v3}, Lv8/i;->e(ILjava/lang/String;ILum/a;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0, p1}, Lv8/i;->f(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_0
    return-void

    :cond_1
    :try_start_1
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_2
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v2

    throw p0

    :cond_3
    const-string p0, "items"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final updateItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V
    .locals 7

    const-string v0, "itemGroupData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "updateItemGroup : "

    invoke-virtual {p0}, Lv8/i;->g()V

    iget-object v1, p0, Lv8/i;->m:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    monitor-enter v1

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lv8/i;->m:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Landroidx/compose/ui/platform/e;

    const/16 v5, 0x14

    invoke-direct {v4, v5, p1}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    new-instance v5, Lu4/o0;

    const/16 v6, 0xc

    invoke-direct {v5, v6, v4}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {v3, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v3

    const-string v4, "itemGroupData: ItemGroup\u2026             .findFirst()"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0}, Luh/a;->d(Ljava/util/List;)Ljava/util/Collection;

    invoke-interface {v0, v3}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv8/i;->m:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lv8/i;->p:Lv8/a;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Lv8/a;->a(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    const-string v0, "item_group"

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    new-instance v2, Lv8/d;

    const/4 v3, 0x1

    invoke-direct {v2, p0, p1, v3}, Lv8/d;-><init>(Lv8/i;Lcom/honeyspace/sdk/database/entity/ItemGroupData;I)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1, v0, v1, v2}, Lv8/i;->e(ILjava/lang/String;ILum/a;)V

    return-void

    :cond_0
    :try_start_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_2
    const-string p0, "itemGroups"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V
    .locals 1

    const-string v0, "multiDisplayPosition"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/i0;->e:Lv8/i;

    invoke-virtual {p0, p1}, Lv8/i;->f(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    return-void
.end method
