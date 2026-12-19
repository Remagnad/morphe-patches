.class public final Lq7/x0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Object;

.field public b:I

.field public c:I

.field public d:J

.field public e:I

.field public f:Lq7/x0;

.field public g:Lq7/x0;

.field public h:Lq7/x0;

.field public i:Lq7/x0;


# direct methods
.method public constructor <init>(ILjava/lang/Object;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    if-lez p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lxn/s;->f(Z)V

    iput-object p2, p0, Lq7/x0;->a:Ljava/lang/Object;

    iput p1, p0, Lq7/x0;->b:I

    int-to-long p1, p1

    iput-wide p1, p0, Lq7/x0;->d:J

    iput v0, p0, Lq7/x0;->c:I

    iput v0, p0, Lq7/x0;->e:I

    const/4 p1, 0x0

    iput-object p1, p0, Lq7/x0;->f:Lq7/x0;

    iput-object p1, p0, Lq7/x0;->g:Lq7/x0;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;
    .locals 7

    iget-object v0, p0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {p1, p2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gez v0, :cond_3

    iget-object v0, p0, Lq7/x0;->f:Lq7/x0;

    if-nez v0, :cond_0

    aput v2, p4, v2

    invoke-virtual {p0, p3, p2}, Lq7/x0;->b(ILjava/lang/Object;)V

    return-object p0

    :cond_0
    iget v3, v0, Lq7/x0;->e:I

    invoke-virtual {v0, p1, p2, p3, p4}, Lq7/x0;->a(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;

    move-result-object p1

    iput-object p1, p0, Lq7/x0;->f:Lq7/x0;

    aget p2, p4, v2

    if-nez p2, :cond_1

    iget p2, p0, Lq7/x0;->c:I

    add-int/2addr p2, v1

    iput p2, p0, Lq7/x0;->c:I

    :cond_1
    iget-wide v0, p0, Lq7/x0;->d:J

    int-to-long p2, p3

    add-long/2addr v0, p2

    iput-wide v0, p0, Lq7/x0;->d:J

    iget p1, p1, Lq7/x0;->e:I

    if-ne p1, v3, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    :goto_0
    return-object p0

    :cond_3
    if-lez v0, :cond_7

    iget-object v0, p0, Lq7/x0;->g:Lq7/x0;

    if-nez v0, :cond_4

    aput v2, p4, v2

    invoke-virtual {p0, p3, p2}, Lq7/x0;->c(ILjava/lang/Object;)V

    return-object p0

    :cond_4
    iget v3, v0, Lq7/x0;->e:I

    invoke-virtual {v0, p1, p2, p3, p4}, Lq7/x0;->a(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;

    move-result-object p1

    iput-object p1, p0, Lq7/x0;->g:Lq7/x0;

    aget p2, p4, v2

    if-nez p2, :cond_5

    iget p2, p0, Lq7/x0;->c:I

    add-int/2addr p2, v1

    iput p2, p0, Lq7/x0;->c:I

    :cond_5
    iget-wide v0, p0, Lq7/x0;->d:J

    int-to-long p2, p3

    add-long/2addr v0, p2

    iput-wide v0, p0, Lq7/x0;->d:J

    iget p1, p1, Lq7/x0;->e:I

    if-ne p1, v3, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {p0}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    :goto_1
    return-object p0

    :cond_7
    iget p1, p0, Lq7/x0;->b:I

    aput p1, p4, v2

    int-to-long p1, p1

    int-to-long v3, p3

    add-long/2addr p1, v3

    const-wide/32 v5, 0x7fffffff

    cmp-long p1, p1, v5

    if-gtz p1, :cond_8

    goto :goto_2

    :cond_8
    move v1, v2

    :goto_2
    invoke-static {v1}, Lxn/s;->f(Z)V

    iget p1, p0, Lq7/x0;->b:I

    add-int/2addr p1, p3

    iput p1, p0, Lq7/x0;->b:I

    iget-wide p1, p0, Lq7/x0;->d:J

    add-long/2addr p1, v3

    iput-wide p1, p0, Lq7/x0;->d:J

    return-object p0
.end method

.method public final b(ILjava/lang/Object;)V
    .locals 2

    new-instance v0, Lq7/x0;

    invoke-direct {v0, p1, p2}, Lq7/x0;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lq7/x0;->f:Lq7/x0;

    iget-object p2, p0, Lq7/x0;->h:Lq7/x0;

    sget v1, Lq7/y0;->n:I

    iput-object v0, p2, Lq7/x0;->i:Lq7/x0;

    iput-object p2, v0, Lq7/x0;->h:Lq7/x0;

    iput-object p0, v0, Lq7/x0;->i:Lq7/x0;

    iput-object v0, p0, Lq7/x0;->h:Lq7/x0;

    const/4 p2, 0x2

    iget v0, p0, Lq7/x0;->e:I

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lq7/x0;->e:I

    iget p2, p0, Lq7/x0;->c:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lq7/x0;->c:I

    iget-wide v0, p0, Lq7/x0;->d:J

    int-to-long p1, p1

    add-long/2addr v0, p1

    iput-wide v0, p0, Lq7/x0;->d:J

    return-void
.end method

.method public final c(ILjava/lang/Object;)V
    .locals 2

    new-instance v0, Lq7/x0;

    invoke-direct {v0, p1, p2}, Lq7/x0;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lq7/x0;->g:Lq7/x0;

    iget-object p2, p0, Lq7/x0;->i:Lq7/x0;

    sget v1, Lq7/y0;->n:I

    iput-object v0, p0, Lq7/x0;->i:Lq7/x0;

    iput-object p0, v0, Lq7/x0;->h:Lq7/x0;

    iput-object p2, v0, Lq7/x0;->i:Lq7/x0;

    iput-object v0, p2, Lq7/x0;->h:Lq7/x0;

    const/4 p2, 0x2

    iget v0, p0, Lq7/x0;->e:I

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lq7/x0;->e:I

    iget p2, p0, Lq7/x0;->c:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lq7/x0;->c:I

    iget-wide v0, p0, Lq7/x0;->d:J

    int-to-long p1, p1

    add-long/2addr v0, p1

    iput-wide v0, p0, Lq7/x0;->d:J

    return-void
.end method

.method public final d(Ljava/util/Comparator;Ljava/lang/Object;)Lq7/x0;
    .locals 1

    iget-object v0, p0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {p1, p2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_2

    iget-object v0, p0, Lq7/x0;->f:Lq7/x0;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1, p2}, Lq7/x0;->d(Ljava/util/Comparator;Ljava/lang/Object;)Lq7/x0;

    move-result-object p1

    if-eqz p1, :cond_1

    move-object p0, p1

    :cond_1
    :goto_0
    return-object p0

    :cond_2
    if-nez v0, :cond_3

    return-object p0

    :cond_3
    iget-object p0, p0, Lq7/x0;->g:Lq7/x0;

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_1

    :cond_4
    invoke-virtual {p0, p1, p2}, Lq7/x0;->d(Ljava/util/Comparator;Ljava/lang/Object;)Lq7/x0;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method public final e(Ljava/util/Comparator;Ljava/lang/Object;)I
    .locals 2

    iget-object v0, p0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {p1, p2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_1

    iget-object p0, p0, Lq7/x0;->f:Lq7/x0;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lq7/x0;->e(Ljava/util/Comparator;Ljava/lang/Object;)I

    move-result v1

    :goto_0
    return v1

    :cond_1
    if-lez v0, :cond_3

    iget-object p0, p0, Lq7/x0;->g:Lq7/x0;

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p1, p2}, Lq7/x0;->e(Ljava/util/Comparator;Ljava/lang/Object;)I

    move-result v1

    :goto_1
    return v1

    :cond_3
    iget p0, p0, Lq7/x0;->b:I

    return p0
.end method

.method public final f()Lq7/x0;
    .locals 6

    iget v0, p0, Lq7/x0;->b:I

    const/4 v1, 0x0

    iput v1, p0, Lq7/x0;->b:I

    iget-object v1, p0, Lq7/x0;->h:Lq7/x0;

    iget-object v2, p0, Lq7/x0;->i:Lq7/x0;

    sget v3, Lq7/y0;->n:I

    iput-object v2, v1, Lq7/x0;->i:Lq7/x0;

    iput-object v1, v2, Lq7/x0;->h:Lq7/x0;

    iget-object v1, p0, Lq7/x0;->f:Lq7/x0;

    if-nez v1, :cond_0

    iget-object p0, p0, Lq7/x0;->g:Lq7/x0;

    return-object p0

    :cond_0
    iget-object v2, p0, Lq7/x0;->g:Lq7/x0;

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    iget v3, v1, Lq7/x0;->e:I

    iget v4, v2, Lq7/x0;->e:I

    if-lt v3, v4, :cond_2

    iget-object v2, p0, Lq7/x0;->h:Lq7/x0;

    invoke-virtual {v1, v2}, Lq7/x0;->l(Lq7/x0;)Lq7/x0;

    move-result-object v1

    iput-object v1, v2, Lq7/x0;->f:Lq7/x0;

    iget-object v1, p0, Lq7/x0;->g:Lq7/x0;

    iput-object v1, v2, Lq7/x0;->g:Lq7/x0;

    iget v1, p0, Lq7/x0;->c:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v2, Lq7/x0;->c:I

    iget-wide v3, p0, Lq7/x0;->d:J

    int-to-long v0, v0

    sub-long/2addr v3, v0

    iput-wide v3, v2, Lq7/x0;->d:J

    invoke-virtual {v2}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    return-object p0

    :cond_2
    iget-object v1, p0, Lq7/x0;->i:Lq7/x0;

    invoke-virtual {v2, v1}, Lq7/x0;->m(Lq7/x0;)Lq7/x0;

    move-result-object v2

    iput-object v2, v1, Lq7/x0;->g:Lq7/x0;

    iget-object v2, p0, Lq7/x0;->f:Lq7/x0;

    iput-object v2, v1, Lq7/x0;->f:Lq7/x0;

    iget v2, p0, Lq7/x0;->c:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lq7/x0;->c:I

    iget-wide v2, p0, Lq7/x0;->d:J

    int-to-long v4, v0

    sub-long/2addr v2, v4

    iput-wide v2, v1, Lq7/x0;->d:J

    invoke-virtual {v1}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    return-object p0
.end method

.method public final g(Ljava/util/Comparator;Ljava/lang/Object;)Lq7/x0;
    .locals 1

    iget-object v0, p0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {p1, p2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lq7/x0;->g:Lq7/x0;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1, p2}, Lq7/x0;->g(Ljava/util/Comparator;Ljava/lang/Object;)Lq7/x0;

    move-result-object p1

    if-eqz p1, :cond_1

    move-object p0, p1

    :cond_1
    :goto_0
    return-object p0

    :cond_2
    if-nez v0, :cond_3

    return-object p0

    :cond_3
    iget-object p0, p0, Lq7/x0;->f:Lq7/x0;

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_1

    :cond_4
    invoke-virtual {p0, p1, p2}, Lq7/x0;->g(Ljava/util/Comparator;Ljava/lang/Object;)Lq7/x0;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method public final h()Lq7/x0;
    .locals 5

    iget-object v0, p0, Lq7/x0;->f:Lq7/x0;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    iget v2, v0, Lq7/x0;->e:I

    :goto_0
    iget-object v3, p0, Lq7/x0;->g:Lq7/x0;

    if-nez v3, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    iget v4, v3, Lq7/x0;->e:I

    :goto_1
    sub-int/2addr v2, v4

    const/4 v4, -0x2

    if-eq v2, v4, :cond_6

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2

    invoke-virtual {p0}, Lq7/x0;->j()V

    return-object p0

    :cond_2
    iget-object v2, v0, Lq7/x0;->f:Lq7/x0;

    if-nez v2, :cond_3

    move v2, v1

    goto :goto_2

    :cond_3
    iget v2, v2, Lq7/x0;->e:I

    :goto_2
    iget-object v3, v0, Lq7/x0;->g:Lq7/x0;

    if-nez v3, :cond_4

    goto :goto_3

    :cond_4
    iget v1, v3, Lq7/x0;->e:I

    :goto_3
    sub-int/2addr v2, v1

    if-gez v2, :cond_5

    invoke-virtual {v0}, Lq7/x0;->n()Lq7/x0;

    move-result-object v0

    iput-object v0, p0, Lq7/x0;->f:Lq7/x0;

    :cond_5
    invoke-virtual {p0}, Lq7/x0;->o()Lq7/x0;

    move-result-object p0

    return-object p0

    :cond_6
    iget-object v0, v3, Lq7/x0;->f:Lq7/x0;

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_4

    :cond_7
    iget v0, v0, Lq7/x0;->e:I

    :goto_4
    iget-object v2, v3, Lq7/x0;->g:Lq7/x0;

    if-nez v2, :cond_8

    goto :goto_5

    :cond_8
    iget v1, v2, Lq7/x0;->e:I

    :goto_5
    sub-int/2addr v0, v1

    if-lez v0, :cond_9

    invoke-virtual {v3}, Lq7/x0;->o()Lq7/x0;

    move-result-object v0

    iput-object v0, p0, Lq7/x0;->g:Lq7/x0;

    :cond_9
    invoke-virtual {p0}, Lq7/x0;->n()Lq7/x0;

    move-result-object p0

    return-object p0
.end method

.method public final i()V
    .locals 8

    iget-object v0, p0, Lq7/x0;->f:Lq7/x0;

    sget v1, Lq7/y0;->n:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    iget v2, v0, Lq7/x0;->c:I

    :goto_0
    add-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lq7/x0;->g:Lq7/x0;

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    iget v1, v3, Lq7/x0;->c:I

    :goto_1
    add-int/2addr v1, v2

    iput v1, p0, Lq7/x0;->c:I

    iget v1, p0, Lq7/x0;->b:I

    int-to-long v1, v1

    const-wide/16 v4, 0x0

    if-nez v0, :cond_2

    move-wide v6, v4

    goto :goto_2

    :cond_2
    iget-wide v6, v0, Lq7/x0;->d:J

    :goto_2
    add-long/2addr v6, v1

    if-nez v3, :cond_3

    goto :goto_3

    :cond_3
    iget-wide v4, v3, Lq7/x0;->d:J

    :goto_3
    add-long/2addr v4, v6

    iput-wide v4, p0, Lq7/x0;->d:J

    invoke-virtual {p0}, Lq7/x0;->j()V

    return-void
.end method

.method public final j()V
    .locals 3

    iget-object v0, p0, Lq7/x0;->f:Lq7/x0;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    iget v0, v0, Lq7/x0;->e:I

    :goto_0
    iget-object v2, p0, Lq7/x0;->g:Lq7/x0;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    iget v1, v2, Lq7/x0;->e:I

    :goto_1
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lq7/x0;->e:I

    return-void
.end method

.method public final k(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;
    .locals 2

    iget-object v0, p0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {p1, p2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_4

    iget-object v0, p0, Lq7/x0;->f:Lq7/x0;

    if-nez v0, :cond_0

    aput v1, p4, v1

    return-object p0

    :cond_0
    invoke-virtual {v0, p1, p2, p3, p4}, Lq7/x0;->k(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;

    move-result-object p1

    iput-object p1, p0, Lq7/x0;->f:Lq7/x0;

    aget p1, p4, v1

    if-lez p1, :cond_2

    if-lt p3, p1, :cond_1

    iget p2, p0, Lq7/x0;->c:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lq7/x0;->c:I

    iget-wide p2, p0, Lq7/x0;->d:J

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lq7/x0;->d:J

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lq7/x0;->d:J

    int-to-long p2, p3

    sub-long/2addr v0, p2

    iput-wide v0, p0, Lq7/x0;->d:J

    :cond_2
    :goto_0
    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    :goto_1
    return-object p0

    :cond_4
    if-lez v0, :cond_8

    iget-object v0, p0, Lq7/x0;->g:Lq7/x0;

    if-nez v0, :cond_5

    aput v1, p4, v1

    return-object p0

    :cond_5
    invoke-virtual {v0, p1, p2, p3, p4}, Lq7/x0;->k(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;

    move-result-object p1

    iput-object p1, p0, Lq7/x0;->g:Lq7/x0;

    aget p1, p4, v1

    if-lez p1, :cond_7

    if-lt p3, p1, :cond_6

    iget p2, p0, Lq7/x0;->c:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lq7/x0;->c:I

    iget-wide p2, p0, Lq7/x0;->d:J

    int-to-long v0, p1

    sub-long/2addr p2, v0

    iput-wide p2, p0, Lq7/x0;->d:J

    goto :goto_2

    :cond_6
    iget-wide p1, p0, Lq7/x0;->d:J

    int-to-long p3, p3

    sub-long/2addr p1, p3

    iput-wide p1, p0, Lq7/x0;->d:J

    :cond_7
    :goto_2
    invoke-virtual {p0}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    return-object p0

    :cond_8
    iget p1, p0, Lq7/x0;->b:I

    aput p1, p4, v1

    if-lt p3, p1, :cond_9

    invoke-virtual {p0}, Lq7/x0;->f()Lq7/x0;

    move-result-object p0

    return-object p0

    :cond_9
    sub-int/2addr p1, p3

    iput p1, p0, Lq7/x0;->b:I

    iget-wide p1, p0, Lq7/x0;->d:J

    int-to-long p3, p3

    sub-long/2addr p1, p3

    iput-wide p1, p0, Lq7/x0;->d:J

    return-object p0
.end method

.method public final l(Lq7/x0;)Lq7/x0;
    .locals 4

    iget-object v0, p0, Lq7/x0;->g:Lq7/x0;

    if-nez v0, :cond_0

    iget-object p0, p0, Lq7/x0;->f:Lq7/x0;

    return-object p0

    :cond_0
    invoke-virtual {v0, p1}, Lq7/x0;->l(Lq7/x0;)Lq7/x0;

    move-result-object v0

    iput-object v0, p0, Lq7/x0;->g:Lq7/x0;

    iget v0, p0, Lq7/x0;->c:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lq7/x0;->c:I

    iget-wide v0, p0, Lq7/x0;->d:J

    iget p1, p1, Lq7/x0;->b:I

    int-to-long v2, p1

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lq7/x0;->d:J

    invoke-virtual {p0}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    return-object p0
.end method

.method public final m(Lq7/x0;)Lq7/x0;
    .locals 4

    iget-object v0, p0, Lq7/x0;->f:Lq7/x0;

    if-nez v0, :cond_0

    iget-object p0, p0, Lq7/x0;->g:Lq7/x0;

    return-object p0

    :cond_0
    invoke-virtual {v0, p1}, Lq7/x0;->m(Lq7/x0;)Lq7/x0;

    move-result-object v0

    iput-object v0, p0, Lq7/x0;->f:Lq7/x0;

    iget v0, p0, Lq7/x0;->c:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lq7/x0;->c:I

    iget-wide v0, p0, Lq7/x0;->d:J

    iget p1, p1, Lq7/x0;->b:I

    int-to-long v2, p1

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lq7/x0;->d:J

    invoke-virtual {p0}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    return-object p0
.end method

.method public final n()Lq7/x0;
    .locals 3

    iget-object v0, p0, Lq7/x0;->g:Lq7/x0;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    iget-object v1, v0, Lq7/x0;->f:Lq7/x0;

    iput-object v1, p0, Lq7/x0;->g:Lq7/x0;

    iput-object p0, v0, Lq7/x0;->f:Lq7/x0;

    iget-wide v1, p0, Lq7/x0;->d:J

    iput-wide v1, v0, Lq7/x0;->d:J

    iget v1, p0, Lq7/x0;->c:I

    iput v1, v0, Lq7/x0;->c:I

    invoke-virtual {p0}, Lq7/x0;->i()V

    invoke-virtual {v0}, Lq7/x0;->j()V

    return-object v0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public final o()Lq7/x0;
    .locals 3

    iget-object v0, p0, Lq7/x0;->f:Lq7/x0;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    iget-object v1, v0, Lq7/x0;->g:Lq7/x0;

    iput-object v1, p0, Lq7/x0;->f:Lq7/x0;

    iput-object p0, v0, Lq7/x0;->g:Lq7/x0;

    iget-wide v1, p0, Lq7/x0;->d:J

    iput-wide v1, v0, Lq7/x0;->d:J

    iget v1, p0, Lq7/x0;->c:I

    iput v1, v0, Lq7/x0;->c:I

    invoke-virtual {p0}, Lq7/x0;->i()V

    invoke-virtual {v0}, Lq7/x0;->j()V

    return-object v0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public final p(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;
    .locals 2

    iget-object v0, p0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {p1, p2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_3

    iget-object v0, p0, Lq7/x0;->f:Lq7/x0;

    if-nez v0, :cond_0

    aput v1, p4, v1

    return-object p0

    :cond_0
    invoke-virtual {v0, p1, p2, p3, p4}, Lq7/x0;->p(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;

    move-result-object p1

    iput-object p1, p0, Lq7/x0;->f:Lq7/x0;

    aget p1, p4, v1

    if-ne p1, p3, :cond_2

    if-eqz p1, :cond_1

    iget p2, p0, Lq7/x0;->c:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lq7/x0;->c:I

    :cond_1
    iget-wide p2, p0, Lq7/x0;->d:J

    sub-int/2addr v1, p1

    int-to-long v0, v1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lq7/x0;->d:J

    :cond_2
    invoke-virtual {p0}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    return-object p0

    :cond_3
    if-lez v0, :cond_7

    iget-object v0, p0, Lq7/x0;->g:Lq7/x0;

    if-nez v0, :cond_4

    aput v1, p4, v1

    return-object p0

    :cond_4
    invoke-virtual {v0, p1, p2, p3, p4}, Lq7/x0;->p(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;

    move-result-object p1

    iput-object p1, p0, Lq7/x0;->g:Lq7/x0;

    aget p1, p4, v1

    if-ne p1, p3, :cond_6

    if-eqz p1, :cond_5

    iget p2, p0, Lq7/x0;->c:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lq7/x0;->c:I

    :cond_5
    iget-wide p2, p0, Lq7/x0;->d:J

    sub-int/2addr v1, p1

    int-to-long v0, v1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lq7/x0;->d:J

    :cond_6
    invoke-virtual {p0}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    return-object p0

    :cond_7
    iget p1, p0, Lq7/x0;->b:I

    aput p1, p4, v1

    if-ne p3, p1, :cond_8

    invoke-virtual {p0}, Lq7/x0;->f()Lq7/x0;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method public final q(Ljava/util/Comparator;Ljava/lang/Object;[I)Lq7/x0;
    .locals 2

    iget-object v0, p0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {p1, p2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_2

    iget-object v0, p0, Lq7/x0;->f:Lq7/x0;

    if-nez v0, :cond_0

    aput v1, p3, v1

    return-object p0

    :cond_0
    invoke-virtual {v0, p1, p2, p3}, Lq7/x0;->q(Ljava/util/Comparator;Ljava/lang/Object;[I)Lq7/x0;

    move-result-object p1

    iput-object p1, p0, Lq7/x0;->f:Lq7/x0;

    aget p1, p3, v1

    if-eqz p1, :cond_1

    iget p2, p0, Lq7/x0;->c:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lq7/x0;->c:I

    :cond_1
    iget-wide p2, p0, Lq7/x0;->d:J

    sub-int/2addr v1, p1

    int-to-long v0, v1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lq7/x0;->d:J

    invoke-virtual {p0}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    return-object p0

    :cond_2
    if-lez v0, :cond_5

    iget-object v0, p0, Lq7/x0;->g:Lq7/x0;

    if-nez v0, :cond_3

    aput v1, p3, v1

    return-object p0

    :cond_3
    invoke-virtual {v0, p1, p2, p3}, Lq7/x0;->q(Ljava/util/Comparator;Ljava/lang/Object;[I)Lq7/x0;

    move-result-object p1

    iput-object p1, p0, Lq7/x0;->g:Lq7/x0;

    aget p1, p3, v1

    if-eqz p1, :cond_4

    iget p2, p0, Lq7/x0;->c:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lq7/x0;->c:I

    :cond_4
    iget-wide p2, p0, Lq7/x0;->d:J

    sub-int/2addr v1, p1

    int-to-long v0, v1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lq7/x0;->d:J

    invoke-virtual {p0}, Lq7/x0;->h()Lq7/x0;

    move-result-object p0

    return-object p0

    :cond_5
    iget p1, p0, Lq7/x0;->b:I

    aput p1, p3, v1

    invoke-virtual {p0}, Lq7/x0;->f()Lq7/x0;

    move-result-object p0

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lq7/x0;->b:I

    new-instance v1, Lq7/z;

    iget-object p0, p0, Lq7/x0;->a:Ljava/lang/Object;

    invoke-direct {v1, v0, p0}, Lq7/z;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1}, Lq7/x;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
