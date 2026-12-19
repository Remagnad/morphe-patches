.class public final Lsl/a;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lsl/b;

.field public final synthetic i:Lkotlin/jvm/internal/z;


# direct methods
.method public constructor <init>(Lsl/b;Lkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lsl/a;->h:Lsl/b;

    iput-object p2, p0, Lsl/a;->i:Lkotlin/jvm/internal/z;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lsl/a;

    iget-object v0, p0, Lsl/a;->h:Lsl/b;

    iget-object p0, p0, Lsl/a;->i:Lkotlin/jvm/internal/z;

    invoke-direct {p1, v0, p0, p2}, Lsl/a;-><init>(Lsl/b;Lkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lsl/a;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lsl/a;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lsl/a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lsl/a;->e:I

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

    iget-object p1, p0, Lsl/a;->h:Lsl/b;

    iget-object v1, p1, Lsl/b;->e:Lf9/p1;

    invoke-virtual {v1}, Lf9/p1;->getActiveSearchableList()Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    new-instance v3, Lk2/d;

    iget-object v4, p0, Lsl/a;->i:Lkotlin/jvm/internal/z;

    const/16 v5, 0xc

    invoke-direct {v3, v5, v4, p1}, Lk2/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput v2, p0, Lsl/a;->e:I

    invoke-interface {v1, v3, p0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
