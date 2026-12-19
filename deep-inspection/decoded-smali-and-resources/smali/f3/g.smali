.class public final Lf3/g;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Z

.field public final synthetic j:Lf3/d0;

.field public final synthetic k:Lkotlinx/coroutines/flow/FlowCollector;

.field public final synthetic l:[Ljava/lang/String;

.field public final synthetic m:Ljava/util/concurrent/Callable;


# direct methods
.method public constructor <init>(ZLf3/d0;Lkotlinx/coroutines/flow/FlowCollector;[Ljava/lang/String;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-boolean p1, p0, Lf3/g;->i:Z

    iput-object p2, p0, Lf3/g;->j:Lf3/d0;

    iput-object p3, p0, Lf3/g;->k:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p4, p0, Lf3/g;->l:[Ljava/lang/String;

    iput-object p5, p0, Lf3/g;->m:Ljava/util/concurrent/Callable;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance v7, Lf3/g;

    iget-boolean v1, p0, Lf3/g;->i:Z

    iget-object v2, p0, Lf3/g;->j:Lf3/d0;

    iget-object v3, p0, Lf3/g;->k:Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v4, p0, Lf3/g;->l:[Ljava/lang/String;

    iget-object v5, p0, Lf3/g;->m:Ljava/util/concurrent/Callable;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lf3/g;-><init>(ZLf3/d0;Lkotlinx/coroutines/flow/FlowCollector;[Ljava/lang/String;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lf3/g;->h:Ljava/lang/Object;

    return-object v7
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lf3/g;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lf3/g;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lf3/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lf3/g;->e:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lf3/g;->h:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, -0x1

    const/4 v6, 0x6

    const/4 v7, 0x0

    invoke-static {v2, v7, v7, v6, v7}, Lkotlinx/coroutines/channels/ChannelKt;->Channel$default(ILkotlinx/coroutines/channels/BufferOverflow;Lum/c;ILjava/lang/Object;)Lkotlinx/coroutines/channels/Channel;

    move-result-object v11

    new-instance v10, Lf3/f;

    iget-object v2, v0, Lf3/g;->l:[Ljava/lang/String;

    invoke-direct {v10, v2, v11}, Lf3/f;-><init>([Ljava/lang/String;Lkotlinx/coroutines/channels/Channel;)V

    invoke-interface {v11, v3}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v5}, Lkotlinx/coroutines/CoroutineScope;->getCoroutineContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v2

    sget-object v6, Lf3/n0;->j:Lqh/a;

    invoke-interface {v2, v6}, Lkotlin/coroutines/CoroutineContext;->get(Lkotlin/coroutines/CoroutineContext$Key;)Lkotlin/coroutines/CoroutineContext$Element;

    move-result-object v2

    check-cast v2, Lf3/n0;

    if-eqz v2, :cond_3

    iget-object v2, v2, Lf3/n0;->h:Lkotlin/coroutines/ContinuationInterceptor;

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    move-object v6, v2

    goto :goto_2

    :cond_3
    :goto_1
    iget-boolean v2, v0, Lf3/g;->i:Z

    iget-object v6, v0, Lf3/g;->j:Lf3/d0;

    if-eqz v2, :cond_4

    invoke-static {v6}, Lk9/a;->S(Lf3/d0;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    goto :goto_0

    :cond_4
    invoke-static {v6}, Lk9/a;->Q(Lf3/d0;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    goto :goto_0

    :goto_2
    const/4 v2, 0x0

    const/4 v8, 0x7

    invoke-static {v2, v7, v7, v8, v7}, Lkotlinx/coroutines/channels/ChannelKt;->Channel$default(ILkotlinx/coroutines/channels/BufferOverflow;Lum/c;ILjava/lang/Object;)Lkotlinx/coroutines/channels/Channel;

    move-result-object v2

    const/4 v7, 0x0

    new-instance v15, Lf3/e;

    iget-object v9, v0, Lf3/g;->j:Lf3/d0;

    iget-object v12, v0, Lf3/g;->m:Ljava/util/concurrent/Callable;

    const/4 v14, 0x0

    move-object v8, v15

    move-object v13, v2

    invoke-direct/range {v8 .. v14}, Lf3/e;-><init>(Lf3/d0;Lf3/f;Lkotlinx/coroutines/channels/Channel;Ljava/util/concurrent/Callable;Lkotlinx/coroutines/channels/Channel;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iput v4, v0, Lf3/g;->e:I

    iget-object v4, v0, Lf3/g;->k:Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {v4, v2, v0}, Lkotlinx/coroutines/flow/FlowKt;->emitAll(Lkotlinx/coroutines/flow/FlowCollector;Lkotlinx/coroutines/channels/ReceiveChannel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_5

    return-object v1

    :cond_5
    :goto_3
    return-object v3
.end method
