.class public final Lld/j;
.super Lld/f;
.source "SourceFile"


# static fields
.field public static final s:Lcom/honeyspace/sdk/source/entity/SettingsKey;

.field public static final t:Lcom/honeyspace/sdk/source/entity/SettingsKey;


# instance fields
.field public final l:Ljava/lang/String;

.field public final m:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public n:Z

.field public o:Z

.field public final p:I

.field public q:I

.field public final r:Lmm/j;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v1, Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;->SECURE:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    sget-object v2, Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;->INT:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "key_toggle_plugin"

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v0, Lld/j;->s:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v3, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "key_layout_type"

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v0, Lld/j;->t:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lld/f;-><init>(Landroid/content/Context;)V

    const-string v0, "FilteredItemProvider[VisibleTaskItems]"

    iput-object v0, p0, Lld/j;->l:Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lld/j;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    iput v0, p0, Lld/j;->p:I

    iput v0, p0, Lld/j;->q:I

    const/16 v0, 0x1a

    invoke-static {p1, v0}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lld/j;->r:Lmm/j;

    const/16 v1, 0x1b

    invoke-static {p1, v1}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    invoke-virtual {p1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance v1, Lld/g;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lld/g;-><init>(Lld/j;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v1, Lld/j;->s:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-interface {p1, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance v1, Lld/h;

    invoke-direct {v1, p0, v2}, Lld/h;-><init>(Lld/j;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lld/j;->t:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance v0, Lld/i;

    invoke-direct {v0, p0, v2}, Lld/i;-><init>(Lld/j;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final e(Lld/j;Z)V
    .locals 3

    iget-boolean v0, p0, Lld/j;->o:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "taskChangerEnabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", homeUp: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lld/j;->r:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v1, Lld/j;->t:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lld/j;->p:I

    :goto_0
    iput v0, p0, Lld/j;->q:I

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/concurrent/CopyOnWriteArraySet;
    .locals 8

    iget v0, p0, Lld/j;->q:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iget-boolean v2, p0, Lld/f;->i:Z

    const/4 v3, 0x0

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lld/f;->h:Z

    if-eqz v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    mul-int/lit8 v4, v0, 0x3

    if-eqz v2, :cond_2

    if-ne v0, v1, :cond_2

    add-int/lit8 v4, v4, -0x1

    :cond_2
    iget-object v0, p0, Lld/f;->k:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    new-instance v2, Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v5, p0, Lld/j;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v2, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v5, v3

    :cond_3
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/common/util/GroupTask;

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v7

    iget-object v7, v7, Lcom/android/systemui/shared/recents/model/Task;->topActivity:Landroid/content/ComponentName;

    if-nez v7, :cond_4

    goto :goto_3

    :cond_4
    move v7, v3

    goto :goto_4

    :cond_5
    :goto_3
    move v7, v1

    :goto_4
    if-eqz v7, :cond_6

    goto :goto_2

    :cond_6
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v7

    iget-object v7, v7, Lcom/android/systemui/shared/recents/model/Task;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {p0, v7}, Lld/f;->b(Landroid/content/ComponentName;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    if-eqz v7, :cond_7

    invoke-virtual {v0, v7}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    :cond_7
    invoke-virtual {v6}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v7

    if-eqz v7, :cond_8

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask2()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v7

    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v7, v7, Lcom/android/systemui/shared/recents/model/Task;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {p0, v7}, Lld/f;->b(Landroid/content/ComponentName;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    if-eqz v7, :cond_8

    invoke-virtual {v0, v7}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    :cond_8
    invoke-virtual {v6}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v7

    if-eqz v7, :cond_9

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask3()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v6

    invoke-static {v6}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v6, v6, Lcom/android/systemui/shared/recents/model/Task;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {p0, v6}, Lld/f;->b(Landroid/content/ComponentName;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v6

    if-eqz v6, :cond_9

    invoke-virtual {v0, v6}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    :cond_9
    if-gt v4, v5, :cond_3

    :cond_a
    return-object v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lld/j;->l:Ljava/lang/String;

    return-object p0
.end method
