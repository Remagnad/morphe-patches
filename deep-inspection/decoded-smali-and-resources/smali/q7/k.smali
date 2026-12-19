.class public final Lq7/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public final e:Ljava/util/Comparator;

.field public final h:Z

.field public final i:Ljava/lang/Object;

.field public final j:Lq7/f;

.field public final k:Z

.field public final l:Ljava/lang/Object;

.field public final m:Lq7/f;


# direct methods
.method public constructor <init>(Ljava/util/Comparator;ZLjava/lang/Object;Lq7/f;ZLjava/lang/Object;Lq7/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lq7/k;->e:Ljava/util/Comparator;

    iput-boolean p2, p0, Lq7/k;->h:Z

    iput-boolean p5, p0, Lq7/k;->k:Z

    iput-object p3, p0, Lq7/k;->i:Ljava/lang/Object;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p4, p0, Lq7/k;->j:Lq7/f;

    iput-object p6, p0, Lq7/k;->l:Ljava/lang/Object;

    invoke-virtual {p7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p7, p0, Lq7/k;->m:Lq7/f;

    if-eqz p2, :cond_0

    invoke-interface {p1, p3, p3}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    :cond_0
    if-eqz p5, :cond_1

    invoke-interface {p1, p6, p6}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    :cond_1
    if-eqz p2, :cond_6

    if-eqz p5, :cond_6

    invoke-interface {p1, p3, p6}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    const/4 p1, 0x1

    const/4 p2, 0x0

    if-gtz p0, :cond_2

    move p5, p1

    goto :goto_0

    :cond_2
    move p5, p2

    :goto_0
    if-eqz p5, :cond_5

    if-nez p0, :cond_6

    sget-object p0, Lq7/f;->e:Lq7/f;

    if-eq p4, p0, :cond_3

    move p3, p1

    goto :goto_1

    :cond_3
    move p3, p2

    :goto_1
    if-eq p7, p0, :cond_4

    goto :goto_2

    :cond_4
    move p1, p2

    :goto_2
    or-int p0, p3, p1

    invoke-static {p0}, Lxn/s;->f(Z)V

    goto :goto_3

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const/4 p4, 0x2

    new-array p4, p4, [Ljava/lang/Object;

    aput-object p3, p4, p2

    aput-object p6, p4, p1

    const-string p1, "lowerEndpoint (%s) > upperEndpoint (%s)"

    invoke-static {p1, p4}, Lk9/a;->d0(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_3
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Z
    .locals 1

    invoke-virtual {p0, p1}, Lq7/k;->d(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lq7/k;->c(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final b(Lq7/k;)Lq7/k;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lq7/k;->e:Ljava/util/Comparator;

    iget-object v3, v1, Lq7/k;->e:Ljava/util/Comparator;

    invoke-interface {v2, v3}, Ljava/util/Comparator;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Lxn/s;->f(Z)V

    sget-object v3, Lq7/f;->e:Lq7/f;

    iget-boolean v4, v1, Lq7/k;->h:Z

    iget-object v5, v1, Lq7/k;->j:Lq7/f;

    iget-object v6, v1, Lq7/k;->i:Ljava/lang/Object;

    iget-boolean v7, v0, Lq7/k;->h:Z

    if-nez v7, :cond_0

    move v11, v4

    goto :goto_0

    :cond_0
    iget-object v8, v0, Lq7/k;->i:Ljava/lang/Object;

    if-eqz v4, :cond_2

    invoke-interface {v2, v8, v6}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v4

    if-ltz v4, :cond_1

    if-nez v4, :cond_2

    if-ne v5, v3, :cond_2

    :cond_1
    move v11, v7

    goto :goto_0

    :cond_2
    iget-object v5, v0, Lq7/k;->j:Lq7/f;

    move v11, v7

    move-object v6, v8

    :goto_0
    iget-boolean v4, v1, Lq7/k;->k:Z

    iget-object v7, v1, Lq7/k;->m:Lq7/f;

    iget-object v1, v1, Lq7/k;->l:Ljava/lang/Object;

    iget-boolean v8, v0, Lq7/k;->k:Z

    if-nez v8, :cond_3

    move-object v15, v1

    move v14, v4

    goto :goto_1

    :cond_3
    iget-object v9, v0, Lq7/k;->l:Ljava/lang/Object;

    if-eqz v4, :cond_5

    invoke-interface {v2, v9, v1}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v4

    if-gtz v4, :cond_4

    if-nez v4, :cond_5

    if-ne v7, v3, :cond_5

    :cond_4
    move-object v15, v1

    move v14, v8

    goto :goto_1

    :cond_5
    iget-object v7, v0, Lq7/k;->m:Lq7/f;

    move v14, v8

    move-object v15, v9

    :goto_1
    if-eqz v11, :cond_7

    if-eqz v14, :cond_7

    invoke-interface {v2, v6, v15}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v1

    if-gtz v1, :cond_6

    if-nez v1, :cond_7

    if-ne v5, v3, :cond_7

    if-ne v7, v3, :cond_7

    :cond_6
    sget-object v1, Lq7/f;->h:Lq7/f;

    move-object/from16 v16, v1

    move-object v13, v3

    move-object v12, v15

    goto :goto_2

    :cond_7
    move-object v13, v5

    move-object v12, v6

    move-object/from16 v16, v7

    :goto_2
    new-instance v1, Lq7/k;

    iget-object v10, v0, Lq7/k;->e:Ljava/util/Comparator;

    move-object v9, v1

    invoke-direct/range {v9 .. v16}, Lq7/k;-><init>(Ljava/util/Comparator;ZLjava/lang/Object;Lq7/f;ZLjava/lang/Object;Lq7/f;)V

    return-object v1
.end method

.method public final c(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    iget-boolean v1, p0, Lq7/k;->k:Z

    if-nez v1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lq7/k;->e:Ljava/util/Comparator;

    iget-object v2, p0, Lq7/k;->l:Ljava/lang/Object;

    invoke-interface {v1, p1, v2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    const/4 v1, 0x1

    if-lez p1, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    if-nez p1, :cond_2

    move p1, v1

    goto :goto_1

    :cond_2
    move p1, v0

    :goto_1
    sget-object v3, Lq7/f;->e:Lq7/f;

    iget-object p0, p0, Lq7/k;->m:Lq7/f;

    if-ne p0, v3, :cond_3

    move v0, v1

    :cond_3
    and-int p0, p1, v0

    or-int/2addr p0, v2

    return p0
.end method

.method public final d(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    iget-boolean v1, p0, Lq7/k;->h:Z

    if-nez v1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lq7/k;->e:Ljava/util/Comparator;

    iget-object v2, p0, Lq7/k;->i:Ljava/lang/Object;

    invoke-interface {v1, p1, v2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    const/4 v1, 0x1

    if-gez p1, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    if-nez p1, :cond_2

    move p1, v1

    goto :goto_1

    :cond_2
    move p1, v0

    :goto_1
    sget-object v3, Lq7/f;->e:Lq7/f;

    iget-object p0, p0, Lq7/k;->j:Lq7/f;

    if-ne p0, v3, :cond_3

    move v0, v1

    :cond_3
    and-int p0, p1, v0

    or-int/2addr p0, v2

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Lq7/k;

    if-eqz v0, :cond_0

    check-cast p1, Lq7/k;

    iget-object v0, p1, Lq7/k;->e:Ljava/util/Comparator;

    iget-object v1, p0, Lq7/k;->e:Ljava/util/Comparator;

    invoke-interface {v1, v0}, Ljava/util/Comparator;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lq7/k;->h:Z

    iget-boolean v1, p1, Lq7/k;->h:Z

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lq7/k;->k:Z

    iget-boolean v1, p1, Lq7/k;->k:Z

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lq7/k;->j:Lq7/f;

    iget-object v1, p1, Lq7/k;->j:Lq7/f;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lq7/k;->m:Lq7/f;

    iget-object v1, p1, Lq7/k;->m:Lq7/f;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lq7/k;->i:Ljava/lang/Object;

    iget-object v1, p1, Lq7/k;->i:Ljava/lang/Object;

    invoke-static {v0, v1}, Lk9/a;->x(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lq7/k;->l:Ljava/lang/Object;

    iget-object p1, p1, Lq7/k;->l:Ljava/lang/Object;

    invoke-static {p0, p1}, Lk9/a;->x(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final hashCode()I
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget-object v2, p0, Lq7/k;->e:Ljava/util/Comparator;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lq7/k;->i:Ljava/lang/Object;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lq7/k;->j:Lq7/f;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lq7/k;->l:Ljava/lang/Object;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object p0, p0, Lq7/k;->m:Lq7/f;

    aput-object p0, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lq7/k;->e:Ljava/util/Comparator;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lq7/f;->h:Lq7/f;

    iget-object v2, p0, Lq7/k;->j:Lq7/f;

    if-ne v2, v1, :cond_0

    const/16 v2, 0x5b

    goto :goto_0

    :cond_0
    const/16 v2, 0x28

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lq7/k;->h:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Lq7/k;->i:Ljava/lang/Object;

    goto :goto_1

    :cond_1
    const-string v2, "-\u221e"

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lq7/k;->k:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lq7/k;->l:Ljava/lang/Object;

    goto :goto_2

    :cond_2
    const-string v2, "\u221e"

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lq7/k;->m:Lq7/f;

    if-ne p0, v1, :cond_3

    const/16 p0, 0x5d

    goto :goto_3

    :cond_3
    const/16 p0, 0x29

    :goto_3
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
