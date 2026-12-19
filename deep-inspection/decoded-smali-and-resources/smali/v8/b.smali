.class public final Lv8/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lv8/i;

.field public final synthetic h:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lv8/i;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lv8/b;->e:Lv8/i;

    iput-object p2, p0, Lv8/b;->h:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lv8/b;

    iget-object v0, p0, Lv8/b;->e:Lv8/i;

    iget-object p0, p0, Lv8/b;->h:Ljava/lang/String;

    invoke-direct {p1, v0, p0, p2}, Lv8/b;-><init>(Lv8/i;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lv8/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lv8/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lv8/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, p0, Lv8/b;->e:Lv8/i;

    iget-object v1, v0, Lv8/i;->j:Landroid/content/Context;

    iget-object v2, v0, Lv8/i;->h:Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "clearAll - "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lv8/b;->h:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iget-object p0, p0, Lv8/b;->e:Lv8/i;

    iget-object p1, p0, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {p1}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object p1

    iget-object v0, p1, Lw8/c0;->a:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->b()V

    iget-object p1, p1, Lw8/c0;->m:Ljava/lang/Object;

    check-cast p1, Lk/d;

    invoke-virtual {p1}, Lk/d;->c()Lk3/j;

    move-result-object v2

    invoke-virtual {v1}, Lf3/d0;->c()V

    :try_start_0
    invoke-interface {v2}, Lk3/j;->l()I

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {p1, v2}, Lk/d;->h(Lk3/j;)V

    iget-object p1, p0, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {p1}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object p1

    iget-object v0, p1, Lw8/c0;->a:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->b()V

    iget-object p1, p1, Lw8/c0;->n:Ljava/lang/Object;

    check-cast p1, Lk/d;

    invoke-virtual {p1}, Lk/d;->c()Lk3/j;

    move-result-object v2

    invoke-virtual {v1}, Lf3/d0;->c()V

    :try_start_1
    invoke-interface {v2}, Lk3/j;->l()I

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {p1, v2}, Lk/d;->h(Lk3/j;)V

    iget-object p0, p0, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object p0

    iget-object p1, p0, Lw8/c0;->a:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    iget-object p0, p0, Lw8/c0;->o:Ljava/lang/Object;

    check-cast p0, Lk/d;

    invoke-virtual {p0}, Lk/d;->c()Lk3/j;

    move-result-object v1

    invoke-virtual {v0}, Lf3/d0;->c()V

    :try_start_2
    invoke-interface {v1}, Lk3/j;->l()I

    check-cast p1, Lf3/d0;

    invoke-virtual {p1}, Lf3/d0;->p()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-virtual {v0}, Lf3/d0;->l()V

    invoke-virtual {p0, v1}, Lk/d;->h(Lk3/j;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Lf3/d0;->l()V

    invoke-virtual {p0, v1}, Lk/d;->h(Lk3/j;)V

    throw p1

    :catchall_1
    move-exception p0

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {p1, v2}, Lk/d;->h(Lk3/j;)V

    throw p0

    :catchall_2
    move-exception p0

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {p1, v2}, Lk/d;->h(Lk3/j;)V

    throw p0
.end method
