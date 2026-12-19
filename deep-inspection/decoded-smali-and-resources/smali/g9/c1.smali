.class public final Lg9/c1;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Lf9/e2;

.field public final l:Lf9/t0;

.field public final m:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final n:Lf9/j;

.field public final o:Lcom/honeyspace/sdk/HoneySharedData;

.field public final p:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final q:Lf9/f;

.field public final r:Ljava/lang/String;

.field public s:I


# direct methods
.method public constructor <init>(Lf9/e2;Lf9/t0;Lcom/honeyspace/sdk/HoneySystemSource;Lf9/j;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lf9/f;)V
    .locals 1

    const-string v0, "suggestedAppManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appLaunchHistoryManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceInfo"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p7, "appGridManager"

    invoke-static {p8, p7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p7, "SUGGESTED_APPS"

    const-string v0, ""

    invoke-direct {p0, p7, v0}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lg9/c1;->k:Lf9/e2;

    iput-object p2, p0, Lg9/c1;->l:Lf9/t0;

    iput-object p3, p0, Lg9/c1;->m:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p4, p0, Lg9/c1;->n:Lf9/j;

    iput-object p5, p0, Lg9/c1;->o:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p6, p0, Lg9/c1;->p:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p8, p0, Lg9/c1;->q:Lf9/f;

    const-string p1, "SearchEngineAppSuggestion"

    iput-object p1, p0, Lg9/c1;->r:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final d(Lg9/v;)Ljava/lang/Object;
    .locals 13

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lg9/r0;

    const/4 v6, 0x0

    invoke-direct {v3, p0, v6}, Lg9/r0;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v7, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lg9/u0;

    invoke-direct {v10, p0, v6}, Lg9/u0;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lg9/v0;

    invoke-direct {v3, p0, v6}, Lg9/v0;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v7, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v10, Lg9/w0;

    invoke-direct {v10, p0, v6}, Lg9/w0;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lg9/x0;

    invoke-direct {v3, p0, v6}, Lg9/x0;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v7, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v10, Lg9/y0;

    invoke-direct {v10, p0, v6}, Lg9/y0;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lg9/z0;

    invoke-direct {v3, p0, v6}, Lg9/z0;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v7, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v10, Lg9/a1;

    invoke-direct {v10, p0, v6}, Lg9/a1;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lg9/q0;

    invoke-direct {v3, p0, v6}, Lg9/q0;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p2, Lg9/b1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lg9/b1;

    iget v1, v0, Lg9/b1;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg9/b1;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg9/b1;

    invoke-direct {v0, p0, p2}, Lg9/b1;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lg9/b1;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg9/b1;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lg9/b1;->h:Ljava/util/ArrayList;

    iget-object p1, v0, Lg9/b1;->e:Lc9/w0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lg9/c1;->l:Lf9/t0;

    invoke-virtual {p2}, Lf9/t0;->f()Z

    move-result p2

    iget-object v2, p0, Lg9/f0;->e:Ljava/lang/String;

    if-nez p2, :cond_3

    iget-object p1, p0, Lg9/c1;->r:Ljava/lang/String;

    const-string p2, "queryImpl: suggestApps off"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, v2, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    new-instance p2, Lc9/w0;

    iget-object v4, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p2, v2, v4}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p2, Lc9/w0;->e:Ljava/util/ArrayList;

    iget-object v4, p0, Lg9/c1;->q:Lf9/f;

    iget v4, v4, Lf9/f;->q:I

    iput-object p2, v0, Lg9/b1;->e:Lc9/w0;

    iput-object v2, v0, Lg9/b1;->h:Ljava/util/ArrayList;

    iput v3, v0, Lg9/b1;->k:I

    const/4 v3, 0x2

    invoke-virtual {p0, p1, v4, v3, v0}, Lg9/c1;->j(Lg9/v;IILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_4

    return-object v1

    :cond_4
    move-object p1, p2

    move-object p2, p0

    move-object p0, v2

    :goto_1
    check-cast p2, Ljava/util/Collection;

    invoke-interface {p0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :goto_2
    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final j(Lg9/v;IILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p4, Lg9/o0;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lg9/o0;

    iget v1, v0, Lg9/o0;->o:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg9/o0;->o:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg9/o0;

    invoke-direct {v0, p0, p4}, Lg9/o0;-><init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lg9/o0;->m:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg9/o0;->o:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-boolean p0, v0, Lg9/o0;->l:Z

    iget-object p1, v0, Lg9/o0;->k:Ljava/lang/Object;

    iget-object p2, v0, Lg9/o0;->j:Ljava/util/Iterator;

    iget-object p3, v0, Lg9/o0;->i:Ljava/util/Collection;

    iget-object v2, v0, Lg9/o0;->h:Lg9/v;

    iget-object v4, v0, Lg9/o0;->e:Lg9/c1;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p1, v0, Lg9/o0;->h:Lg9/v;

    iget-object p0, v0, Lg9/o0;->e:Lg9/c1;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p0, v0, Lg9/o0;->e:Lg9/c1;

    iput-object p1, v0, Lg9/o0;->h:Lg9/v;

    iput v4, v0, Lg9/o0;->o:I

    iget-object p4, p0, Lg9/c1;->k:Lf9/e2;

    invoke-virtual {p4, p2, p3, v0}, Lf9/e2;->a(IILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p4, Ljava/lang/Iterable;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    move-object v4, p0

    move-object v2, p1

    move-object v8, p3

    move-object p3, p2

    move-object p2, v8

    :cond_5
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p4

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v5

    invoke-virtual {v4, v2, p4, v5}, Lg9/f0;->c(Lg9/v;Landroid/content/ComponentName;I)Z

    move-result p4

    if-nez p4, :cond_8

    iput-object v4, v0, Lg9/o0;->e:Lg9/c1;

    iput-object v2, v0, Lg9/o0;->h:Lg9/v;

    iput-object p3, v0, Lg9/o0;->i:Ljava/util/Collection;

    iput-object p2, v0, Lg9/o0;->j:Ljava/util/Iterator;

    iput-object p1, v0, Lg9/o0;->k:Ljava/lang/Object;

    iput-boolean p4, v0, Lg9/o0;->l:Z

    iput v3, v0, Lg9/o0;->o:I

    iget-object v5, v4, Lg9/c1;->k:Lf9/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "removeInvalidApp() "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v5, v5, Lf9/e2;->e:Lf9/j;

    invoke-virtual {v5, p0, v0}, Lf9/j;->d(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    if-ne p0, v5, :cond_6

    goto :goto_3

    :cond_6
    sget-object p0, Lmm/n;->a:Lmm/n;

    :goto_3
    if-ne p0, v1, :cond_7

    return-object v1

    :cond_7
    move p0, p4

    :goto_4
    move p4, p0

    :cond_8
    if-eqz p4, :cond_5

    invoke-interface {p3, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    check-cast p3, Ljava/util/List;

    new-instance p0, Ljava/util/ArrayList;

    const/16 p1, 0xa

    invoke-static {p3, p1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance p3, Lc9/b;

    invoke-direct {p3}, Lc9/b;-><init>()V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p4

    const-string v0, "it.componentName.packageName"

    invoke-static {p4, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p4, p3, Lc9/b;->m:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p4

    const-string v0, "it.componentName.className"

    invoke-static {p4, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p4, p3, Lc9/b;->n:Ljava/lang/String;

    sget-object p4, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/honeyspace/sdk/UserHandleWrapper;->getIdentifier(Landroid/os/UserHandle;)I

    move-result p2

    iput p2, p3, Lc9/b;->o:I

    const-string p2, "Recently"

    iput-object p2, p3, Lc9/b;->r:Ljava/lang/String;

    invoke-virtual {p0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_a
    return-object p0
.end method
