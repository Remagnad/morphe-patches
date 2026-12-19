.class public final Ldi/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Ldi/g;

.field public final synthetic i:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ldi/g;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldi/f;->h:Ldi/g;

    iput-object p2, p0, Ldi/f;->i:Ljava/util/ArrayList;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Ldi/f;

    iget-object v0, p0, Ldi/f;->h:Ldi/g;

    iget-object p0, p0, Ldi/f;->i:Ljava/util/ArrayList;

    invoke-direct {p1, v0, p0, p2}, Ldi/f;-><init>(Ldi/g;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ldi/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ldi/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ldi/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldi/f;->e:I

    iget-object v3, v0, Ldi/f;->h:Ldi/g;

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v3, Ldi/g;->a:Lti/w;

    iput v4, v0, Ldi/f;->e:I

    invoke-virtual {v2, v0}, Lti/w;->k(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lui/i;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v15, Ldi/h;

    iget v6, v4, Lui/i;->a:I

    const/4 v7, 0x0

    iget v8, v4, Lui/i;->c:I

    iget v9, v4, Lui/i;->d:I

    iget-object v10, v4, Lui/i;->e:Ljava/lang/String;

    iget v11, v4, Lui/i;->f:I

    iget v12, v4, Lui/i;->b:I

    iget-object v5, v4, Lui/i;->j:Ljava/lang/String;

    if-nez v5, :cond_3

    const-string v5, ""

    :cond_3
    move-object v13, v5

    iget v14, v4, Lui/i;->h:I

    iget v4, v4, Lui/i;->i:I

    const/16 v16, 0x42

    move-object v5, v15

    move-object/from16 v17, v15

    move v15, v4

    invoke-direct/range {v5 .. v16}, Ldi/h;-><init>(ILjava/lang/String;IILjava/lang/String;IILjava/lang/String;III)V

    iget-object v4, v0, Ldi/f;->i:Ljava/util/ArrayList;

    move-object/from16 v5, v17

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    return-object v2
.end method
