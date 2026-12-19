.class public final Lti/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Lui/i;

.field public j:Lui/i;

.field public k:I

.field public final synthetic l:Lti/w;

.field public final synthetic m:I

.field public final synthetic n:Lui/i;

.field public final synthetic o:I


# direct methods
.method public constructor <init>(Lti/w;ILui/i;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lti/f;->l:Lti/w;

    iput p2, p0, Lti/f;->m:I

    iput-object p3, p0, Lti/f;->n:Lui/i;

    iput p4, p0, Lti/f;->o:I

    const/4 p1, 0x1

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance v6, Lti/f;

    iget-object v1, p0, Lti/f;->l:Lti/w;

    iget v2, p0, Lti/f;->m:I

    iget-object v3, p0, Lti/f;->n:Lui/i;

    iget v4, p0, Lti/f;->o:I

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lti/f;-><init>(Lti/w;ILui/i;ILkotlin/coroutines/Continuation;)V

    return-object v6
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lti/f;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lti/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lti/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lti/f;->k:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, -0x1

    iget-object v4, p0, Lti/f;->l:Lti/w;

    const/4 v5, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_8

    :pswitch_1
    iget-object v1, p0, Lti/f;->i:Lui/i;

    iget-object v3, p0, Lti/f;->h:Ljava/lang/Object;

    check-cast v3, Lui/i;

    iget-object v4, p0, Lti/f;->e:Ljava/lang/Object;

    check-cast v4, Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_2
    iget-object v1, p0, Lti/f;->h:Ljava/lang/Object;

    check-cast v1, Lui/i;

    iget-object v3, p0, Lti/f;->e:Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_3
    iget-object v1, p0, Lti/f;->e:Ljava/lang/Object;

    check-cast v1, Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :pswitch_4
    iget-object v1, p0, Lti/f;->j:Lui/i;

    iget-object v4, p0, Lti/f;->i:Lui/i;

    iget-object v6, p0, Lti/f;->h:Ljava/lang/Object;

    check-cast v6, Lti/w;

    iget-object v7, p0, Lti/f;->e:Ljava/lang/Object;

    check-cast v7, Lui/i;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_5
    iget-object v1, p0, Lti/f;->i:Lui/i;

    iget-object v4, p0, Lti/f;->h:Ljava/lang/Object;

    check-cast v4, Lti/w;

    iget-object v6, p0, Lti/f;->e:Ljava/lang/Object;

    check-cast v6, Lui/i;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v9, v4

    move-object v4, v1

    move-object v1, v6

    move-object v6, v9

    goto/16 :goto_3

    :pswitch_6
    iget-object v1, p0, Lti/f;->j:Lui/i;

    iget-object v4, p0, Lti/f;->i:Lui/i;

    iget-object v6, p0, Lti/f;->h:Ljava/lang/Object;

    check-cast v6, Lti/w;

    iget-object v7, p0, Lti/f;->e:Ljava/lang/Object;

    check-cast v7, Lui/i;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_7
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_8
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v4, Lti/w;->e:Lui/b;

    const/4 v1, 0x1

    iput v1, p0, Lti/f;->k:I

    check-cast p1, Lui/h;

    iget v1, p0, Lti/f;->m:I

    invoke-virtual {p1, v1, p0}, Lui/h;->c(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_0

    return-object v0

    :cond_0
    :goto_0
    move-object v1, p1

    check-cast v1, Lui/i;

    if-eqz v1, :cond_c

    iget-object p1, p0, Lti/f;->n:Lui/i;

    if-eqz p1, :cond_8

    iget-object v6, v4, Lti/w;->e:Lui/b;

    iget v7, p1, Lui/i;->a:I

    iput-object p1, p0, Lti/f;->e:Ljava/lang/Object;

    iput-object v4, p0, Lti/f;->h:Ljava/lang/Object;

    iput-object v1, p0, Lti/f;->i:Lui/i;

    iput-object p1, p0, Lti/f;->j:Lui/i;

    const/4 v8, 0x2

    iput v8, p0, Lti/f;->k:I

    check-cast v6, Lui/h;

    invoke-virtual {v6, v7, p0}, Lui/h;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_1

    return-object v0

    :cond_1
    move-object v7, p1

    move-object p1, v6

    move-object v6, v4

    move-object v4, v1

    move-object v1, v7

    :goto_1
    check-cast p1, Lui/i;

    if-eqz p1, :cond_2

    iget p1, p1, Lui/i;->b:I

    goto :goto_2

    :cond_2
    move p1, v3

    :goto_2
    iput p1, v1, Lui/i;->b:I

    iget p1, v4, Lui/i;->a:I

    iget v1, v7, Lui/i;->b:I

    if-ne p1, v1, :cond_3

    return-object v2

    :cond_3
    iput-object v7, p0, Lti/f;->e:Ljava/lang/Object;

    iput-object v6, p0, Lti/f;->h:Ljava/lang/Object;

    iput-object v4, p0, Lti/f;->i:Lui/i;

    iput-object v5, p0, Lti/f;->j:Lui/i;

    const/4 p1, 0x3

    iput p1, p0, Lti/f;->k:I

    invoke-static {v6, v7, p0}, Lti/w;->b(Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    move-object v1, v7

    :goto_3
    iget-object p1, v6, Lti/w;->e:Lui/b;

    iget v7, v4, Lui/i;->a:I

    iput-object v1, p0, Lti/f;->e:Ljava/lang/Object;

    iput-object v6, p0, Lti/f;->h:Ljava/lang/Object;

    iput-object v4, p0, Lti/f;->i:Lui/i;

    iput-object v1, p0, Lti/f;->j:Lui/i;

    const/4 v8, 0x4

    iput v8, p0, Lti/f;->k:I

    check-cast p1, Lui/h;

    invoke-virtual {p1, v7, p0}, Lui/h;->b(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v7, v1

    :goto_4
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, v1, Lui/i;->d:I

    iget p1, v7, Lui/i;->b:I

    if-ne p1, v3, :cond_6

    iget p1, v4, Lui/i;->a:I

    iput p1, v7, Lui/i;->b:I

    iget-object p1, v6, Lti/w;->e:Lui/b;

    iput-object v6, p0, Lti/f;->e:Ljava/lang/Object;

    iput-object v5, p0, Lti/f;->h:Ljava/lang/Object;

    iput-object v5, p0, Lti/f;->i:Lui/i;

    iput-object v5, p0, Lti/f;->j:Lui/i;

    const/4 v1, 0x5

    iput v1, p0, Lti/f;->k:I

    check-cast p1, Lui/h;

    invoke-virtual {p1, v7, p0}, Lui/h;->g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    return-object v0

    :cond_6
    iget p1, v4, Lui/i;->a:I

    iput p1, v7, Lui/i;->b:I

    iget-object p1, v6, Lti/w;->e:Lui/b;

    iput-object v6, p0, Lti/f;->e:Ljava/lang/Object;

    iput-object v5, p0, Lti/f;->h:Ljava/lang/Object;

    iput-object v5, p0, Lti/f;->i:Lui/i;

    iput-object v5, p0, Lti/f;->j:Lui/i;

    const/4 v1, 0x6

    iput v1, p0, Lti/f;->k:I

    check-cast p1, Lui/h;

    invoke-virtual {p1, v7, p0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    return-object v0

    :cond_7
    move-object v1, v6

    goto :goto_7

    :cond_8
    iget-object p1, v4, Lti/w;->e:Lui/b;

    iput-object v4, p0, Lti/f;->e:Ljava/lang/Object;

    iput-object v1, p0, Lti/f;->h:Ljava/lang/Object;

    const/4 v3, 0x7

    iput v3, p0, Lti/f;->k:I

    check-cast p1, Lui/h;

    iget v3, p0, Lti/f;->o:I

    invoke-virtual {p1, v3, p0}, Lui/h;->c(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    return-object v0

    :cond_9
    :goto_5
    check-cast p1, Lui/i;

    if-eqz p1, :cond_b

    iget v1, v1, Lui/i;->a:I

    iput v1, p1, Lui/i;->b:I

    iget-object v3, v4, Lti/w;->e:Lui/b;

    iput-object v4, p0, Lti/f;->e:Ljava/lang/Object;

    iput-object p1, p0, Lti/f;->h:Ljava/lang/Object;

    iput-object p1, p0, Lti/f;->i:Lui/i;

    const/16 v6, 0x8

    iput v6, p0, Lti/f;->k:I

    check-cast v3, Lui/h;

    invoke-virtual {v3, v1, p0}, Lui/h;->b(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_a

    return-object v0

    :cond_a
    move-object v3, p1

    move-object p1, v1

    move-object v1, v3

    :goto_6
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, v1, Lui/i;->d:I

    iget-object p1, v4, Lti/w;->e:Lui/b;

    iput-object v4, p0, Lti/f;->e:Ljava/lang/Object;

    iput-object v5, p0, Lti/f;->h:Ljava/lang/Object;

    iput-object v5, p0, Lti/f;->i:Lui/i;

    const/16 v1, 0x9

    iput v1, p0, Lti/f;->k:I

    check-cast p1, Lui/h;

    invoke-virtual {p1, v3, p0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_b

    return-object v0

    :cond_b
    move-object v1, v4

    :goto_7
    iput-object v5, p0, Lti/f;->e:Ljava/lang/Object;

    iput-object v5, p0, Lti/f;->h:Ljava/lang/Object;

    const/16 p1, 0xa

    iput p1, p0, Lti/f;->k:I

    invoke-static {v1, p0}, Lti/w;->a(Lti/w;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_c

    return-object v0

    :cond_c
    :goto_8
    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_0
    .end packed-switch
.end method
