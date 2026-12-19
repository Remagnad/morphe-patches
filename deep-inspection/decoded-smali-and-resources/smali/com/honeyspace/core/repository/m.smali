.class public final Lcom/honeyspace/core/repository/m;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/core/repository/o;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/o;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/m;->e:Lcom/honeyspace/core/repository/o;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lcom/honeyspace/core/repository/m;

    iget-object p0, p0, Lcom/honeyspace/core/repository/m;->e:Lcom/honeyspace/core/repository/o;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/core/repository/m;-><init>(Lcom/honeyspace/core/repository/o;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/m;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/core/repository/m;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/m;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget-object p0, p0, Lcom/honeyspace/core/repository/m;->e:Lcom/honeyspace/core/repository/o;

    sget-object v7, Lmm/n;->a:Lmm/n;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_0
    iget-object p1, p0, Lcom/honeyspace/core/repository/o;->e:Lcom/honeyspace/data/db/IconDB;

    invoke-virtual {p1}, Lcom/honeyspace/data/db/IconDB;->r()Lw8/h;

    move-result-object p1

    invoke-virtual {p1}, Lw8/h;->c()Ljava/util/ArrayList;

    move-result-object p1

    invoke-static {p1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/core/repository/o;->l:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object p1, v7

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {p1}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "occurred exception during load deny icon "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/core/repository/o;->l:Ljava/util/List;

    instance-of v0, p1, Landroid/database/sqlite/SQLiteBlobTooBigException;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/honeyspace/core/repository/o;->j:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/core/repository/o;->h:Lkotlinx/coroutines/CoroutineScope;

    const-string v3, "remove item with 1M icon"

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/core/repository/o;->e:Lcom/honeyspace/data/db/IconDB;

    invoke-virtual {p1}, Lcom/honeyspace/data/db/IconDB;->r()Lw8/h;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    const-string v2, "SELECT component_name AS A FROM denylist WHERE length(icon) > (1024*1024)"

    invoke-static {v1, v2}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v2

    iget-object v3, v0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v3, Lf3/d0;

    invoke-virtual {v3}, Lf3/d0;->b()V

    iget-object v0, v0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-static {v0, v2}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v0

    :try_start_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    :goto_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    goto :goto_2

    :cond_0
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_2
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v2}, Lf3/l0;->Z()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/honeyspace/core/repository/o;->j:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/core/repository/o;->h:Lkotlinx/coroutines/CoroutineScope;

    const-string v3, "delete big icon item : "

    invoke-static {v3, v0}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    goto :goto_3

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/data/db/IconDB;->r()Lw8/h;

    move-result-object v0

    iget-object v1, v0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->b()V

    iget-object v1, v0, Lw8/h;->l:Ljava/lang/Object;

    check-cast v1, Lk/d;

    invoke-virtual {v1}, Lk/d;->c()Lk3/j;

    move-result-object v1

    iget-object v2, v0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->c()V

    :try_start_2
    invoke-interface {v1}, Lk3/j;->l()I

    iget-object v2, v0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->p()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    iget-object v2, v0, Lw8/h;->h:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->l()V

    iget-object v0, v0, Lw8/h;->l:Ljava/lang/Object;

    check-cast v0, Lk/d;

    invoke-virtual {v0, v1}, Lk/d;->h(Lk3/j;)V

    :try_start_3
    const-string v0, "reload deny icon"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/data/db/IconDB;->r()Lw8/h;

    move-result-object v0

    invoke-virtual {v0}, Lw8/h;->c()Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/core/repository/o;->l:Ljava/util/List;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v0, v7

    goto :goto_4

    :catchall_1
    move-exception v0

    invoke-static {v0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object v0

    :goto_4
    invoke-static {v0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v1, p0, Lcom/honeyspace/core/repository/o;->j:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/core/repository/o;->h:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "occurred exception again "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/core/repository/o;->l:Ljava/util/List;

    invoke-virtual {p1}, Lcom/honeyspace/data/db/IconDB;->r()Lw8/h;

    move-result-object p0

    invoke-virtual {p0}, Lw8/h;->b()V

    goto :goto_5

    :catchall_2
    move-exception p0

    iget-object p1, v0, Lw8/h;->h:Ljava/lang/Object;

    check-cast p1, Lf3/d0;

    invoke-virtual {p1}, Lf3/d0;->l()V

    iget-object p1, v0, Lw8/h;->l:Ljava/lang/Object;

    check-cast p1, Lk/d;

    invoke-virtual {p1, v1}, Lk/d;->h(Lk3/j;)V

    throw p0

    :catchall_3
    move-exception p0

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v2}, Lf3/l0;->Z()V

    throw p0

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/core/repository/o;->j:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/core/repository/o;->h:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Lk9/c;->S0(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "need handle this exception "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    :cond_4
    :goto_5
    return-object v7
.end method
