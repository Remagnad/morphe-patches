.class public final Lti/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public e:J

.field public h:Lti/w;

.field public i:Ljava/lang/Iterable;

.field public j:Ljava/util/Iterator;

.field public k:I

.field public final synthetic l:Lti/w;

.field public final synthetic m:Lui/i;

.field public final synthetic n:Ljava/util/List;


# direct methods
.method public constructor <init>(Lti/w;Lui/i;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lti/n;->l:Lti/w;

    iput-object p2, p0, Lti/n;->m:Lui/i;

    iput-object p3, p0, Lti/n;->n:Ljava/util/List;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Lti/n;

    iget-object v1, p0, Lti/n;->m:Lui/i;

    iget-object v2, p0, Lti/n;->n:Ljava/util/List;

    iget-object p0, p0, Lti/n;->l:Lti/w;

    invoke-direct {v0, p0, v1, v2, p1}, Lti/n;-><init>(Lti/w;Lui/i;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lti/n;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lti/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lti/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lti/n;->k:I

    iget-object v2, p0, Lti/n;->l:Lti/w;

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-wide v1, p0, Lti/n;->e:J

    iget-object v4, p0, Lti/n;->j:Ljava/util/Iterator;

    iget-object v5, p0, Lti/n;->i:Ljava/lang/Iterable;

    iget-object v6, p0, Lti/n;->h:Lti/w;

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

    iget-object p1, v2, Lti/w;->e:Lui/b;

    iput v4, p0, Lti/n;->k:I

    check-cast p1, Lui/h;

    iget-object v1, p0, Lti/n;->m:Lui/i;

    invoke-virtual {p1, v1, p0}, Lui/h;->g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    iget-object p1, p0, Lti/n;->n:Ljava/util/List;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v6, v2

    move-wide v8, v4

    move-object v5, p1

    move-object v4, v1

    move-wide v1, v8

    :cond_4
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lui/i;

    long-to-int v7, v1

    iput v7, p1, Lui/i;->b:I

    iget-object v7, v6, Lti/w;->e:Lui/b;

    iput-object v6, p0, Lti/n;->h:Lti/w;

    iput-object v5, p0, Lti/n;->i:Ljava/lang/Iterable;

    iput-object v4, p0, Lti/n;->j:Ljava/util/Iterator;

    iput-wide v1, p0, Lti/n;->e:J

    iput v3, p0, Lti/n;->k:I

    check-cast v7, Lui/h;

    invoke-virtual {v7, p1, p0}, Lui/h;->g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_5
    return-object v5
.end method
