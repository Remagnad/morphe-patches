.class public final Lti/u;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public e:Lti/w;

.field public h:Ljava/util/Iterator;

.field public i:Lmm/f;

.field public j:I

.field public k:I

.field public final synthetic l:Ljava/util/List;

.field public final synthetic m:Lti/w;

.field public final synthetic n:I


# direct methods
.method public constructor <init>(Ljava/util/List;Lti/w;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lti/u;->l:Ljava/util/List;

    iput-object p2, p0, Lti/u;->m:Lti/w;

    iput p3, p0, Lti/u;->n:I

    const/4 p1, 0x1

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Lti/u;

    iget-object v1, p0, Lti/u;->m:Lti/w;

    iget v2, p0, Lti/u;->n:I

    iget-object p0, p0, Lti/u;->l:Ljava/util/List;

    invoke-direct {v0, p0, v1, v2, p1}, Lti/u;-><init>(Ljava/util/List;Lti/w;ILkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lti/u;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lti/u;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lti/u;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lti/u;->k:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget v1, p0, Lti/u;->j:I

    iget-object v4, p0, Lti/u;->h:Ljava/util/Iterator;

    iget-object v5, p0, Lti/u;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p1, v4

    move v4, v1

    move-object v1, v5

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget v1, p0, Lti/u;->j:I

    iget-object v4, p0, Lti/u;->i:Lmm/f;

    iget-object v5, p0, Lti/u;->h:Ljava/util/Iterator;

    iget-object v6, p0, Lti/u;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v6

    move v6, v1

    move-object v1, v8

    goto :goto_1

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lti/u;->l:Ljava/util/List;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iget-object v1, p0, Lti/u;->m:Lti/w;

    iget v4, p0, Lti/u;->n:I

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmm/f;

    iget-object v6, v1, Lti/w;->e:Lui/b;

    iget-object v7, v5, Lmm/f;->e:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    iput-object v1, p0, Lti/u;->e:Lti/w;

    iput-object p1, p0, Lti/u;->h:Ljava/util/Iterator;

    iput-object v5, p0, Lti/u;->i:Lmm/f;

    iput v4, p0, Lti/u;->j:I

    iput v3, p0, Lti/u;->k:I

    check-cast v6, Lui/h;

    invoke-virtual {v6, v7, v4, p0}, Lui/h;->f(IILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_3

    return-object v0

    :cond_3
    move-object v8, v5

    move-object v5, p1

    move-object p1, v6

    move v6, v4

    move-object v4, v8

    :goto_1
    check-cast p1, Lui/i;

    if-nez p1, :cond_5

    :cond_4
    move-object p1, v5

    move v4, v6

    goto :goto_0

    :cond_5
    iget-object v4, v4, Lmm/f;->h:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    iput v4, p1, Lui/i;->d:I

    iput v6, p1, Lui/i;->b:I

    iget-object v4, v1, Lti/w;->e:Lui/b;

    iput-object v1, p0, Lti/u;->e:Lti/w;

    iput-object v5, p0, Lti/u;->h:Ljava/util/Iterator;

    const/4 v7, 0x0

    iput-object v7, p0, Lti/u;->i:Lmm/f;

    iput v6, p0, Lti/u;->j:I

    iput v2, p0, Lti/u;->k:I

    check-cast v4, Lui/h;

    invoke-virtual {v4, p1, p0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_6
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
