.class public final Lcom/honeyspace/core/repository/j2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/core/repository/i2;

.field public h:I

.field public final synthetic i:Lcom/honeyspace/core/repository/l2;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/l2;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/j2;->i:Lcom/honeyspace/core/repository/l2;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lcom/honeyspace/core/repository/j2;

    iget-object p0, p0, Lcom/honeyspace/core/repository/j2;->i:Lcom/honeyspace/core/repository/l2;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/core/repository/j2;-><init>(Lcom/honeyspace/core/repository/l2;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/j2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/core/repository/j2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/j2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/core/repository/j2;->h:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/honeyspace/core/repository/j2;->i:Lcom/honeyspace/core/repository/l2;

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/core/repository/j2;->e:Lcom/honeyspace/core/repository/i2;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/core/repository/j2;->e:Lcom/honeyspace/core/repository/i2;

    :try_start_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object p1, v1

    goto :goto_0

    :catchall_1
    move-exception p0

    goto :goto_3

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Lcom/honeyspace/core/repository/i2;

    invoke-direct {p1, v4}, Lcom/honeyspace/core/repository/i2;-><init>(Lcom/honeyspace/core/repository/l2;)V

    :try_start_2
    iget-object v1, v4, Lcom/honeyspace/core/repository/l2;->i:Lg5/d;

    invoke-interface {v1, p1}, Lg5/d;->y(Lg5/g;)V

    iget-object v1, v4, Lcom/honeyspace/core/repository/l2;->l:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v5

    iput-object p1, p0, Lcom/honeyspace/core/repository/j2;->e:Lcom/honeyspace/core/repository/i2;

    iput v3, p0, Lcom/honeyspace/core/repository/j2;->h:I

    invoke-interface {v1, v5, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iput-object p1, p0, Lcom/honeyspace/core/repository/j2;->e:Lcom/honeyspace/core/repository/i2;

    iput v2, p0, Lcom/honeyspace/core/repository/j2;->h:I

    invoke-static {p0}, Lkotlinx/coroutines/DelayKt;->awaitCancellation(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    move-object p0, p1

    :goto_1
    :try_start_3
    new-instance p1, Landroidx/fragment/app/y;

    invoke-direct {p1}, Landroidx/fragment/app/y;-><init>()V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_2
    move-object v1, p0

    move-object p0, p1

    goto :goto_3

    :catchall_2
    move-exception p0

    move-object v1, p1

    :goto_3
    iget-object p1, v4, Lcom/honeyspace/core/repository/l2;->i:Lg5/d;

    invoke-interface {p1, v1}, Lg5/d;->F(Lg5/g;)V

    throw p0
.end method
