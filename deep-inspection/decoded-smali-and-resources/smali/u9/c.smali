.class public final Lu9/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public A:Lum/a;

.field public B:Lkotlinx/coroutines/flow/StateFlow;

.field public C:Lum/a;

.field public D:Ljava/lang/String;

.field public E:Ljava/lang/String;

.field public F:Ljava/lang/String;

.field public G:I

.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:I

.field public d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public k:Lkotlinx/coroutines/flow/StateFlow;

.field public final l:Landroid/net/Uri;

.field public final m:Lkotlinx/coroutines/flow/StateFlow;

.field public final n:Landroid/net/Uri;

.field public final o:I

.field public final p:I

.field public final q:Landroid/net/Uri;

.field public final r:Z

.field public final s:Lu9/b;

.field public final t:Ls9/h0;

.field public final u:I

.field public final v:Lum/e;

.field public w:Lum/a;

.field public x:Lum/e;

.field public y:Ljava/util/List;

.field public final z:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p22

    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    move/from16 v3, p1

    :goto_0
    and-int/lit8 v5, v2, 0x8

    if-eqz v5, :cond_1

    const/4 v5, 0x0

    goto :goto_1

    :cond_1
    move-object/from16 v5, p4

    :goto_1
    and-int/lit8 v7, v2, 0x10

    if-eqz v7, :cond_2

    const/4 v7, 0x0

    goto :goto_2

    :cond_2
    move-object/from16 v7, p5

    :goto_2
    and-int/lit8 v8, v2, 0x20

    if-eqz v8, :cond_3

    const/4 v8, 0x0

    goto :goto_3

    :cond_3
    move-object/from16 v8, p6

    :goto_3
    and-int/lit8 v9, v2, 0x40

    if-eqz v9, :cond_4

    const/4 v9, 0x0

    goto :goto_4

    :cond_4
    move-object/from16 v9, p7

    :goto_4
    and-int/lit16 v10, v2, 0x80

    if-eqz v10, :cond_5

    const/4 v10, 0x0

    goto :goto_5

    :cond_5
    move-object/from16 v10, p8

    :goto_5
    and-int/lit16 v11, v2, 0x100

    if-eqz v11, :cond_6

    const/4 v11, 0x0

    goto :goto_6

    :cond_6
    move-object/from16 v11, p9

    :goto_6
    and-int/lit16 v12, v2, 0x200

    const-string v13, ""

    if-eqz v12, :cond_7

    move-object v12, v13

    goto :goto_7

    :cond_7
    move-object/from16 v12, p10

    :goto_7
    and-int/lit16 v14, v2, 0x400

    if-eqz v14, :cond_8

    const/4 v14, 0x0

    goto :goto_8

    :cond_8
    move-object/from16 v14, p11

    :goto_8
    and-int/lit16 v15, v2, 0x800

    if-eqz v15, :cond_9

    const/4 v15, 0x0

    goto :goto_9

    :cond_9
    move-object/from16 v15, p12

    :goto_9
    and-int/lit16 v4, v2, 0x2000

    if-eqz v4, :cond_a

    const/4 v4, 0x0

    goto :goto_a

    :cond_a
    move-object/from16 v4, p13

    :goto_a
    and-int/lit16 v6, v2, 0x4000

    move-object/from16 p4, v13

    if-eqz v6, :cond_b

    const/4 v6, -0x1

    goto :goto_b

    :cond_b
    move/from16 v6, p14

    :goto_b
    const v17, 0x8000

    and-int v17, v2, v17

    if-eqz v17, :cond_c

    const/4 v13, 0x0

    goto :goto_c

    :cond_c
    move/from16 v13, p15

    :goto_c
    const/high16 v17, 0x10000

    and-int v17, v2, v17

    if-eqz v17, :cond_d

    const/16 v18, 0x0

    goto :goto_d

    :cond_d
    move-object/from16 v18, p16

    :goto_d
    const/high16 v17, 0x80000

    and-int v17, v2, v17

    if-eqz v17, :cond_e

    const/16 v19, 0x0

    goto :goto_e

    :cond_e
    move/from16 v19, p17

    :goto_e
    const/high16 v17, 0x100000

    and-int v17, v2, v17

    if-eqz v17, :cond_f

    const/16 v20, 0x0

    goto :goto_f

    :cond_f
    move-object/from16 v20, p18

    :goto_f
    const/high16 v17, 0x200000

    and-int v17, v2, v17

    if-eqz v17, :cond_10

    const/16 v21, 0x0

    goto :goto_10

    :cond_10
    move-object/from16 v21, p19

    :goto_10
    const/high16 v17, 0x400000

    and-int v17, v2, v17

    if-eqz v17, :cond_11

    const/16 v22, 0x0

    goto :goto_11

    :cond_11
    move/from16 v22, p20

    :goto_11
    const/high16 v16, 0x800000

    and-int v2, v2, v16

    if-eqz v2, :cond_12

    const/16 v16, 0x0

    goto :goto_12

    :cond_12
    move-object/from16 v16, p21

    :goto_12
    const-string v2, "informantKey"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput v3, v0, Lu9/c;->a:I

    iput-object v1, v0, Lu9/c;->b:Ljava/lang/String;

    move/from16 v1, p3

    iput v1, v0, Lu9/c;->c:I

    iput-object v5, v0, Lu9/c;->d:Ljava/lang/String;

    iput-object v7, v0, Lu9/c;->e:Ljava/lang/String;

    iput-object v8, v0, Lu9/c;->f:Ljava/lang/String;

    iput-object v9, v0, Lu9/c;->g:Ljava/lang/String;

    iput-object v10, v0, Lu9/c;->h:Ljava/lang/String;

    iput-object v11, v0, Lu9/c;->i:Ljava/lang/String;

    iput-object v12, v0, Lu9/c;->j:Ljava/lang/String;

    iput-object v14, v0, Lu9/c;->k:Lkotlinx/coroutines/flow/StateFlow;

    iput-object v15, v0, Lu9/c;->l:Landroid/net/Uri;

    const/4 v1, 0x0

    iput-object v1, v0, Lu9/c;->m:Lkotlinx/coroutines/flow/StateFlow;

    iput-object v4, v0, Lu9/c;->n:Landroid/net/Uri;

    iput v6, v0, Lu9/c;->o:I

    iput v13, v0, Lu9/c;->p:I

    move-object/from16 v1, v18

    iput-object v1, v0, Lu9/c;->q:Landroid/net/Uri;

    move/from16 v1, v19

    iput-boolean v1, v0, Lu9/c;->r:Z

    move-object/from16 v1, v20

    iput-object v1, v0, Lu9/c;->s:Lu9/b;

    move-object/from16 v1, v21

    iput-object v1, v0, Lu9/c;->t:Ls9/h0;

    move/from16 v1, v22

    iput v1, v0, Lu9/c;->u:I

    move-object/from16 v1, v16

    iput-object v1, v0, Lu9/c;->v:Lum/e;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lu9/c;->y:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lu9/c;->z:Ljava/util/ArrayList;

    move-object/from16 v1, p4

    iput-object v1, v0, Lu9/c;->D:Ljava/lang/String;

    const/4 v1, -0x1

    iput v1, v0, Lu9/c;->G:I

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lu9/c;->d:Ljava/lang/String;

    return-object p0
