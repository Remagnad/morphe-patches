.class public final Lg9/a0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public e:I

.field public synthetic h:Lkotlinx/coroutines/flow/FlowCollector;

.field public synthetic i:Ljava/lang/Throwable;

.field public final synthetic j:Lg9/f0;


# direct methods
.method public constructor <init>(Lg9/f0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/a0;->j:Lg9/f0;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Ljava/lang/Throwable;

    check-cast p3, Lkotlin/coroutines/Continuation;

    new-instance v0, Lg9/a0;

    iget-object p0, p0, Lg9/a0;->j:Lg9/f0;

    invoke-direct {v0, p0, p3}, Lg9/a0;-><init>(Lg9/f0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lg9/a0;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p2, v0, Lg9/a0;->i:Ljava/lang/Throwable;

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Lg9/a0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lg9/a0;->e:I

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

    iget-object p1, p0, Lg9/a0;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v1, p0, Lg9/a0;->i:Ljava/lang/Throwable;

    iget-object v3, p0, Lg9/a0;->j:Lg9/f0;

    iget-object v4, v3, Lg9/f0;->i:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "query: canceled "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v3, Lg9/f0;->e:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {p0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Lc9/v0;

    invoke-virtual {v3}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v6, v3}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    iput-object v3, p0, Lg9/a0;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iput v2, p0, Lg9/a0;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
