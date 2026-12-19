.class public final Lti/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:I

.field public final synthetic i:I

.field public final synthetic j:I

.field public final synthetic k:Lkotlin/jvm/internal/x;

.field public final synthetic l:Lti/w;

.field public final synthetic m:Lui/i;


# direct methods
.method public constructor <init>(IILkotlin/jvm/internal/x;Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput p1, p0, Lti/h;->i:I

    iput p2, p0, Lti/h;->j:I

    iput-object p3, p0, Lti/h;->k:Lkotlin/jvm/internal/x;

    iput-object p4, p0, Lti/h;->l:Lti/w;

    iput-object p5, p0, Lti/h;->m:Lui/i;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance v7, Lti/h;

    iget v1, p0, Lti/h;->i:I

    iget v2, p0, Lti/h;->j:I

    iget-object v3, p0, Lti/h;->k:Lkotlin/jvm/internal/x;

    iget-object v4, p0, Lti/h;->l:Lti/w;

    iget-object v5, p0, Lti/h;->m:Lui/i;

    move-object v0, v7

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lti/h;-><init>(IILkotlin/jvm/internal/x;Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)V

    return-object v7
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lti/h;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lti/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lti/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/h;->h:I

    const/4 v3, 0x0

    iget v4, v0, Lti/h;->i:I

    iget-object v5, v0, Lti/h;->m:Lui/i;

    iget v6, v0, Lti/h;->j:I

    const/4 v7, -0x1

    const/4 v8, 0x1

    iget-object v9, v0, Lti/h;->k:Lkotlin/jvm/internal/x;

    iget-object v10, v0, Lti/h;->l:Lti/w;

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_a

    :pswitch_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_8

    :pswitch_3
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_6

    :pswitch_4
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :pswitch_5
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_6
    iget-object v2, v0, Lti/h;->e:Ljava/lang/Object;

    check-cast v2, Lui/i;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v4, v2

    move-object/from16 v2, p1

    goto/16 :goto_3

    :pswitch_7
    iget-object v2, v0, Lti/h;->e:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/x;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v7, v2

    move-object/from16 v2, p1

    goto :goto_2

    :pswitch_8
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    if-eq v4, v7, :cond_1

    if-le v4, v6, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v6, -0x1

    move v14, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v14, v6

    :goto_1
    iget-object v2, v10, Lti/w;->e:Lui/b;

    new-instance v15, Lui/i;

    const/4 v12, 0x0

    const/4 v13, 0x2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x3f3

    move-object v11, v15

    move-object v7, v15

    move-object/from16 v15, v16

    move/from16 v16, v17

    move-object/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, v20

    move-object/from16 v20, v21

    move/from16 v21, v22

    invoke-direct/range {v11 .. v21}, Lui/i;-><init>(IIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;I)V

    iput-object v9, v0, Lti/h;->e:Ljava/lang/Object;

    iput v8, v0, Lti/h;->h:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, v7, v0}, Lui/h;->g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_2

    return-object v1

    :cond_2
    move-object v7, v9

    :goto_2
    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    long-to-int v2, v11

    iput v2, v7, Lkotlin/jvm/internal/x;->e:I

    if-eqz v5, :cond_7

    iget-object v2, v10, Lti/w;->e:Lui/b;

    iget v4, v5, Lui/i;->a:I

    iput-object v5, v0, Lti/h;->e:Ljava/lang/Object;

    const/4 v7, 0x2

    iput v7, v0, Lti/h;->h:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, v4, v0}, Lui/h;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_3

    return-object v1

    :cond_3
    move-object v4, v5

    :goto_3
    check-cast v2, Lui/i;

    if-eqz v2, :cond_4

    iget v2, v2, Lui/i;->b:I

    goto :goto_4

    :cond_4
    const/4 v2, -0x1

    :goto_4
    iput v2, v4, Lui/i;->b:I

    iput-object v3, v0, Lti/h;->e:Ljava/lang/Object;

    const/4 v2, 0x3

    iput v2, v0, Lti/h;->h:I

    invoke-static {v10, v5, v0}, Lti/w;->b(Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    return-object v1

    :cond_5
    :goto_5
    iput v8, v5, Lui/i;->d:I

    iget v2, v5, Lui/i;->b:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_6

    iget v2, v9, Lkotlin/jvm/internal/x;->e:I

    iput v2, v5, Lui/i;->b:I

    iget-object v2, v10, Lti/w;->e:Lui/b;

    const/4 v3, 0x4

    iput v3, v0, Lti/h;->h:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, v5, v0}, Lui/h;->g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_9

    return-object v1

    :cond_6
    iget v2, v9, Lkotlin/jvm/internal/x;->e:I

    iput v2, v5, Lui/i;->b:I

    iget-object v2, v10, Lti/w;->e:Lui/b;

    const/4 v3, 0x5

    iput v3, v0, Lti/h;->h:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, v5, v0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_9

    return-object v1

    :cond_7
    iget-object v2, v10, Lti/w;->e:Lui/b;

    iput-object v3, v0, Lti/h;->e:Ljava/lang/Object;

    const/4 v3, 0x6

    iput v3, v0, Lti/h;->h:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, v4, v0}, Lui/h;->c(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_8

    return-object v1

    :cond_8
    :goto_6
    check-cast v2, Lui/i;

    if-eqz v2, :cond_9

    iput v8, v2, Lui/i;->d:I

    iget v3, v9, Lkotlin/jvm/internal/x;->e:I

    iput v3, v2, Lui/i;->b:I

    iget-object v3, v10, Lti/w;->e:Lui/b;

    const/4 v4, 0x7

    iput v4, v0, Lti/h;->h:I

    check-cast v3, Lui/h;

    invoke-virtual {v3, v2, v0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_9

    return-object v1

    :cond_9
    :goto_7
    iget-object v2, v10, Lti/w;->e:Lui/b;

    const/16 v3, 0x8

    iput v3, v0, Lti/h;->h:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, v6, v0}, Lui/h;->c(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_a

    return-object v1

    :cond_a
    :goto_8
    check-cast v2, Lui/i;

    if-eqz v2, :cond_b

    const/4 v3, 0x0

    iput v3, v2, Lui/i;->d:I

    iget v3, v9, Lkotlin/jvm/internal/x;->e:I

    iput v3, v2, Lui/i;->b:I

    iget-object v3, v10, Lti/w;->e:Lui/b;

    const/16 v4, 0x9

    iput v4, v0, Lti/h;->h:I

    check-cast v3, Lui/h;

    invoke-virtual {v3, v2, v0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_b

    return-object v1

    :cond_b
    :goto_9
    const/16 v2, 0xa

    iput v2, v0, Lti/h;->h:I

    invoke-static {v10, v0}, Lti/w;->a(Lti/w;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_c

    return-object v1

    :cond_c
    :goto_a
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
