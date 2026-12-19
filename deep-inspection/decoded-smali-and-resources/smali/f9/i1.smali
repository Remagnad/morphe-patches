.class public final Lf9/i1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lkotlinx/coroutines/flow/FlowCollector;

.field public final synthetic i:Lf9/p1;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/flow/FlowCollector;Lf9/p1;I)V
    .locals 0

    iput p3, p0, Lf9/i1;->e:I

    iput-object p1, p0, Lf9/i1;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p2, p0, Lf9/i1;->i:Lf9/p1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lf9/i1;->e:I

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    iget-object v3, p0, Lf9/i1;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v4, p0, Lf9/i1;->i:Lf9/p1;

    const/4 v5, 0x1

    const/high16 v6, -0x80000000

    packed-switch v1, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    instance-of v1, p2, Lf9/h1;

    if-eqz v1, :cond_0

    move-object v1, p2

    check-cast v1, Lf9/h1;

    iget v7, v1, Lf9/h1;->h:I

    and-int v8, v7, v6

    if-eqz v8, :cond_0

    sub-int/2addr v7, v6

    iput v7, v1, Lf9/h1;->h:I

    goto :goto_0

    :cond_0
    new-instance v1, Lf9/h1;

    invoke-direct {v1, p0, p2}, Lf9/h1;-><init>(Lf9/i1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p0, v1, Lf9/h1;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v6, v1, Lf9/h1;->h:I

    if-eqz v6, :cond_2

    if-ne v6, v5, :cond_1

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Lf9/c1;

    invoke-virtual {v4}, Lf9/p1;->getValidChecker()Lf9/b1;

    move-result-object v2

    invoke-virtual {p0, v2}, Lf9/c1;->i(Lf9/b1;)Z

    move-result p0

    if-eqz p0, :cond_3

    iput v5, v1, Lf9/h1;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_3

    move-object v0, p2

    :cond_3
    :goto_1
    return-object v0

    :goto_2
    instance-of v1, p2, Lf9/k1;

    if-eqz v1, :cond_4

    move-object v1, p2

    check-cast v1, Lf9/k1;

    iget v7, v1, Lf9/k1;->h:I

    and-int v8, v7, v6

    if-eqz v8, :cond_4

    sub-int/2addr v7, v6

    iput v7, v1, Lf9/k1;->h:I

    goto :goto_3

    :cond_4
    new-instance v1, Lf9/k1;

    invoke-direct {v1, p0, p2}, Lf9/k1;-><init>(Lf9/i1;Lkotlin/coroutines/Continuation;)V

    :goto_3
    iget-object p0, v1, Lf9/k1;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v6, v1, Lf9/k1;->h:I

    if-eqz v6, :cond_6

    if-ne v6, v5, :cond_5

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_5

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast p1, Lf9/c1;

    invoke-static {v4}, Lf9/p1;->access$getEnabledSearchable$p(Lf9/p1;)Ljava/util/Map;

    move-result-object p0

    iget-object v2, p1, Lf9/c1;->a:Ljava/lang/String;

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_4

    :cond_7
    const-string p0, "BRANCH"

    iget-object v2, p1, Lf9/c1;->a:Ljava/lang/String;

    invoke-static {v2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    move p0, v5

    goto :goto_4

    :cond_8
    const/4 p0, 0x0

    :goto_4
    iput-boolean p0, p1, Lf9/c1;->j:Z

    iput v5, v1, Lf9/k1;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_9

    move-object v0, p2

    :cond_9
    :goto_5
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