.end method

.method public final b()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lu9/c;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final c()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lu9/c;->f:Ljava/lang/String;

    return-object p0
.end method

.method public final d()Lum/a;
    .locals 0

    iget-object p0, p0, Lu9/c;->A:Lum/a;

    return-object p0
.end method

.method public final e(Landroid/content/Context;)Lkotlinx/coroutines/flow/StateFlow;
    .locals 12

    const/4 v0, 0x0

    iget-object v1, p0, Lu9/c;->s:Lu9/b;

    if-eqz v1, :cond_6

    check-cast v1, Ls9/i;

    const/4 v2, 0x1

    iget v3, v1, Ls9/i;->a:I

    iget-object v1, v1, Ls9/i;->b:Ls9/i0;

    packed-switch v3, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object p1, p0, Lu9/c;->k:Lkotlinx/coroutines/flow/StateFlow;

    const-string v3, " "

    if-eqz p1, :cond_0

    iget-object p0, p0, Lu9/c;->E:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "loadDrawable: reUse "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v0, p1

    goto :goto_4

    :cond_0
    iget-object p1, p0, Lu9/c;->E:Ljava/lang/String;

    if-eqz p1, :cond_2

    iget-object v4, p0, Lu9/c;->F:Ljava/lang/String;

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Ls9/h;

    invoke-direct {p1, p0, v1, v0}, Ls9/h;-><init>(Lu9/c;Ls9/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, p1, v2, v0}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lu9/c;->k:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_4

    :cond_2
    :goto_0
    iget-object p0, p0, Lu9/c;->F:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "loadDrawable: invalid "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :goto_1
    iget-object v3, p0, Lu9/c;->k:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v3, :cond_3

    move-object v0, v3

    goto :goto_4

    :cond_3
    iget-object v6, p0, Lu9/c;->l:Landroid/net/Uri;

    if-eqz v6, :cond_6

    iget-object v4, v1, Ls9/i0;->k:Lw9/d;

    iget v7, p0, Lu9/c;->o:I

    iget-object v8, p0, Lu9/c;->q:Landroid/net/Uri;

    const/4 v0, 0x0

    iget p0, p0, Lu9/c;->u:I

    if-nez p0, :cond_4

    move v9, v2

    goto :goto_2

    :cond_4
    move v9, v0

    :goto_2
    const/4 v1, 0x2

    if-ne p0, v1, :cond_5

    move v10, v2

    goto :goto_3

    :cond_5
    move v10, v0

    :goto_3
    const/16 v11, 0x8

    move-object v5, p1

    invoke-static/range {v4 .. v11}, Lw9/d;->b(Lw9/d;Landroid/content/Context;Landroid/net/Uri;ILandroid/net/Uri;ZZI)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    :cond_6
    :goto_4
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, Lu9/c;

    if-eqz v0, :cond_0

    check-cast p1, Lu9/c;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object v1, p0, Lu9/c;->b:Ljava/lang/String;

    iget-object v2, p1, Lu9/c;->b:Ljava/lang/String;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lu9/c;->d:Ljava/lang/String;

    iget-object v2, p1, Lu9/c;->d:Ljava/lang/String;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lu9/c;->e:Ljava/lang/String;

    iget-object v2, p1, Lu9/c;->e:Ljava/lang/String;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lu9/c;->f:Ljava/lang/String;

    iget-object v2, p1, Lu9/c;->f:Ljava/lang/String;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lu9/c;->g:Ljava/lang/String;

    iget-object v2, p1, Lu9/c;->g:Ljava/lang/String;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lu9/c;->h:Ljava/lang/String;

    iget-object p1, p1, Lu9/c;->h:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    move v0, p0

    :cond_1
    return v0
.end method

.method public final hashCode()I
    .locals 0

    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method
