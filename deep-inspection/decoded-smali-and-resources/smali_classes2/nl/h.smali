.class public final Lnl/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lnl/m;

.field public final synthetic j:Landroid/view/View;

.field public final synthetic k:Lkotlin/jvm/internal/x;

.field public final synthetic l:Lkotlin/jvm/internal/x;


# direct methods
.method public constructor <init>(Lnl/m;Landroid/view/View;Lkotlin/jvm/internal/x;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lnl/h;->i:Lnl/m;

    iput-object p2, p0, Lnl/h;->j:Landroid/view/View;

    iput-object p3, p0, Lnl/h;->k:Lkotlin/jvm/internal/x;

    iput-object p4, p0, Lnl/h;->l:Lkotlin/jvm/internal/x;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance v6, Lnl/h;

    iget-object v1, p0, Lnl/h;->i:Lnl/m;

    iget-object v2, p0, Lnl/h;->j:Landroid/view/View;

    iget-object v3, p0, Lnl/h;->k:Lkotlin/jvm/internal/x;

    iget-object v4, p0, Lnl/h;->l:Lkotlin/jvm/internal/x;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lnl/h;-><init>(Lnl/m;Landroid/view/View;Lkotlin/jvm/internal/x;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lnl/h;->h:Ljava/lang/Object;

    return-object v6
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lnl/h;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lnl/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lnl/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lnl/h;->e:I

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

    iget-object p1, p0, Lnl/h;->h:Ljava/lang/Object;

    move-object v8, p1

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    iget-object p1, p0, Lnl/h;->i:Lnl/m;

    iget-object p1, p1, Lnl/m;->r:Lcom/honeyspace/sdk/Honey;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getDrawingFinishingState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-static {p1, v2}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v1, Lnl/g;

    iget-object v4, p0, Lnl/h;->i:Lnl/m;

    iget-object v5, p0, Lnl/h;->j:Landroid/view/View;

    iget-object v6, p0, Lnl/h;->k:Lkotlin/jvm/internal/x;

    iget-object v7, p0, Lnl/h;->l:Lkotlin/jvm/internal/x;

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lnl/g;-><init>(Lnl/m;Landroid/view/View;Lkotlin/jvm/internal/x;Lkotlin/jvm/internal/x;Lkotlinx/coroutines/CoroutineScope;)V

    iput v2, p0, Lnl/h;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method
