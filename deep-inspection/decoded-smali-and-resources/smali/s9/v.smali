.class public final Ls9/v;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public e:Ljava/util/ArrayList;

.field public h:Lkotlin/jvm/internal/z;

.field public i:Lu9/c;

.field public j:Ls9/i0;

.field public k:Landroid/content/Context;

.field public l:Lu9/c;

.field public m:Lu9/c;

.field public n:I

.field public synthetic o:I

.field public synthetic p:Lc9/i0;

.field public final synthetic q:Ls9/i0;

.field public final synthetic r:Lc9/w0;

.field public final synthetic s:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p3, p0, Ls9/v;->q:Ls9/i0;

    iput-object p2, p0, Ls9/v;->r:Lc9/w0;

    iput-object p1, p0, Ls9/v;->s:Landroid/content/Context;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lc9/i0;

    check-cast p3, Lkotlin/coroutines/Continuation;

    new-instance v0, Ls9/v;

    iget-object v1, p0, Ls9/v;->q:Ls9/i0;

    iget-object v2, p0, Ls9/v;->r:Lc9/w0;

    iget-object p0, p0, Ls9/v;->s:Landroid/content/Context;

    invoke-direct {v0, p0, v2, v1, p3}, Ls9/v;-><init>(Landroid/content/Context;Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;)V

    iput p1, v0, Ls9/v;->o:I

    iput-object p2, v0, Ls9/v;->p:Lc9/i0;

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Ls9/v;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 38

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v0, v1, Ls9/v;->n:I

    const-string v3, "<set-?>"

    const/4 v4, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v4, :cond_0

    iget-object v0, v1, Ls9/v;->m:Lu9/c;

    iget-object v2, v1, Ls9/v;->l:Lu9/c;

    iget-object v4, v1, Ls9/v;->k:Landroid/content/Context;

    iget-object v5, v1, Ls9/v;->j:Ls9/i0;

    iget-object v6, v1, Ls9/v;->i:Lu9/c;

    iget-object v7, v1, Ls9/v;->h:Lkotlin/jvm/internal/z;

    iget-object v8, v1, Ls9/v;->e:Ljava/util/ArrayList;

    iget-object v1, v1, Ls9/v;->p:Lc9/i0;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v9, v7

    move-object v7, v4

    move-object v4, v0

    move-object/from16 v0, p1

    goto/16 :goto_20

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget v13, v1, Ls9/v;->o:I

    iget-object v15, v1, Ls9/v;->p:Lc9/i0;

    instance-of v0, v15, Lc9/d0;

    iget-object v14, v1, Ls9/v;->q:Ls9/i0;

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    :goto_0
    move v11, v0

    goto :goto_3

    :cond_2
    instance-of v0, v15, Lc9/h0;

    if-eqz v0, :cond_3

    const/4 v0, 0x5

    goto :goto_0

    :cond_3
    instance-of v0, v15, Lc9/n;

    if-eqz v0, :cond_4

    const/16 v0, 0x9

    goto :goto_0

    :cond_4
    instance-of v0, v15, Lc9/o;

    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    instance-of v0, v15, Lc9/b0;

    if-eqz v0, :cond_6

    :goto_1
    const/16 v0, 0x8

    goto :goto_0

    :cond_6
    instance-of v0, v15, Lc9/k;

    if-eqz v0, :cond_7

    goto :goto_2

    :cond_7
    instance-of v0, v15, Lc9/v;

    if-eqz v0, :cond_8

    :goto_2
    const/4 v0, 0x7

    goto :goto_0

    :cond_8
    instance-of v0, v15, Lc9/u;

    if-eqz v0, :cond_9

    const/16 v0, 0xe

    goto :goto_0

    :cond_9
    instance-of v0, v15, Lc9/j;

    if-eqz v0, :cond_a

    const/16 v0, 0x10

    goto :goto_0

    :cond_a
    instance-of v0, v15, Lc9/h;

    if-eqz v0, :cond_b

    iget-boolean v0, v14, Ls9/i0;->r:Z

    if-eqz v0, :cond_b

    const/16 v0, 0x13

    goto :goto_0

    :cond_b
    const/4 v0, 0x0

    goto :goto_0

    :goto_3
    iget-object v10, v15, Lc9/i0;->g:Landroid/net/Uri;

    invoke-virtual {v15}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v12

    iget-object v0, v15, Lc9/i0;->b:Ljava/lang/String;

    iget-object v9, v15, Lc9/i0;->c:Ljava/lang/String;

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Lkotlin/jvm/internal/z;

    invoke-direct {v7}, Lkotlin/jvm/internal/z;-><init>()V

    const-string v6, ""

    iput-object v6, v7, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    instance-of v4, v15, Lc9/h0;

    iget-object v5, v1, Ls9/v;->r:Lc9/w0;

    move-object/from16 v16, v0

    const-string v0, "format(locale, format, *args)"

    const/16 v33, 0x0

    if-eqz v4, :cond_f

    iget-object v4, v14, Ls9/i0;->e:Landroid/content/Context;

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Object;

    move-object v10, v15

    check-cast v10, Lc9/h0;

    move-object/from16 p1, v6

    iget-object v6, v10, Lc9/h0;->p:Ljava/lang/String;

    const/16 v16, 0x0

    aput-object v6, v9, v16

    const v6, 0x7f13022b

    invoke-virtual {v4, v6, v9}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, v10, Lc9/h0;->n:Ljava/lang/String;

    const-string v9, ". "

    invoke-static {v4, v9, v6}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move/from16 v17, v11

    move-object/from16 v18, v12

    iget-wide v11, v10, Lc9/h0;->o:J

    const/16 v6, 0xe10

    move-object/from16 v34, v2

    int-to-long v1, v6

    cmp-long v6, v11, v1

    if-ltz v6, :cond_c

    move-object/from16 v35, v3

    move-object v6, v4

    div-long v3, v11, v1

    long-to-int v3, v3

    rem-long/2addr v11, v1

    goto :goto_4

    :cond_c
    move-object/from16 v35, v3

    move-object v6, v4

    const/4 v3, 0x0

    :goto_4
    const/16 v1, 0x3c

    int-to-long v1, v1

    cmp-long v4, v11, v1

    if-ltz v4, :cond_d

    move-object/from16 v19, v5

    div-long v4, v11, v1

    long-to-int v4, v4

    rem-long/2addr v11, v1

    goto :goto_5

    :cond_d
    move-object/from16 v19, v5

    const/4 v4, 0x0

    :goto_5
    if-nez v3, :cond_e

    new-instance v1, Lmm/f;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const/4 v3, 0x2

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v16, 0x0

    aput-object v9, v5, v16

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v20, 0x1

    aput-object v9, v5, v20

    invoke-static {v5, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%d:%02d"

    invoke-static {v2, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v16

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v0, v20

    iget-object v3, v14, Ls9/i0;->e:Landroid/content/Context;

    const v4, 0x7f1300c1

    invoke-virtual {v3, v4, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v16, v6

    move/from16 v21, v13

    goto :goto_6

    :cond_e
    new-instance v1, Lmm/f;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const/4 v5, 0x3

    new-array v9, v5, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v20, 0x0

    aput-object v16, v9, v20

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v20, 0x1

    aput-object v16, v9, v20

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    const/16 v20, 0x2

    aput-object v16, v9, v20

    invoke-static {v9, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    const-string v9, "%,d:%02d:%02d"

    invoke-static {v2, v9, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    move-object/from16 v16, v6

    const/4 v6, 0x3

    move/from16 v21, v13

    new-array v13, v6, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v20, 0x0

    aput-object v3, v13, v20

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v13, v4

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v13, v4

    invoke-static {v13, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v5, v9, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v2, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_6
    iget-object v0, v1, Lmm/f;->h:Ljava/lang/Object;

    iput-object v0, v7, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v0, v10, Lc9/h0;->m:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    iget-object v0, v1, Lmm/f;->e:Ljava/lang/Object;

    move-object v9, v0

    move-object/from16 v0, p1

    goto :goto_7

    :cond_f
    move-object/from16 v34, v2

    move-object/from16 v35, v3

    move-object/from16 v19, v5

    move-object/from16 p1, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move/from16 v21, v13

    instance-of v1, v15, Lc9/j;

    if-eqz v1, :cond_10

    iget-object v0, v14, Ls9/i0;->e:Landroid/content/Context;

    move-object v1, v15

    check-cast v1, Lc9/j;

    iget-wide v1, v1, Lc9/j;->m:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Ls9/i0;->j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_7
    move-object/from16 v6, p1

    move-object v2, v0

    move-object/from16 v0, v16

    move-object/from16 v1, v33

    goto/16 :goto_9

    :cond_10
    instance-of v1, v15, Lc9/q;

    if-eqz v1, :cond_11

    move-object v0, v15

    check-cast v0, Lc9/q;

    iget-object v1, v0, Lc9/q;->p:Ljava/lang/String;

    iget-object v2, v0, Lc9/q;->n:Ljava/lang/String;

    iget-object v3, v14, Ls9/i0;->e:Landroid/content/Context;

    iget-wide v4, v0, Lc9/q;->o:J

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v3, v4}, Ls9/i0;->j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, v0, Lc9/q;->q:Landroid/net/Uri;

    move-object/from16 v6, p1

    move-object v4, v3

    move-object v3, v2

    move-object/from16 v2, v33

    goto/16 :goto_a

    :cond_11
    instance-of v1, v15, Lc9/k;

    const-string v2, " "

    if-eqz v1, :cond_14

    move-object v0, v15

    check-cast v0, Lc9/k;

    iget-object v1, v0, Lc9/k;->u:Ljava/lang/String;

    const-string v3, "Y"

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    iget-object v1, v14, Ls9/i0;->e:Landroid/content/Context;

    const v3, 0x7f13023d

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v3, v14, Ls9/i0;->e:Landroid/content/Context;

    const v4, 0x7f130256

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    :cond_12
    move-object/from16 v1, p1

    :goto_8
    iget-object v12, v0, Lc9/k;->m:Ljava/lang/String;

    iget-object v3, v0, Lc9/k;->p:Ljava/lang/String;

    iget-object v4, v0, Lc9/k;->r:Ljava/lang/String;

    invoke-static {v4, v2, v1}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, v0, Lc9/k;->q:F

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    iget-boolean v4, v0, Lc9/k;->v:Z

    iget-object v5, v0, Lc9/k;->w:Lc9/a;

    iget-object v5, v5, Lc9/a;->d:Landroid/content/Intent;

    if-eqz v5, :cond_13

    new-instance v6, Lu9/s;

    invoke-direct {v6}, Lu9/s;-><init>()V

    new-instance v9, Lg1/l;

    const/4 v10, 0x3

    invoke-direct {v9, v15, v5, v10, v14}, Lg1/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v9, v6, Lu9/s;->c:Lum/c;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_13
    iget-object v0, v0, Lc9/k;->n:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    move-object/from16 v6, p1

    move-object v10, v0

    move-object v9, v1

    move-object/from16 v0, v33

    move-object v1, v0

    goto :goto_b

    :cond_14
    instance-of v1, v15, Lc9/v;

    if-eqz v1, :cond_15

    move-object v0, v15

    check-cast v0, Lc9/v;

    iget-object v1, v0, Lc9/v;->n:Landroid/graphics/Bitmap;

    iget v0, v0, Lc9/v;->m:F

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v2, p1

    move-object v6, v0

    move-object/from16 v0, v16

    :goto_9
    move-object v3, v0

    move-object v4, v2

    move-object/from16 v0, v33

    move-object v2, v1

    move-object v1, v9

    :goto_a
    const/4 v5, 0x0

    move-object v9, v1

    move-object v1, v2

    move-object v2, v6

    move-object/from16 v12, v18

    move-object v6, v4

    move v4, v5

    :goto_b
    const/4 v5, 0x0

    move-object/from16 v25, v0

    move-object v0, v1

    move-object/from16 v23, v2

    move-object/from16 v16, v3

    move/from16 v26, v5

    move-object v2, v6

    move-object/from16 v36, v7

    move-object v1, v8

    move-object/from16 v22, v10

    move-object/from16 v18, v12

    move-object/from16 v11, v19

    move-object/from16 v19, v33

    move-object/from16 v27, v19

    move-object/from16 v3, v35

    move/from16 v35, v4

    goto/16 :goto_1e

    :cond_15
    instance-of v1, v15, Lc9/s;

    if-eqz v1, :cond_21

    new-instance v1, Ljava/io/File;

    move-object v2, v15

    check-cast v2, Lc9/s;

    iget-object v3, v2, Lc9/s;->o:Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    iget-object v3, v15, Lc9/i0;->g:Landroid/net/Uri;

    iget-object v4, v14, Ls9/i0;->e:Landroid/content/Context;

    iget-object v5, v2, Lc9/s;->m:Ljava/lang/String;

    invoke-virtual {v14, v4, v5}, Ls9/i0;->j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v14, Ls9/i0;->e:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "context.resources"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v10, v2, Lc9/s;->n:J

    const-wide/16 v12, -0x1

    cmp-long v2, v10, v12

    if-nez v2, :cond_16

    const/4 v0, 0x0

    move-object/from16 v2, p1

    goto/16 :goto_14

    :cond_16
    const/16 v2, 0x400

    int-to-long v12, v2

    const-wide/16 v22, 0x400

    mul-long v24, v12, v22

    mul-long v26, v24, v12

    mul-long v28, v26, v12

    mul-long v12, v12, v28

    const-wide/16 v30, 0x0

    cmp-long v6, v10, v30

    if-gez v6, :cond_17

    const/4 v6, 0x1

    goto :goto_c

    :cond_17
    const/4 v6, 0x0

    :goto_c
    if-eqz v6, :cond_18

    neg-long v10, v10

    :cond_18
    long-to-float v10, v10

    const/high16 v11, 0x44610000    # 900.0f

    cmpl-float v11, v10, v11

    const-wide/16 v30, 0x1

    if-lez v11, :cond_19

    int-to-float v11, v2

    div-float/2addr v10, v11

    const v11, 0x7f1302a8

    goto :goto_d

    :cond_19
    const v11, 0x7f1302a6

    move-wide/from16 v22, v30

    :goto_d
    const/high16 v16, 0x44610000    # 900.0f

    cmpl-float v20, v10, v16

    if-lez v20, :cond_1a

    int-to-float v11, v2

    div-float/2addr v10, v11

    const v11, 0x7f1302a9

    goto :goto_e

    :cond_1a
    move-wide/from16 v24, v22

    :goto_e
    cmpl-float v20, v10, v16

    if-lez v20, :cond_1b

    int-to-float v11, v2

    div-float/2addr v10, v11

    const v11, 0x7f1302a7

    goto :goto_f

    :cond_1b
    move-wide/from16 v26, v24

    :goto_f
    cmpl-float v20, v10, v16

    if-lez v20, :cond_1c

    int-to-float v11, v2

    div-float/2addr v10, v11

    const v11, 0x7f1302ab

    goto :goto_10

    :cond_1c
    move-wide/from16 v28, v26

    :goto_10
    cmpl-float v16, v10, v16

    if-lez v16, :cond_1d

    int-to-float v2, v2

    div-float/2addr v10, v2

    const v11, 0x7f1302aa

    goto :goto_11

    :cond_1d
    move-wide/from16 v12, v28

    :goto_11
    cmp-long v2, v12, v30

    if-eqz v2, :cond_1f

    const/high16 v2, 0x42c80000    # 100.0f

    cmpl-float v2, v10, v2

    if-ltz v2, :cond_1e

    goto :goto_12

    :cond_1e
    const-string v2, "%.2f"

    goto :goto_13

    :cond_1f
    :goto_12
    const-string v2, "%.0f"

    :goto_13
    if-eqz v6, :cond_20

    neg-float v10, v10

    :cond_20
    const/4 v6, 0x1

    new-array v12, v6, [Ljava/lang/Object;

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    const/4 v13, 0x0

    aput-object v10, v12, v13

    invoke-static {v12, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v10

    invoke-static {v2, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v10, "format(format, *args)"

    invoke-static {v2, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    const/4 v11, 0x2

    new-array v12, v11, [Ljava/lang/Object;

    aput-object v2, v12, v13

    aput-object v5, v12, v6

    invoke-static {v12, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    const-string v5, "%s %s"

    invoke-static {v10, v5, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move v0, v13

    :goto_14
    move-object/from16 v23, p1

    move/from16 v26, v0

    move-object/from16 v22, v1

    move-object/from16 v27, v3

    move-object/from16 v16, v4

    move-object/from16 v36, v7

    move-object v1, v8

    move-object/from16 v11, v19

    move-object/from16 v19, v33

    move-object/from16 v25, v19

    move-object/from16 v3, v35

    move/from16 v35, v26

    move-object/from16 v0, v25

    goto/16 :goto_1e

    :cond_21
    const/4 v0, 0x0

    instance-of v1, v15, Lc9/h;

    if-eqz v1, :cond_23

    move-object v1, v15

    check-cast v1, Lc9/h;

    iget-object v2, v1, Lc9/h;->n:Ljava/lang/String;

    move-object/from16 v3, v19

    iget-object v4, v3, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_22

    iget-object v1, v1, Lc9/h;->q:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v11

    :goto_15
    if-ge v0, v11, :cond_22

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Lc9/a;

    new-instance v13, Lu9/s;

    invoke-direct {v13}, Lu9/s;-><init>()V

    iget-object v4, v12, Lc9/a;->a:Ljava/lang/String;

    move-object/from16 v6, v35

    invoke-static {v4, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lf3/b;

    move-object/from16 v4, p0

    move-object/from16 v16, v1

    iget-object v1, v4, Ls9/v;->q:Ls9/i0;

    move-object/from16 v19, v2

    iget-object v2, v4, Ls9/v;->r:Lc9/w0;

    move-object/from16 v20, v3

    move-object v3, v4

    move-object v4, v5

    move/from16 v22, v11

    move-object/from16 v11, v20

    move-object/from16 v20, v10

    move-object v10, v5

    move-object v5, v15

    move-object/from16 v23, p1

    move-object v3, v6

    move-object v6, v12

    move-object/from16 v36, v7

    move-object v7, v1

    move-object v1, v8

    move-object v8, v2

    move-object/from16 v24, v9

    move v9, v0

    invoke-direct/range {v4 .. v9}, Lf3/b;-><init>(Lc9/i0;Lc9/a;Ls9/i0;Lc9/w0;I)V

    iput-object v10, v13, Lu9/s;->c:Lum/c;

    iget-object v2, v12, Lc9/a;->b:Landroid/net/Uri;

    iput-object v2, v13, Lu9/s;->a:Landroid/net/Uri;

    iget-object v2, v12, Lc9/a;->c:Ljava/lang/String;

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v13, Lu9/s;->b:Ljava/lang/String;

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    move-object v8, v1

    move-object/from16 v35, v3

    move-object v3, v11

    move-object/from16 v1, v16

    move-object/from16 v2, v19

    move-object/from16 v10, v20

    move/from16 v11, v22

    move-object/from16 v9, v24

    move-object/from16 v7, v36

    goto :goto_15

    :cond_22
    move-object/from16 v23, p1

    move-object/from16 v19, v2

    move-object v11, v3

    move-object/from16 v36, v7

    move-object v1, v8

    move-object/from16 v24, v9

    move-object/from16 v20, v10

    move-object/from16 v3, v35

    move-object/from16 v0, v19

    goto/16 :goto_1a

    :cond_23
    move-object/from16 v23, p1

    move-object/from16 v36, v7

    move-object v1, v8

    move-object/from16 v24, v9

    move-object/from16 v20, v10

    move-object/from16 v11, v19

    move-object/from16 v3, v35

    instance-of v0, v15, Lc9/g;

    if-eqz v0, :cond_2a

    move-object v0, v15

    check-cast v0, Lc9/g;

    iget-object v4, v0, Lc9/g;->o:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_24

    const/4 v4, 0x1

    goto :goto_16

    :cond_24
    const/4 v4, 0x0

    :goto_16
    if-eqz v4, :cond_25

    iget-object v4, v14, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v4}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v4

    new-instance v5, Ljava/util/Date;

    iget-object v6, v0, Lc9/g;->m:Ljava/lang/String;

    invoke-virtual {v14, v6}, Ls9/i0;->l(Ljava/lang/String;)J

    move-result-wide v6

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v4, v5}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, v0, Lc9/g;->o:Ljava/lang/String;

    invoke-static {v4, v2, v0}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1a

    :cond_25
    iget-object v4, v14, Ls9/i0;->e:Landroid/content/Context;

    iget-object v5, v0, Lc9/g;->p:Ljava/lang/String;

    iget-object v6, v0, Lc9/g;->m:Ljava/lang/String;

    iget-object v0, v0, Lc9/g;->n:Ljava/lang/String;

    invoke-virtual {v14, v6}, Ls9/i0;->l(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v14, v0}, Ls9/i0;->l(Ljava/lang/String;)J

    move-result-wide v8

    const-wide/16 v12, 0x0

    cmp-long v0, v6, v12

    if-nez v0, :cond_26

    const v0, 0x7f13023f

    invoke-virtual {v4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "context.getString(R.stri\u2026.search_calendar_undated)"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_1a

    :cond_26
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, v6, v7}, Ljava/util/Date;-><init>(J)V

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-static {v4}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v4}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v4}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_0
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_17

    :catch_0
    move-exception v0

    move-object v5, v0

    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v10, "isEventType : "

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_17
    if-eqz v0, :cond_27

    const/4 v5, 0x4

    if-eq v0, v5, :cond_27

    const/4 v0, 0x1

    goto :goto_18

    :cond_27
    const/4 v0, 0x0

    :goto_18
    if-eqz v0, :cond_29

    invoke-static {v7, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v5, " - "

    if-eqz v0, :cond_28

    invoke-static {v6, v7, v2, v8, v5}, Landroid/support/v4/media/e;->A(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_19

    :cond_28
    invoke-static {v6, v7, v2, v8, v5}, Landroid/support/v4/media/e;->A(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_19

    :cond_29
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_19
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "sb.toString()"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_1a

    :cond_2a
    instance-of v0, v15, Lc9/u;

    if-eqz v0, :cond_2b

    iget-object v0, v15, Lc9/i0;->b:Ljava/lang/String;

    move-object v4, v15

    check-cast v4, Lc9/u;

    iget-object v5, v4, Lc9/u;->n:Ljava/lang/String;

    iget-object v6, v4, Lc9/u;->o:Ljava/lang/String;

    invoke-static {v5, v2, v6}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v4, Lc9/u;->p:Landroid/net/Uri;

    move-object v9, v0

    move-object v0, v2

    move-object/from16 v6, v23

    goto/16 :goto_1c

    :cond_2b
    instance-of v0, v15, Lc9/e0;

    if-eqz v0, :cond_2c

    move-object v0, v15

    check-cast v0, Lc9/e0;

    iget-object v2, v0, Lc9/e0;->n:Ljava/lang/String;

    iget-object v4, v14, Ls9/i0;->e:Landroid/content/Context;

    iget-object v0, v0, Lc9/e0;->m:Ljava/lang/String;

    invoke-virtual {v14, v4, v0}, Ls9/i0;->j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto :goto_1b

    :cond_2c
    instance-of v0, v15, Lc9/r;

    if-eqz v0, :cond_2d

    move-object v0, v15

    check-cast v0, Lc9/r;

    iget-object v0, v0, Lc9/r;->m:Landroid/net/Uri;

    iget-object v2, v14, Ls9/i0;->e:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f0700e5

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    move-object/from16 v6, v23

    move-object/from16 v9, v24

    move-object/from16 v4, v33

    goto :goto_1d

    :cond_2d
    instance-of v0, v15, Lc9/n;

    if-eqz v0, :cond_2e

    move-object v0, v15

    check-cast v0, Lc9/n;

    iget-object v0, v0, Lc9/n;->n:Ljava/lang/String;

    goto :goto_1a

    :cond_2e
    instance-of v0, v15, Lc9/g0;

    if-eqz v0, :cond_2f

    move-object v0, v15

    check-cast v0, Lc9/g0;

    iget v0, v0, Lc9/g0;->m:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object/from16 v19, v0

    move/from16 v26, v2

    move/from16 v35, v4

    move-object/from16 v22, v20

    move-object/from16 v2, v23

    move-object/from16 v9, v24

    move-object/from16 v0, v33

    move-object/from16 v25, v0

    move-object/from16 v27, v25

    goto :goto_1e

    :cond_2f
    move-object/from16 v0, v16

    :goto_1a
    move-object v2, v0

    move-object/from16 v6, v23

    :goto_1b
    move-object v0, v2

    move-object/from16 v9, v24

    move-object/from16 v4, v33

    :goto_1c
    const/4 v2, 0x0

    move-object/from16 v16, v0

    move-object/from16 v0, v33

    :goto_1d
    const/4 v5, 0x0

    move-object/from16 v27, v0

    move/from16 v26, v2

    move-object/from16 v25, v4

    move/from16 v35, v5

    move-object v2, v6

    move-object/from16 v22, v20

    move-object/from16 v0, v33

    move-object/from16 v19, v0

    :goto_1e
    iget-object v12, v11, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v37, v9

    check-cast v37, Ljava/lang/String;

    if-eqz v0, :cond_30

    iget-object v4, v14, Ls9/i0;->k:Lw9/d;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v14, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v4, v0}, Lw9/d;->a(Landroid/content/Context;Landroid/graphics/Bitmap;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    goto :goto_1f

    :cond_30
    move-object/from16 v0, v33

    :goto_1f
    invoke-virtual {v15}, Lc9/i0;->c()I

    move-result v24

    iget-object v4, v11, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v20, v4

    iget-object v4, v14, Ls9/i0;->s:Ls9/i;

    move-object/from16 v28, v4

    iget-object v4, v14, Ls9/i0;->u:Ls9/h0;

    move-object/from16 v29, v4

    new-instance v13, Lu9/c;

    move-object v10, v13

    const/16 v30, 0x0

    new-instance v4, Ls9/n;

    move-object/from16 v31, v4

    const/4 v9, 0x2

    move-object v5, v15

    move-object v6, v14

    move-object v7, v11

    move/from16 v8, v21

    invoke-direct/range {v4 .. v9}, Ls9/n;-><init>(Lc9/i0;Ls9/i0;Lc9/w0;II)V

    const v32, 0x461000

    move/from16 v11, v17

    move-object v4, v13

    move/from16 v13, v21

    move-object v5, v14

    move-object/from16 v14, v18

    move-object v6, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v37

    move-object/from16 v17, v2

    move-object/from16 v18, v23

    move-object/from16 v21, v0

    move-object/from16 v23, v25

    move/from16 v25, v26

    move-object/from16 v26, v27

    move/from16 v27, v35

    invoke-direct/range {v10 .. v32}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    iget-object v0, v5, Ls9/i0;->o:Lo9/f;

    move-object/from16 v2, p0

    iget-object v7, v2, Ls9/v;->s:Landroid/content/Context;

    if-eqz v0, :cond_32

    iget-object v8, v6, Lc9/i0;->j:Ljava/lang/String;

    iput-object v6, v2, Ls9/v;->p:Lc9/i0;

    iput-object v1, v2, Ls9/v;->e:Ljava/util/ArrayList;

    move-object/from16 v9, v36

    iput-object v9, v2, Ls9/v;->h:Lkotlin/jvm/internal/z;

    iput-object v4, v2, Ls9/v;->i:Lu9/c;

    iput-object v5, v2, Ls9/v;->j:Ls9/i0;

    iput-object v7, v2, Ls9/v;->k:Landroid/content/Context;

    iput-object v4, v2, Ls9/v;->l:Lu9/c;

    iput-object v4, v2, Ls9/v;->m:Lu9/c;

    const/4 v10, 0x1

    iput v10, v2, Ls9/v;->n:I

    invoke-virtual {v0, v7, v8}, Lo9/f;->a(Landroid/content/Context;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    move-object/from16 v2, v34

    if-ne v0, v2, :cond_31

    return-object v2

    :cond_31
    move-object v8, v1

    move-object v2, v4

    move-object v1, v6

    move-object v6, v2

    :goto_20
    move-object/from16 v33, v0

    check-cast v33, Lkotlinx/coroutines/flow/StateFlow;

    move-object v12, v1

    move-object v13, v4

    move-object v10, v5

    move-object v4, v6

    move-object v11, v7

    move-object v1, v8

    :goto_21
    move-object v7, v9

    move-object/from16 v0, v33

    goto :goto_22

    :cond_32
    move-object/from16 v9, v36

    move-object v2, v4

    move-object v13, v2

    move-object v10, v5

    move-object v12, v6

    move-object v11, v7

    goto :goto_21

    :goto_22
    iput-object v0, v13, Lu9/c;->B:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v0, Lr9/p;

    const/4 v13, 0x1

    move-object v8, v0

    move-object v9, v2

    invoke-direct/range {v8 .. v13}, Lr9/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v0, v2, Lu9/c;->C:Lum/a;

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v2, Lu9/c;->y:Ljava/util/List;

    iget-object v0, v7, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v2, Lu9/c;->D:Ljava/lang/String;

    return-object v4
.end method
