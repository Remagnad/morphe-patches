.class public final Lf3/e;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lkotlinx/coroutines/channels/ChannelIterator;

.field public h:I

.field public final synthetic i:Lf3/d0;

.field public final synthetic j:Lf3/f;

.field public final synthetic k:Lkotlinx/coroutines/channels/Channel;

.field public final synthetic l:Ljava/util/concurrent/Callable;

.field public final synthetic m:Lkotlinx/coroutines/channels/Channel;


# direct methods
.method public constructor <init>(Lf3/d0;Lf3/f;Lkotlinx/coroutines/channels/Channel;Ljava/util/concurrent/Callable;Lkotlinx/coroutines/channels/Channel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lf3/e;->i:Lf3/d0;

    iput-object p2, p0, Lf3/e;->j:Lf3/f;

    iput-object p3, p0, Lf3/e;->k:Lkotlinx/coroutines/channels/Channel;

    iput-object p4, p0, Lf3/e;->l:Ljava/util/concurrent/Callable;

    iput-object p5, p0, Lf3/e;->m:Lkotlinx/coroutines/channels/Channel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lf3/e;

    iget-object v1, p0, Lf3/e;->i:Lf3/d0;

    iget-object v2, p0, Lf3/e;->j:Lf3/f;

    iget-object v3, p0, Lf3/e;->k:Lkotlinx/coroutines/channels/Channel;

    iget-object v4, p0, Lf3/e;->l:Ljava/util/concurrent/Callable;

    iget-object v5, p0, Lf3/e;->m:Lkotlinx/coroutines/channels/Channel;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lf3/e;-><init>(Lf3/d0;Lf3/f;Lkotlinx/coroutines/channels/Channel;Ljava/util/concurrent/Callable;Lkotlinx/coroutines/channels/Channel;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lf3/e;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lf3/e;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lf3/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lf3/e;->h:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v3, :cond_2

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lf3/e;->e:Lkotlinx/coroutines/channels/ChannelIterator;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    move-object p1, v1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object v1, p0, Lf3/e;->e:Lkotlinx/coroutines/channels/ChannelIterator;

    :try_start_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lf3/e;->i:Lf3/d0;

    iget-object p1, p1, Lf3/d0;->e:Lf3/u;

    iget-object v1, p0, Lf3/e;->j:Lf3/f;

    invoke-virtual {p1, v1}, Lf3/u;->a(Lf3/s;)V

    :try_start_2
    iget-object p1, p0, Lf3/e;->k:Lkotlinx/coroutines/channels/Channel;

    invoke-interface {p1}, Lkotlinx/coroutines/channels/ReceiveChannel;->iterator()Lkotlinx/coroutines/channels/ChannelIterator;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lf3/e;->e:Lkotlinx/coroutines/channels/ChannelIterator;

    iput v3, p0, Lf3/e;->h:I

    invoke-interface {p1, p0}, Lkotlinx/coroutines/channels/ChannelIterator;->hasNext(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    return-object v0

    :cond_4
    move-object v5, v1

    move-object v1, p1

    move-object p1, v5

    :goto_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {v1}, Lkotlinx/coroutines/channels/ChannelIterator;->next()Ljava/lang/Object;

    iget-object p1, p0, Lf3/e;->l:Ljava/util/concurrent/Callable;

    invoke-interface {p1}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object p1

    iget-object v4, p0, Lf3/e;->m:Lkotlinx/coroutines/channels/Channel;

    iput-object v1, p0, Lf3/e;->e:Lkotlinx/coroutines/channels/ChannelIterator;

    iput v2, p0, Lf3/e;->h:I

    invoke-interface {v4, p1, p0}, Lkotlinx/coroutines/channels/SendChannel;->send(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-ne p1, v0, :cond_0

    return-object v0

    :cond_5
    iget-object p1, p0, Lf3/e;->i:Lf3/d0;

    iget-object p1, p1, Lf3/d0;->e:Lf3/u;

    iget-object p0, p0, Lf3/e;->j:Lf3/f;

    invoke-virtual {p1, p0}, Lf3/u;->c(Lf3/s;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lf3/e;->i:Lf3/d0;

    iget-object v0, v0, Lf3/d0;->e:Lf3/u;

    iget-object p0, p0, Lf3/e;->j:Lf3/f;

    invoke-virtual {v0, p0}, Lf3/u;->c(Lf3/s;)V

    throw p1
.end method
