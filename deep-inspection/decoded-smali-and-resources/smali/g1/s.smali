.class public final Lg1/s;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lg1/k0;


# direct methods
.method public constructor <init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg1/s;->i:Lg1/k0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lg1/s;

    iget-object p0, p0, Lg1/s;->i:Lg1/k0;

    invoke-direct {v0, p0, p2}, Lg1/s;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lg1/s;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lg1/p;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lg1/s;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lg1/s;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lg1/s;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lg1/s;->e:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lg1/s;->h:Ljava/lang/Object;

    check-cast p1, Lg1/p;

    instance-of v1, p1, Lg1/n;

    iget-object v5, p0, Lg1/s;->i:Lg1/k0;

    if-eqz v1, :cond_8

    check-cast p1, Lg1/n;

    iput v4, p0, Lg1/s;->e:I

    iget-object v1, v5, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg1/l0;

    instance-of v3, v1, Lg1/c;

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    instance-of v3, v1, Lg1/j;

    if-eqz v3, :cond_4

    iget-object p1, p1, Lg1/n;->a:Lg1/l0;

    if-ne v1, p1, :cond_6

    invoke-virtual {v5, p0}, Lg1/k0;->f(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_6

    goto :goto_2

    :cond_4
    sget-object p1, Lg1/m0;->a:Lg1/m0;

    invoke-static {v1, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v5, p0}, Lg1/k0;->f(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_6

    goto :goto_2

    :cond_5
    instance-of p0, v1, Lg1/i;

    if-nez p0, :cond_7

    :cond_6
    :goto_1
    move-object p0, v2

    :goto_2
    if-ne p0, v0, :cond_9

    return-object v0

    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Can\'t read in final state."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    instance-of v1, p1, Lg1/o;

    if-eqz v1, :cond_9

    check-cast p1, Lg1/o;

    iput v3, p0, Lg1/s;->e:I

    invoke-static {v5, p1, p0}, Lg1/k0;->b(Lg1/k0;Lg1/o;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_9

    return-object v0

    :cond_9
    :goto_3
    return-object v2
.end method
