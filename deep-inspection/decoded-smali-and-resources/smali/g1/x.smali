.class public final Lg1/x;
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

    iput-object p1, p0, Lg1/x;->i:Lg1/k0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lg1/x;

    iget-object p0, p0, Lg1/x;->i:Lg1/k0;

    invoke-direct {v0, p0, p2}, Lg1/x;-><init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lg1/x;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lg1/x;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lg1/x;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lg1/x;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lg1/x;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lg1/x;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v1, p0, Lg1/x;->i:Lg1/k0;

    iget-object v3, v1, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg1/l0;

    instance-of v4, v3, Lg1/c;

    if-nez v4, :cond_2

    new-instance v4, Lg1/n;

    invoke-direct {v4, v3}, Lg1/n;-><init>(Lg1/l0;)V

    iget-object v5, v1, Lg1/k0;->j:Lw8/h0;

    invoke-virtual {v5, v4}, Lw8/h0;->y(Lg1/p;)V

    :cond_2
    new-instance v4, Lg1/t;

    const/4 v5, 0x0

    invoke-direct {v4, v3, v5}, Lg1/t;-><init>(Lg1/l0;Lkotlin/coroutines/Continuation;)V

    iget-object v1, v1, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->dropWhile(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    new-instance v3, Lg1/w;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4}, Lg1/w;-><init>(Lkotlinx/coroutines/flow/Flow;I)V

    iput v2, p0, Lg1/x;->e:I

    invoke-static {p1, v3, p0}, Lkotlinx/coroutines/flow/FlowKt;->emitAll(Lkotlinx/coroutines/flow/FlowCollector;Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
