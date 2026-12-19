.class public final Ldi/k;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/Iterator;

.field public h:I

.field public final synthetic i:Ldi/l;

.field public final synthetic j:Ljava/util/List;

.field public final synthetic k:Ljava/util/List;

.field public final synthetic l:Ljava/util/Map;

.field public final synthetic m:Ljava/util/List;


# direct methods
.method public constructor <init>(Ldi/l;Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldi/k;->i:Ldi/l;

    iput-object p2, p0, Ldi/k;->j:Ljava/util/List;

    iput-object p3, p0, Ldi/k;->k:Ljava/util/List;

    iput-object p4, p0, Ldi/k;->l:Ljava/util/Map;

    iput-object p5, p0, Ldi/k;->m:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Ldi/k;

    iget-object v1, p0, Ldi/k;->i:Ldi/l;

    iget-object v2, p0, Ldi/k;->j:Ljava/util/List;

    iget-object v3, p0, Ldi/k;->k:Ljava/util/List;

    iget-object v4, p0, Ldi/k;->l:Ljava/util/Map;

    iget-object v5, p0, Ldi/k;->m:Ljava/util/List;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Ldi/k;-><init>(Ldi/l;Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ldi/k;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ldi/k;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ldi/k;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ldi/k;->h:I

    iget-object v2, p0, Ldi/k;->i:Ldi/l;

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v1, :cond_5

    if-eq v1, v7, :cond_4

    if-eq v1, v6, :cond_3

    if-eq v1, v5, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    iget-object v1, p0, Ldi/k;->e:Ljava/util/Iterator;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_4

    :cond_2
    iget-object v1, p0, Ldi/k;->e:Ljava/util/Iterator;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v2, Ldi/l;->e:Lti/w;

    iput v7, p0, Ldi/k;->h:I

    invoke-virtual {p1, p0}, Lti/w;->g(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_1
    iget-object p1, v2, Ldi/l;->e:Lti/w;

    iput v6, p0, Ldi/k;->h:I

    iget-object v1, p0, Ldi/k;->j:Ljava/util/List;

    invoke-virtual {p1, v1, p0}, Lti/w;->o(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    return-object v0

    :cond_7
    :goto_2
    iget-object p1, p0, Ldi/k;->k:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldi/h;

    iget-object v6, v2, Ldi/l;->e:Lti/w;

    invoke-static {p1}, Ldi/l;->a(Ldi/h;)Lui/i;

    move-result-object v7

    iget p1, p1, Ldi/h;->a:I

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v8, p0, Ldi/k;->l:Ljava/util/Map;

    invoke-interface {v8, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iput-object v1, p0, Ldi/k;->e:Ljava/util/Iterator;

    iput v5, p0, Ldi/k;->h:I

    invoke-virtual {v6, v7, p1, p0}, Lti/w;->p(Lui/i;Ljava/util/List;Lkotlin/coroutines/jvm/internal/SuspendLambda;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    return-object v0

    :cond_9
    iget-object p1, p0, Ldi/k;->m:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lui/i;

    iget v5, p1, Lui/i;->b:I

    const/4 v6, -0x1

    if-ne v5, v6, :cond_b

    iget-object v5, v2, Ldi/l;->e:Lti/w;

    iget p1, p1, Lui/i;->a:I

    iput-object v1, p0, Ldi/k;->e:Ljava/util/Iterator;

    iput v4, p0, Ldi/k;->h:I

    invoke-virtual {v5, p1, p0}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_a

    return-object v0

    :cond_b
    iget-object v5, v2, Ldi/l;->e:Lti/w;

    iget p1, p1, Lui/i;->a:I

    iput-object v1, p0, Ldi/k;->e:Ljava/util/Iterator;

    iput v3, p0, Ldi/k;->h:I

    invoke-virtual {v5, p1, p0}, Lti/w;->i(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_a

    return-object v0

    :cond_c
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
