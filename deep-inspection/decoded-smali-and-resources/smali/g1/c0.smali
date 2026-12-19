.class public final Lg1/c0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lkotlinx/coroutines/sync/Mutex;

.field public final synthetic b:Lkotlin/jvm/internal/v;

.field public final synthetic c:Lkotlin/jvm/internal/z;

.field public final synthetic d:Lg1/k0;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/sync/Mutex;Lkotlin/jvm/internal/v;Lkotlin/jvm/internal/z;Lg1/k0;)V
    .locals 0

    iput-object p1, p0, Lg1/c0;->a:Lkotlinx/coroutines/sync/Mutex;

    iput-object p2, p0, Lg1/c0;->b:Lkotlin/jvm/internal/v;

    iput-object p3, p0, Lg1/c0;->c:Lkotlin/jvm/internal/z;

    iput-object p4, p0, Lg1/c0;->d:Lg1/k0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lg1/g;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p2, Lg1/b0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lg1/b0;

    iget v1, v0, Lg1/b0;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg1/b0;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg1/b0;

    invoke-direct {v0, p0, p2}, Lg1/b0;-><init>(Lg1/c0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lg1/b0;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg1/b0;->n:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lg1/b0;->i:Ljava/lang/Object;

    iget-object p1, v0, Lg1/b0;->h:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/internal/z;

    iget-object v0, v0, Lg1/b0;->e:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/sync/Mutex;

    :try_start_0
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_3

    :catchall_0
    move-exception p0

    goto/16 :goto_5

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lg1/b0;->i:Ljava/lang/Object;

    check-cast p0, Lg1/k0;

    iget-object p1, v0, Lg1/b0;->h:Ljava/lang/Object;

    check-cast p1, Lkotlin/jvm/internal/z;

    iget-object v2, v0, Lg1/b0;->e:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/sync/Mutex;

    :try_start_1
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    goto/16 :goto_6

    :cond_3
    iget-object p0, v0, Lg1/b0;->k:Lg1/k0;

    iget-object p1, v0, Lg1/b0;->j:Lkotlin/jvm/internal/z;

    iget-object v2, v0, Lg1/b0;->i:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/v;

    iget-object v5, v0, Lg1/b0;->h:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/sync/Mutex;

    iget-object v7, v0, Lg1/b0;->e:Ljava/lang/Object;

    check-cast v7, Lum/e;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p2, v5

    goto :goto_1

    :cond_4
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p1, v0, Lg1/b0;->e:Ljava/lang/Object;

    iget-object p2, p0, Lg1/c0;->a:Lkotlinx/coroutines/sync/Mutex;

    iput-object p2, v0, Lg1/b0;->h:Ljava/lang/Object;

    iget-object v2, p0, Lg1/c0;->b:Lkotlin/jvm/internal/v;

    iput-object v2, v0, Lg1/b0;->i:Ljava/lang/Object;

    iget-object v7, p0, Lg1/c0;->c:Lkotlin/jvm/internal/z;

    iput-object v7, v0, Lg1/b0;->j:Lkotlin/jvm/internal/z;

    iget-object p0, p0, Lg1/c0;->d:Lg1/k0;

    iput-object p0, v0, Lg1/b0;->k:Lg1/k0;

    iput v5, v0, Lg1/b0;->n:I

    invoke-interface {p2, v6, v0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_5

    return-object v1

    :cond_5
    move-object v8, v7

    move-object v7, p1

    move-object p1, v8

    :goto_1
    :try_start_2
    iget-boolean v2, v2, Lkotlin/jvm/internal/v;->e:Z

    if-nez v2, :cond_9

    iget-object v2, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iput-object p2, v0, Lg1/b0;->e:Ljava/lang/Object;

    iput-object p1, v0, Lg1/b0;->h:Ljava/lang/Object;

    iput-object p0, v0, Lg1/b0;->i:Ljava/lang/Object;

    iput-object v6, v0, Lg1/b0;->j:Lkotlin/jvm/internal/z;

    iput-object v6, v0, Lg1/b0;->k:Lg1/k0;

    iput v4, v0, Lg1/b0;->n:I

    invoke-interface {v7, v2, v0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-ne v2, v1, :cond_6

    return-object v1

    :cond_6
    move-object v8, v2

    move-object v2, p2

    move-object p2, v8

    :goto_2
    :try_start_3
    iget-object v4, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-static {p2, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    iput-object v2, v0, Lg1/b0;->e:Ljava/lang/Object;

    iput-object p1, v0, Lg1/b0;->h:Ljava/lang/Object;

    iput-object p2, v0, Lg1/b0;->i:Ljava/lang/Object;

    iput v3, v0, Lg1/b0;->n:I

    invoke-virtual {p0, p2, v0}, Lg1/k0;->j(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-ne p0, v1, :cond_7

    return-object v1

    :cond_7
    move-object p0, p2

    move-object v0, v2

    :goto_3
    :try_start_4
    iput-object p0, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    goto :goto_4

    :cond_8
    move-object v0, v2

    :goto_4
    iget-object p0, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    invoke-interface {v0, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object p0

    :goto_5
    move-object p2, v0

    goto :goto_7

    :goto_6
    move-object p2, v2

    goto :goto_7

    :catchall_2
    move-exception p0

    goto :goto_7

    :cond_9
    :try_start_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "InitializerApi.updateData should not be called after initialization is complete."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_7
    invoke-interface {p2, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p0
.end method
