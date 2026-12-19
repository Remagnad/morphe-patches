.class public final Lt8/q;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lt8/u;

.field public final synthetic i:I

.field public final synthetic j:Z


# direct methods
.method public constructor <init>(ILt8/u;Lkotlin/coroutines/Continuation;Z)V
    .locals 0

    iput-object p2, p0, Lt8/q;->h:Lt8/u;

    iput p1, p0, Lt8/q;->i:I

    iput-boolean p4, p0, Lt8/q;->j:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lt8/q;

    iget v0, p0, Lt8/q;->i:I

    iget-boolean v1, p0, Lt8/q;->j:Z

    iget-object p0, p0, Lt8/q;->h:Lt8/u;

    invoke-direct {p1, v0, p0, p2, v1}, Lt8/q;-><init>(ILt8/u;Lkotlin/coroutines/Continuation;Z)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lt8/q;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lt8/q;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lt8/q;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lt8/q;->e:I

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

    iget-object p1, p0, Lt8/q;->h:Lt8/u;

    invoke-virtual {p1}, Lt8/u;->Z()Lcom/honeyspace/core/repository/t2;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;

    iget v3, p0, Lt8/q;->i:I

    iget-boolean v4, p0, Lt8/q;->j:Z

    invoke-direct {v1, v3, v4}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;-><init>(IZ)V

    iput v2, p0, Lt8/q;->e:I

    invoke-virtual {p1, v1, p0}, Lcom/honeyspace/core/repository/t2;->a(Lcom/honeyspace/sdk/source/entity/TaskbarEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
