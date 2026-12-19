.class public final Lj5/b;
.super Lj5/o;
.source "SourceFile"


# static fields
.field public static final n:I

.field public static final o:I

.field public static final p:I

.field public static final q:Lm5/i;


# instance fields
.field public final transient e:Lo5/e;

.field public final transient h:Lo5/b;

.field public final i:I

.field public final j:I

.field public k:I

.field public final l:Lm5/i;

.field public final m:C


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    const/4 v0, 0x4

    invoke-static {v0}, Landroidx/appcompat/widget/b3;->i(I)[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_2

    aget v5, v0, v3

    const/4 v6, 0x0

    if-eqz v5, :cond_1

    if-eqz v5, :cond_0

    add-int/lit8 v5, v5, -0x1

    const/4 v6, 0x1

    shl-int v5, v6, v5

    or-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    throw v6

    :cond_1
    throw v6

    :cond_2
    sput v4, Lj5/b;->n:I

    invoke-static {}, Lj5/h;->values()[Lj5/h;

    move-result-object v0

    array-length v1, v0

    move v3, v2

    move v4, v3

    :goto_1
    if-ge v3, v1, :cond_4

    aget-object v5, v0, v3

    iget-boolean v6, v5, Lj5/h;->e:Z

    if-eqz v6, :cond_3

    iget v5, v5, Lj5/h;->h:I

    or-int/2addr v4, v5

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    sput v4, Lj5/b;->o:I

    invoke-static {}, Lj5/d;->values()[Lj5/d;

    move-result-object v0

    array-length v1, v0

    move v3, v2

    :goto_2
    if-ge v2, v1, :cond_6

    aget-object v4, v0, v2

    iget-boolean v5, v4, Lj5/d;->e:Z

    if-eqz v5, :cond_5

    iget v4, v4, Lj5/d;->h:I

    or-int/2addr v3, v4

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    sput v3, Lj5/b;->p:I

    sget-object v0, Lp5/e;->m:Lm5/i;

    sput-object v0, Lj5/b;->q:Lm5/i;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Lj5/o;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    long-to-int v2, v0

    const/16 v3, 0x20

    ushr-long/2addr v0, v3

    long-to-int v0, v0

    add-int/2addr v2, v0

    or-int/lit8 v0, v2, 0x1

    new-instance v1, Lo5/e;

    invoke-direct {v1, v0}, Lo5/e;-><init>(I)V

    iput-object v1, p0, Lj5/b;->e:Lo5/e;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    long-to-int v2, v0

    ushr-long/2addr v0, v3

    long-to-int v0, v0

    add-int/2addr v2, v0

    or-int/lit8 v0, v2, 0x1

    new-instance v1, Lo5/b;

    invoke-direct {v1, v0}, Lo5/b;-><init>(I)V

    iput-object v1, p0, Lj5/b;->h:Lo5/b;

    sget v0, Lj5/b;->n:I

    iput v0, p0, Lj5/b;->i:I

    sget v0, Lj5/b;->o:I

    iput v0, p0, Lj5/b;->j:I

    sget v0, Lj5/b;->p:I

    iput v0, p0, Lj5/b;->k:I

    sget-object v0, Lj5/b;->q:Lm5/i;

    iput-object v0, p0, Lj5/b;->l:Lm5/i;

    const/16 v0, 0x22

    iput-char v0, p0, Lj5/b;->m:C

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Z)Lm5/c;
    .locals 1

    new-instance v0, Lm5/c;

    invoke-virtual {p0}, Lj5/b;->l()Lp5/a;

    move-result-object p0

    invoke-direct {v0, p0, p1, p2}, Lm5/c;-><init>(Lp5/a;Ljava/lang/Object;Z)V

    return-object v0
.end method

.method public b(Ljava/io/Writer;Lm5/c;)Lj5/e;
    .locals 3

    new-instance v0, Ln5/g;

    iget v1, p0, Lj5/b;->k:I

    iget-char v2, p0, Lj5/b;->m:C

    invoke-direct {v0, p2, v1, p1, v2}, Ln5/g;-><init>(Lm5/c;ILjava/io/Writer;C)V

    sget-object p1, Lj5/b;->q:Lm5/i;

    iget-object p0, p0, Lj5/b;->l:Lm5/i;

    if-eq p0, p1, :cond_0

    iput-object p0, v0, Ln5/a;->n:Lj5/n;

    :cond_0
    return-object v0
.end method

.method public c(Ljava/io/InputStream;Lm5/c;)Lj5/i;
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move-object/from16 v8, p2

    iget-object v1, v8, Lm5/c;->e:[B

    invoke-static {v1}, Lm5/c;->a(Ljava/lang/Object;)V

    iget-object v1, v8, Lm5/c;->d:Lp5/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lp5/a;->c:[I

    const/4 v4, 0x0

    aget v2, v2, v4

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    iget-object v1, v1, Lp5/a;->a:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->getAndSet(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_1

    array-length v6, v1

    if-ge v6, v2, :cond_2

    :cond_1
    new-array v1, v2, [B

    :cond_2
    move-object v6, v1

    iput-object v6, v8, Lm5/c;->e:[B

    iget v10, v0, Lj5/b;->j:I

    sub-int v1, v4, v4

    move v2, v4

    :goto_1
    const/4 v11, 0x4

    const/4 v12, 0x1

    if-ge v1, v11, :cond_5

    if-nez v3, :cond_3

    const/4 v13, -0x1

    goto :goto_2

    :cond_3
    array-length v13, v6

    sub-int/2addr v13, v2

    invoke-virtual {v3, v6, v2, v13}, Ljava/io/InputStream;->read([BII)I

    move-result v13

    :goto_2
    if-ge v13, v12, :cond_4

    move v1, v4

    goto :goto_3

    :cond_4
    add-int/2addr v2, v13

    add-int/2addr v1, v13

    goto :goto_1

    :cond_5
    move v1, v12

    :goto_3
    const v13, 0xff00

    const/4 v14, 0x3

    const/16 v15, 0x10

    const/16 v7, 0x8

    const/4 v9, 0x2

    if-eqz v1, :cond_16

    aget-byte v1, v6, v4

    shl-int/lit8 v1, v1, 0x18

    const/16 v16, 0x0

    add-int/lit8 v16, v16, 0x1

    aget-byte v4, v6, v16

    and-int/lit16 v4, v4, 0xff

    shl-int/2addr v4, v15

    or-int/2addr v1, v4

    const/4 v4, 0x0

    add-int/2addr v4, v9

    aget-byte v12, v6, v4

    and-int/lit16 v12, v12, 0xff

    shl-int/2addr v12, v7

    or-int/2addr v1, v12

    const/4 v12, 0x0

    add-int/2addr v12, v14

    aget-byte v14, v6, v12

    and-int/lit16 v14, v14, 0xff

    or-int/2addr v1, v14

    const/high16 v14, -0x1010000

    const-string v16, "3412"

    if-eq v1, v14, :cond_15

    const/high16 v14, -0x20000

    const-string v17, "2143"

    if-eq v1, v14, :cond_b

    const v14, 0xfeff

    if-eq v1, v14, :cond_a

    const v7, 0xfffe

    if-eq v1, v7, :cond_9

    ushr-int/lit8 v9, v1, 0x10

    if-ne v9, v14, :cond_6

    const/4 v7, 0x2

    goto :goto_4

    :cond_6
    if-ne v9, v7, :cond_7

    const/4 v7, 0x2

    goto :goto_5

    :cond_7
    ushr-int/lit8 v4, v1, 0x8

    const v7, 0xefbbbf

    if-ne v4, v7, :cond_8

    move v4, v12

    const/4 v7, 0x1

    goto :goto_4

    :cond_8
    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x1

    const/4 v12, 0x0

    goto :goto_7

    :cond_9
    invoke-static/range {v17 .. v17}, Luh/a;->V(Ljava/lang/String;)V

    throw v5

    :cond_a
    const/4 v4, 0x0

    add-int/2addr v4, v11

    move v7, v11

    :goto_4
    const/4 v9, 0x1

    goto :goto_6

    :cond_b
    const/4 v4, 0x0

    add-int/2addr v4, v11

    move v7, v11

    :goto_5
    const/4 v9, 0x0

    :goto_6
    const/4 v12, 0x1

    :goto_7
    if-eqz v12, :cond_c

    goto/16 :goto_11

    :cond_c
    shr-int/lit8 v12, v1, 0x8

    if-nez v12, :cond_d

    const/4 v5, 0x1

    goto :goto_8

    :cond_d
    const v12, 0xffffff

    and-int/2addr v12, v1

    if-nez v12, :cond_e

    const/4 v5, 0x0

    :goto_8
    move v9, v5

    move v7, v11

    const/4 v5, 0x1

    goto :goto_9

    :cond_e
    const v12, -0xff0001

    and-int/2addr v12, v1

    if-eqz v12, :cond_14

    const v12, -0xff01

    and-int/2addr v12, v1

    if-eqz v12, :cond_13

    const/4 v5, 0x0

    :goto_9
    if-eqz v5, :cond_f

    goto/16 :goto_11

    :cond_f
    ushr-int/2addr v1, v15

    and-int v5, v1, v13

    if-nez v5, :cond_10

    const/4 v1, 0x1

    goto :goto_a

    :cond_10
    and-int/lit16 v1, v1, 0xff

    if-nez v1, :cond_11

    const/4 v1, 0x0

    :goto_a
    move v9, v1

    const/4 v1, 0x1

    const/4 v7, 0x2

    goto :goto_b

    :cond_11
    const/4 v1, 0x0

    :goto_b
    if-eqz v1, :cond_12

    goto :goto_11

    :cond_12
    const/4 v1, 0x0

    goto/16 :goto_13

    :cond_13
    invoke-static/range {v17 .. v17}, Luh/a;->V(Ljava/lang/String;)V

    throw v5

    :cond_14
    invoke-static/range {v16 .. v16}, Luh/a;->V(Ljava/lang/String;)V

    throw v5

    :cond_15
    invoke-static/range {v16 .. v16}, Luh/a;->V(Ljava/lang/String;)V

    throw v5

    :cond_16
    add-int/lit8 v1, v2, 0x0

    :goto_c
    const/4 v4, 0x2

    if-ge v1, v4, :cond_19

    if-nez v3, :cond_17

    const/4 v4, -0x1

    goto :goto_d

    :cond_17
    array-length v4, v6

    sub-int/2addr v4, v2

    invoke-virtual {v3, v6, v2, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    :goto_d
    const/4 v5, 0x1

    if-ge v4, v5, :cond_18

    const/4 v1, 0x0

    goto :goto_e

    :cond_18
    add-int/2addr v2, v4

    add-int/2addr v1, v4

    goto :goto_c

    :cond_19
    const/4 v1, 0x1

    :goto_e
    if-eqz v1, :cond_1d

    const/4 v1, 0x0

    aget-byte v4, v6, v1

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x8

    shl-int/2addr v4, v5

    const/4 v5, 0x0

    const/4 v7, 0x1

    add-int/2addr v5, v7

    aget-byte v5, v6, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v4, v5

    and-int v5, v4, v13

    if-nez v5, :cond_1a

    const/4 v4, 0x1

    goto :goto_f

    :cond_1a
    and-int/lit16 v4, v4, 0xff

    if-nez v4, :cond_1b

    move v4, v1

    :goto_f
    move v9, v4

    const/4 v4, 0x1

    const/4 v5, 0x2

    goto :goto_10

    :cond_1b
    move v4, v1

    move v5, v4

    const/4 v9, 0x1

    :goto_10
    if-eqz v4, :cond_1c

    move v4, v1

    move v7, v5

    :goto_11
    move v1, v7

    move v7, v4

    const/4 v4, 0x1

    move/from16 v24, v9

    move v9, v2

    move/from16 v2, v24

    goto :goto_14

    :cond_1c
    move v7, v5

    goto :goto_12

    :cond_1d
    const/4 v1, 0x0

    move v7, v1

    const/4 v9, 0x1

    :goto_12
    move v4, v1

    :goto_13
    move/from16 v24, v4

    move v4, v1

    move v1, v7

    move/from16 v7, v24

    move/from16 v25, v9

    move v9, v2

    move/from16 v2, v25

    :goto_14
    sget-object v5, Lj5/a;->j:Lj5/a;

    const-string v12, "Internal error"

    if-nez v4, :cond_1e

    goto :goto_15

    :cond_1e
    const/4 v4, 0x1

    if-eq v1, v4, :cond_23

    const/4 v4, 0x2

    if-eq v1, v4, :cond_21

    if-ne v1, v11, :cond_20

    if-eqz v2, :cond_1f

    sget-object v1, Lj5/a;->m:Lj5/a;

    goto :goto_16

    :cond_1f
    sget-object v1, Lj5/a;->n:Lj5/a;

    goto :goto_16

    :cond_20
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v12}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_21
    if-eqz v2, :cond_22

    sget-object v1, Lj5/a;->k:Lj5/a;

    goto :goto_16

    :cond_22
    sget-object v1, Lj5/a;->l:Lj5/a;

    goto :goto_16

    :cond_23
    :goto_15
    move-object v1, v5

    :goto_16
    iput-object v1, v8, Lm5/c;->b:Lj5/a;

    add-int/lit8 v11, v7, 0x0

    iget v13, v0, Lj5/b;->i:I

    if-ne v1, v5, :cond_24

    const/4 v1, 0x2

    invoke-static {v1, v13}, Li4/e;->a(II)Z

    move-result v1

    if-eqz v1, :cond_24

    iget-object v0, v0, Lj5/b;->h:Lo5/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lo5/b;

    const/4 v1, 0x1

    invoke-static {v1, v13}, Li4/e;->a(II)Z

    move-result v20

    iget v1, v0, Lo5/b;->c:I

    const/4 v2, 0x3

    invoke-static {v2, v13}, Li4/e;->a(II)Z

    move-result v22

    iget-object v2, v0, Lo5/b;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Lo5/a;

    move-object/from16 v18, v4

    move-object/from16 v19, v0

    move/from16 v21, v1

    invoke-direct/range {v18 .. v23}, Lo5/b;-><init>(Lo5/b;ZIZLo5/a;)V

    new-instance v12, Ln5/f;

    move-object v0, v12

    move-object/from16 v1, p2

    move v2, v10

    move-object/from16 v3, p1

    move-object v5, v6

    move v6, v7

    move v7, v9

    move v8, v11

    const/4 v9, 0x1

    invoke-direct/range {v0 .. v9}, Ln5/f;-><init>(Lm5/c;ILjava/io/InputStream;Lo5/b;[BIIIZ)V

    goto/16 :goto_19

    :cond_24
    new-instance v11, Ln5/d;

    iget-object v14, v8, Lm5/c;->b:Lj5/a;

    iget v1, v14, Lj5/a;->i:I

    const/16 v2, 0x8

    if-eq v1, v2, :cond_26

    if-eq v1, v15, :cond_26

    const/16 v2, 0x20

    if-ne v1, v2, :cond_25

    new-instance v12, Lm5/j;

    iget-object v1, v8, Lm5/c;->b:Lj5/a;

    iget-boolean v14, v1, Lj5/a;->h:Z

    move-object v1, v12

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move-object v4, v6

    move v5, v7

    move v6, v9

    move v7, v14

    invoke-direct/range {v1 .. v7}, Lm5/j;-><init>(Lm5/c;Ljava/io/InputStream;[BIIZ)V

    goto :goto_18

    :cond_25
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v12}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_26
    if-nez v3, :cond_27

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, v6, v7, v9}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    goto :goto_17

    :cond_27
    if-ge v7, v9, :cond_28

    new-instance v12, Lm5/f;

    move-object v1, v12

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move-object v4, v6

    move v5, v7

    move v6, v9

    invoke-direct/range {v1 .. v6}, Lm5/f;-><init>(Lm5/c;Ljava/io/InputStream;[BII)V

    goto :goto_17

    :cond_28
    move-object v1, v3

    :goto_17
    new-instance v12, Ljava/io/InputStreamReader;

    iget-object v2, v14, Lj5/a;->e:Ljava/lang/String;

    invoke-direct {v12, v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    :goto_18
    new-instance v1, Lo5/e;

    iget-object v0, v0, Lj5/b;->e:Lo5/e;

    iget-object v2, v0, Lo5/e;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo5/d;

    iget v3, v0, Lo5/e;->c:I

    invoke-direct {v1, v0, v13, v3, v2}, Lo5/e;-><init>(Lo5/e;IILo5/d;)V

    invoke-direct {v11, v8, v10, v12, v1}, Ln5/d;-><init>(Lm5/c;ILjava/io/Reader;Lo5/e;)V

    move-object v12, v11

    :goto_19
    return-object v12
.end method

.method public d(Ljava/io/Reader;Lm5/c;)Lj5/i;
    .locals 6

    new-instance v0, Ln5/d;

    new-instance v1, Lo5/e;

    iget-object v2, p0, Lj5/b;->e:Lo5/e;

    iget-object v3, v2, Lo5/e;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo5/d;

    iget v4, v2, Lo5/e;->c:I

    iget v5, p0, Lj5/b;->i:I

    invoke-direct {v1, v2, v5, v4, v3}, Lo5/e;-><init>(Lo5/e;IILo5/d;)V

    iget p0, p0, Lj5/b;->j:I

    invoke-direct {v0, p2, p0, p1, v1}, Ln5/d;-><init>(Lm5/c;ILjava/io/Reader;Lo5/e;)V

    return-object v0
.end method

.method public e([CIILm5/c;Z)Lj5/i;
    .locals 9

    new-instance v8, Ln5/d;

    iget v2, p0, Lj5/b;->j:I

    new-instance v3, Lo5/e;

    iget-object v0, p0, Lj5/b;->e:Lo5/e;

    iget-object v1, v0, Lo5/e;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo5/d;

    iget v4, v0, Lo5/e;->c:I

    iget p0, p0, Lj5/b;->i:I

    invoke-direct {v3, v0, p0, v4, v1}, Lo5/e;-><init>(Lo5/e;IILo5/d;)V

    add-int v6, p2, p3

    move-object v0, v8

    move-object v1, p4

    move-object v4, p1

    move v5, p2

    move v7, p5

    invoke-direct/range {v0 .. v7}, Ln5/d;-><init>(Lm5/c;ILo5/e;[CIIZ)V

    return-object v8
.end method

.method public f(Ljava/io/OutputStream;Lm5/c;)Lj5/e;
    .locals 3

    new-instance v0, Ln5/e;

    iget v1, p0, Lj5/b;->k:I

    iget-char v2, p0, Lj5/b;->m:C

    invoke-direct {v0, p2, v1, p1, v2}, Ln5/e;-><init>(Lm5/c;ILjava/io/OutputStream;C)V

    sget-object p1, Lj5/b;->q:Lm5/i;

    iget-object p0, p0, Lj5/b;->l:Lm5/i;

    if-eq p0, p1, :cond_0

    iput-object p0, v0, Ln5/a;->n:Lj5/n;

    :cond_0
    return-object v0
.end method

.method public g(Ljava/io/OutputStream;Lj5/a;Lm5/c;)Ljava/io/Writer;
    .locals 0

    sget-object p0, Lj5/a;->j:Lj5/a;

    if-ne p2, p0, :cond_0

    new-instance p0, Lm5/k;

    invoke-direct {p0, p1, p3}, Lm5/k;-><init>(Ljava/io/OutputStream;Lm5/c;)V

    return-object p0

    :cond_0
    new-instance p0, Ljava/io/OutputStreamWriter;

    iget-object p2, p2, Lj5/a;->e:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    return-object p0
.end method

.method public final h(Ljava/io/InputStream;Lm5/c;)Ljava/io/InputStream;
    .locals 0

    return-object p1
.end method

.method public final i(Ljava/io/OutputStream;Lm5/c;)Ljava/io/OutputStream;
    .locals 0

    return-object p1
.end method

.method public final j(Ljava/io/Reader;Lm5/c;)Ljava/io/Reader;
    .locals 0

    return-object p1
.end method

.method public final k(Ljava/io/Writer;Lm5/c;)Ljava/io/Writer;
    .locals 0

    return-object p1
.end method

.method public l()Lp5/a;
    .locals 5

    const/4 v0, 0x4

    iget p0, p0, Lj5/b;->i:I

    invoke-static {v0, p0}, Li4/e;->a(II)Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lp5/b;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/SoftReference;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp5/a;

    :goto_0
    if-nez v0, :cond_3

    new-instance v0, Lp5/a;

    invoke-direct {v0}, Lp5/a;-><init>()V

    sget-object v1, Lp5/b;->a:Lfe/g;

    if-eqz v1, :cond_1

    new-instance v2, Ljava/lang/ref/SoftReference;

    iget-object v3, v1, Lfe/g;->j:Ljava/lang/Object;

    check-cast v3, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v2, v0, v3}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    iget-object v3, v1, Lfe/g;->i:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    iget-object v3, v1, Lfe/g;->j:Ljava/lang/Object;

    check-cast v3, Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v3}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/SoftReference;

    if-eqz v3, :cond_2

    iget-object v4, v1, Lfe/g;->i:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    :cond_2
    invoke-virtual {p0, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_3
    return-object v0

    :cond_4
    new-instance p0, Lp5/a;

    invoke-direct {p0}, Lp5/a;-><init>()V

    return-object p0
.end method

.method public m()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final n(Lj5/d;Z)Lj5/b;
    .locals 0

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lj5/b;->z(Lj5/d;)Lj5/b;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lj5/b;->y(Lj5/d;)Lj5/b;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public o(Ljava/io/OutputStream;Lj5/a;)Lj5/e;
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lj5/b;->a(Ljava/lang/Object;Z)Lm5/c;

    move-result-object v0

    iput-object p2, v0, Lm5/c;->b:Lj5/a;

    sget-object v1, Lj5/a;->j:Lj5/a;

    if-ne p2, v1, :cond_0

    invoke-virtual {p0, p1, v0}, Lj5/b;->i(Ljava/io/OutputStream;Lm5/c;)Ljava/io/OutputStream;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lj5/b;->f(Ljava/io/OutputStream;Lm5/c;)Lj5/e;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1, p2, v0}, Lj5/b;->g(Ljava/io/OutputStream;Lj5/a;Lm5/c;)Ljava/io/Writer;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lj5/b;->k(Ljava/io/Writer;Lm5/c;)Ljava/io/Writer;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lj5/b;->b(Ljava/io/Writer;Lm5/c;)Lj5/e;

    move-result-object p0

    return-object p0
.end method

.method public p(Ljava/io/Writer;)Lj5/e;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lj5/b;->a(Ljava/lang/Object;Z)Lm5/c;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lj5/b;->k(Ljava/io/Writer;Lm5/c;)Ljava/io/Writer;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lj5/b;->b(Ljava/io/Writer;Lm5/c;)Lj5/e;

    move-result-object p0

    return-object p0
.end method

.method public q(Ljava/io/OutputStream;Lj5/a;)Lj5/e;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lj5/b;->o(Ljava/io/OutputStream;Lj5/a;)Lj5/e;

    move-result-object p0

    return-object p0
.end method

.method public r(Ljava/io/Writer;)Lj5/e;
    .locals 0

    invoke-virtual {p0, p1}, Lj5/b;->p(Ljava/io/Writer;)Lj5/e;

    move-result-object p0

    return-object p0
.end method

.method public s(Ljava/io/InputStream;)Lj5/i;
    .locals 0

    invoke-virtual {p0, p1}, Lj5/b;->v(Ljava/io/InputStream;)Lj5/i;

    move-result-object p0

    return-object p0
.end method

.method public t(Ljava/io/Reader;)Lj5/i;
    .locals 0

    invoke-virtual {p0, p1}, Lj5/b;->w(Ljava/io/Reader;)Lj5/i;

    move-result-object p0

    return-object p0
.end method

.method public u(Ljava/lang/String;)Lj5/i;
    .locals 0

    invoke-virtual {p0, p1}, Lj5/b;->x(Ljava/lang/String;)Lj5/i;

    move-result-object p0

    return-object p0
.end method

.method public v(Ljava/io/InputStream;)Lj5/i;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lj5/b;->a(Ljava/lang/Object;Z)Lm5/c;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lj5/b;->h(Ljava/io/InputStream;Lm5/c;)Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lj5/b;->c(Ljava/io/InputStream;Lm5/c;)Lj5/i;

    move-result-object p0

    return-object p0
.end method

.method public w(Ljava/io/Reader;)Lj5/i;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lj5/b;->a(Ljava/lang/Object;Z)Lm5/c;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lj5/b;->j(Ljava/io/Reader;Lm5/c;)Ljava/io/Reader;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lj5/b;->d(Ljava/io/Reader;Lm5/c;)Lj5/i;

    move-result-object p0

    return-object p0
.end method

.method public x(Ljava/lang/String;)Lj5/i;
    .locals 6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const v0, 0x8000

    if-gt v3, v0, :cond_1

    invoke-virtual {p0}, Lj5/b;->m()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lj5/b;->a(Ljava/lang/Object;Z)Lm5/c;

    move-result-object v4

    iget-object v0, v4, Lm5/c;->g:[C

    invoke-static {v0}, Lm5/c;->a(Ljava/lang/Object;)V

    iget-object v0, v4, Lm5/c;->d:Lp5/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v3}, Lp5/a;->a(II)[C

    move-result-object v2

    iput-object v2, v4, Lm5/c;->g:[C

    invoke-virtual {p1, v1, v3, v2, v1}, Ljava/lang/String;->getChars(II[CI)V

    const/4 p1, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, v2

    move v2, p1

    invoke-virtual/range {v0 .. v5}, Lj5/b;->e([CIILm5/c;Z)Lj5/i;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lj5/b;->w(Ljava/io/Reader;)Lj5/i;

    move-result-object p0

    return-object p0
.end method

.method public y(Lj5/d;)Lj5/b;
    .locals 1

    iget v0, p0, Lj5/b;->k:I

    iget p1, p1, Lj5/d;->h:I

    not-int p1, p1

    and-int/2addr p1, v0

    iput p1, p0, Lj5/b;->k:I

    return-object p0
.end method

.method public z(Lj5/d;)Lj5/b;
    .locals 1

    iget v0, p0, Lj5/b;->k:I

    iget p1, p1, Lj5/d;->h:I

    or-int/2addr p1, v0

    iput p1, p0, Lj5/b;->k:I

    return-object p0
.end method
