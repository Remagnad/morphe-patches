.class public final Lg9/t;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Lf9/b2;

.field public final l:Ljava/lang/String;

.field public final m:J

.field public final n:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lf9/b2;)V
    .locals 1

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spotifyRecommendManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "PREDICT_CONTENTS"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lg9/t;->k:Lf9/b2;

    const-string p1, "com.spotify.music"

    iput-object p1, p0, Lg9/t;->l:Ljava/lang/String;

    const-wide/16 p1, 0x1388

    iput-wide p1, p0, Lg9/t;->m:J

    const-string p1, "PredictEngineSpotify"

    iput-object p1, p0, Lg9/t;->n:Ljava/lang/String;

    return-void
.end method

.method public static final j(Lg9/t;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lg9/q;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lg9/q;

    iget v1, v0, Lg9/q;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg9/q;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg9/q;

    invoke-direct {v0, p0, p1}, Lg9/q;-><init>(Lg9/t;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lg9/q;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg9/q;->j:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lg9/q;->e:Lg9/t;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lg9/t;->k:Lf9/b2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lf9/z1;

    invoke-direct {v2, p1, v3}, Lf9/z1;-><init>(Lf9/b2;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, v4}, Lkotlinx/coroutines/flow/FlowKt;->take(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p0, v0, Lg9/q;->e:Lg9/t;

    iput v4, v0, Lg9/q;->j:I

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->firstOrNull(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_4

    iget-object v0, p0, Lg9/t;->n:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getRecommendResult: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lc9/w0;

    iget-object v0, p0, Lg9/f0;->h:Ljava/lang/String;

    const-string v2, "PREDICT_CONTENTS"

    invoke-direct {v1, v2, v0}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iput v0, v1, Lc9/w0;->d:I

    iget-object v0, v1, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v4

    if-eqz v0, :cond_5

    sget-object v0, Li9/c;->e:Li9/c;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v2, "count"

    const-string v3, "210"

    iget-object p0, p0, Lg9/t;->l:Ljava/lang/String;

    invoke-virtual {v0, v3, p0, v2, p1}, Li9/c;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    move-object v1, v3

    :cond_5
    :goto_2
    return-object v1
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p2, Lg9/r;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lg9/r;

    iget v1, v0, Lg9/r;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg9/r;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg9/r;

    invoke-direct {v0, p0, p2}, Lg9/r;-><init>(Lg9/t;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lg9/r;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg9/r;->j:I

    const-string v3, "PREDICT_CONTENTS"

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lg9/r;->e:Lg9/t;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lg9/v;->d()Z

    move-result p2

    if-nez p2, :cond_3

    new-instance p1, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, v3, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_3
    new-instance p2, Lg9/s;

    const/4 v2, 0x0

    invoke-direct {p2, p0, p1, v2}, Lg9/s;-><init>(Lg9/t;Lg9/v;Lkotlin/coroutines/Continuation;)V

    iput-object p0, v0, Lg9/r;->e:Lg9/t;

    iput v4, v0, Lg9/r;->j:I

    iget-wide v4, p0, Lg9/t;->m:J

    invoke-static {v4, v5, p2, v0}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull(JLum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p2, Lc9/w0;

    if-nez p2, :cond_5

    new-instance p2, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p2, v3, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    invoke-static {p2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
