.class public final Ls9/o;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public final synthetic e:I

.field public synthetic h:I

.field public synthetic i:Lc9/i0;

.field public final synthetic j:Lc9/w0;

.field public final synthetic k:Ls9/i0;


# direct methods
.method public synthetic constructor <init>(Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    iput p4, p0, Ls9/o;->e:I

    iput-object p1, p0, Ls9/o;->j:Lc9/w0;

    iput-object p2, p0, Ls9/o;->k:Ls9/i0;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final a(ILc9/i0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ls9/o;->e:I

    iget-object v2, p0, Ls9/o;->j:Lc9/w0;

    iget-object p0, p0, Ls9/o;->k:Ls9/i0;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v1, Ls9/o;

    const/4 v3, 0x1

    invoke-direct {v1, v2, p0, p3, v3}, Ls9/o;-><init>(Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;I)V

    iput p1, v1, Ls9/o;->h:I

    iput-object p2, v1, Ls9/o;->i:Lc9/i0;

    invoke-virtual {v1, v0}, Ls9/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1
    new-instance v1, Ls9/o;

    const/4 v3, 0x0

    invoke-direct {v1, v2, p0, p3, v3}, Ls9/o;-><init>(Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;I)V

    iput p1, v1, Ls9/o;->h:I

    iput-object p2, v1, Ls9/o;->i:Lc9/i0;

    invoke-virtual {v1, v0}, Ls9/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_0
    new-instance v1, Ls9/o;

    const/4 v3, 0x2

    invoke-direct {v1, v2, p0, p3, v3}, Ls9/o;-><init>(Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;I)V

    iput p1, v1, Ls9/o;->h:I

    iput-object p2, v1, Ls9/o;->i:Lc9/i0;

    invoke-virtual {v1, v0}, Ls9/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Ls9/o;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lc9/i0;

    check-cast p3, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2, p3}, Ls9/o;->a(ILc9/i0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lc9/i0;

    check-cast p3, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2, p3}, Ls9/o;->a(ILc9/i0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lc9/i0;

    check-cast p3, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2, p3}, Ls9/o;->a(ILc9/i0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 55

    move-object/from16 v0, p0

    iget v1, v0, Ls9/o;->e:I

    const/4 v2, 0x0

    iget-object v5, v0, Ls9/o;->k:Ls9/i0;

    iget-object v6, v0, Ls9/o;->j:Lc9/w0;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget v12, v0, Ls9/o;->h:I

    iget-object v4, v0, Ls9/o;->i:Lc9/i0;

    iget-object v0, v4, Lc9/i0;->g:Landroid/net/Uri;

    const/16 v25, 0x0

    invoke-virtual {v4}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v13

    iget-object v14, v4, Lc9/i0;->b:Ljava/lang/String;

    iget-object v1, v4, Lc9/i0;->c:Ljava/lang/String;

    const-string v16, ""

    const-string v17, ""

    instance-of v2, v4, Lc9/l;

    if-eqz v2, :cond_0

    move-object v1, v4

    check-cast v1, Lc9/l;

    iget-object v1, v1, Lc9/l;->p:Ljava/lang/String;

    goto :goto_0

    :cond_0
    instance-of v2, v4, Lc9/t;

    if-eqz v2, :cond_1

    const/16 v2, 0xa

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v2, 0xd

    :goto_1
    move-object v15, v1

    move v10, v2

    instance-of v1, v4, Lc9/t;

    move/from16 v29, v1

    iget-object v11, v6, Lc9/w0;->a:Ljava/lang/String;

    const/16 v20, 0x0

    invoke-virtual {v4}, Lc9/i0;->c()I

    move-result v23

    iget-object v1, v6, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v19, v1

    iget-object v1, v5, Ls9/i0;->s:Ls9/i;

    move-object/from16 v27, v1

    new-instance v1, Lu9/c;

    move-object v9, v1

    const/16 v18, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v28, 0x0

    new-instance v3, Ls9/n;

    move-object/from16 v30, v3

    const/4 v8, 0x1

    move v7, v12

    invoke-direct/range {v3 .. v8}, Ls9/n;-><init>(Lc9/i0;Ls9/i0;Lc9/w0;II)V

    const v31, 0x2eb100

    move-object/from16 v21, v0

    invoke-direct/range {v9 .. v31}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    return-object v1

    :pswitch_1
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget v1, v0, Ls9/o;->h:I

    move/from16 v35, v1

    iget-object v0, v0, Ls9/o;->i:Lc9/i0;

    const-string v3, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent"

    invoke-static {v0, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v0

    check-cast v3, Lc9/b;

    new-instance v4, Lu9/c;

    move-object/from16 v32, v4

    const/16 v33, 0x1

    iget-object v7, v6, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v34, v7

    invoke-virtual {v0}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v36

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    iget-object v7, v6, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v42, v7

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    iget-object v7, v5, Ls9/i0;->t:Ls9/i;

    move-object/from16 v50, v7

    const/16 v51, 0x0

    const/16 v52, 0x0

    new-instance v7, Ls9/n;

    move-object/from16 v53, v7

    invoke-direct {v7, v6, v5, v0, v1}, Ls9/n;-><init>(Lc9/w0;Ls9/i0;Lc9/i0;I)V

    const v54, 0x6ffdf0

    const/16 v43, 0x0

    invoke-direct/range {v32 .. v54}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    iget-object v1, v3, Lc9/b;->m:Ljava/lang/String;

    iput-object v1, v4, Lu9/c;->E:Ljava/lang/String;

    iget-object v1, v3, Lc9/b;->n:Ljava/lang/String;

    iput-object v1, v4, Lu9/c;->F:Ljava/lang/String;

    iget v1, v3, Lc9/b;->o:I

    iput v1, v4, Lu9/c;->G:I

    new-instance v1, Ls9/m;

    invoke-direct {v1, v2, v0, v5}, Ls9/m;-><init>(ILc9/i0;Ls9/i0;)V

    iput-object v1, v4, Lu9/c;->x:Lum/e;

    return-object v4

    :goto_2
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget v10, v0, Ls9/o;->h:I

    iget-object v0, v0, Ls9/o;->i:Lc9/i0;

    instance-of v1, v0, Lc9/d0;

    if-eqz v1, :cond_2

    const/4 v2, 0x2

    goto :goto_3

    :cond_2
    instance-of v1, v0, Lc9/e;

    :goto_3
    move v8, v2

    new-instance v1, Lkotlin/jvm/internal/z;

    invoke-direct {v1}, Lkotlin/jvm/internal/z;-><init>()V

    sget-object v2, Lf9/y1;->r:Lf9/y1;

    iput-object v2, v1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    instance-of v2, v0, Lc9/e;

    if-eqz v2, :cond_3

    move-object v2, v0

    check-cast v2, Lc9/e;

    iget-object v2, v2, Lc9/e;->m:Lum/a;

    iput-object v2, v1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    :cond_3
    iget-object v9, v6, Lc9/w0;->a:Ljava/lang/String;

    invoke-virtual {v0}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v11

    iget-object v12, v0, Lc9/i0;->b:Ljava/lang/String;

    iget-object v2, v0, Lc9/i0;->g:Landroid/net/Uri;

    move-object/from16 v19, v2

    invoke-virtual {v0}, Lc9/i0;->c()I

    move-result v21

    iget-object v0, v6, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v17, v0

    iget-object v0, v5, Ls9/i0;->s:Ls9/i;

    move-object/from16 v25, v0

    new-instance v0, Lu9/c;

    move-object v7, v0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    move-object/from16 v18, v20

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    new-instance v2, Lr/b;

    move-object/from16 v28, v2

    invoke-direct {v2, v1, v6, v10, v5}, Lr/b;-><init>(Lkotlin/jvm/internal/z;Lc9/w0;ILs9/i0;)V

    const v29, 0x6fb5e0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v7 .. v29}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
