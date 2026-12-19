.class public final Lt9/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public A:I

.field public B:Z

.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/List;

.field public final e:Landroid/graphics/Bitmap;

.field public f:I

.field public final g:I

.field public final h:I

.field public final i:Ljava/lang/String;

.field public final j:Lum/c;

.field public final k:Ljava/lang/String;

.field public final l:Lum/c;

.field public final m:I

.field public final n:I

.field public o:I

.field public final p:I

.field public final q:Ls9/k;

.field public final r:Ls9/k;

.field public final s:Ljava/lang/String;

.field public final t:J

.field public final u:Ljava/lang/String;

.field public v:Lum/a;

.field public final w:Ljava/lang/String;

.field public x:I

.field public y:I

.field public final z:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p19

    move/from16 v5, p20

    and-int/lit8 v6, v5, 0x4

    const-string v7, ""

    if-eqz v6, :cond_0

    move-object v6, v7

    goto :goto_0

    :cond_0
    move-object/from16 v6, p3

    :goto_0
    and-int/lit8 v8, v5, 0x10

    if-eqz v8, :cond_1

    const/4 v8, 0x0

    goto :goto_1

    :cond_1
    move-object/from16 v8, p5

    :goto_1
    and-int/lit8 v10, v5, 0x20

    if-eqz v10, :cond_2

    const/4 v10, 0x1

    goto :goto_2

    :cond_2
    move/from16 v10, p6

    :goto_2
    and-int/lit8 v12, v5, 0x40

    if-eqz v12, :cond_3

    const/4 v12, -0x1

    goto :goto_3

    :cond_3
    move/from16 v12, p7

    :goto_3
    and-int/lit16 v14, v5, 0x80

    if-eqz v14, :cond_4

    const/4 v14, 0x0

    goto :goto_4

    :cond_4
    move/from16 v14, p8

    :goto_4
    and-int/lit16 v9, v5, 0x100

    if-eqz v9, :cond_5

    goto :goto_5

    :cond_5
    move-object/from16 v7, p9

    :goto_5
    and-int/lit16 v9, v5, 0x200

    if-eqz v9, :cond_6

    const/4 v9, 0x0

    goto :goto_6

    :cond_6
    move-object/from16 v9, p10

    :goto_6
    and-int/lit16 v13, v5, 0x400

    if-eqz v13, :cond_7

    const/4 v13, 0x0

    goto :goto_7

    :cond_7
    move-object/from16 v13, p11

    :goto_7
    and-int/lit16 v15, v5, 0x800

    if-eqz v15, :cond_8

    const/4 v15, 0x0

    goto :goto_8

    :cond_8
    move-object/from16 v15, p12

    :goto_8
    and-int/lit16 v11, v5, 0x1000

    if-eqz v11, :cond_9

    const/4 v11, 0x1

    goto :goto_9

    :cond_9
    move/from16 v11, p13

    :goto_9
    move/from16 p7, v11

    and-int/lit16 v11, v5, 0x2000

    if-eqz v11, :cond_a

    const/4 v11, 0x1

    goto :goto_a

    :cond_a
    move/from16 v11, p14

    :goto_a
    move/from16 p8, v11

    and-int/lit16 v11, v5, 0x4000

    const/16 v16, 0x3

    if-eqz v11, :cond_b

    move/from16 v11, v16

    goto :goto_b

    :cond_b
    move/from16 v11, p15

    :goto_b
    const v17, 0x8000

    and-int v17, v5, v17

    if-eqz v17, :cond_c

    const/16 v18, -0x1

    goto :goto_c

    :cond_c
    move/from16 v18, p16

    :goto_c
    const/high16 v17, 0x10000

    and-int v17, v5, v17

    if-eqz v17, :cond_d

    const/16 v19, 0x0

    goto :goto_d

    :cond_d
    move-object/from16 v19, p17

    :goto_d
    const/high16 v17, 0x20000

    and-int v5, v5, v17

    if-eqz v5, :cond_e

    const/16 v17, 0x0

    goto :goto_e

    :cond_e
    move-object/from16 v17, p18

    :goto_e
    const-string v5, "informantKey"

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "keyword"

    invoke-static {v2, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "title"

    invoke-static {v6, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "cardItemList"

    invoke-static {v3, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "headerActionTitle"

    invoke-static {v7, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "distinctKey"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lt9/a;->a:Ljava/lang/String;

    iput-object v2, v0, Lt9/a;->b:Ljava/lang/String;

    iput-object v6, v0, Lt9/a;->c:Ljava/lang/String;

    iput-object v3, v0, Lt9/a;->d:Ljava/util/List;

    iput-object v8, v0, Lt9/a;->e:Landroid/graphics/Bitmap;

    iput v10, v0, Lt9/a;->f:I

    iput v12, v0, Lt9/a;->g:I

    iput v14, v0, Lt9/a;->h:I

    iput-object v7, v0, Lt9/a;->i:Ljava/lang/String;

    iput-object v9, v0, Lt9/a;->j:Lum/c;

    iput-object v13, v0, Lt9/a;->k:Ljava/lang/String;

    iput-object v15, v0, Lt9/a;->l:Lum/c;

    move/from16 v1, p7

    iput v1, v0, Lt9/a;->m:I

    move/from16 v1, p8

    iput v1, v0, Lt9/a;->n:I

    iput v11, v0, Lt9/a;->o:I

    move/from16 v2, v18

    iput v2, v0, Lt9/a;->p:I

    move-object/from16 v2, v19

    iput-object v2, v0, Lt9/a;->q:Ls9/k;

    move-object/from16 v5, v17

    iput-object v5, v0, Lt9/a;->r:Ls9/k;

    iput-object v4, v0, Lt9/a;->s:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v0, Lt9/a;->t:J

    const-string v4, "Card"

    iput-object v4, v0, Lt9/a;->u:Ljava/lang/String;

    const-string v4, "isExpand"

    iput-object v4, v0, Lt9/a;->w:Ljava/lang/String;

    iget v4, v0, Lt9/a;->o:I

    invoke-virtual {v0, v4}, Lt9/a;->b(I)I

    move-result v4

    iput v4, v0, Lt9/a;->x:I

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v4

    iget v7, v0, Lt9/a;->x:I

    if-le v4, v7, :cond_f

    move v4, v7

    :cond_f
    iput v4, v0, Lt9/a;->y:I

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v4

    iput v4, v0, Lt9/a;->z:I

    const/4 v7, 0x1

    if-ne v14, v7, :cond_10

    const/4 v11, 0x4

    goto :goto_12

    :cond_10
    const/4 v8, 0x2

    if-eq v14, v8, :cond_15

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_11

    move v6, v7

    goto :goto_f

    :cond_11
    const/4 v6, 0x0

    :goto_f
    if-nez v6, :cond_15

    iget v6, v0, Lt9/a;->x:I

    if-le v4, v6, :cond_12

    move v6, v7

    goto :goto_10

    :cond_12
    const/4 v6, 0x0

    :goto_10
    if-eqz v6, :cond_13

    goto :goto_11

    :cond_13
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v1

    iget v3, v0, Lt9/a;->f:I

    if-gt v1, v3, :cond_14

    move v11, v8

    goto :goto_12

    :cond_14
    move/from16 v11, v16

    goto :goto_12

    :cond_15
    :goto_11
    move v11, v1

    :goto_12
    iput v11, v0, Lt9/a;->n:I

    const-string v1, "pref_default"

    const-string v3, "context"

    if-eqz v2, :cond_18

    iget-object v6, v2, Ls9/k;->b:Ls9/i0;

    iget-object v6, v6, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v6, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x0

    invoke-virtual {v6, v1, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v9, "expand_suggestion_apps"

    invoke-interface {v6, v9, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_16

    iget-object v2, v2, Ls9/k;->a:Lc9/w0;

    iget-object v2, v2, Lc9/w0;->a:Ljava/lang/String;

    const-string v6, "SUGGESTED_APPS"

    invoke-static {v2, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    move v11, v7

    goto :goto_13

    :cond_16
    const/4 v11, 0x0

    :goto_13
    iput-boolean v11, v0, Lt9/a;->B:Z

    if-eqz v11, :cond_17

    goto :goto_14

    :cond_17
    iget v4, v0, Lt9/a;->x:I

    :goto_14
    iput v4, v0, Lt9/a;->y:I

    :cond_18
    if-eqz v5, :cond_1a

    iget-object v2, v5, Ls9/k;->a:Lc9/w0;

    iget-object v2, v2, Lc9/w0;->a:Ljava/lang/String;

    const-string v4, "HOT_WORDS"

    invoke-static {v2, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    iget-object v2, v5, Ls9/k;->b:Ls9/i0;

    iget-object v2, v2, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "refresh_hot_words"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v15

    goto :goto_15

    :cond_19
    const/4 v3, 0x0

    move v15, v3

    :goto_15
    iput v15, v0, Lt9/a;->A:I

    :cond_1a
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lt9/a;->h:I

    return p0
.end method

.method public final b(I)I
    .locals 4

    iget-object p0, p0, Lt9/a;->d:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lu9/c;

    add-int/lit8 v0, v0, 0x1

    iget v2, v2, Lu9/c;->a:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    if-lt v1, p1, :cond_0

    :cond_2
    return v0
.end method

.method public final c()Lum/c;
    .locals 0

    iget-object p0, p0, Lt9/a;->j:Lum/c;

    return-object p0
.end method

.method public final d()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lt9/a;->e:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lt9/a;->f:I

    return p0
.end method

.method public final f()Ljava/util/List;
    .locals 2

    iget v0, p0, Lt9/a;->A:I

    iget v1, p0, Lt9/a;->y:I

    iget-object p0, p0, Lt9/a;->d:Ljava/util/List;

    invoke-interface {p0, v0, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final g()Ljava/util/List;
    .locals 3

    iget-object v0, p0, Lt9/a;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lt9/a;->A:I

    if-lt v1, v2, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lt9/a;->A:I

    sub-int/2addr v1, v2

    const/4 v2, 0x6

    if-ge v1, v2, :cond_1

    :cond_0
    const/4 v1, 0x0

    iput v1, p0, Lt9/a;->A:I

    :cond_1
    iget p0, p0, Lt9/a;->A:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, p0, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
