.class public final Lt8/g;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lt8/u;

.field public final synthetic i:Z

.field public final synthetic j:I


# direct methods
.method public constructor <init>(ILt8/u;Lkotlin/coroutines/Continuation;Z)V
    .locals 0

    iput-object p2, p0, Lt8/g;->h:Lt8/u;

    iput-boolean p4, p0, Lt8/g;->i:Z

    iput p1, p0, Lt8/g;->j:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lt8/g;

    iget-boolean v0, p0, Lt8/g;->i:Z

    iget v1, p0, Lt8/g;->j:I

    iget-object p0, p0, Lt8/g;->h:Lt8/u;

    invoke-direct {p1, v1, p0, p2, v0}, Lt8/g;-><init>(ILt8/u;Lkotlin/coroutines/Continuation;Z)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lt8/g;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lt8/g;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lt8/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lt8/g;->e:I

    iget v2, p0, Lt8/g;->j:I

    iget-boolean v3, p0, Lt8/g;->i:Z

    iget-object v4, p0, Lt8/g;->h:Lt8/u;

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v6, :cond_1

    if-ne v1, v5, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lt8/u;->a0()Lcom/honeyspace/core/repository/e1;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;

    invoke-direct {v1, v3, v2}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;-><init>(ZI)V

    iput v6, p0, Lt8/g;->e:I

    invoke-virtual {p1, v1, p0}, Lcom/honeyspace/core/repository/e1;->invokeEvent(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    invoke-virtual {v4}, Lt8/u;->Z()Lcom/honeyspace/core/repository/t2;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NotifyPayInfo;

    invoke-direct {v1, v3, v2}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NotifyPayInfo;-><init>(ZI)V

    iput v5, p0, Lt8/g;->e:I

    invoke-virtual {p1, v1, p0}, Lcom/honeyspace/core/repository/t2;->a(Lcom/honeyspace/sdk/source/entity/TaskbarEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
