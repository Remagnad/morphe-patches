.class public final Lg9/i;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lg9/l;


# direct methods
.method public constructor <init>(Lg9/l;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/i;->i:Lg9/l;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lg9/i;

    iget-object p0, p0, Lg9/i;->i:Lg9/l;

    invoke-direct {v0, p0, p2}, Lg9/i;-><init>(Lg9/l;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lg9/i;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/channels/ProducerScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lg9/i;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lg9/i;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lg9/i;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lg9/i;->e:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    iget-object v4, p0, Lg9/i;->i:Lg9/l;

    const/4 v5, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v5, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_2
    iget-object v1, p0, Lg9/i;->h:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/channels/ProducerScope;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lg9/i;->h:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Lkotlinx/coroutines/channels/ProducerScope;

    iget-object p1, v4, Lg9/l;->k:Lf9/l0;

    invoke-virtual {p1}, Lf9/l0;->b()Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, v5}, Lkotlinx/coroutines/flow/FlowKt;->take(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object v1, p0, Lg9/i;->h:Ljava/lang/Object;

    iput v5, p0, Lg9/i;->e:I

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->firstOrNull(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    check-cast p1, Ljava/lang/Boolean;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_2

    :cond_5
    const/4 p1, 0x0

    :goto_2
    const/4 v5, 0x0

    if-nez p1, :cond_6

    iget-object p1, v4, Lg9/l;->n:Ljava/lang/String;

    const-string v2, "netflix not connected"

    invoke-static {p1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v1, v5}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lf9/y1;->j:Lf9/y1;

    iput-object v5, p0, Lg9/i;->h:Ljava/lang/Object;

    iput v3, p0, Lg9/i;->e:I

    invoke-static {v1, p1, p0}, Lkotlinx/coroutines/channels/ProduceKt;->awaitClose(Lkotlinx/coroutines/channels/ProducerScope;Lum/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_9

    return-object v0

    :cond_6
    iget-object p1, v4, Lg9/l;->k:Lf9/l0;

    iget-object v3, v4, Lg9/f0;->h:Ljava/lang/String;

    new-instance v6, Lg9/h;

    invoke-direct {v6, v1, v4}, Lg9/h;-><init>(Lkotlinx/coroutines/channels/ProducerScope;Lg9/l;)V

    iget-object v4, p1, Lf9/l0;->u:Lf9/i0;

    const-string v7, "requestRecommendations start"

    iget-object v8, p1, Lf9/l0;->b:Ljava/lang/String;

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput-object v6, p1, Lf9/l0;->f:Lf9/g0;

    :try_start_0
    iget-object v6, p1, Lf9/l0;->i:Lcom/netflix/partner/NetflixPartnerRecoResults;

    if-eqz v6, :cond_7

    const-string v3, "recommendations use cached"

    invoke-static {v8, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p1, Lf9/l0;->i:Lcom/netflix/partner/NetflixPartnerRecoResults;

    invoke-virtual {v4, p1}, Lf9/i0;->onRecommendationComplete(Lcom/netflix/partner/NetflixPartnerRecoResults;)V

    goto :goto_4

    :cond_7
    iget-object p1, p1, Lf9/l0;->e:Lcom/netflix/partner/INetflixPartner;

    if-eqz p1, :cond_8

    const/16 v6, 0xa

    invoke-interface {p1, v3, v6, v6, v4}, Lcom/netflix/partner/INetflixPartner;->getRecommendations(Ljava/lang/String;IILcom/netflix/partner/INetflixPartnerCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p1

    const-string v3, "recommendation error"

    invoke-static {v8, v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :try_start_1
    invoke-virtual {v4, v5}, Lf9/i0;->onRecommendationComplete(Lcom/netflix/partner/NetflixPartnerRecoResults;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception p1

    invoke-static {v8, v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3
    const-string p1, "requestRecommendations end"

    invoke-static {v8, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_4
    sget-object p1, Lf9/y1;->k:Lf9/y1;

    iput-object v5, p0, Lg9/i;->h:Ljava/lang/Object;

    iput v2, p0, Lg9/i;->e:I

    invoke-static {v1, p1, p0}, Lkotlinx/coroutines/channels/ProduceKt;->awaitClose(Lkotlinx/coroutines/channels/ProducerScope;Lum/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_9

    return-object v0

    :cond_9
    :goto_5
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
