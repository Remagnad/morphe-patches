.class public final Ljd/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lpd/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

.field public final i:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final j:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

.field public final k:Lkotlinx/coroutines/CoroutineScope;

.field public final l:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final m:Lkd/d;

.field public final n:Ljava/lang/String;

.field public final o:Ljava/util/concurrent/CopyOnWriteArraySet;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/RecentTaskDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkd/d;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentTaskDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconItemDataCreator"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "suggestedItemsFacade"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljd/i;->e:Landroid/content/Context;

    iput-object p2, p0, Ljd/i;->h:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    iput-object p3, p0, Ljd/i;->i:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p4, p0, Ljd/i;->j:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iput-object p5, p0, Ljd/i;->k:Lkotlinx/coroutines/CoroutineScope;

    iput-object p6, p0, Ljd/i;->l:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p7, p0, Ljd/i;->m:Lkd/d;

    const-string p1, "SuggestedAppsRepositoryImpl"

    iput-object p1, p0, Ljd/i;->n:Ljava/lang/String;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p1, p0, Ljd/i;->o:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-void
.end method

.method public static final a(Ljd/i;ZILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Ljd/a;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Ljd/a;

    iget v1, v0, Ljd/a;->m:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ljd/a;->m:I

    goto :goto_0

    :cond_0
    new-instance v0, Ljd/a;

    invoke-direct {v0, p0, p3}, Ljd/a;-><init>(Ljd/i;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Ljd/a;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljd/a;->m:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v7, :cond_3

    if-eq v2, v6, :cond_2

    if-ne v2, v5, :cond_1

    iget-boolean p0, v0, Ljd/a;->h:Z

    iget-object p1, v0, Ljd/a;->e:Ljd/i;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-boolean p0, v0, Ljd/a;->i:Z

    iget p1, v0, Ljd/a;->j:I

    iget-boolean p2, v0, Ljd/a;->h:Z

    iget-object v2, v0, Ljd/a;->e:Ljd/i;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    iget p2, v0, Ljd/a;->j:I

    iget-boolean p1, v0, Ljd/a;->h:Z

    iget-object p0, v0, Ljd/a;->e:Ljd/i;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p3, "fetchSuggestedApps()"

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p3, Ljd/g;

    invoke-direct {p3, p0, v4}, Ljd/g;-><init>(Ljd/i;Lkotlin/coroutines/Continuation;)V

    invoke-static {p3}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p3

    iget-object v2, p0, Ljd/i;->l:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p3, v2}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p3

    new-instance v2, Ljd/b;

    invoke-direct {v2, p0, v3}, Ljd/b;-><init>(Ljd/i;I)V

    iput-object p0, v0, Ljd/a;->e:Ljd/i;

    iput-boolean p1, v0, Ljd/a;->h:Z

    iput p2, v0, Ljd/a;->j:I

    iput v7, v0, Ljd/a;->m:I

    invoke-interface {p3, v2, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_5

    goto/16 :goto_5

    :cond_5
    :goto_1
    iget-object p3, p0, Ljd/i;->e:Landroid/content/Context;

    const-string v2, "context"

    invoke-static {p3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    const-string v8, "com.google.android.as"

    invoke-virtual {v2, p3, v8}, Lcom/honeyspace/ui/common/util/PackageUtils;->isAppEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    sget-object v2, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->INSTANCE:Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

    invoke-virtual {v2, p3}, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultHome(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_6

    move v3, v7

    :cond_6
    if-eqz v3, :cond_8

    new-instance p3, Ljd/e;

    invoke-direct {p3, p0, v4}, Ljd/e;-><init>(Ljd/i;Lkotlin/coroutines/Continuation;)V

    invoke-static {p3}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p3

    iget-object v2, p0, Ljd/i;->l:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p3, v2}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p3

    new-instance v2, Ljd/b;

    invoke-direct {v2, p0, v7}, Ljd/b;-><init>(Ljd/i;I)V

    iput-object p0, v0, Ljd/a;->e:Ljd/i;

    iput-boolean p1, v0, Ljd/a;->h:Z

    iput p2, v0, Ljd/a;->j:I

    iput-boolean v3, v0, Ljd/a;->i:Z

    iput v6, v0, Ljd/a;->m:I

    invoke-interface {p3, v2, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_7

    goto :goto_5

    :cond_7
    move-object v2, p0

    move p0, v3

    move v9, p2

    move p2, p1

    move p1, v9

    :goto_2
    move p3, p1

    move-object p1, v2

    goto :goto_3

    :cond_8
    move p3, p2

    move p2, p1

    move-object p1, p0

    move p0, v3

    :goto_3
    iget-object v2, p1, Ljd/i;->m:Lkd/d;

    iput-object p1, v0, Ljd/a;->e:Ljd/i;

    iput-boolean p0, v0, Ljd/a;->h:Z

    iput v5, v0, Ljd/a;->m:I

    invoke-virtual {v2, p2, p0, p3, v0}, Lkd/d;->c(ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_9

    goto :goto_5

    :cond_9
    :goto_4
    move-object v1, p3

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "fetchSuggestedApps() end: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", isDPSAvailable: "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_5
    return-object v1
.end method

.method public static final b(Ljd/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Ljd/d;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljd/d;

    iget v1, v0, Ljd/d;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ljd/d;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Ljd/d;

    invoke-direct {v0, p0, p1}, Ljd/d;-><init>(Ljd/i;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Ljd/d;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljd/d;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Ljd/d;->e:Ljd/i;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p0, v0, Ljd/d;->e:Ljd/i;

    iput v3, v0, Ljd/d;->j:I

    const/4 p1, 0x0

    iget-object v2, p0, Ljd/i;->h:Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    const/4 v4, 0x0

    invoke-static {v2, v4, v0, v3, p1}, Lcom/honeyspace/sdk/source/RecentTaskDataSource$DefaultImpls;->getRecentTaskData$default(Lcom/honeyspace/sdk/source/RecentTaskDataSource;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    check-cast p1, Ljava/util/List;

    sget-object v0, Lcom/honeyspace/ui/common/util/GroupTask;->Companion:Lcom/honeyspace/ui/common/util/GroupTask$Companion;

    iget-object p0, p0, Ljd/i;->e:Landroid/content/Context;

    invoke-virtual {v0, p1, p0}, Lcom/honeyspace/ui/common/util/GroupTask$Companion;->convertTaskList(Ljava/util/List;Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    :goto_2
    return-object v1
.end method


# virtual methods
.method public final c(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 14

    instance-of v0, p1, Ljd/c;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljd/c;

    iget v1, v0, Ljd/c;->m:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ljd/c;->m:I

    goto :goto_0

    :cond_0
    new-instance v0, Ljd/c;

    invoke-direct {v0, p0, p1}, Ljd/c;-><init>(Ljd/i;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Ljd/c;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljd/c;->m:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Ljd/c;->j:Ljava/util/Iterator;

    iget-object v2, v0, Ljd/c;->i:Ljava/util/Iterator;

    iget-object v5, v0, Ljd/c;->h:Ljava/util/List;

    iget-object v6, v0, Ljd/c;->e:Ljd/i;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v13, v2

    move-object v2, v1

    move-object v1, v0

    move-object v0, v5

    goto/16 :goto_5

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ljd/i;->o:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    iget-object p1, p0, Ljd/i;->i:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemSource;->getPredictionDataSource()Lcom/honeyspace/sdk/source/PredictionDataSource;

    move-result-object v2

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/source/PredictionDataSource;->getPredictionData(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object p1

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/prediction/AppTarget;

    invoke-virtual {v5}, Landroid/app/prediction/AppTarget;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v6

    if-eqz v6, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v5}, Landroid/app/prediction/AppTarget;->getClassName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "@instantapp"

    invoke-static {v7, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_1

    :cond_4
    new-instance v7, Landroid/content/ComponentName;

    invoke-virtual {v5}, Landroid/app/prediction/AppTarget;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/app/prediction/AppTarget;->getUser()Landroid/os/UserHandle;

    move-result-object v5

    new-array v6, v3, [Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-interface {p1, v6}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    array-length v9, v6

    move v10, v3

    :goto_2
    if-ge v10, v9, :cond_7

    aget-object v11, v6, v10

    move-object v12, v11

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v13

    invoke-static {v13, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v12

    invoke-static {v12, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    move v12, v4

    goto :goto_3

    :cond_5
    move v12, v3

    :goto_3
    if-eqz v12, :cond_6

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_7
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v13, v2

    move-object v2, v1

    move-object v1, v0

    move-object v0, p1

    move-object p1, p0

    move-object p0, v5

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v6, p1, Ljd/i;->j:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v7, -0x1

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "it.componentName.flattenToString()"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v9

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    iput-object p1, v1, Ljd/c;->e:Ljd/i;

    iput-object v0, v1, Ljd/c;->h:Ljava/util/List;

    iput-object v13, v1, Ljd/c;->i:Ljava/util/Iterator;

    iput-object p0, v1, Ljd/c;->j:Ljava/util/Iterator;

    iput v4, v1, Ljd/c;->m:I

    move-object v5, v6

    move v6, v7

    move-object v7, v8

    move v8, v9

    move-object v9, v10

    move-object v10, v1

    invoke-static/range {v5 .. v12}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILjava/lang/String;ILcom/honeyspace/sdk/source/entity/IconStyle;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v2, :cond_8

    return-object v2

    :cond_8
    move-object v6, p1

    move-object p1, v5

    :goto_5
    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v5, v6, Ljd/i;->o:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v7, Lod/a;

    invoke-direct {v7, p1}, Lod/a;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;)V

    invoke-virtual {v5, v7}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    move-object p1, v6

    goto :goto_4

    :cond_9
    move-object p0, p1

    move-object p1, v0

    move-object v0, v1

    move-object v1, v2

    move-object v2, v13

    goto/16 :goto_1

    :cond_a
    iget-object p0, p0, Ljd/i;->o:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ljd/i;->n:Ljava/lang/String;

    return-object p0
.end method
