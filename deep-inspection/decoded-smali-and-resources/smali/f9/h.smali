.class public final Lf9/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lkotlinx/coroutines/sync/Mutex;

.field public h:Lf9/j;

.field public i:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public j:J

.field public k:I

.field public final synthetic l:Lf9/j;

.field public final synthetic m:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public final synthetic n:J


# direct methods
.method public constructor <init>(Lf9/j;Lcom/honeyspace/sdk/source/entity/ComponentKey;JLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lf9/h;->l:Lf9/j;

    iput-object p2, p0, Lf9/h;->m:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-wide p3, p0, Lf9/h;->n:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lf9/h;

    iget-object v1, p0, Lf9/h;->l:Lf9/j;

    iget-object v2, p0, Lf9/h;->m:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-wide v3, p0, Lf9/h;->n:J

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lf9/h;-><init>(Lf9/j;Lcom/honeyspace/sdk/source/entity/ComponentKey;JLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lf9/h;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lf9/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lf9/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lf9/h;->k:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lf9/h;->h:Lf9/j;

    iget-object p0, p0, Lf9/h;->e:Lkotlinx/coroutines/sync/Mutex;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_1

    :catchall_0
    move-exception p1

    goto/16 :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-wide v6, p0, Lf9/h;->j:J

    iget-object v1, p0, Lf9/h;->i:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v3, p0, Lf9/h;->h:Lf9/j;

    iget-object v8, p0, Lf9/h;->e:Lkotlinx/coroutines/sync/Mutex;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p1, v3

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lf9/h;->l:Lf9/j;

    iget-object v8, p1, Lf9/j;->e:Lkotlinx/coroutines/sync/Mutex;

    iput-object v8, p0, Lf9/h;->e:Lkotlinx/coroutines/sync/Mutex;

    iput-object p1, p0, Lf9/h;->h:Lf9/j;

    iget-object v1, p0, Lf9/h;->m:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v1, p0, Lf9/h;->i:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-wide v6, p0, Lf9/h;->n:J

    iput-wide v6, p0, Lf9/h;->j:J

    iput v3, p0, Lf9/h;->k:I

    invoke-interface {v8, v5, p0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    :try_start_1
    iget-object v3, p1, Lf9/j;->f:Ljava/util/List;

    new-instance v9, Lmm/f;

    invoke-static {v6, v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v10

    invoke-direct {v9, v1, v10}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v3, v4, v9}, Ljava/util/List;->add(ILjava/lang/Object;)V

    iget-object v3, p1, Lf9/j;->f:Ljava/util/List;

    invoke-static {v3}, Lnm/m;->a1(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v3

    invoke-static {v3}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v9

    iget v10, p1, Lf9/j;->d:I

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-virtual {v3, v4, v9}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v3

    const-string v9, "<set-?>"

    invoke-static {v3, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, p1, Lf9/j;->f:Ljava/util/List;

    invoke-static {p1, v1, v6, v7}, Lf9/j;->a(Lf9/j;Lcom/honeyspace/sdk/source/entity/ComponentKey;J)V

    iget-object v1, p1, Lf9/j;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v3, p1, Lf9/j;->f:Ljava/util/List;

    iput-object v8, p0, Lf9/h;->e:Lkotlinx/coroutines/sync/Mutex;

    iput-object p1, p0, Lf9/h;->h:Lf9/j;

    iput-object v5, p0, Lf9/h;->i:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v2, p0, Lf9/h;->k:I

    invoke-interface {v1, v3, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    move-object v0, p1

    move-object p0, v8

    :goto_1
    :try_start_2
    iget-object p1, v0, Lf9/j;->f:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget v1, v0, Lf9/j;->d:I

    if-lt p1, v1, :cond_5

    iget-object p1, v0, Lf9/j;->g:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    iget-object p1, v0, Lf9/j;->a:Landroid/content/Context;

    iget-object v0, v0, Lf9/j;->c:Ljava/lang/String;

    invoke-virtual {p1, v0, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_5
    invoke-interface {p0, v5}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :goto_2
    move-object v8, p0

    goto :goto_3

    :catchall_1
    move-exception p0

    move-object p1, p0

    :goto_3
    invoke-interface {v8, v5}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1
.end method
