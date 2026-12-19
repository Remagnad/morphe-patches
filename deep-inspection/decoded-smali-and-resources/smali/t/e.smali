.class public final Lt/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lvm/a;


# static fields
.field public static final k:Lt/e;


# instance fields
.field public final e:J

.field public final h:J

.field public final i:I

.field public final j:[I


# direct methods
.method public static constructor <clinit>()V
    .locals 8

    new-instance v7, Lt/e;

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lt/e;-><init>(JJI[I)V

    sput-object v7, Lt/e;->k:Lt/e;

    return-void
.end method

.method public constructor <init>(JJI[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lt/e;->e:J

    iput-wide p3, p0, Lt/e;->h:J

    iput p5, p0, Lt/e;->i:I

    iput-object p6, p0, Lt/e;->j:[I

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 2

    new-instance v0, Lt/d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lt/d;-><init>(Lt/e;Lkotlin/coroutines/Continuation;)V

    new-instance p0, Ly0/b1;

    const/4 v1, 0x4

    invoke-direct {p0, v1, v0}, Ly0/b1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public final s(I)Z
    .locals 9

    iget v0, p0, Lt/e;->i:I

    sub-int v0, p1, v0

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x1

    const/4 v5, 0x1

    const/16 v6, 0x40

    const/4 v7, 0x0

    if-ltz v0, :cond_1

    if-ge v0, v6, :cond_1

    shl-long/2addr v3, v0

    iget-wide p0, p0, Lt/e;->h:J

    and-long/2addr p0, v3

    cmp-long p0, p0, v1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v5, v7

    :goto_0
    return v5

    :cond_1
    if-lt v0, v6, :cond_3

    const/16 v8, 0x80

    if-ge v0, v8, :cond_3

    sub-int/2addr v0, v6

    shl-long/2addr v3, v0

    iget-wide p0, p0, Lt/e;->e:J

    and-long/2addr p0, v3

    cmp-long p0, p0, v1

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v5, v7

    :goto_1
    return v5

    :cond_3
    if-lez v0, :cond_4

    return v7

    :cond_4
    iget-object p0, p0, Lt/e;->j:[I

    if-nez p0, :cond_5

    goto :goto_3

    :cond_5
    invoke-static {p0, p1}, Ltm/a;->a([II)I

    move-result p0

    if-ltz p0, :cond_6

    goto :goto_2

    :cond_6
    move v5, v7

    :goto_2
    move v7, v5

    :goto_3
    return v7
.end method

.method public final t()Lt/e;
    .locals 23

    move-object/from16 v0, p0

    iget v5, v0, Lt/e;->i:I

    rsub-int/lit8 v1, v5, 0x1

    iget-wide v3, v0, Lt/e;->h:J

    const-wide/16 v6, 0x1

    const-wide/16 v8, 0x0

    const/16 v2, 0x40

    if-ltz v1, :cond_0

    if-ge v1, v2, :cond_0

    shl-long v1, v6, v1

    and-long v6, v3, v1

    cmp-long v6, v6, v8

    if-nez v6, :cond_c

    new-instance v7, Lt/e;

    iget-wide v8, v0, Lt/e;->e:J

    or-long/2addr v3, v1

    iget-object v6, v0, Lt/e;->j:[I

    move-object v0, v7

    move-wide v1, v8

    invoke-direct/range {v0 .. v6}, Lt/e;-><init>(JJI[I)V

    return-object v7

    :cond_0
    iget-wide v10, v0, Lt/e;->e:J

    const/16 v12, 0x80

    if-lt v1, v2, :cond_1

    if-ge v1, v12, :cond_1

    sub-int/2addr v1, v2

    shl-long v1, v6, v1

    and-long v6, v10, v1

    cmp-long v6, v6, v8

    if-nez v6, :cond_c

    new-instance v7, Lt/e;

    or-long/2addr v1, v10

    iget-object v6, v0, Lt/e;->j:[I

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lt/e;-><init>(JJI[I)V

    return-object v7

    :cond_1
    const/4 v13, 0x0

    const/4 v14, 0x1

    iget-object v15, v0, Lt/e;->j:[I

    if-lt v1, v12, :cond_a

    invoke-virtual {v0, v14}, Lt/e;->s(I)Z

    move-result v1

    if-nez v1, :cond_c

    const/4 v1, 0x0

    iget v0, v0, Lt/e;->i:I

    move-object v5, v1

    move-wide/from16 v17, v10

    :goto_0
    if-gez v0, :cond_7

    cmp-long v10, v3, v8

    if-eqz v10, :cond_5

    if-nez v5, :cond_3

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    if-nez v15, :cond_2

    goto :goto_2

    :cond_2
    array-length v10, v15

    move v11, v13

    :goto_1
    if-ge v11, v10, :cond_3

    aget v12, v15, v11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    move v10, v13

    :goto_3
    if-ge v10, v2, :cond_5

    shl-long v11, v6, v10

    and-long/2addr v11, v3

    cmp-long v11, v11, v8

    if-eqz v11, :cond_4

    add-int v11, v10, v0

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_5
    cmp-long v3, v17, v8

    if-nez v3, :cond_6

    move-wide/from16 v19, v8

    move/from16 v21, v13

    goto :goto_4

    :cond_6
    add-int/lit8 v0, v0, 0x40

    move-wide/from16 v3, v17

    move-wide/from16 v17, v8

    goto :goto_0

    :cond_7
    move/from16 v21, v0

    move-wide/from16 v19, v3

    :goto_4
    new-instance v0, Lt/e;

    if-nez v5, :cond_8

    goto :goto_5

    :cond_8
    invoke-static {v5}, Lnm/m;->V0(Ljava/util/List;)[I

    move-result-object v1

    :goto_5
    if-nez v1, :cond_9

    move-object/from16 v22, v15

    goto :goto_6

    :cond_9
    move-object/from16 v22, v1

    :goto_6
    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v22}, Lt/e;-><init>(JJI[I)V

    invoke-virtual {v0}, Lt/e;->t()Lt/e;

    move-result-object v0

    return-object v0

    :cond_a
    if-nez v15, :cond_b

    new-instance v7, Lt/e;

    new-array v6, v14, [I

    aput v14, v6, v13

    move-object v0, v7

    move-wide v1, v10

    invoke-direct/range {v0 .. v6}, Lt/e;-><init>(JJI[I)V

    return-object v7

    :cond_b
    invoke-static {v15, v14}, Ltm/a;->a([II)I

    move-result v1

    if-gez v1, :cond_c

    add-int/2addr v1, v14

    neg-int v1, v1

    array-length v2, v15

    add-int/2addr v2, v14

    new-array v9, v2, [I

    add-int/lit8 v3, v1, 0x0

    invoke-static {v15, v13, v9, v13, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v3, v1, 0x1

    sub-int/2addr v2, v14

    sub-int/2addr v2, v1

    invoke-static {v15, v1, v9, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aput v14, v9, v1

    new-instance v1, Lt/e;

    iget-wide v4, v0, Lt/e;->e:J

    iget-wide v6, v0, Lt/e;->h:J

    iget v8, v0, Lt/e;->i:I

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lt/e;-><init>(JJI[I)V

    return-object v1

    :cond_c
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const-string p0, ", "

    const-string v2, ""

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ltz v4, :cond_6

    const/4 v5, 0x0

    move v6, v5

    :goto_1
    add-int/lit8 v7, v5, 0x1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v8, 0x1

    add-int/2addr v6, v8

    if-le v6, v8, :cond_1

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :cond_1
    if-nez v5, :cond_2

    goto :goto_2

    :cond_2
    instance-of v8, v5, Ljava/lang/CharSequence;

    :goto_2
    if-eqz v8, :cond_3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    goto :goto_3

    :cond_3
    instance-of v8, v5, Ljava/lang/Character;

    if-eqz v8, :cond_4

    check-cast v5, Ljava/lang/Character;

    invoke-virtual {v5}, Ljava/lang/Character;->charValue()C

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/Appendable;

    goto :goto_3

    :cond_4
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :goto_3
    if-le v7, v4, :cond_5

    goto :goto_4

    :cond_5
    move v5, v7

    goto :goto_1

    :cond_6
    :goto_4
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "fastJoinTo(StringBuilder(), separator, prefix, postfix, limit, truncated, transform)\n        .toString()"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
