.class public final Lt/d;
.super Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:[I

.field public h:I

.field public i:I

.field public j:I

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Lt/e;


# direct methods
.method public constructor <init>(Lt/e;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lt/d;->l:Lt/e;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lt/d;

    iget-object p0, p0, Lt/d;->l:Lt/e;

    invoke-direct {v0, p0, p2}, Lt/d;-><init>(Lt/e;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lt/d;->k:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcn/l;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lt/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lt/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lt/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lt/d;->j:I

    const-wide/16 v3, 0x1

    const/4 v5, 0x0

    iget-object v6, v0, Lt/d;->l:Lt/e;

    const/16 v7, 0x40

    const/4 v9, 0x3

    const/4 v10, 0x2

    const-wide/16 v11, 0x0

    const/4 v13, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v13, :cond_3

    if-eq v2, v10, :cond_2

    if-ne v2, v9, :cond_1

    iget v2, v0, Lt/d;->h:I

    iget-object v6, v0, Lt/d;->k:Ljava/lang/Object;

    check-cast v6, Lcn/l;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :cond_0
    :goto_0
    move v8, v2

    goto/16 :goto_3

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v2, v0, Lt/d;->h:I

    iget-object v6, v0, Lt/d;->k:Ljava/lang/Object;

    check-cast v6, Lcn/l;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    iget v2, v0, Lt/d;->i:I

    iget v14, v0, Lt/d;->h:I

    iget-object v15, v0, Lt/d;->e:[I

    iget-object v8, v0, Lt/d;->k:Ljava/lang/Object;

    check-cast v8, Lcn/l;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lt/d;->k:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, Lcn/l;

    iget-object v15, v6, Lt/e;->j:[I

    if-eqz v15, :cond_6

    array-length v2, v15

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v2, :cond_6

    aget v17, v15, v14

    add-int/lit8 v14, v14, 0x1

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    iput-object v8, v0, Lt/d;->k:Ljava/lang/Object;

    iput-object v15, v0, Lt/d;->e:[I

    iput v14, v0, Lt/d;->h:I

    iput v2, v0, Lt/d;->i:I

    iput v13, v0, Lt/d;->j:I

    invoke-virtual {v8, v9, v0}, Lcn/l;->a(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v1, :cond_5

    return-object v1

    :cond_5
    const/4 v9, 0x3

    goto :goto_1

    :cond_6
    iget-wide v13, v6, Lt/e;->h:J

    cmp-long v2, v13, v11

    if-eqz v2, :cond_9

    move-object v6, v8

    const/4 v2, 0x0

    :cond_7
    add-int/lit8 v8, v2, 0x1

    iget-object v9, v0, Lt/d;->l:Lt/e;

    iget-wide v13, v9, Lt/e;->h:J

    shl-long v18, v3, v2

    and-long v13, v13, v18

    cmp-long v13, v13, v11

    if-eqz v13, :cond_8

    iget v9, v9, Lt/e;->i:I

    add-int/2addr v2, v9

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v6, v0, Lt/d;->k:Ljava/lang/Object;

    iput-object v5, v0, Lt/d;->e:[I

    iput v8, v0, Lt/d;->h:I

    iput v10, v0, Lt/d;->j:I

    invoke-virtual {v6, v2, v0}, Lcn/l;->a(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_8

    return-object v1

    :cond_8
    move v2, v8

    :goto_2
    if-lt v2, v7, :cond_7

    move-object v8, v6

    :cond_9
    iget-object v2, v0, Lt/d;->l:Lt/e;

    iget-wide v9, v2, Lt/e;->e:J

    cmp-long v2, v9, v11

    if-eqz v2, :cond_c

    move-object v6, v8

    const/4 v8, 0x0

    :cond_a
    add-int/lit8 v2, v8, 0x1

    iget-object v9, v0, Lt/d;->l:Lt/e;

    iget-wide v13, v9, Lt/e;->e:J

    shl-long v15, v3, v8

    and-long/2addr v13, v15

    cmp-long v10, v13, v11

    if-eqz v10, :cond_b

    add-int/lit8 v8, v8, 0x40

    iget v9, v9, Lt/e;->i:I

    add-int/2addr v8, v9

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    iput-object v6, v0, Lt/d;->k:Ljava/lang/Object;

    iput-object v5, v0, Lt/d;->e:[I

    iput v2, v0, Lt/d;->h:I

    const/4 v9, 0x3

    iput v9, v0, Lt/d;->j:I

    invoke-virtual {v6, v8, v0}, Lcn/l;->a(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_0

    return-object v1

    :cond_b
    const/4 v9, 0x3

    goto/16 :goto_0

    :goto_3
    if-lt v8, v7, :cond_a

    :cond_c
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
