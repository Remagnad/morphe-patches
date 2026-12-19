.class public final Lf9/w;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lkotlinx/coroutines/sync/Mutex;

.field public h:Lf9/y;

.field public i:I

.field public final synthetic j:Lf9/y;


# direct methods
.method public constructor <init>(Lf9/y;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lf9/w;->j:Lf9/y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lf9/w;

    iget-object p0, p0, Lf9/w;->j:Lf9/y;

    invoke-direct {p1, p0, p2}, Lf9/w;-><init>(Lf9/y;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lf9/w;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lf9/w;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lf9/w;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lf9/w;->i:I

    iget-object v2, p0, Lf9/w;->j:Lf9/y;

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Lf9/w;->h:Lf9/y;

    iget-object v4, p0, Lf9/w;->e:Lkotlinx/coroutines/sync/Mutex;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v2, Lf9/y;->e:Lkotlinx/coroutines/sync/Mutex;

    iput-object p1, p0, Lf9/w;->e:Lkotlinx/coroutines/sync/Mutex;

    iput-object v2, p0, Lf9/w;->h:Lf9/y;

    iput v4, p0, Lf9/w;->i:I

    invoke-interface {p1, v5, p0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_3

    return-object v0

    :cond_3
    move-object v4, p1

    move-object v1, v2

    :goto_0
    :try_start_0
    invoke-virtual {v1}, Lf9/y;->d()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    invoke-static {v1}, Lf9/y;->b(Lf9/y;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v4, v5}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    iget-object p1, v2, Lf9/y;->g:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget v1, v2, Lf9/y;->h:I

    add-int/lit8 v4, v1, 0x1

    iput v4, v2, Lf9/y;->h:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v5, p0, Lf9/w;->e:Lkotlinx/coroutines/sync/Mutex;

    iput-object v5, p0, Lf9/w;->h:Lf9/y;

    iput v3, p0, Lf9/w;->i:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p0

    invoke-interface {v4, v5}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p0
.end method
