.class public final Lg1/k0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg1/h;


# static fields
.field public static final k:Ljava/util/LinkedHashSet;

.field public static final l:Ljava/lang/Object;


# instance fields
.field public final a:Lum/a;

.field public final b:Lg1/k;

.field public final c:Lg1/b;

.field public final d:Lkotlinx/coroutines/CoroutineScope;

.field public final e:Lkotlinx/coroutines/flow/Flow;

.field public final f:Ljava/lang/String;

.field public final g:Lmm/j;

.field public final h:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public i:Ljava/util/List;

.field public final j:Lw8/h0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    sput-object v0, Lg1/k0;->k:Ljava/util/LinkedHashSet;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lg1/k0;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lg1/y;Ljava/util/List;Lqh/a;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    sget-object v0, Lqh/a;->i:Lqh/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/k0;->a:Lum/a;

    iput-object v0, p0, Lg1/k0;->b:Lg1/k;

    iput-object p3, p0, Lg1/k0;->c:Lg1/b;

    iput-object p4, p0, Lg1/k0;->d:Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Lg1/x;

    const/4 p3, 0x0

    invoke-direct {p1, p0, p3}, Lg1/x;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lg1/k0;->e:Lkotlinx/coroutines/flow/Flow;

    const-string p1, ".tmp"

    iput-object p1, p0, Lg1/k0;->f:Ljava/lang/String;

    new-instance p1, Lg1/y;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lg1/k0;->g:Lmm/j;

    sget-object p1, Lg1/m0;->a:Lg1/m0;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lg1/k0;->i:Ljava/util/List;

    new-instance p1, Lw8/h0;

    new-instance p2, Landroidx/compose/ui/platform/e;

    const/4 v0, 0x2

    invoke-direct {p2, v0, p0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    new-instance v0, Lg1/s;

    invoke-direct {v0, p0, p3}, Lg1/s;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    invoke-direct {p1, p4, p2, v0}, Lw8/h0;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/ui/platform/e;Lg1/s;)V

    iput-object p1, p0, Lg1/k0;->j:Lw8/h0;

    return-void
.end method

