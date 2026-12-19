.class public final Ln5/g;
.super Ln5/a;
.source "SourceFile"


# static fields
.field public static final x:[C


# instance fields
.field public final q:Ljava/io/Writer;

.field public final r:C

.field public s:[C

.field public t:I

.field public u:I

.field public final v:I

.field public w:[C


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lm5/b;->a:[C

    invoke-virtual {v0}, [C->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    sput-object v0, Ln5/g;->x:[C

    return-void
.end method

.method public constructor <init>(Lm5/c;ILjava/io/Writer;C)V
    .locals 1

    invoke-direct {p0, p1, p2}, Ln5/a;-><init>(Lm5/c;I)V

    iput-object p3, p0, Ln5/g;->q:Ljava/io/Writer;

    iget-object p2, p1, Lm5/c;->h:[C

    invoke-static {p2}, Lm5/c;->a(Ljava/lang/Object;)V

    const/4 p2, 0x1

    const/4 p3, 0x0

    iget-object v0, p1, Lm5/c;->d:Lp5/a;

    invoke-virtual {v0, p2, p3}, Lp5/a;->a(II)[C

    move-result-object p2

    iput-object p2, p1, Lm5/c;->h:[C

    iput-object p2, p0, Ln5/g;->s:[C

    array-length p1, p2

    iput p1, p0, Ln5/g;->v:I

    iput-char p4, p0, Ln5/g;->r:C

    const/16 p1, 0x22

    if-eq p4, p1, :cond_0

    invoke-static {p4}, Lm5/b;->a(I)[I

    move-result-object p1

    iput-object p1, p0, Ln5/a;->l:[I

    :cond_0
    return-void
.end method


# virtual methods
.method public final A0(Ljava/lang/String;)V
    .locals 4

    iget v0, p0, Ln5/g;->u:I

    iget v1, p0, Ln5/g;->v:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_0
    iget-object v0, p0, Ln5/g;->s:[C

    iget v2, p0, Ln5/g;->u:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Ln5/g;->u:I

    iget-char v3, p0, Ln5/g;->r:C

    aput-char v3, v0, v2

    invoke-virtual {p0, p1}, Ln5/g;->l0(Ljava/lang/String;)V

    iget p1, p0, Ln5/g;->u:I

    if-lt p1, v1, :cond_1

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_1
    iget-object p1, p0, Ln5/g;->s:[C

    iget v0, p0, Ln5/g;->u:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ln5/g;->u:I

    aput-char v3, p1, v0

    return-void
.end method

.method public final B0(Ljava/lang/String;)V
    .locals 19

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v9, 0x0

    iget-object v10, v6, Ln5/g;->q:Ljava/io/Writer;

    iget v11, v6, Ln5/g;->v:I

    if-le v0, v11, :cond_b

    invoke-virtual/range {p0 .. p0}, Ln5/g;->v0()V

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v12

    move v0, v9

    :goto_0
    add-int v1, v0, v11

    if-le v1, v12, :cond_0

    sub-int v1, v12, v0

    move v13, v1

    goto :goto_1

    :cond_0
    move v13, v11

    :goto_1
    add-int v14, v0, v13

    iget-object v1, v6, Ln5/g;->s:[C

    invoke-virtual {v7, v0, v14, v1, v9}, Ljava/lang/String;->getChars(II[CI)V

    iget v15, v6, Ln5/a;->m:I

    if-eqz v15, :cond_5

    iget-object v5, v6, Ln5/a;->l:[I

    array-length v0, v5

    add-int/lit8 v1, v15, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v4

    move v0, v9

    move v1, v0

    move v2, v1

    :goto_2
    if-ge v0, v13, :cond_9

    :cond_1
    iget-object v3, v6, Ln5/g;->s:[C

    aget-char v8, v3, v0

    if-ge v8, v4, :cond_2

    aget v2, v5, v8

    if-eqz v2, :cond_3

    goto :goto_3

    :cond_2
    if-le v8, v15, :cond_3

    const/16 v16, -0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v0, v0, 0x1

    if-lt v0, v13, :cond_1

    :goto_3
    move/from16 v16, v2

    :goto_4
    sub-int v2, v0, v1

    if-lez v2, :cond_4

    invoke-virtual {v10, v3, v1, v2}, Ljava/io/Writer;->write([CII)V

    if-lt v0, v13, :cond_4

    goto :goto_7

    :cond_4
    add-int/lit8 v17, v0, 0x1

    iget-object v1, v6, Ln5/g;->s:[C

    move-object/from16 v0, p0

    move/from16 v2, v17

    move v3, v13

    move/from16 v18, v4

    move v4, v8

    move-object v8, v5

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Ln5/g;->w0([CIICI)I

    move-result v1

    move-object v5, v8

    move/from16 v2, v16

    move/from16 v0, v17

    move/from16 v4, v18

    goto :goto_2

    :cond_5
    iget-object v8, v6, Ln5/a;->l:[I

    array-length v15, v8

    move v0, v9

    move v1, v0

    :goto_5
    if-ge v0, v13, :cond_9

    :cond_6
    iget-object v2, v6, Ln5/g;->s:[C

    aget-char v4, v2, v0

    if-ge v4, v15, :cond_7

    aget v3, v8, v4

    if-eqz v3, :cond_7

    goto :goto_6

    :cond_7
    add-int/lit8 v0, v0, 0x1

    if-lt v0, v13, :cond_6

    :goto_6
    sub-int v3, v0, v1

    if-lez v3, :cond_8

    invoke-virtual {v10, v2, v1, v3}, Ljava/io/Writer;->write([CII)V

    if-lt v0, v13, :cond_8

    goto :goto_7

    :cond_8
    add-int/lit8 v16, v0, 0x1

    iget-object v1, v6, Ln5/g;->s:[C

    aget v5, v8, v4

    move-object/from16 v0, p0

    move/from16 v2, v16

    move v3, v13

    invoke-virtual/range {v0 .. v5}, Ln5/g;->w0([CIICI)I

    move-result v1

    move/from16 v0, v16

    goto :goto_5

    :cond_9
    :goto_7
    if-lt v14, v12, :cond_a

    return-void

    :cond_a
    move v0, v14

    goto/16 :goto_0

    :cond_b
    iget v1, v6, Ln5/g;->u:I

    add-int/2addr v1, v0

    if-le v1, v11, :cond_c

    invoke-virtual/range {p0 .. p0}, Ln5/g;->v0()V

    :cond_c
    iget-object v1, v6, Ln5/g;->s:[C

    iget v2, v6, Ln5/g;->u:I

    invoke-virtual {v7, v9, v0, v1, v2}, Ljava/lang/String;->getChars(II[CI)V

    iget v1, v6, Ln5/a;->m:I

    if-eqz v1, :cond_11

    iget v2, v6, Ln5/g;->u:I

    add-int/2addr v2, v0

    iget-object v0, v6, Ln5/a;->l:[I

    array-length v3, v0

    add-int/lit8 v4, v1, 0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    :goto_8
    iget v4, v6, Ln5/g;->u:I

    if-ge v4, v2, :cond_15

    :cond_d
    iget-object v4, v6, Ln5/g;->s:[C

    iget v5, v6, Ln5/g;->u:I

    aget-char v7, v4, v5

    if-ge v7, v3, :cond_e

    aget v8, v0, v7

    if-eqz v8, :cond_10

    goto :goto_9

    :cond_e
    if-le v7, v1, :cond_10

    const/4 v8, -0x1

    :goto_9
    iget v9, v6, Ln5/g;->t:I

    sub-int/2addr v5, v9

    if-lez v5, :cond_f

    invoke-virtual {v10, v4, v9, v5}, Ljava/io/Writer;->write([CII)V

    :cond_f
    iget v4, v6, Ln5/g;->u:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v6, Ln5/g;->u:I

    invoke-virtual {v6, v7, v8}, Ln5/g;->x0(CI)V

    goto :goto_8

    :cond_10
    add-int/lit8 v5, v5, 0x1

    iput v5, v6, Ln5/g;->u:I

    if-lt v5, v2, :cond_d

    goto :goto_b

    :cond_11
    iget v1, v6, Ln5/g;->u:I

    add-int/2addr v1, v0

    iget-object v0, v6, Ln5/a;->l:[I

    array-length v2, v0

    :goto_a
    iget v3, v6, Ln5/g;->u:I

    if-ge v3, v1, :cond_15

    :cond_12
    iget-object v3, v6, Ln5/g;->s:[C

    iget v4, v6, Ln5/g;->u:I

    aget-char v5, v3, v4

    if-ge v5, v2, :cond_14

    aget v5, v0, v5

    if-eqz v5, :cond_14

    iget v5, v6, Ln5/g;->t:I

    sub-int/2addr v4, v5

    if-lez v4, :cond_13

    invoke-virtual {v10, v3, v5, v4}, Ljava/io/Writer;->write([CII)V

    :cond_13
    iget-object v3, v6, Ln5/g;->s:[C

    iget v4, v6, Ln5/g;->u:I

    add-int/lit8 v5, v4, 0x1

    iput v5, v6, Ln5/g;->u:I

    aget-char v3, v3, v4

    aget v4, v0, v3

    invoke-virtual {v6, v3, v4}, Ln5/g;->x0(CI)V

    goto :goto_a

    :cond_14
    add-int/lit8 v4, v4, 0x1

    iput v4, v6, Ln5/g;->u:I

    if-lt v4, v1, :cond_12

    :cond_15
    :goto_b
    return-void
.end method

.method public final U(Z)V
    .locals 3

    const-string v0, "write a boolean value"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    iget v0, p0, Ln5/g;->u:I

    add-int/lit8 v0, v0, 0x5

    iget v1, p0, Ln5/g;->v:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_0
    iget v0, p0, Ln5/g;->u:I

    iget-object v1, p0, Ln5/g;->s:[C

    const/16 v2, 0x65

    if-eqz p1, :cond_1

    const/16 p1, 0x74

    aput-char p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    const/16 p1, 0x72

    aput-char p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    const/16 p1, 0x75

    aput-char p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    aput-char v2, v1, v0

    goto :goto_0

    :cond_1
    const/16 p1, 0x66

    aput-char p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    const/16 p1, 0x61

    aput-char p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    const/16 p1, 0x6c

    aput-char p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    const/16 p1, 0x73

    aput-char p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    aput-char v2, v1, v0

    :goto_0
    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ln5/g;->u:I

    return-void
.end method

.method public final Y()V
    .locals 4

    iget-object v0, p0, Lk5/a;->j:Ln5/c;

    invoke-virtual {v0}, Lj5/k;->b()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lj5/e;->e:Lj5/m;

    const/16 v1, 0x5d

    if-eqz v0, :cond_1

    iget-object v0, p0, Lk5/a;->j:Ln5/c;

    iget v0, v0, Lj5/k;->b:I

    add-int/lit8 v0, v0, 0x1

    const/16 v2, 0x20

    if-lez v0, :cond_0

    invoke-virtual {p0, v2}, Ln5/g;->j0(C)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v2}, Ln5/g;->j0(C)V

    :goto_0
    invoke-virtual {p0, v1}, Ln5/g;->j0(C)V

    goto :goto_1

    :cond_1
    iget v0, p0, Ln5/g;->u:I

    iget v2, p0, Ln5/g;->v:I

    if-lt v0, v2, :cond_2

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_2
    iget-object v0, p0, Ln5/g;->s:[C

    iget v2, p0, Ln5/g;->u:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Ln5/g;->u:I

    aput-char v1, v0, v2

    :goto_1
    iget-object v0, p0, Lk5/a;->j:Ln5/c;

    iget-object v0, v0, Ln5/c;->c:Ln5/c;

    iput-object v0, p0, Lk5/a;->j:Ln5/c;

    return-void

    :cond_3
    iget-object p0, p0, Lk5/a;->j:Ln5/c;

    invoke-virtual {p0}, Lj5/k;->e()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Current context not Array but "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lj5/e;->N(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final Z()V
    .locals 3

    iget-object v0, p0, Lk5/a;->j:Ln5/c;

    invoke-virtual {v0}, Lj5/k;->c()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lj5/e;->e:Lj5/m;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lk5/a;->j:Ln5/c;

    iget v1, v1, Lj5/k;->b:I

    add-int/lit8 v1, v1, 0x1

    check-cast v0, Lp5/e;

    invoke-virtual {v0, p0, v1}, Lp5/e;->a(Lj5/e;I)V

    goto :goto_0

    :cond_0
    iget v0, p0, Ln5/g;->u:I

    iget v1, p0, Ln5/g;->v:I

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_1
    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ln5/g;->u:I

    const/16 v2, 0x7d

    aput-char v2, v0, v1

    :goto_0
    iget-object v0, p0, Lk5/a;->j:Ln5/c;

    iget-object v0, v0, Ln5/c;->c:Ln5/c;

    iput-object v0, p0, Lk5/a;->j:Ln5/c;

    return-void

    :cond_2
    iget-object p0, p0, Lk5/a;->j:Ln5/c;

    invoke-virtual {p0}, Lj5/k;->e()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Current context not Object but "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lj5/e;->N(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final a0(Ljava/lang/String;)V
    .locals 7

    iget-object v0, p0, Lk5/a;->j:Ln5/c;

    invoke-virtual {v0, p1}, Ln5/c;->f(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_a

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lj5/e;->e:Lj5/m;

    const/16 v3, 0x2c

    iget-boolean v4, p0, Ln5/a;->o:Z

    iget-char v5, p0, Ln5/g;->r:C

    iget v6, p0, Ln5/g;->v:I

    if-eqz v2, :cond_5

    if-eqz v0, :cond_1

    check-cast v2, Lp5/e;

    iget-object v0, v2, Lp5/e;->k:Lkotlin/jvm/internal/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, v3}, Ln5/g;->j0(C)V

    iget-object v0, v2, Lp5/e;->e:Lp5/d;

    iget v1, v2, Lp5/e;->j:I

    invoke-virtual {v0, p0, v1}, Lp5/d;->a(Lj5/e;I)V

    goto :goto_1

    :cond_1
    check-cast v2, Lp5/e;

    iget-object v0, v2, Lp5/e;->e:Lp5/d;

    iget v1, v2, Lp5/e;->j:I

    invoke-virtual {v0, p0, v1}, Lp5/d;->a(Lj5/e;I)V

    :goto_1
    if-eqz v4, :cond_2

    invoke-virtual {p0, p1}, Ln5/g;->B0(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    iget v0, p0, Ln5/g;->u:I

    if-lt v0, v6, :cond_3

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_3
    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ln5/g;->u:I

    aput-char v5, v0, v1

    invoke-virtual {p0, p1}, Ln5/g;->B0(Ljava/lang/String;)V

    iget p1, p0, Ln5/g;->u:I

    if-lt p1, v6, :cond_4

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_4
    iget-object p1, p0, Ln5/g;->s:[C

    iget v0, p0, Ln5/g;->u:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ln5/g;->u:I

    aput-char v5, p1, v0

    goto :goto_2

    :cond_5
    iget v2, p0, Ln5/g;->u:I

    add-int/2addr v2, v1

    if-lt v2, v6, :cond_6

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_6
    if-eqz v0, :cond_7

    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ln5/g;->u:I

    aput-char v3, v0, v1

    :cond_7
    if-eqz v4, :cond_8

    invoke-virtual {p0, p1}, Ln5/g;->B0(Ljava/lang/String;)V

    goto :goto_2

    :cond_8
    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ln5/g;->u:I

    aput-char v5, v0, v1

    invoke-virtual {p0, p1}, Ln5/g;->B0(Ljava/lang/String;)V

    iget p1, p0, Ln5/g;->u:I

    if-lt p1, v6, :cond_9

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_9
    iget-object p1, p0, Ln5/g;->s:[C

    iget v0, p0, Ln5/g;->u:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ln5/g;->u:I

    aput-char v5, p1, v0

    :goto_2
    return-void

    :cond_a
    const-string p0, "Can not write a field name, expecting a value"

    invoke-static {p0}, Lj5/e;->N(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final b0()V
    .locals 1

    const-string v0, "write a null"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    invoke-virtual {p0}, Ln5/g;->z0()V

    return-void
.end method

.method public final c0(D)V
    .locals 1

    iget-boolean v0, p0, Lk5/a;->i:Z

    if-nez v0, :cond_3

    sget-object v0, Lm5/h;->a:Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1, p2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_2

    sget-object v0, Lj5/d;->m:Lj5/d;

    invoke-virtual {p0, v0}, Lk5/a;->r0(Lj5/d;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const-string v0, "write a number"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ln5/g;->l0(Ljava/lang/String;)V

    return-void

    :cond_3
    :goto_2
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ln5/g;->p0(Ljava/lang/String;)V

    return-void
.end method

.method public final close()V
    .locals 4

    iget-object v0, p0, Ln5/g;->s:[C

    if-eqz v0, :cond_1

    sget-object v0, Lj5/d;->j:Lj5/d;

    invoke-virtual {p0, v0}, Lk5/a;->r0(Lj5/d;)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    iget-object v0, p0, Lk5/a;->j:Ln5/c;

    invoke-virtual {v0}, Lj5/k;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ln5/g;->Y()V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lj5/k;->c()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ln5/g;->Z()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ln5/g;->v0()V

    const/4 v0, 0x0

    iput v0, p0, Ln5/g;->t:I

    iput v0, p0, Ln5/g;->u:I

    iget-object v0, p0, Ln5/a;->k:Lm5/c;

    iget-object v1, p0, Ln5/g;->q:Ljava/io/Writer;

    if-eqz v1, :cond_4

    iget-boolean v2, v0, Lm5/c;->c:Z

    if-nez v2, :cond_3

    sget-object v2, Lj5/d;->i:Lj5/d;

    invoke-virtual {p0, v2}, Lk5/a;->r0(Lj5/d;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    sget-object v2, Lj5/d;->k:Lj5/d;

    invoke-virtual {p0, v2}, Lk5/a;->r0(Lj5/d;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Ljava/io/Writer;->flush()V

    goto :goto_2

    :cond_3
    :goto_1
    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    :cond_4
    :goto_2
    iget-object v1, p0, Ln5/g;->s:[C

    if-eqz v1, :cond_7

    const/4 v2, 0x0

    iput-object v2, p0, Ln5/g;->s:[C

    iget-object p0, v0, Lm5/c;->h:[C

    if-eq v1, p0, :cond_6

    array-length v3, v1

    array-length p0, p0

    if-lt v3, p0, :cond_5

    goto :goto_3

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Trying to release buffer smaller than original"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_3
    iput-object v2, v0, Lm5/c;->h:[C

    iget-object p0, v0, Lm5/c;->d:Lp5/a;

    iget-object p0, p0, Lp5/a;->b:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/4 v0, 0x1

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    :cond_7
    return-void
.end method

.method public final d0(F)V
    .locals 1

    iget-boolean v0, p0, Lk5/a;->i:Z

    if-nez v0, :cond_3

    sget-object v0, Lm5/h;->a:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_2

    sget-object v0, Lj5/d;->m:Lj5/d;

    invoke-virtual {p0, v0}, Lk5/a;->r0(Lj5/d;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const-string v0, "write a number"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ln5/g;->l0(Ljava/lang/String;)V

    return-void

    :cond_3
    :goto_2
    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ln5/g;->p0(Ljava/lang/String;)V

    return-void
.end method

.method public final e0(I)V
    .locals 4

    const-string v0, "write a number"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    iget-boolean v0, p0, Lk5/a;->i:Z

    iget v1, p0, Ln5/g;->v:I

    if-eqz v0, :cond_1

    iget v0, p0, Ln5/g;->u:I

    add-int/lit8 v0, v0, 0xd

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_0
    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ln5/g;->u:I

    iget-char v3, p0, Ln5/g;->r:C

    aput-char v3, v0, v1

    invoke-static {v0, p1, v2}, Lm5/h;->h([CII)I

    move-result p1

    iget-object v0, p0, Ln5/g;->s:[C

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Ln5/g;->u:I

    aput-char v3, v0, p1

    return-void

    :cond_1
    iget v0, p0, Ln5/g;->u:I

    add-int/lit8 v0, v0, 0xb

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_2
    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    invoke-static {v0, p1, v1}, Lm5/h;->h([CII)I

    move-result p1

    iput p1, p0, Ln5/g;->u:I

    return-void
.end method

.method public final f0(J)V
    .locals 4

    const-string v0, "write a number"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    iget-boolean v0, p0, Lk5/a;->i:Z

    iget v1, p0, Ln5/g;->v:I

    if-eqz v0, :cond_1

    iget v0, p0, Ln5/g;->u:I

    add-int/lit8 v0, v0, 0x17

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_0
    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ln5/g;->u:I

    iget-char v3, p0, Ln5/g;->r:C

    aput-char v3, v0, v1

    invoke-static {p1, p2, v0, v2}, Lm5/h;->j(J[CI)I

    move-result p1

    iget-object p2, p0, Ln5/g;->s:[C

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, Ln5/g;->u:I

    aput-char v3, p2, p1

    return-void

    :cond_1
    iget v0, p0, Ln5/g;->u:I

    add-int/lit8 v0, v0, 0x15

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_2
    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    invoke-static {p1, p2, v0, v1}, Lm5/h;->j(J[CI)I

    move-result p1

    iput p1, p0, Ln5/g;->u:I

    return-void
.end method

.method public final flush()V
    .locals 2

    invoke-virtual {p0}, Ln5/g;->v0()V

    iget-object v0, p0, Ln5/g;->q:Ljava/io/Writer;

    if-eqz v0, :cond_0

    sget-object v1, Lj5/d;->k:Lj5/d;

    invoke-virtual {p0, v1}, Lk5/a;->r0(Lj5/d;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Ljava/io/Writer;->flush()V

    :cond_0
    return-void
.end method

.method public final g0(Ljava/lang/String;)V
    .locals 1

    const-string v0, "write a number"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    iget-boolean v0, p0, Lk5/a;->i:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Ln5/g;->A0(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Ln5/g;->l0(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final h0(Ljava/math/BigDecimal;)V
    .locals 1

    const-string v0, "write a number"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Ln5/g;->z0()V

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lk5/a;->i:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lk5/a;->q0(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ln5/g;->A0(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Lk5/a;->q0(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ln5/g;->l0(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final i0(Ljava/math/BigInteger;)V
    .locals 1

    const-string v0, "write a number"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Ln5/g;->z0()V

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lk5/a;->i:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ln5/g;->A0(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ln5/g;->l0(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final j0(C)V
    .locals 3

    iget v0, p0, Ln5/g;->u:I

    iget v1, p0, Ln5/g;->v:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_0
    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ln5/g;->u:I

    aput-char p1, v0, v1

    return-void
.end method

.method public final k0(Lj5/n;)V
    .locals 4

    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    check-cast p1, Lm5/i;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 p1, v1, 0x1

    array-length v2, v0

    const-string v3, " "

    if-le p1, v2, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v3, p1, v2, v0, v1}, Ljava/lang/String;->getChars(II[CI)V

    move p1, v2

    :goto_0
    if-gez p1, :cond_1

    invoke-virtual {p0, v3}, Ln5/g;->l0(Ljava/lang/String;)V

    return-void

    :cond_1
    iget v0, p0, Ln5/g;->u:I

    add-int/2addr v0, p1

    iput v0, p0, Ln5/g;->u:I

    return-void
.end method

.method public final l0(Ljava/lang/String;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Ln5/g;->u:I

    iget v2, p0, Ln5/g;->v:I

    sub-int v1, v2, v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Ln5/g;->v0()V

    iget v1, p0, Ln5/g;->u:I

    sub-int v1, v2, v1

    :cond_0
    const/4 v3, 0x0

    if-lt v1, v0, :cond_1

    iget-object v1, p0, Ln5/g;->s:[C

    iget v2, p0, Ln5/g;->u:I

    invoke-virtual {p1, v3, v0, v1, v2}, Ljava/lang/String;->getChars(II[CI)V

    iget p1, p0, Ln5/g;->u:I

    add-int/2addr p1, v0

    iput p1, p0, Ln5/g;->u:I

    goto :goto_1

    :cond_1
    iget v0, p0, Ln5/g;->u:I

    sub-int v1, v2, v0

    iget-object v4, p0, Ln5/g;->s:[C

    invoke-virtual {p1, v3, v1, v4, v0}, Ljava/lang/String;->getChars(II[CI)V

    iget v0, p0, Ln5/g;->u:I

    add-int/2addr v0, v1

    iput v0, p0, Ln5/g;->u:I

    invoke-virtual {p0}, Ln5/g;->v0()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    :goto_0
    if-le v0, v2, :cond_2

    add-int v4, v1, v2

    iget-object v5, p0, Ln5/g;->s:[C

    invoke-virtual {p1, v1, v4, v5, v3}, Ljava/lang/String;->getChars(II[CI)V

    iput v3, p0, Ln5/g;->t:I

    iput v2, p0, Ln5/g;->u:I

    invoke-virtual {p0}, Ln5/g;->v0()V

    sub-int/2addr v0, v2

    move v1, v4

    goto :goto_0

    :cond_2
    add-int v2, v1, v0

    iget-object v4, p0, Ln5/g;->s:[C

    invoke-virtual {p1, v1, v2, v4, v3}, Ljava/lang/String;->getChars(II[CI)V

    iput v3, p0, Ln5/g;->t:I

    iput v0, p0, Ln5/g;->u:I

    :goto_1
    return-void
.end method

.method public final m0([CI)V
    .locals 3

    const/16 v0, 0x20

    const/4 v1, 0x0

    if-ge p2, v0, :cond_1

    iget v0, p0, Ln5/g;->v:I

    iget v2, p0, Ln5/g;->u:I

    sub-int/2addr v0, v2

    if-le p2, v0, :cond_0

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_0
    iget-object v0, p0, Ln5/g;->s:[C

    iget v2, p0, Ln5/g;->u:I

    invoke-static {p1, v1, v0, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Ln5/g;->u:I

    add-int/2addr p1, p2

    iput p1, p0, Ln5/g;->u:I

    return-void

    :cond_1
    invoke-virtual {p0}, Ln5/g;->v0()V

    iget-object p0, p0, Ln5/g;->q:Ljava/io/Writer;

    invoke-virtual {p0, p1, v1, p2}, Ljava/io/Writer;->write([CII)V

    return-void
.end method

.method public final n0()V
    .locals 5

    const-string v0, "start an array"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    iget-object v0, p0, Lk5/a;->j:Ln5/c;

    iget-object v1, v0, Ln5/c;->e:Ln5/c;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    new-instance v1, Ln5/c;

    iget-object v4, v0, Ln5/c;->d:Lw8/h0;

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Lw8/h0;

    iget-object v4, v4, Lw8/h0;->a:Ljava/lang/Object;

    invoke-direct {v3, v4}, Lw8/h0;-><init>(Ljava/lang/Object;)V

    :goto_0
    invoke-direct {v1, v2, v0, v3}, Ln5/c;-><init>(ILn5/c;Lw8/h0;)V

    iput-object v1, v0, Ln5/c;->e:Ln5/c;

    goto :goto_1

    :cond_1
    iput v2, v1, Lj5/k;->a:I

    const/4 v0, -0x1

    iput v0, v1, Lj5/k;->b:I

    iput-object v3, v1, Ln5/c;->f:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, v1, Ln5/c;->g:Z

    iget-object v0, v1, Ln5/c;->d:Lw8/h0;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lw8/h0;->A()V

    :cond_2
    :goto_1
    iput-object v1, p0, Lk5/a;->j:Ln5/c;

    iget-object v0, p0, Lj5/e;->e:Lj5/m;

    const/16 v1, 0x5b

    if-eqz v0, :cond_3

    invoke-virtual {p0, v1}, Ln5/g;->j0(C)V

    goto :goto_2

    :cond_3
    iget v0, p0, Ln5/g;->u:I

    iget v2, p0, Ln5/g;->v:I

    if-lt v0, v2, :cond_4

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_4
    iget-object v0, p0, Ln5/g;->s:[C

    iget v2, p0, Ln5/g;->u:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Ln5/g;->u:I

    aput-char v1, v0, v2

    :goto_2
    return-void
.end method

.method public final o0()V
    .locals 5

    const-string v0, "start an object"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    iget-object v0, p0, Lk5/a;->j:Ln5/c;

    iget-object v1, v0, Ln5/c;->e:Ln5/c;

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-nez v1, :cond_1

    new-instance v1, Ln5/c;

    iget-object v4, v0, Ln5/c;->d:Lw8/h0;

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Lw8/h0;

    iget-object v4, v4, Lw8/h0;->a:Ljava/lang/Object;

    invoke-direct {v2, v4}, Lw8/h0;-><init>(Ljava/lang/Object;)V

    :goto_0
    invoke-direct {v1, v3, v0, v2}, Ln5/c;-><init>(ILn5/c;Lw8/h0;)V

    iput-object v1, v0, Ln5/c;->e:Ln5/c;

    goto :goto_1

    :cond_1
    iput v3, v1, Lj5/k;->a:I

    const/4 v0, -0x1

    iput v0, v1, Lj5/k;->b:I

    iput-object v2, v1, Ln5/c;->f:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, v1, Ln5/c;->g:Z

    iget-object v0, v1, Ln5/c;->d:Lw8/h0;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lw8/h0;->A()V

    :cond_2
    :goto_1
    iput-object v1, p0, Lk5/a;->j:Ln5/c;

    iget-object v0, p0, Lj5/e;->e:Lj5/m;

    const/16 v1, 0x7b

    if-eqz v0, :cond_3

    check-cast v0, Lp5/e;

    invoke-virtual {p0, v1}, Ln5/g;->j0(C)V

    iget-object p0, v0, Lp5/e;->e:Lp5/d;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p0, v0, Lp5/e;->j:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v0, Lp5/e;->j:I

    goto :goto_2

    :cond_3
    iget v0, p0, Ln5/g;->u:I

    iget v2, p0, Ln5/g;->v:I

    if-lt v0, v2, :cond_4

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_4
    iget-object v0, p0, Ln5/g;->s:[C

    iget v2, p0, Ln5/g;->u:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Ln5/g;->u:I

    aput-char v1, v0, v2

    :goto_2
    return-void
.end method

.method public final p0(Ljava/lang/String;)V
    .locals 4

    const-string v0, "write a string"

    invoke-virtual {p0, v0}, Ln5/g;->y0(Ljava/lang/String;)V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Ln5/g;->z0()V

    return-void

    :cond_0
    iget v0, p0, Ln5/g;->u:I

    iget v1, p0, Ln5/g;->v:I

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_1
    iget-object v0, p0, Ln5/g;->s:[C

    iget v2, p0, Ln5/g;->u:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Ln5/g;->u:I

    iget-char v3, p0, Ln5/g;->r:C

    aput-char v3, v0, v2

    invoke-virtual {p0, p1}, Ln5/g;->B0(Ljava/lang/String;)V

    iget p1, p0, Ln5/g;->u:I

    if-lt p1, v1, :cond_2

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_2
    iget-object p1, p0, Ln5/g;->s:[C

    iget v0, p0, Ln5/g;->u:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ln5/g;->u:I

    aput-char v3, p1, v0

    return-void
.end method

.method public final u0()[C
    .locals 5

    const/16 v0, 0xe

    new-array v0, v0, [C

    const/4 v1, 0x0

    const/16 v2, 0x5c

    aput-char v2, v0, v1

    const/4 v1, 0x2

    aput-char v2, v0, v1

    const/4 v1, 0x3

    const/16 v3, 0x75

    aput-char v3, v0, v1

    const/4 v1, 0x4

    const/16 v4, 0x30

    aput-char v4, v0, v1

    const/4 v1, 0x5

    aput-char v4, v0, v1

    const/16 v1, 0x8

    aput-char v2, v0, v1

    const/16 v1, 0x9

    aput-char v3, v0, v1

    iput-object v0, p0, Ln5/g;->w:[C

    return-object v0
.end method

.method public final v0()V
    .locals 3

    iget v0, p0, Ln5/g;->u:I

    iget v1, p0, Ln5/g;->t:I

    sub-int/2addr v0, v1

    if-lez v0, :cond_0

    const/4 v2, 0x0

    iput v2, p0, Ln5/g;->t:I

    iput v2, p0, Ln5/g;->u:I

    iget-object v2, p0, Ln5/g;->q:Ljava/io/Writer;

    iget-object p0, p0, Ln5/g;->s:[C

    invoke-virtual {v2, p0, v1, v0}, Ljava/io/Writer;->write([CII)V

    :cond_0
    return-void
.end method

.method public final w0([CIICI)I
    .locals 5

    const/16 v0, 0x5c

    const/4 v1, 0x2

    iget-object v2, p0, Ln5/g;->q:Ljava/io/Writer;

    if-ltz p5, :cond_2

    const/4 p4, 0x1

    if-le p2, p4, :cond_0

    if-ge p2, p3, :cond_0

    add-int/lit8 p2, p2, -0x2

    aput-char v0, p1, p2

    add-int/lit8 p0, p2, 0x1

    int-to-char p3, p5

    aput-char p3, p1, p0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Ln5/g;->w:[C

    if-nez p1, :cond_1

    invoke-virtual {p0}, Ln5/g;->u0()[C

    move-result-object p1

    :cond_1
    int-to-char p0, p5

    aput-char p0, p1, p4

    const/4 p0, 0x0

    invoke-virtual {v2, p1, p0, v1}, Ljava/io/Writer;->write([CII)V

    :goto_0
    return p2

    :cond_2
    const/4 v3, -0x2

    if-eq p5, v3, :cond_7

    const/16 p5, 0xff

    const/4 v3, 0x5

    sget-object v4, Ln5/g;->x:[C

    if-le p2, v3, :cond_4

    if-ge p2, p3, :cond_4

    add-int/lit8 p2, p2, -0x6

    add-int/lit8 p0, p2, 0x1

    aput-char v0, p1, p2

    add-int/lit8 p2, p0, 0x1

    const/16 p3, 0x75

    aput-char p3, p1, p0

    if-le p4, p5, :cond_3

    shr-int/lit8 p0, p4, 0x8

    and-int/2addr p0, p5

    add-int/lit8 p3, p2, 0x1

    shr-int/lit8 p5, p0, 0x4

    aget-char p5, v4, p5

    aput-char p5, p1, p2

    add-int/lit8 p2, p3, 0x1

    and-int/lit8 p0, p0, 0xf

    aget-char p0, v4, p0

    aput-char p0, p1, p3

    and-int/lit16 p0, p4, 0xff

    int-to-char p4, p0

    goto :goto_1

    :cond_3
    add-int/lit8 p0, p2, 0x1

    const/16 p3, 0x30

    aput-char p3, p1, p2

    add-int/lit8 p2, p0, 0x1

    aput-char p3, p1, p0

    :goto_1
    add-int/lit8 p0, p2, 0x1

    shr-int/lit8 p3, p4, 0x4

    aget-char p3, v4, p3

    aput-char p3, p1, p2

    and-int/lit8 p2, p4, 0xf

    aget-char p2, v4, p2

    aput-char p2, p1, p0

    add-int/lit8 p2, p0, -0x5

    goto :goto_2

    :cond_4
    iget-object p1, p0, Ln5/g;->w:[C

    if-nez p1, :cond_5

    invoke-virtual {p0}, Ln5/g;->u0()[C

    move-result-object p1

    :cond_5
    iget p3, p0, Ln5/g;->u:I

    iput p3, p0, Ln5/g;->t:I

    const/4 p0, 0x6

    if-le p4, p5, :cond_6

    shr-int/lit8 p3, p4, 0x8

    and-int/2addr p3, p5

    and-int/2addr p4, p5

    shr-int/lit8 p5, p3, 0x4

    aget-char p5, v4, p5

    const/16 v0, 0xa

    aput-char p5, p1, v0

    and-int/lit8 p3, p3, 0xf

    aget-char p3, v4, p3

    const/16 p5, 0xb

    aput-char p3, p1, p5

    shr-int/lit8 p3, p4, 0x4

    aget-char p3, v4, p3

    const/16 p5, 0xc

    aput-char p3, p1, p5

    and-int/lit8 p3, p4, 0xf

    aget-char p3, v4, p3

    const/16 p4, 0xd

    aput-char p3, p1, p4

    const/16 p3, 0x8

    invoke-virtual {v2, p1, p3, p0}, Ljava/io/Writer;->write([CII)V

    goto :goto_2

    :cond_6
    shr-int/lit8 p3, p4, 0x4

    aget-char p3, v4, p3

    aput-char p3, p1, p0

    and-int/lit8 p3, p4, 0xf

    aget-char p3, v4, p3

    const/4 p4, 0x7

    aput-char p3, p1, p4

    invoke-virtual {v2, p1, v1, p0}, Ljava/io/Writer;->write([CII)V

    :goto_2
    return p2

    :cond_7
    const/4 p0, 0x0

    throw p0
.end method

.method public final x0(CI)V
    .locals 7

    const/16 v0, 0x5c

    iget-object v1, p0, Ln5/g;->q:Ljava/io/Writer;

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ltz p2, :cond_2

    iget p1, p0, Ln5/g;->u:I

    if-lt p1, v2, :cond_0

    sub-int/2addr p1, v2

    iput p1, p0, Ln5/g;->t:I

    iget-object p0, p0, Ln5/g;->s:[C

    add-int/lit8 v1, p1, 0x1

    aput-char v0, p0, p1

    int-to-char p1, p2

    aput-char p1, p0, v1

    return-void

    :cond_0
    iget-object p1, p0, Ln5/g;->w:[C

    if-nez p1, :cond_1

    invoke-virtual {p0}, Ln5/g;->u0()[C

    move-result-object p1

    :cond_1
    iget v0, p0, Ln5/g;->u:I

    iput v0, p0, Ln5/g;->t:I

    int-to-char p0, p2

    aput-char p0, p1, v3

    const/4 p0, 0x0

    invoke-virtual {v1, p1, p0, v2}, Ljava/io/Writer;->write([CII)V

    return-void

    :cond_2
    const/4 v4, -0x2

    if-eq p2, v4, :cond_7

    iget p2, p0, Ln5/g;->u:I

    const/16 v4, 0xff

    sget-object v5, Ln5/g;->x:[C

    const/4 v6, 0x6

    if-lt p2, v6, :cond_4

    iget-object v1, p0, Ln5/g;->s:[C

    sub-int/2addr p2, v6

    iput p2, p0, Ln5/g;->t:I

    aput-char v0, v1, p2

    add-int/2addr p2, v3

    const/16 p0, 0x75

    aput-char p0, v1, p2

    if-le p1, v4, :cond_3

    shr-int/lit8 p0, p1, 0x8

    and-int/2addr p0, v4

    add-int/2addr p2, v3

    shr-int/lit8 v0, p0, 0x4

    aget-char v0, v5, v0

    aput-char v0, v1, p2

    add-int/2addr p2, v3

    and-int/lit8 p0, p0, 0xf

    aget-char p0, v5, p0

    aput-char p0, v1, p2

    and-int/lit16 p0, p1, 0xff

    int-to-char p1, p0

    goto :goto_0

    :cond_3
    add-int/2addr p2, v3

    const/16 p0, 0x30

    aput-char p0, v1, p2

    add-int/2addr p2, v3

    aput-char p0, v1, p2

    :goto_0
    add-int/2addr p2, v3

    shr-int/lit8 p0, p1, 0x4

    aget-char p0, v5, p0

    aput-char p0, v1, p2

    add-int/2addr p2, v3

    and-int/lit8 p0, p1, 0xf

    aget-char p0, v5, p0

    aput-char p0, v1, p2

    return-void

    :cond_4
    iget-object p2, p0, Ln5/g;->w:[C

    if-nez p2, :cond_5

    invoke-virtual {p0}, Ln5/g;->u0()[C

    move-result-object p2

    :cond_5
    iget v0, p0, Ln5/g;->u:I

    iput v0, p0, Ln5/g;->t:I

    if-le p1, v4, :cond_6

    shr-int/lit8 p0, p1, 0x8

    and-int/2addr p0, v4

    and-int/2addr p1, v4

    shr-int/lit8 v0, p0, 0x4

    aget-char v0, v5, v0

    const/16 v2, 0xa

    aput-char v0, p2, v2

    and-int/lit8 p0, p0, 0xf

    aget-char p0, v5, p0

    const/16 v0, 0xb

    aput-char p0, p2, v0

    shr-int/lit8 p0, p1, 0x4

    aget-char p0, v5, p0

    const/16 v0, 0xc

    aput-char p0, p2, v0

    and-int/lit8 p0, p1, 0xf

    aget-char p0, v5, p0

    const/16 p1, 0xd

    aput-char p0, p2, p1

    const/16 p0, 0x8

    invoke-virtual {v1, p2, p0, v6}, Ljava/io/Writer;->write([CII)V

    goto :goto_1

    :cond_6
    shr-int/lit8 p0, p1, 0x4

    aget-char p0, v5, p0

    aput-char p0, p2, v6

    and-int/lit8 p0, p1, 0xf

    aget-char p0, v5, p0

    const/4 p1, 0x7

    aput-char p0, p2, p1

    invoke-virtual {v1, p2, v2, v6}, Ljava/io/Writer;->write([CII)V

    :goto_1
    return-void

    :cond_7
    const/4 p0, 0x0

    throw p0
.end method

.method public final y0(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lk5/a;->j:Ln5/c;

    invoke-virtual {v0}, Ln5/c;->g()I

    move-result v0

    iget-object v1, p0, Lj5/e;->e:Lj5/m;

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0, p1}, Ln5/a;->t0(ILjava/lang/String;)V

    return-void

    :cond_0
    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0, p1}, Ln5/a;->s0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    iget-object p1, p0, Ln5/a;->n:Lj5/n;

    if-eqz p1, :cond_3

    const-string p1, " "

    invoke-virtual {p0, p1}, Ln5/g;->l0(Ljava/lang/String;)V

    :cond_3
    return-void

    :cond_4
    const/16 p1, 0x3a

    goto :goto_0

    :cond_5
    const/16 p1, 0x2c

    :goto_0
    iget v0, p0, Ln5/g;->u:I

    iget v1, p0, Ln5/g;->v:I

    if-lt v0, v1, :cond_6

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_6
    iget-object v0, p0, Ln5/g;->s:[C

    iget v1, p0, Ln5/g;->u:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ln5/g;->u:I

    aput-char p1, v0, v1

    return-void
.end method

.method public final z0()V
    .locals 3

    iget v0, p0, Ln5/g;->u:I

    add-int/lit8 v0, v0, 0x4

    iget v1, p0, Ln5/g;->v:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/g;->v0()V

    :cond_0
    iget v0, p0, Ln5/g;->u:I

    iget-object v1, p0, Ln5/g;->s:[C

    const/16 v2, 0x6e

    aput-char v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    const/16 v2, 0x75

    aput-char v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    const/16 v2, 0x6c

    aput-char v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    aput-char v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ln5/g;->u:I

    return-void
.end method
