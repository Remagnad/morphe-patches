.class public final Lti/o;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public e:Lui/i;

.field public h:Lti/w;

.field public i:Ljava/util/Iterator;

.field public j:I

.field public final synthetic k:Lui/i;

.field public final synthetic l:Lti/w;


# direct methods
.method public constructor <init>(Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p2, p0, Lti/o;->k:Lui/i;

    iput-object p1, p0, Lti/o;->l:Lti/w;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lti/o;

    iget-object v1, p0, Lti/o;->k:Lui/i;

    iget-object p0, p0, Lti/o;->l:Lti/w;

    invoke-direct {v0, p0, v1, p1}, Lti/o;-><init>(Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lti/o;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lti/o;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lti/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lti/o;->j:I

    const/4 v2, -0x1

    iget-object v3, p0, Lti/o;->k:Lui/i;

    iget-object v4, p0, Lti/o;->l:Lti/w;

    const/4 v5, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_2
    iget-object v1, p0, Lti/o;->i:Ljava/util/Iterator;

    iget-object v3, p0, Lti/o;->h:Lti/w;

    iget-object v4, p0, Lti/o;->e:Lui/i;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v4

    move-object v4, v3

    move-object v3, v8

    goto :goto_4

    :pswitch_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :pswitch_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :pswitch_5
    iget-object v1, p0, Lti/o;->e:Lui/i;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_6
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v4, Lti/w;->e:Lui/b;

    iget v1, v3, Lui/i;->a:I

    iput-object v3, p0, Lti/o;->e:Lui/i;

    const/4 v6, 0x1

    iput v6, p0, Lti/o;->j:I

    check-cast p1, Lui/h;

    invoke-virtual {p1, v1, p0}, Lui/h;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_0

    return-object v0

    :cond_0
    move-object v1, v3

    :goto_0
    check-cast p1, Lui/i;

    if-eqz p1, :cond_1

    iget p1, p1, Lui/i;->b:I

    goto :goto_1

    :cond_1
    move p1, v2

    :goto_1
    iput p1, v1, Lui/i;->b:I

    iput-object v5, p0, Lti/o;->e:Lui/i;

    const/4 p1, 0x2

    iput p1, p0, Lti/o;->j:I

    invoke-static {v4, v3, p0}, Lti/w;->b(Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_2
    iget-object p1, v4, Lti/w;->e:Lui/b;

    const/4 v1, 0x3

    iput v1, p0, Lti/o;->j:I

    check-cast p1, Lui/h;

    invoke-virtual {p1, p0}, Lui/h;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_3
    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v1, p1

    :cond_4
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lui/i;

    iget v6, p1, Lui/i;->d:I

    iget v7, v3, Lui/i;->d:I

    if-lt v6, v7, :cond_4

    add-int/lit8 v6, v6, 0x1

    iput v6, p1, Lui/i;->d:I

    iget-object v6, v4, Lti/w;->e:Lui/b;

    iput-object v3, p0, Lti/o;->e:Lui/i;

    iput-object v4, p0, Lti/o;->h:Lti/w;

    iput-object v1, p0, Lti/o;->i:Ljava/util/Iterator;

    const/4 v7, 0x4

    iput v7, p0, Lti/o;->j:I

    check-cast v6, Lui/h;

    invoke-virtual {v6, p1, p0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_5
    iget-object p1, p0, Lti/o;->k:Lui/i;

    iget v1, p1, Lui/i;->b:I

    iget-object v3, p0, Lti/o;->l:Lti/w;

    if-ne v1, v2, :cond_6

    iget-object v1, v3, Lti/w;->e:Lui/b;

    iput-object v5, p0, Lti/o;->e:Lui/i;

    iput-object v5, p0, Lti/o;->h:Lti/w;

    iput-object v5, p0, Lti/o;->i:Ljava/util/Iterator;

    const/4 v2, 0x5

    iput v2, p0, Lti/o;->j:I

    check-cast v1, Lui/h;

    invoke-virtual {v1, p1, p0}, Lui/h;->g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    return-object v0

    :cond_6
    iput v2, p1, Lui/i;->b:I

    iget-object v1, v3, Lti/w;->e:Lui/b;

    iput-object v5, p0, Lti/o;->e:Lui/i;

    iput-object v5, p0, Lti/o;->h:Lti/w;

    iput-object v5, p0, Lti/o;->i:Ljava/util/Iterator;

    const/4 v2, 0x6

    iput v2, p0, Lti/o;->j:I

    check-cast v1, Lui/h;

    invoke-virtual {v1, p1, p0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_7

    return-object v0

    :cond_7
    :goto_5
    sget-object p1, Lmm/n;->a:Lmm/n;

    :cond_8
    :goto_6
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