.method public static final b(Lg1/k0;Lg1/o;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p2, Lg1/z;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lg1/z;

    iget v1, v0, Lg1/z;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg1/z;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg1/z;

    invoke-direct {v0, p0, p2}, Lg1/z;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lg1/z;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg1/z;->l:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lg1/z;->i:Lkotlinx/coroutines/CompletableDeferred;

    iget-object p1, v0, Lg1/z;->h:Lg1/k0;

    iget-object v2, v0, Lg1/z;->e:Ljava/lang/Object;

    check-cast v2, Lg1/o;

    :try_start_0
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :cond_3
    :goto_1
    iget-object p0, v0, Lg1/z;->e:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/CompletableDeferred;

    :try_start_1
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_6

    :catchall_0
    move-exception p1

    goto/16 :goto_5

    :cond_4
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p1, Lg1/o;->b:Lkotlinx/coroutines/CompletableDeferred;

    :try_start_2
    iget-object v2, p0, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg1/l0;

    instance-of v6, v2, Lg1/c;

    if-eqz v6, :cond_6

    iget-object v2, p1, Lg1/o;->a:Lum/e;

    iget-object p1, p1, Lg1/o;->d:Lkotlin/coroutines/CoroutineContext;

    iput-object p2, v0, Lg1/z;->e:Ljava/lang/Object;

    iput v5, v0, Lg1/z;->l:I

    invoke-virtual {p0, p1, v2, v0}, Lg1/k0;->i(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_5

    goto :goto_7

    :cond_5
    move-object v7, p2

    move-object p2, p0

    move-object p0, v7

    goto :goto_6

    :cond_6
    instance-of v6, v2, Lg1/j;

    if-eqz v6, :cond_7

    goto :goto_2

    :cond_7
    instance-of v5, v2, Lg1/m0;

    :goto_2
    if-eqz v5, :cond_a

    iget-object v5, p1, Lg1/o;->c:Lg1/l0;

    if-ne v2, v5, :cond_9

    iput-object p1, v0, Lg1/z;->e:Ljava/lang/Object;

    iput-object p0, v0, Lg1/z;->h:Lg1/k0;

    iput-object p2, v0, Lg1/z;->i:Lkotlinx/coroutines/CompletableDeferred;

    iput v4, v0, Lg1/z;->l:I

    invoke-virtual {p0, v0}, Lg1/k0;->e(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-ne v2, v1, :cond_8

    goto :goto_7

    :cond_8
    move-object v2, p1

    move-object p1, p0

    move-object p0, p2

    :goto_3
    :try_start_3
    iget-object p2, v2, Lg1/o;->a:Lum/e;

    iget-object v2, v2, Lg1/o;->d:Lkotlin/coroutines/CoroutineContext;

    iput-object p0, v0, Lg1/z;->e:Ljava/lang/Object;

    const/4 v4, 0x0

    iput-object v4, v0, Lg1/z;->h:Lg1/k0;

    iput-object v4, v0, Lg1/z;->i:Lkotlinx/coroutines/CompletableDeferred;

    iput v3, v0, Lg1/z;->l:I

    invoke-virtual {p1, v2, p2, v0}, Lg1/k0;->i(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-ne p2, v1, :cond_c

    goto :goto_7

    :catchall_1
    move-exception p1

    move-object p2, p0

    goto :goto_4

    :cond_9
    :try_start_4
    check-cast v2, Lg1/j;

    iget-object p0, v2, Lg1/j;->a:Ljava/lang/Throwable;

    throw p0

    :cond_a
    instance-of p0, v2, Lg1/i;

    if-eqz p0, :cond_b

    check-cast v2, Lg1/i;

    iget-object p0, v2, Lg1/i;->a:Ljava/lang/Throwable;

    throw p0

    :cond_b
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    move-object p1, p0

    :goto_4
    move-object p0, p2

    :goto_5
    invoke-static {p1}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p2

    :cond_c
    :goto_6
    invoke-static {p0, p2}, Lkotlinx/coroutines/CompletableDeferredKt;->completeWith(Lkotlinx/coroutines/CompletableDeferred;Ljava/lang/Object;)Z

    sget-object v1, Lmm/n;->a:Lmm/n;

    :goto_7
    return-object v1
.end method


# virtual methods
.method public final a(Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/CompletableDeferredKt;->CompletableDeferred$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableDeferred;

    move-result-object v0

    iget-object v1, p0, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg1/l0;

    new-instance v2, Lg1/o;

    invoke-interface {p2}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v3

    invoke-direct {v2, p1, v0, v1, v3}, Lg1/o;-><init>(Lum/e;Lkotlinx/coroutines/CompletableDeferred;Lg1/l0;Lkotlin/coroutines/CoroutineContext;)V

    iget-object p0, p0, Lg1/k0;->j:Lw8/h0;

    invoke-virtual {p0, v2}, Lw8/h0;->y(Lg1/p;)V

    invoke-interface {v0, p2}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final c()Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lg1/k0;->g:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/File;

    return-object p0
.end method

.method public final d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12

    instance-of v0, p1, Lg1/a0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lg1/a0;

    iget v1, v0, Lg1/a0;->o:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg1/a0;->o:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg1/a0;

    invoke-direct {v0, p0, p1}, Lg1/a0;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lg1/a0;->m:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg1/a0;->o:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lg1/a0;->j:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/sync/Mutex;

    iget-object v1, v0, Lg1/a0;->i:Ljava/io/Serializable;

    check-cast v1, Lkotlin/jvm/internal/v;

    iget-object v2, v0, Lg1/a0;->h:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/z;

    iget-object v0, v0, Lg1/a0;->e:Lg1/k0;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lg1/a0;->l:Ljava/util/Iterator;

    iget-object v2, v0, Lg1/a0;->k:Lg1/c0;

    iget-object v8, v0, Lg1/a0;->j:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/v;

    iget-object v9, v0, Lg1/a0;->i:Ljava/io/Serializable;

    check-cast v9, Lkotlin/jvm/internal/z;

    iget-object v10, v0, Lg1/a0;->h:Ljava/lang/Object;

    check-cast v10, Lkotlinx/coroutines/sync/Mutex;

    iget-object v11, v0, Lg1/a0;->e:Lg1/k0;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_3
    iget-object p0, v0, Lg1/a0;->j:Ljava/lang/Object;

    check-cast p0, Lkotlin/jvm/internal/z;

    iget-object v2, v0, Lg1/a0;->i:Ljava/io/Serializable;

    check-cast v2, Lkotlin/jvm/internal/z;

    iget-object v8, v0, Lg1/a0;->h:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/sync/Mutex;

    iget-object v9, v0, Lg1/a0;->e:Lg1/k0;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v10, v8

    goto :goto_3

    :cond_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    sget-object v8, Lg1/m0;->a:Lg1/m0;

    invoke-static {v2, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Lg1/j;

    if-eqz p1, :cond_5

    goto :goto_1

    :cond_5
    move p1, v5

    goto :goto_2

    :cond_6
    :goto_1
    move p1, v6

    :goto_2
    if-eqz p1, :cond_d

    invoke-static {v5, v6, v7}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object p1

    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    iput-object p0, v0, Lg1/a0;->e:Lg1/k0;

    iput-object p1, v0, Lg1/a0;->h:Ljava/lang/Object;

    iput-object v2, v0, Lg1/a0;->i:Ljava/io/Serializable;

    iput-object v2, v0, Lg1/a0;->j:Ljava/lang/Object;

    iput v6, v0, Lg1/a0;->o:I

    invoke-virtual {p0, v0}, Lg1/k0;->h(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_7

    return-object v1

    :cond_7
    move-object v9, p0

    move-object v10, p1

    move-object p0, v2

    move-object p1, v8

    :goto_3
    iput-object p1, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v8, Lkotlin/jvm/internal/v;

    invoke-direct {v8}, Lkotlin/jvm/internal/v;-><init>()V

    new-instance p0, Lg1/c0;

    invoke-direct {p0, v10, v8, v2, v9}, Lg1/c0;-><init>(Lkotlinx/coroutines/sync/Mutex;Lkotlin/jvm/internal/v;Lkotlin/jvm/internal/z;Lg1/k0;)V

    iget-object p1, v9, Lg1/k0;->i:Ljava/util/List;

    if-nez p1, :cond_8

    move-object p0, v10

    goto :goto_5

    :cond_8
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v11, v9

    move-object v9, v2

    move-object v2, p0

    move-object p0, p1

    :cond_9
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lum/e;

    iput-object v11, v0, Lg1/a0;->e:Lg1/k0;

    iput-object v10, v0, Lg1/a0;->h:Ljava/lang/Object;

    iput-object v9, v0, Lg1/a0;->i:Ljava/io/Serializable;

    iput-object v8, v0, Lg1/a0;->j:Ljava/lang/Object;

    iput-object v2, v0, Lg1/a0;->k:Lg1/c0;

    iput-object p0, v0, Lg1/a0;->l:Ljava/util/Iterator;

    iput v4, v0, Lg1/a0;->o:I

    invoke-interface {p1, v2, v0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_9

    return-object v1

    :cond_a
    move-object v2, v9

    move-object p0, v10

    move-object v9, v11

    :goto_5
    iput-object v7, v9, Lg1/k0;->i:Ljava/util/List;

    iput-object v9, v0, Lg1/a0;->e:Lg1/k0;

    iput-object v2, v0, Lg1/a0;->h:Ljava/lang/Object;

    iput-object v8, v0, Lg1/a0;->i:Ljava/io/Serializable;

    iput-object p0, v0, Lg1/a0;->j:Ljava/lang/Object;

    iput-object v7, v0, Lg1/a0;->k:Lg1/c0;

    iput-object v7, v0, Lg1/a0;->l:Ljava/util/Iterator;

    iput v3, v0, Lg1/a0;->o:I

    invoke-interface {p0, v7, v0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_b

    return-object v1

    :cond_b
    move-object v1, v8

    move-object v0, v9

    :goto_6
    :try_start_0
    iput-boolean v6, v1, Lkotlin/jvm/internal/v;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {p0, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    iget-object p0, v0, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance p1, Lg1/c;

    iget-object v0, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v5

    :cond_c
    invoke-direct {p1, v5, v0}, Lg1/c;-><init>(ILjava/lang/Object;)V

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p1

    invoke-interface {p0, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1

    :cond_d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Check failed."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final e(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p1, Lg1/d0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lg1/d0;

    iget v1, v0, Lg1/d0;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg1/d0;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg1/d0;

    invoke-direct {v0, p0, p1}, Lg1/d0;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lg1/d0;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg1/d0;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lg1/d0;->e:Lg1/k0;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_1
    iput-object p0, v0, Lg1/d0;->e:Lg1/k0;

    iput v3, v0, Lg1/d0;->j:I

    invoke-virtual {p0, v0}, Lg1/k0;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p0, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v0, Lg1/j;

    invoke-direct {v0, p1}, Lg1/j;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    throw p1
.end method

.method public final f(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p1, Lg1/e0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lg1/e0;

    iget v1, v0, Lg1/e0;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg1/e0;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg1/e0;

    invoke-direct {v0, p0, p1}, Lg1/e0;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lg1/e0;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg1/e0;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lg1/e0;->e:Lg1/k0;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_1
    iput-object p0, v0, Lg1/e0;->e:Lg1/k0;

    iput v3, v0, Lg1/e0;->j:I

    invoke-virtual {p0, v0}, Lg1/k0;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p0, v1, :cond_3

    return-object v1

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v0, Lg1/j;

    invoke-direct {v0, p1}, Lg1/j;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_3
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final g(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p1, Lg1/f0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lg1/f0;

    iget v1, v0, Lg1/f0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg1/f0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg1/f0;

    invoke-direct {v0, p0, p1}, Lg1/f0;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lg1/f0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg1/f0;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lg1/f0;->h:Ljava/io/FileInputStream;

    iget-object v0, v0, Lg1/f0;->e:Lg1/k0;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_1
    new-instance p1, Ljava/io/FileInputStream;

    invoke-virtual {p0}, Lg1/k0;->c()Ljava/io/File;

    move-result-object v2

    invoke-direct {p1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v2, p0, Lg1/k0;->b:Lg1/k;

    iput-object p0, v0, Lg1/f0;->e:Lg1/k0;

    iput-object p1, v0, Lg1/f0;->h:Ljava/io/FileInputStream;

    iput v3, v0, Lg1/f0;->k:I

    check-cast v2, Lqh/a;

    invoke-virtual {v2, p1}, Lqh/a;->z(Ljava/io/FileInputStream;)Lj1/a;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-ne v0, v1, :cond_3

    return-object v1

    :cond_3
    move-object v4, v0

    move-object v0, p0

    move-object p0, p1

    move-object p1, v4

    :goto_1
    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0, v1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_0

    return-object p1

    :catch_0
    move-exception p0

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v4, v0

    move-object v0, p0

    move-object p0, p1

    move-object p1, v4

    :goto_2
    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v1

    :try_start_5
    invoke-static {p0, p1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_0

    :goto_3
    move-object p1, p0

    move-object p0, v0

    goto :goto_4

    :catch_1
    move-exception p1

    :goto_4
    invoke-virtual {p0}, Lg1/k0;->c()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object p0, p0, Lg1/k0;->b:Lg1/k;

    check-cast p0, Lqh/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lj1/a;

    invoke-direct {p0, v3}, Lj1/a;-><init>(Z)V

    return-object p0

    :cond_4
    throw p1
.end method

.method public final getData()Lkotlinx/coroutines/flow/Flow;
    .locals 0

    iget-object p0, p0, Lg1/k0;->e:Lkotlinx/coroutines/flow/Flow;

    return-object p0
.end method

.method public final h(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p1, Lg1/g0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lg1/g0;

    iget v1, v0, Lg1/g0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg1/g0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg1/g0;

    invoke-direct {v0, p0, p1}, Lg1/g0;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lg1/g0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg1/g0;->k:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_5

    if-eq v2, v4, :cond_4

    const/4 p0, 0x3

    if-eq v2, v3, :cond_2

    if-ne v2, p0, :cond_1

    iget-object p0, v0, Lg1/g0;->h:Ljava/lang/Object;

    iget-object v0, v0, Lg1/g0;->e:Ljava/lang/Object;

    check-cast v0, Lg1/a;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object p1, p0

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object v2, v0, Lg1/g0;->h:Ljava/lang/Object;

    check-cast v2, Lg1/a;

    iget-object v3, v0, Lg1/g0;->e:Ljava/lang/Object;

    check-cast v3, Lg1/k0;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_1
    iput-object v2, v0, Lg1/g0;->e:Ljava/lang/Object;

    iput-object p1, v0, Lg1/g0;->h:Ljava/lang/Object;

    iput p0, v0, Lg1/g0;->k:I

    invoke-virtual {v3, p1, v0}, Lg1/k0;->j(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    if-ne p0, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    return-object p1

    :catch_1
    move-exception p0

    move-object v0, v2

    :goto_2
    invoke-static {v0, p0}, Lk9/c;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    throw v0

    :cond_4
    iget-object p0, v0, Lg1/g0;->e:Ljava/lang/Object;

    check-cast p0, Lg1/k0;

    :try_start_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_2
    .catch Lg1/a; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :cond_5
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_3
    iput-object p0, v0, Lg1/g0;->e:Ljava/lang/Object;

    iput v4, v0, Lg1/g0;->k:I

    invoke-virtual {p0, v0}, Lg1/k0;->g(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catch Lg1/a; {:try_start_3 .. :try_end_3} :catch_2

    if-ne p1, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    return-object p1

    :catch_2
    move-exception p1

    iget-object v1, p0, Lg1/k0;->c:Lg1/b;

    iput-object p0, v0, Lg1/g0;->e:Ljava/lang/Object;

    iput-object p1, v0, Lg1/g0;->h:Ljava/lang/Object;

    iput v3, v0, Lg1/g0;->k:I

    check-cast v1, Lqh/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw p1
.end method

.method public final i(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p3, Lg1/h0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lg1/h0;

    iget v1, v0, Lg1/h0;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg1/h0;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg1/h0;

    invoke-direct {v0, p0, p3}, Lg1/h0;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lg1/h0;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg1/h0;->l:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lg1/h0;->h:Ljava/lang/Object;

    iget-object p1, v0, Lg1/h0;->e:Lg1/k0;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lg1/h0;->i:Ljava/lang/Object;

    iget-object p1, v0, Lg1/h0;->h:Ljava/lang/Object;

    check-cast p1, Lg1/c;

    iget-object p2, v0, Lg1/h0;->e:Lg1/k0;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p3, p0, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lg1/c;

    invoke-virtual {p3}, Lg1/c;->a()V

    new-instance v2, Lg1/i0;

    iget-object v6, p3, Lg1/c;->a:Ljava/lang/Object;

    invoke-direct {v2, p2, v6, v3}, Lg1/i0;-><init>(Lum/e;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    iput-object p0, v0, Lg1/h0;->e:Lg1/k0;

    iput-object p3, v0, Lg1/h0;->h:Ljava/lang/Object;

    iput-object v6, v0, Lg1/h0;->i:Ljava/lang/Object;

    iput v5, v0, Lg1/h0;->l:I

    invoke-static {p1, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    move-object p2, p0

    move-object p0, v6

    move-object v7, p3

    move-object p3, p1

    move-object p1, v7

    :goto_1
    invoke-virtual {p1}, Lg1/c;->a()V

    invoke-static {p0, p3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_4

    :cond_5
    iput-object p2, v0, Lg1/h0;->e:Lg1/k0;

    iput-object p3, v0, Lg1/h0;->h:Ljava/lang/Object;

    iput-object v3, v0, Lg1/h0;->i:Ljava/lang/Object;

    iput v4, v0, Lg1/h0;->l:I

    invoke-virtual {p2, p3, v0}, Lg1/k0;->j(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_6

    return-object v1

    :cond_6
    move-object p1, p2

    move-object p0, p3

    :goto_2
    iget-object p1, p1, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance p2, Lg1/c;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p3

    goto :goto_3

    :cond_7
    const/4 p3, 0x0

    :goto_3
    invoke-direct {p2, p3, p0}, Lg1/c;-><init>(ILjava/lang/Object;)V

    invoke-interface {p1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_4
    return-object p0
.end method

.method public final j(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    const-string v0, "Unable to rename "

    instance-of v1, p2, Lg1/j0;

    if-eqz v1, :cond_0

    move-object v1, p2

    check-cast v1, Lg1/j0;

    iget v2, v1, Lg1/j0;->m:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lg1/j0;->m:I

    goto :goto_0

    :cond_0
    new-instance v1, Lg1/j0;

    invoke-direct {v1, p0, p2}, Lg1/j0;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v1, Lg1/j0;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v3, v1, Lg1/j0;->m:I

    sget-object v4, Lmm/n;->a:Lmm/n;

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    if-ne v3, v5, :cond_1

    iget-object p0, v1, Lg1/j0;->j:Ljava/io/FileOutputStream;

    iget-object p1, v1, Lg1/j0;->i:Ljava/io/FileOutputStream;

    iget-object v2, v1, Lg1/j0;->h:Ljava/io/File;

    iget-object v1, v1, Lg1/j0;->e:Lg1/k0;

    :try_start_0
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lg1/k0;->c()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_7

    :goto_1
    new-instance p2, Ljava/io/File;

    invoke-virtual {p0}, Lg1/k0;->c()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    iget-object v6, p0, Lg1/k0;->f:Ljava/lang/String;

    invoke-static {v6, v3}, Lgi/k;->U(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_1
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object v6, p0, Lg1/k0;->b:Lg1/k;

    new-instance v7, Lg1/q;

    invoke-direct {v7, v3}, Lg1/q;-><init>(Ljava/io/FileOutputStream;)V

    iput-object p0, v1, Lg1/j0;->e:Lg1/k0;

    iput-object p2, v1, Lg1/j0;->h:Ljava/io/File;

    iput-object v3, v1, Lg1/j0;->i:Ljava/io/FileOutputStream;

    iput-object v3, v1, Lg1/j0;->j:Ljava/io/FileOutputStream;

    iput v5, v1, Lg1/j0;->m:I

    check-cast v6, Lqh/a;

    invoke-virtual {v6, p1, v7}, Lqh/a;->A(Ljava/lang/Object;Lg1/q;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-ne v4, v2, :cond_4

    return-object v2

    :cond_4
    move-object v1, p0

    move-object v2, p2

    move-object p0, v3

    move-object p1, p0

    :goto_2
    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 p0, 0x0

    :try_start_4
    invoke-static {p1, p0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-virtual {v1}, Lg1/k0;->c()Ljava/io/File;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_5

    return-object v4

    :cond_5
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ".This likely means that there are multiple instances of DataStore for this file. Ensure that you are only creating a single instance of datastore for this file."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    move-object p2, v2

    goto :goto_5

    :goto_3
    move-object v3, p1

    move-object p2, v2

    goto :goto_4

    :catchall_1
    move-exception p0

    :goto_4
    :try_start_5
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_6
    invoke-static {v3, p0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    :catch_1
    move-exception p0

    :goto_5
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    :cond_6
    throw p0

    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unable to create parent directories of "

    invoke-static {p2, p1}, Lgi/k;->U(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
