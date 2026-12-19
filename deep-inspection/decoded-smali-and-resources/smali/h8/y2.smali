.class public final Lh8/y2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/utils/HoneySpaceUtility;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:Ljava/util/HashMap;

.field public final B:Ljava/util/HashMap;

.field public final C:Lkotlinx/coroutines/flow/Flow;

.field public final e:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

.field public final i:Landroid/content/Context;

.field public final j:Lkotlinx/coroutines/CoroutineScope;

.field public final k:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final l:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final m:Lo8/b;

.field public final n:Lq8/k;

.field public final o:Lh8/j3;

.field public final p:Ljava/lang/String;

.field public q:Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

.field public final r:Ljava/util/HashMap;

.field public final s:Ljava/util/HashMap;

.field public final t:Ljava/util/HashMap;

.field public final u:Ljava/util/HashMap;

.field public final v:Ljava/util/HashMap;

.field public final w:Ljava/util/HashMap;

.field public final x:Ljava/util/HashMap;

.field public final y:Ljava/util/HashMap;

.field public final z:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lo8/b;Lq8/k;Lh8/j3;)V
    .locals 6
    .param p3    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lo8/b;",
            "Lq8/k;",
            "Lh8/j3;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "honeySystemSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "generatedComponentManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applicationContext"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applicationScope"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginHomeUpController"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceSession"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenOffTimeout"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh8/y2;->e:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p2, p0, Lh8/y2;->h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object p3, p0, Lh8/y2;->i:Landroid/content/Context;

    iput-object p4, p0, Lh8/y2;->j:Lkotlinx/coroutines/CoroutineScope;

    iput-object p5, p0, Lh8/y2;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p6, p0, Lh8/y2;->l:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p7, p0, Lh8/y2;->m:Lo8/b;

    iput-object p8, p0, Lh8/y2;->n:Lq8/k;

    iput-object p9, p0, Lh8/y2;->o:Lh8/j3;

    const-string p3, "HoneySpaceManagerContainer"

    iput-object p3, p0, Lh8/y2;->p:Ljava/lang/String;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->r:Ljava/util/HashMap;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->s:Ljava/util/HashMap;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->t:Ljava/util/HashMap;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->u:Ljava/util/HashMap;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->v:Ljava/util/HashMap;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->w:Ljava/util/HashMap;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->x:Ljava/util/HashMap;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->y:Ljava/util/HashMap;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->z:Ljava/util/HashMap;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->A:Ljava/util/HashMap;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lh8/y2;->B:Ljava/util/HashMap;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PackageSource;->getPackageUpdateEvent()Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lh8/y2;->C:Lkotlinx/coroutines/flow/Flow;

    invoke-interface {p2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->getVersionState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p3

    invoke-interface {p3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    iput-object p3, p0, Lh8/y2;->q:Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    invoke-interface {p2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->getVersionState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    new-instance p3, Lh8/u2;

    const/4 p6, 0x0

    invoke-direct {p3, p0, p6}, Lh8/u2;-><init>(Lh8/y2;Lkotlin/coroutines/Continuation;)V

    invoke-static {p2, p3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    invoke-static {p2, p5}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    invoke-static {p2, p4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    new-instance p2, Lh8/t2;

    invoke-direct {p2, p0, p6}, Lh8/t2;-><init>(Lh8/y2;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p5}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    sget-object p2, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    invoke-virtual {p2}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->getEagerly()Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object p2

    const/4 p3, 0x0

    invoke-static {p1, p4, p2, p3}, Lkotlinx/coroutines/flow/FlowKt;->shareIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;I)Lkotlinx/coroutines/flow/SharedFlow;

    const/4 v2, 0x0

    new-instance v3, Lh8/q2;

    invoke-direct {v3, p0, p6}, Lh8/q2;-><init>(Lh8/y2;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p4

    move-object v1, p5

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final a(Lh8/y2;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p2, Lh8/s2;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lh8/s2;

    iget v1, v0, Lh8/s2;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lh8/s2;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Lh8/s2;

    invoke-direct {v0, p0, p2}, Lh8/s2;-><init>(Lh8/y2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lh8/s2;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lh8/s2;->l:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lh8/s2;->i:Lkotlin/jvm/internal/z;

    iget-object p1, v0, Lh8/s2;->h:Lcom/honeyspace/sdk/HoneySpace;

    iget-object v0, v0, Lh8/s2;->e:Lkotlin/jvm/internal/z;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p2, Lkotlin/jvm/internal/z;

    invoke-direct {p2}, Lkotlin/jvm/internal/z;-><init>()V

    iget-object v2, p0, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneySpace;

    if-eqz v2, :cond_4

    iget-object p0, p0, Lh8/y2;->n:Lq8/k;

    invoke-virtual {p0, p1}, Lq8/k;->c(I)Ljava/lang/String;

    move-result-object p0

    iput-object p2, v0, Lh8/s2;->e:Lkotlin/jvm/internal/z;

    iput-object v2, v0, Lh8/s2;->h:Lcom/honeyspace/sdk/HoneySpace;

    iput-object p2, v0, Lh8/s2;->i:Lkotlin/jvm/internal/z;

    iput v3, v0, Lh8/s2;->l:I

    invoke-interface {v2, p0, v0}, Lcom/honeyspace/sdk/HoneySpace;->extractSpaceData(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_3

    goto :goto_2

    :cond_3
    move-object v0, p2

    move-object p1, v2

    move-object p2, p0

    move-object p0, v0

    :goto_1
    iput-object p2, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySpace;->onDestroy()V

    move-object p2, v0

    :cond_4
    iget-object v1, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    :goto_2
    return-object v1
.end method

.method public static final b(Lh8/y2;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p2, Lh8/w2;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lh8/w2;

    iget v1, v0, Lh8/w2;->m:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lh8/w2;->m:I

    goto :goto_0

    :cond_0
    new-instance v0, Lh8/w2;

    invoke-direct {v0, p0, p2}, Lh8/w2;-><init>(Lh8/y2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lh8/w2;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lh8/w2;->m:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lh8/w2;->j:Ljava/util/Iterator;

    iget-object p1, v0, Lh8/w2;->i:Ljava/util/Map;

    iget-object v2, v0, Lh8/w2;->h:Ljava/lang/String;

    iget-object v5, v0, Lh8/w2;->e:Lh8/y2;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p2, p1

    move-object p1, v2

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "refreshHoneyPlugin, packageName: "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p2, p0, Lh8/y2;->i:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto/16 :goto_3

    :cond_3
    iget-object p2, p0, Lh8/y2;->v:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v5, p0

    move-object p0, v2

    :cond_4
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    iget-object v7, v5, Lh8/y2;->h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-interface {v7, v6}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object v6

    const-class v7, Lh8/z2;

    invoke-static {v6, v7}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lh8/z2;

    check-cast v6, Lgl/q;

    iget-object v6, v6, Lgl/q;->t1:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/core/repository/s1;

    iget-object v6, v6, Lcom/honeyspace/core/repository/s1;->i:Ljava/util/LinkedHashMap;

    invoke-interface {v6, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-static {v6}, Luh/a;->e(Ljava/util/Map;)Ljava/util/Map;

    invoke-interface {v6, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/HoneyPlugin;

    if-eqz v6, :cond_5

    invoke-interface {v6}, Lcom/honeyspace/sdk/HoneyPlugin;->onDestroy()V

    :cond_5
    move v6, v4

    goto :goto_2

    :cond_6
    const/4 v6, 0x0

    :goto_2
    if-eqz v6, :cond_4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iput-object v5, v0, Lh8/w2;->e:Lh8/y2;

    iput-object p1, v0, Lh8/w2;->h:Ljava/lang/String;

    iput-object p2, v0, Lh8/w2;->i:Ljava/util/Map;

    iput-object p0, v0, Lh8/w2;->j:Ljava/util/Iterator;

    iput v4, v0, Lh8/w2;->m:I

    iget-object v6, v5, Lh8/y2;->h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-interface {v6, v2, v0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->rebuildComponent(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    goto :goto_4

    :cond_7
    :goto_3
    move-object v1, v3

    :goto_4
    return-object v1
.end method


# virtual methods
.method public final c(Landroid/content/Context;)V
    .locals 8

    const-string v0, "uiContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lh8/y2;->j:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lh8/y2;->l:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lh8/r2;

    const/4 v7, 0x0

    invoke-direct {v4, p0, v7}, Lh8/r2;-><init>(Lh8/y2;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    instance-of v1, p1, Landroid/app/Activity;

    if-eqz v1, :cond_1

    move-object v7, p1

    check-cast v7, Landroid/app/Activity;

    :cond_1
    if-eqz v7, :cond_2

    invoke-virtual {p0, v0}, Lh8/y2;->getHoneySystemController(I)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/honeyspace/sdk/HoneySystemController;->clear(Landroid/content/Context;)V

    iget-object v1, p0, Lh8/y2;->w:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemController;

    :cond_2
    iget-object v1, p0, Lh8/y2;->u:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lh8/y2;->e(I)Lcom/honeyspace/sdk/HoneyWindowController;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneyWindowController;->clearWindowInfo(Landroid/content/Context;)V

    return-void
.end method

.method public final d(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;Z)V
    .locals 1

    const-string v0, "uiContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "prefix"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "writer"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/Display;->getDisplayId()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/HoneySpace;

    if-eqz p1, :cond_1

    invoke-interface {p1, p2, p3, p4}, Lcom/honeyspace/sdk/HoneySpace;->dump(Ljava/lang/String;Ljava/io/PrintWriter;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Error occurred while dump : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method

.method public final e(I)Lcom/honeyspace/sdk/HoneyWindowController;
    .locals 0

    iget-object p0, p0, Lh8/y2;->h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-interface {p0, p1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lh8/z2;

    invoke-static {p0, p1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lh8/z2;

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneyWindowController()Lcom/honeyspace/sdk/HoneyWindowController;

    move-result-object p0

    return-object p0
.end method

.method public final f(ILandroid/content/Context;Landroid/view/Window;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setHoneySpaceUiInfo displayId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " uiContext="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " window="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p2, Landroid/app/Activity;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lh8/y2;->getHoneySystemController(I)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0, p2, p3}, Lcom/honeyspace/sdk/HoneySystemController;->init(Landroid/content/Context;Landroid/view/Window;)V

    :cond_1
    invoke-virtual {p0, p1}, Lh8/y2;->e(I)Lcom/honeyspace/sdk/HoneyWindowController;

    move-result-object p0

    invoke-interface {p0, p2, p3}, Lcom/honeyspace/sdk/HoneyWindowController;->setWindowInfo(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final g(Landroid/content/Context;Landroid/view/Window;Landroid/os/Bundle;)V
    .locals 15

    move-object v1, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    const-string v0, "uiContext"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move v2, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "setUiInfo displayId="

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3, v4}, Lh8/y2;->f(ILandroid/content/Context;Landroid/view/Window;)V

    iget-object v7, v1, Lh8/y2;->A:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/Job;

    iget-object v5, v1, Lh8/y2;->s:Ljava/util/HashMap;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/ref/WeakReference;

    const/4 v8, 0x0

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/Context;

    goto :goto_1

    :cond_1
    move-object v6, v8

    :goto_1
    invoke-static {v6, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "setUiInfo call twice uiContext="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 v6, 0x1

    invoke-static {v0, v8, v6, v8}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_3
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v6, Ljava/lang/ref/WeakReference;

    invoke-direct {v6, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v5, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v5, v1, Lh8/y2;->r:Ljava/util/HashMap;

    new-instance v6, Ljava/lang/ref/WeakReference;

    invoke-direct {v6, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v5, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, v1, Lh8/y2;->j:Lkotlinx/coroutines/CoroutineScope;

    iget-object v10, v1, Lh8/y2;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v11, 0x0

    new-instance v12, Lh8/x2;

    const/4 v6, 0x0

    move-object v0, v12

    move-object v1, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v6}, Lh8/x2;-><init>(Lh8/y2;ILandroid/content/Context;Landroid/view/Window;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final getCoverSyncHelper(Landroid/content/Context;)Lcom/honeyspace/common/utils/CoverSyncHelper;
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/Display;->getDisplayId()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object p0, p0, Lh8/y2;->h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-interface {p0, p1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-static {p0, p1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object p0

    return-object p0
.end method

.method public final getHoneySpaceManager(I)Lcom/honeyspace/sdk/HoneySpaceManager;
    .locals 3

    iget-object v0, p0, Lh8/y2;->v:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    iget-object p0, p0, Lh8/y2;->h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-interface {p0, p1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lh8/z2;

    invoke-static {p0, p1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lh8/z2;

    check-cast p0, Lgl/q;

    iget-object p0, p0, Lgl/q;->w1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lcom/honeyspace/sdk/HoneySpaceManager;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast v2, Lcom/honeyspace/sdk/HoneySpaceManager;

    return-object v2
.end method

.method public final getHoneySystemController(I)Lcom/honeyspace/sdk/HoneySystemController;
    .locals 3

    iget-object v0, p0, Lh8/y2;->w:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    iget-object p0, p0, Lh8/y2;->h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-interface {p0, p1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lh8/z2;

    invoke-static {p0, p1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lh8/z2;

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneySystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast v2, Lcom/honeyspace/sdk/HoneySystemController;

    return-object v2
.end method

.method public final getPreferenceDataSource(I)Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 3

    iget-object v0, p0, Lh8/y2;->x:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    iget-object p0, p0, Lh8/y2;->h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-interface {p0, p1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lh8/z2;

    invoke-static {p0, p1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lh8/z2;

    check-cast p0, Lgl/q;

    iget-object v2, p0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast v2, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-object v2
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lh8/y2;->p:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskBarController(I)Lcom/honeyspace/common/ui/taskbar/TaskbarController;
    .locals 3

    iget-object v0, p0, Lh8/y2;->y:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    iget-object p0, p0, Lh8/y2;->h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-interface {p0, p1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lh8/z2;

    invoke-static {p0, p1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lh8/z2;

    check-cast p0, Lgl/q;

    iget-object p0, p0, Lgl/q;->H1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast v2, Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    return-object v2
.end method

.method public final getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "APPLICATION"

    if-eqz v1, :cond_0

    move-object v0, v2

    :cond_0
    iget-object v1, p0, Lh8/y2;->u:Ljava/util/HashMap;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_3

    invoke-static {v2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;

    invoke-direct {v2}, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;-><init>()V

    invoke-virtual {v2}, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;->getTypeNaviPanel()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p1

    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    iget-object p0, p0, Lh8/y2;->h:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-interface {p0, v2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    const-class v2, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-static {p0, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->setName(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    check-cast v3, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object v3
.end method
