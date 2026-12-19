.class public final Lg9/l;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Lf9/l0;

.field public final l:J

.field public final m:Ljava/lang/String;

.field public final n:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lf9/l0;)V
    .locals 1

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "netflixManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "PREDICT_CONTENTS"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lg9/l;->k:Lf9/l0;

    const-wide/16 p1, 0x1388

    iput-wide p1, p0, Lg9/l;->l:J

    const-string p1, "com.netflix.mediaclient"

    iput-object p1, p0, Lg9/l;->m:Ljava/lang/String;

    const-string p1, "PredictEngineNetflix"

    iput-object p1, p0, Lg9/l;->n:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p2, Lg9/j;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lg9/j;

    iget v1, v0, Lg9/j;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg9/j;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg9/j;

    invoke-direct {v0, p0, p2}, Lg9/j;-><init>(Lg9/l;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lg9/j;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg9/j;->j:I

    const-string v3, "PREDICT_CONTENTS"

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lg9/j;->e:Lg9/l;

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
    new-instance p2, Lg9/k;

    const/4 v2, 0x0

    invoke-direct {p2, p0, p1, v2}, Lg9/k;-><init>(Lg9/l;Lg9/v;Lkotlin/coroutines/Continuation;)V

    iput-object p0, v0, Lg9/j;->e:Lg9/l;

    iput v4, v0, Lg9/j;->j:I

    iget-wide v4, p0, Lg9/l;->l:J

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
