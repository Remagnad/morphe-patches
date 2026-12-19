.class public final Lti/i;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public e:Lti/w;

.field public h:Lui/i;

.field public i:I

.field public final synthetic j:Lti/w;

.field public final synthetic k:I


# direct methods
.method public constructor <init>(Lti/w;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lti/i;->j:Lti/w;

    iput p2, p0, Lti/i;->k:I

    const/4 p1, 0x1

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lti/i;

    iget-object v1, p0, Lti/i;->j:Lti/w;

    iget p0, p0, Lti/i;->k:I

    invoke-direct {v0, v1, p0, p1}, Lti/i;-><init>(Lti/w;ILkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lti/i;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lti/i;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lti/i;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lti/i;->i:I

    iget-object v2, p0, Lti/i;->j:Lti/w;

    const/4 v3, 0x5

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v1, :cond_4

    if-eq v1, v8, :cond_3

    if-eq v1, v7, :cond_2

    if-eq v1, v6, :cond_1

    if-eq v1, v5, :cond_2

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Lti/i;->h:Lui/i;

    iget-object v2, p0, Lti/i;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lti/i;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v2, Lti/w;->e:Lui/b;

    iput v8, p0, Lti/i;->i:I

    check-cast p1, Lui/h;

    iget v1, p0, Lti/i;->k:I

    invoke-virtual {p1, v1, p0}, Lui/h;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_0
    move-object v1, p1

    check-cast v1, Lui/i;

    if-eqz v1, :cond_b

    const/4 p1, 0x0

    iget v9, v1, Lui/i;->c:I

    if-eqz v9, :cond_8

    if-eq v9, v7, :cond_6

    if-eq v9, v6, :cond_8

    if-eq v9, v5, :cond_6

    goto :goto_2

    :cond_6
    iget-object v7, v2, Lti/w;->e:Lui/b;

    iget v9, v1, Lui/i;->a:I

    iput-object v2, p0, Lti/i;->e:Lti/w;

    iput-object v1, p0, Lti/i;->h:Lui/i;

    iput v6, p0, Lti/i;->i:I

    check-cast v7, Lui/h;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lui/d;

    invoke-direct {v6, v9, p1, v7}, Lui/d;-><init>(IILjava/lang/Object;)V

    iget-object p1, v7, Lui/h;->a:Lf3/d0;

    invoke-static {p1, v6, p0}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    return-object v0

    :cond_7
    :goto_1
    iget-object p1, v2, Lti/w;->e:Lui/b;

    iget v1, v1, Lui/i;->a:I

    iput-object v2, p0, Lti/i;->e:Lti/w;

    iput-object v4, p0, Lti/i;->h:Lui/i;

    iput v5, p0, Lti/i;->i:I

    check-cast p1, Lui/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lui/d;

    invoke-direct {v5, v1, v8, p1}, Lui/d;-><init>(IILjava/lang/Object;)V

    iget-object p1, p1, Lui/h;->a:Lf3/d0;

    invoke-static {p1, v5, p0}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    return-object v0

    :cond_8
    iget-object v5, v2, Lti/w;->e:Lui/b;

    iget v1, v1, Lui/i;->a:I

    iput-object v2, p0, Lti/i;->e:Lti/w;

    iput v7, p0, Lti/i;->i:I

    check-cast v5, Lui/h;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lui/d;

    invoke-direct {v6, v1, p1, v5}, Lui/d;-><init>(IILjava/lang/Object;)V

    iget-object p1, v5, Lui/h;->a:Lf3/d0;

    invoke-static {p1, v6, p0}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    return-object v0

    :cond_9
    :goto_2
    iput-object v4, p0, Lti/i;->e:Lti/w;

    iput v3, p0, Lti/i;->i:I

    invoke-static {v2, p0}, Lti/w;->a(Lti/w;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_a

    return-object v0

    :cond_a
    :goto_3
    sget-object v4, Lmm/n;->a:Lmm/n;

    :cond_b
    return-object v4
.end method
