.class public final Lg9/q2;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Lf9/l0;

.field public final l:Ljava/lang/String;

.field public final m:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lf9/l0;)V
    .locals 1

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "netflixManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.netflix.mediaclient"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lg9/q2;->k:Lf9/l0;

    const-string p1, "SearchEngineNetflix"

    iput-object p1, p0, Lg9/q2;->l:Ljava/lang/String;

    iput-object v0, p0, Lg9/q2;->m:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    instance-of p1, p2, Lg9/m2;

    if-eqz p1, :cond_0

    move-object p1, p2

    check-cast p1, Lg9/m2;

    iget v0, p1, Lg9/m2;->j:I

    const/high16 v1, -0x80000000

    and-int v2, v0, v1

    if-eqz v2, :cond_0

    sub-int/2addr v0, v1

    iput v0, p1, Lg9/m2;->j:I

    goto :goto_0

    :cond_0
    new-instance p1, Lg9/m2;

    invoke-direct {p1, p0, p2}, Lg9/m2;-><init>(Lg9/q2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, p1, Lg9/m2;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p1, Lg9/m2;->j:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    iget-object p0, p1, Lg9/m2;->e:Lg9/q2;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p2, Lg9/n2;

    const/4 v1, 0x0

    invoke-direct {p2, p0, v1}, Lg9/n2;-><init>(Lg9/q2;Lkotlin/coroutines/Continuation;)V

    iput-object p0, p1, Lg9/m2;->e:Lg9/q2;

    iput v2, p1, Lg9/m2;->j:I

    const-wide/16 v1, 0x1388

    invoke-static {v1, v2, p2, p1}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull(JLum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    check-cast p2, Lc9/w0;

    if-nez p2, :cond_4

    new-instance p2, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    const-string p1, "com.netflix.mediaclient"

    invoke-direct {p2, p1, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-static {p2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
