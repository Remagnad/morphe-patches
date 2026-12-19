.class public final Ln9/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/lang/String;

.field public h:Ljava/util/concurrent/CountDownLatch;

.field public i:Lkotlin/jvm/internal/z;

.field public j:I

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Ljava/lang/String;

.field public final synthetic n:Lcom/honeyspace/search/provider/ContentSearchProvider;

.field public final synthetic o:Ljava/util/concurrent/CountDownLatch;

.field public final synthetic p:Lkotlin/jvm/internal/z;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/honeyspace/search/provider/ContentSearchProvider;Ljava/util/concurrent/CountDownLatch;Lkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ln9/b;->l:Ljava/lang/String;

    iput-object p2, p0, Ln9/b;->m:Ljava/lang/String;

    iput-object p3, p0, Ln9/b;->n:Lcom/honeyspace/search/provider/ContentSearchProvider;

    iput-object p4, p0, Ln9/b;->o:Ljava/util/concurrent/CountDownLatch;

    iput-object p5, p0, Ln9/b;->p:Lkotlin/jvm/internal/z;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance v7, Ln9/b;

    iget-object v1, p0, Ln9/b;->l:Ljava/lang/String;

    iget-object v2, p0, Ln9/b;->m:Ljava/lang/String;

    iget-object v3, p0, Ln9/b;->n:Lcom/honeyspace/search/provider/ContentSearchProvider;

    iget-object v4, p0, Ln9/b;->o:Ljava/util/concurrent/CountDownLatch;

    iget-object v5, p0, Ln9/b;->p:Lkotlin/jvm/internal/z;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Ln9/b;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/honeyspace/search/provider/ContentSearchProvider;Ljava/util/concurrent/CountDownLatch;Lkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Ln9/b;->k:Ljava/lang/Object;

    return-object v7
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ln9/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ln9/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ln9/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ln9/b;->j:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Ln9/b;->i:Lkotlin/jvm/internal/z;

    iget-object v3, p0, Ln9/b;->h:Ljava/util/concurrent/CountDownLatch;

    iget-object v5, p0, Ln9/b;->e:Ljava/lang/String;

    iget-object v6, p0, Ln9/b;->k:Ljava/lang/Object;

    check-cast v6, Lcom/honeyspace/search/provider/ContentSearchProvider;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ln9/b;->k:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v6, p0, Ln9/b;->n:Lcom/honeyspace/search/provider/ContentSearchProvider;

    invoke-virtual {v6}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v5, p0, Ln9/b;->l:Ljava/lang/String;

    const-string v7, "cpName"

    invoke-static {v5, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, p0, Ln9/b;->m:Ljava/lang/String;

    const-string v8, "query"

    invoke-static {v7, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v8

    const v9, -0x77221946

    if-eq v8, v9, :cond_7

    const v9, 0x62f8eb3

    if-eq v8, v9, :cond_5

    const v9, 0x6dd99392

    if-eq v8, v9, :cond_3

    goto :goto_0

    :cond_3
    const-string v8, "netflix"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_0

    :cond_4
    new-instance v8, Lg9/q2;

    new-instance v9, Lf9/l0;

    invoke-direct {v9, v1}, Lf9/l0;-><init>(Landroid/content/Context;)V

    invoke-direct {v8, v7, v9}, Lg9/q2;-><init>(Ljava/lang/String;Lf9/l0;)V

    goto :goto_1

    :cond_5
    const-string v1, "melon"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    new-instance v8, Lg9/l2;

    invoke-direct {v8, v7}, Lg9/l2;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    const-string v8, "spotify"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8

    :goto_0
    move-object v8, v4

    goto :goto_1

    :cond_8
    new-instance v8, Lg9/x2;

    new-instance v9, Lf9/c2;

    invoke-direct {v9, v1}, Lf9/c2;-><init>(Landroid/content/Context;)V

    invoke-direct {v8, v7, v9}, Lg9/x2;-><init>(Ljava/lang/String;Lf9/c2;)V

    :goto_1
    if-eqz v8, :cond_a

    new-instance v1, Lg9/v;

    invoke-virtual {v6}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    new-instance v9, Landroid/os/CancellationSignal;

    invoke-direct {v9}, Landroid/os/CancellationSignal;-><init>()V

    invoke-direct {v1, v7, v9, p1, v4}, Lg9/v;-><init>(Landroid/content/Context;Landroid/os/CancellationSignal;Lkotlinx/coroutines/CoroutineScope;Lg9/a;)V

    iput-object v6, p0, Ln9/b;->k:Ljava/lang/Object;

    iput-object v5, p0, Ln9/b;->e:Ljava/lang/String;

    iget-object p1, p0, Ln9/b;->o:Ljava/util/concurrent/CountDownLatch;

    iput-object p1, p0, Ln9/b;->h:Ljava/util/concurrent/CountDownLatch;

    iget-object v7, p0, Ln9/b;->p:Lkotlin/jvm/internal/z;

    iput-object v7, p0, Ln9/b;->i:Lkotlin/jvm/internal/z;

    iput v3, p0, Ln9/b;->j:I

    invoke-virtual {v8, v1}, Lg9/f0;->f(Lg9/v;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    if-ne v1, v0, :cond_9

    return-object v0

    :cond_9
    move-object v3, p1

    move-object p1, v1

    move-object v1, v7

    :goto_2
    check-cast p1, Lkotlinx/coroutines/flow/Flow;

    new-instance v7, Ln9/a;

    invoke-direct {v7, v6, v5, v3, v1}, Ln9/a;-><init>(Lcom/honeyspace/search/provider/ContentSearchProvider;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;Lkotlin/jvm/internal/z;)V

    iput-object v4, p0, Ln9/b;->k:Ljava/lang/Object;

    iput-object v4, p0, Ln9/b;->e:Ljava/lang/String;

    iput-object v4, p0, Ln9/b;->h:Ljava/util/concurrent/CountDownLatch;

    iput-object v4, p0, Ln9/b;->i:Lkotlin/jvm/internal/z;

    iput v2, p0, Ln9/b;->j:I

    invoke-interface {p1, v7, p0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_a

    return-object v0

    :cond_a
    :goto_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
