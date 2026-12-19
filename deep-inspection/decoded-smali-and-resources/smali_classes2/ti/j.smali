.class public final Lti/j;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public e:Lti/w;

.field public h:Ljava/lang/Object;

.field public i:Ljava/util/List;

.field public j:I

.field public k:I

.field public final synthetic l:Lti/w;

.field public final synthetic m:I


# direct methods
.method public constructor <init>(Lti/w;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lti/j;->l:Lti/w;

    iput p2, p0, Lti/j;->m:I

    const/4 p1, 0x1

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lti/j;

    iget-object v1, p0, Lti/j;->l:Lti/w;

    iget p0, p0, Lti/j;->m:I

    invoke-direct {v0, v1, p0, p1}, Lti/j;-><init>(Lti/w;ILkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lti/j;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lti/j;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lti/j;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lti/j;->k:I

    iget v2, p0, Lti/j;->m:I

    iget-object v3, p0, Lti/j;->l:Lti/w;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_0
    iget v1, p0, Lti/j;->j:I

    iget-object v2, p0, Lti/j;->h:Ljava/lang/Object;

    check-cast v2, Ljava/util/Iterator;

    iget-object v3, p0, Lti/j;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :cond_0
    move v5, v1

    goto/16 :goto_5

    :pswitch_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_2
    iget-object v1, p0, Lti/j;->h:Ljava/lang/Object;

    check-cast v1, Lui/i;

    iget-object v2, p0, Lti/j;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_3
    iget-object v1, p0, Lti/j;->i:Ljava/util/List;

    iget-object v2, p0, Lti/j;->h:Ljava/lang/Object;

    check-cast v2, Lui/i;

    iget-object v3, p0, Lti/j;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v2

    move-object v2, v1

    move-object v1, v8

    goto/16 :goto_3

    :pswitch_4
    iget-object v1, p0, Lti/j;->h:Ljava/lang/Object;

    check-cast v1, Lui/i;

    iget-object v2, p0, Lti/j;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :pswitch_5
    iget-object v1, p0, Lti/j;->h:Ljava/lang/Object;

    check-cast v1, Lui/i;

    iget-object v3, p0, Lti/j;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_6
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_7
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v3, Lti/w;->e:Lui/b;

    iput v4, p0, Lti/j;->k:I

    check-cast p1, Lui/h;

    invoke-virtual {p1, v2, p0}, Lui/h;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_1

    return-object v0

    :cond_1
    :goto_0
    check-cast p1, Lui/i;

    if-eqz p1, :cond_a

    iput-object v3, p0, Lti/j;->e:Lti/w;

    iput-object p1, p0, Lti/j;->h:Ljava/lang/Object;

    const/4 v1, 0x2

    iput v1, p0, Lti/j;->k:I

    invoke-virtual {v3, v2, p0}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v1, p1

    :goto_1
    iget-object p1, v3, Lti/w;->e:Lui/b;

    iget v2, v1, Lui/i;->b:I

    iput-object v3, p0, Lti/j;->e:Lti/w;

    iput-object v1, p0, Lti/j;->h:Ljava/lang/Object;

    const/4 v7, 0x3

    iput v7, p0, Lti/j;->k:I

    check-cast p1, Lui/h;

    invoke-virtual {p1, v2, p0}, Lui/h;->b(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    move-object v2, v3

    :goto_2
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v4, :cond_7

    iget-object v3, v2, Lti/w;->e:Lui/b;

    iget v4, v1, Lui/i;->b:I

    iput-object v2, p0, Lti/j;->e:Lti/w;

    iput-object v1, p0, Lti/j;->h:Ljava/lang/Object;

    iput-object p1, p0, Lti/j;->i:Ljava/util/List;

    const/4 v7, 0x4

    iput v7, p0, Lti/j;->k:I

    check-cast v3, Lui/h;

    invoke-virtual {v3, v4, p0}, Lui/h;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_4

    return-object v0

    :cond_4
    move-object v8, v2

    move-object v2, p1

    move-object p1, v3

    move-object v3, v8

    :goto_3
    check-cast p1, Lui/i;

    if-eqz p1, :cond_6

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lui/i;

    const/4 v7, -0x1

    iput v7, v4, Lui/i;->b:I

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lui/i;

    iget p1, p1, Lui/i;->d:I

    iput p1, v4, Lui/i;->d:I

    iget-object p1, v3, Lti/w;->e:Lui/b;

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lui/i;

    iput-object v3, p0, Lti/j;->e:Lti/w;

    iput-object v1, p0, Lti/j;->h:Ljava/lang/Object;

    iput-object v6, p0, Lti/j;->i:Ljava/util/List;

    const/4 v4, 0x5

    iput v4, p0, Lti/j;->k:I

    check-cast p1, Lui/h;

    invoke-virtual {p1, v2, p0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v2, v3

    :goto_4
    move-object v3, v2

    :cond_6
    iget p1, v1, Lui/i;->b:I

    iput-object v6, p0, Lti/j;->e:Lti/w;

    iput-object v6, p0, Lti/j;->h:Ljava/lang/Object;

    iput-object v6, p0, Lti/j;->i:Ljava/util/List;

    const/4 v1, 0x6

    iput v1, p0, Lti/j;->k:I

    invoke-virtual {v3, p1, p0}, Lti/w;->h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_9

    return-object v0

    :cond_7
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v3, v2

    move-object v2, p1

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    add-int/lit8 v1, v5, 0x1

    if-ltz v5, :cond_8

    check-cast p1, Lui/i;

    iput v5, p1, Lui/i;->d:I

    iget-object v4, v3, Lti/w;->e:Lui/b;

    iput-object v3, p0, Lti/j;->e:Lti/w;

    iput-object v2, p0, Lti/j;->h:Ljava/lang/Object;

    iput v1, p0, Lti/j;->j:I

    const/4 v5, 0x7

    iput v5, p0, Lti/j;->k:I

    check-cast v4, Lui/h;

    invoke-virtual {v4, p1, p0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_0

    return-object v0

    :cond_8
    invoke-static {}, Luh/a;->k0()V

    throw v6

    :cond_9
    :goto_6
    sget-object v6, Lmm/n;->a:Lmm/n;

    :cond_a
    return-object v6

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
