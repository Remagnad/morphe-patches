.class public final Lq7/y0;
.super Lq7/e;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final synthetic n:I


# instance fields
.field public final transient k:Lr6/c;

.field public final transient l:Lq7/k;

.field public final transient m:Lq7/x0;


# direct methods
.method public constructor <init>(Lq7/b0;)V
    .locals 9

    .line 1
    invoke-direct {p0, p1}, Lq7/e;-><init>(Ljava/util/Comparator;)V

    .line 2
    new-instance v8, Lq7/k;

    const/4 v2, 0x0

    const/4 v3, 0x0

    sget-object v7, Lq7/f;->e:Lq7/f;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, v8

    move-object v1, p1

    move-object v4, v7

    invoke-direct/range {v0 .. v7}, Lq7/k;-><init>(Ljava/util/Comparator;ZLjava/lang/Object;Lq7/f;ZLjava/lang/Object;Lq7/f;)V

    .line 3
    iput-object v8, p0, Lq7/y0;->l:Lq7/k;

    .line 4
    new-instance p1, Lq7/x0;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lq7/x0;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lq7/y0;->m:Lq7/x0;

    .line 5
    iput-object p1, p1, Lq7/x0;->i:Lq7/x0;

    .line 6
    iput-object p1, p1, Lq7/x0;->h:Lq7/x0;

    .line 7
    new-instance p1, Lr6/c;

    invoke-direct {p1}, Lr6/c;-><init>()V

    iput-object p1, p0, Lq7/y0;->k:Lr6/c;

    return-void
.end method

.method public constructor <init>(Lr6/c;Lq7/k;Lq7/x0;)V
    .locals 1

    .line 8
    iget-object v0, p2, Lq7/k;->e:Ljava/util/Comparator;

    .line 9
    invoke-direct {p0, v0}, Lq7/e;-><init>(Ljava/util/Comparator;)V

    .line 10
    iput-object p1, p0, Lq7/y0;->k:Lr6/c;

    .line 11
    iput-object p2, p0, Lq7/y0;->l:Lq7/k;

    .line 12
    iput-object p3, p0, Lq7/y0;->m:Lq7/x0;

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 5

    iget-object v0, p0, Lq7/y0;->l:Lq7/k;

    iget-boolean v1, v0, Lq7/k;->h:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iget-boolean v0, v0, Lq7/k;->k:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lq7/y0;->m:Lq7/x0;

    iget-object v1, v0, Lq7/x0;->i:Lq7/x0;

    :goto_0
    const/4 v3, 0x0

    if-eq v1, v0, :cond_0

    iget-object v4, v1, Lq7/x0;->i:Lq7/x0;

    iput v2, v1, Lq7/x0;->b:I

    iput-object v3, v1, Lq7/x0;->f:Lq7/x0;

    iput-object v3, v1, Lq7/x0;->g:Lq7/x0;

    iput-object v3, v1, Lq7/x0;->h:Lq7/x0;

    iput-object v3, v1, Lq7/x0;->i:Lq7/x0;

    move-object v1, v4

    goto :goto_0

    :cond_0
    iput-object v0, v0, Lq7/x0;->i:Lq7/x0;

    iput-object v0, v0, Lq7/x0;->h:Lq7/x0;

    iget-object p0, p0, Lq7/y0;->k:Lr6/c;

    iput-object v3, p0, Lr6/c;->h:Ljava/lang/Object;

    goto :goto_2

    :cond_1
    new-instance v0, Lq7/t0;

    invoke-direct {v0, p0, v2}, Lq7/t0;-><init>(Lq7/y0;I)V

    :goto_1
    invoke-virtual {v0}, Lq7/t0;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v0}, Lq7/t0;->next()Ljava/lang/Object;

    invoke-virtual {v0}, Lq7/t0;->remove()V

    goto :goto_1

    :cond_2
    :goto_2
    return-void
.end method

.method public final d(ILjava/lang/Object;)Z
    .locals 5

    const-string v0, "newCount"

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lk9/c;->i(ILjava/lang/String;)V

    const-string v0, "oldCount"

    invoke-static {p1, v0}, Lk9/c;->i(ILjava/lang/String;)V

    iget-object v0, p0, Lq7/y0;->l:Lq7/k;

    invoke-virtual {v0, p2}, Lq7/k;->a(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lxn/s;->f(Z)V

    iget-object v0, p0, Lq7/y0;->k:Lr6/c;

    invoke-virtual {v0}, Lr6/c;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq7/x0;

    const/4 v3, 0x1

    if-nez v2, :cond_1

    if-nez p1, :cond_0

    return v3

    :cond_0
    return v1

    :cond_1
    new-array v4, v3, [I

    iget-object p0, p0, Lq7/e;->i:Ljava/util/Comparator;

    invoke-virtual {v2, p0, p2, p1, v4}, Lq7/x0;->p(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Lr6/c;->g(Lq7/x0;Lq7/x0;)V

    aget p0, v4, v1

    if-ne p0, p1, :cond_2

    move v1, v3

    :cond_2
    return v1
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 2

    new-instance v0, Lq7/a0;

    invoke-virtual {p0}, Lq7/c;->entrySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Lq7/b;

    invoke-virtual {v1}, Lq7/b;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lq7/a0;-><init>(Lq7/v;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public final j(Ljava/lang/Object;)I
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lq7/y0;->k:Lr6/c;

    invoke-virtual {v1}, Lr6/c;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq7/x0;

    iget-object v2, p0, Lq7/y0;->l:Lq7/k;

    invoke-virtual {v2, p1}, Lq7/k;->a(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lq7/e;->i:Ljava/util/Comparator;

    invoke-virtual {v1, p0, p1}, Lq7/x0;->e(Ljava/util/Comparator;Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_1
    :goto_0
    return v0
.end method

.method public final l(ILjava/lang/Object;)I
    .locals 5

    const-string v0, "occurrences"

    invoke-static {p1, v0}, Lk9/c;->i(ILjava/lang/String;)V

    if-nez p1, :cond_0

    invoke-virtual {p0, p2}, Lq7/y0;->j(Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_0
    iget-object v0, p0, Lq7/y0;->k:Lr6/c;

    invoke-virtual {v0}, Lr6/c;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq7/x0;

    const/4 v2, 0x1

    new-array v2, v2, [I

    const/4 v3, 0x0

    :try_start_0
    iget-object v4, p0, Lq7/y0;->l:Lq7/k;

    invoke-virtual {v4, p2}, Lq7/k;->a(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lq7/e;->i:Ljava/util/Comparator;

    invoke-virtual {v1, p0, p2, p1, v2}, Lq7/x0;->k(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v0, v1, p0}, Lr6/c;->g(Lq7/x0;Lq7/x0;)V

    aget p0, v2, v3

    return p0

    :catch_0
    :cond_2
    :goto_0
    return v3
.end method

.method public final n(Ljava/lang/Object;Lq7/f;)Lq7/o0;
    .locals 10

    new-instance v0, Lq7/y0;

    iget-object v2, p0, Lq7/e;->i:Ljava/util/Comparator;

    new-instance v9, Lq7/k;

    const/4 v3, 0x0

    const/4 v4, 0x0

    sget-object v5, Lq7/f;->e:Lq7/f;

    const/4 v6, 0x1

    move-object v1, v9

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v1 .. v8}, Lq7/k;-><init>(Ljava/util/Comparator;ZLjava/lang/Object;Lq7/f;ZLjava/lang/Object;Lq7/f;)V

    iget-object p1, p0, Lq7/y0;->l:Lq7/k;

    invoke-virtual {p1, v9}, Lq7/k;->b(Lq7/k;)Lq7/k;

    move-result-object p1

    iget-object p2, p0, Lq7/y0;->m:Lq7/x0;

    iget-object p0, p0, Lq7/y0;->k:Lr6/c;

    invoke-direct {v0, p0, p1, p2}, Lq7/y0;-><init>(Lr6/c;Lq7/k;Lq7/x0;)V

    return-object v0
.end method

.method public final q(Ljava/lang/Object;Lq7/f;)Lq7/o0;
    .locals 10

    new-instance v0, Lq7/y0;

    iget-object v2, p0, Lq7/e;->i:Ljava/util/Comparator;

    new-instance v9, Lq7/k;

    const/4 v3, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    sget-object v8, Lq7/f;->e:Lq7/f;

    move-object v1, v9

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v1 .. v8}, Lq7/k;-><init>(Ljava/util/Comparator;ZLjava/lang/Object;Lq7/f;ZLjava/lang/Object;Lq7/f;)V

    iget-object p1, p0, Lq7/y0;->l:Lq7/k;

    invoke-virtual {p1, v9}, Lq7/k;->b(Lq7/k;)Lq7/k;

    move-result-object p1

    iget-object p2, p0, Lq7/y0;->m:Lq7/x0;

    iget-object p0, p0, Lq7/y0;->k:Lr6/c;

    invoke-direct {v0, p0, p1, p2}, Lq7/y0;-><init>(Lr6/c;Lq7/k;Lq7/x0;)V

    return-object v0
.end method

.method public final s(ILjava/lang/Object;)I
    .locals 4

    const-string v0, "occurrences"

    invoke-static {p1, v0}, Lk9/c;->i(ILjava/lang/String;)V

    if-nez p1, :cond_0

    invoke-virtual {p0, p2}, Lq7/y0;->j(Ljava/lang/Object;)I

    move-result p0

    return p0

    :cond_0
    iget-object v0, p0, Lq7/y0;->l:Lq7/k;

    invoke-virtual {v0, p2}, Lq7/k;->a(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lxn/s;->f(Z)V

    iget-object v0, p0, Lq7/y0;->k:Lr6/c;

    invoke-virtual {v0}, Lr6/c;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq7/x0;

    const/4 v2, 0x0

    iget-object v3, p0, Lq7/e;->i:Ljava/util/Comparator;

    if-nez v1, :cond_1

    invoke-interface {v3, p2, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    new-instance v3, Lq7/x0;

    invoke-direct {v3, p1, p2}, Lq7/x0;-><init>(ILjava/lang/Object;)V

    iget-object p0, p0, Lq7/y0;->m:Lq7/x0;

    iput-object v3, p0, Lq7/x0;->i:Lq7/x0;

    iput-object p0, v3, Lq7/x0;->h:Lq7/x0;

    iput-object p0, v3, Lq7/x0;->i:Lq7/x0;

    iput-object v3, p0, Lq7/x0;->h:Lq7/x0;

    invoke-virtual {v0, v1, v3}, Lr6/c;->g(Lq7/x0;Lq7/x0;)V

    return v2

    :cond_1
    const/4 p0, 0x1

    new-array p0, p0, [I

    invoke-virtual {v1, v3, p2, p1, p0}, Lq7/x0;->a(Ljava/util/Comparator;Ljava/lang/Object;I[I)Lq7/x0;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lr6/c;->g(Lq7/x0;Lq7/x0;)V

    aget p0, p0, v2

    return p0
.end method

.method public final size()I
    .locals 4

    sget-object v0, Lq7/w0;->e:Lq7/u0;

    invoke-virtual {p0, v0}, Lq7/y0;->v(Lq7/w0;)J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const p0, 0x7fffffff

    goto :goto_0

    :cond_0
    const-wide/32 v2, -0x80000000

    cmp-long p0, v0, v2

    if-gez p0, :cond_1

    const/high16 p0, -0x80000000

    goto :goto_0

    :cond_1
    long-to-int p0, v0

    :goto_0
    return p0
.end method

.method public final t(Lq7/w0;Lq7/x0;)J
    .locals 4

    if-nez p2, :cond_0

    const-wide/16 p0, 0x0

    return-wide p0

    :cond_0
    iget-object v0, p0, Lq7/y0;->l:Lq7/k;

    iget-object v1, v0, Lq7/k;->l:Ljava/lang/Object;

    iget-object v2, p0, Lq7/e;->i:Ljava/util/Comparator;

    iget-object v3, p2, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {v2, v1, v3}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v1

    if-lez v1, :cond_1

    iget-object p2, p2, Lq7/x0;->g:Lq7/x0;

    invoke-virtual {p0, p1, p2}, Lq7/y0;->t(Lq7/w0;Lq7/x0;)J

    move-result-wide p0

    return-wide p0

    :cond_1
    if-nez v1, :cond_4

    iget-object p0, v0, Lq7/k;->m:Lq7/f;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-ne p0, v0, :cond_2

    iget-object p0, p2, Lq7/x0;->g:Lq7/x0;

    invoke-virtual {p1, p0}, Lq7/w0;->b(Lq7/x0;)J

    move-result-wide p0

    return-wide p0

    :cond_2
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :cond_3
    invoke-virtual {p1, p2}, Lq7/w0;->a(Lq7/x0;)I

    move-result p0

    int-to-long v0, p0

    iget-object p0, p2, Lq7/x0;->g:Lq7/x0;

    invoke-virtual {p1, p0}, Lq7/w0;->b(Lq7/x0;)J

    move-result-wide p0

    add-long/2addr p0, v0

    return-wide p0

    :cond_4
    iget-object v0, p2, Lq7/x0;->g:Lq7/x0;

    invoke-virtual {p1, v0}, Lq7/w0;->b(Lq7/x0;)J

    move-result-wide v0

    invoke-virtual {p1, p2}, Lq7/w0;->a(Lq7/x0;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iget-object p2, p2, Lq7/x0;->f:Lq7/x0;

    invoke-virtual {p0, p1, p2}, Lq7/y0;->t(Lq7/w0;Lq7/x0;)J

    move-result-wide p0

    add-long/2addr p0, v0

    return-wide p0
.end method

.method public final u(Lq7/w0;Lq7/x0;)J
    .locals 4

    if-nez p2, :cond_0

    const-wide/16 p0, 0x0

    return-wide p0

    :cond_0
    iget-object v0, p0, Lq7/y0;->l:Lq7/k;

    iget-object v1, v0, Lq7/k;->i:Ljava/lang/Object;

    iget-object v2, p0, Lq7/e;->i:Ljava/util/Comparator;

    iget-object v3, p2, Lq7/x0;->a:Ljava/lang/Object;

    invoke-interface {v2, v1, v3}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v1

    if-gez v1, :cond_1

    iget-object p2, p2, Lq7/x0;->f:Lq7/x0;

    invoke-virtual {p0, p1, p2}, Lq7/y0;->u(Lq7/w0;Lq7/x0;)J

    move-result-wide p0

    return-wide p0

    :cond_1
    if-nez v1, :cond_4

    iget-object p0, v0, Lq7/k;->j:Lq7/f;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-ne p0, v0, :cond_2

    iget-object p0, p2, Lq7/x0;->f:Lq7/x0;

    invoke-virtual {p1, p0}, Lq7/w0;->b(Lq7/x0;)J

    move-result-wide p0

    return-wide p0

    :cond_2
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :cond_3
    invoke-virtual {p1, p2}, Lq7/w0;->a(Lq7/x0;)I

    move-result p0

    int-to-long v0, p0

    iget-object p0, p2, Lq7/x0;->f:Lq7/x0;

    invoke-virtual {p1, p0}, Lq7/w0;->b(Lq7/x0;)J

    move-result-wide p0

    add-long/2addr p0, v0

    return-wide p0

    :cond_4
    iget-object v0, p2, Lq7/x0;->f:Lq7/x0;

    invoke-virtual {p1, v0}, Lq7/w0;->b(Lq7/x0;)J

    move-result-wide v0

    invoke-virtual {p1, p2}, Lq7/w0;->a(Lq7/x0;)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iget-object p2, p2, Lq7/x0;->g:Lq7/x0;

    invoke-virtual {p0, p1, p2}, Lq7/y0;->u(Lq7/w0;Lq7/x0;)J

    move-result-wide p0

    add-long/2addr p0, v0

    return-wide p0
.end method

.method public final v(Lq7/w0;)J
    .locals 6

    iget-object v0, p0, Lq7/y0;->k:Lr6/c;

    invoke-virtual {v0}, Lr6/c;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq7/x0;

    invoke-virtual {p1, v0}, Lq7/w0;->b(Lq7/x0;)J

    move-result-wide v1

    iget-object v3, p0, Lq7/y0;->l:Lq7/k;

    iget-boolean v4, v3, Lq7/k;->h:Z

    if-eqz v4, :cond_0

    invoke-virtual {p0, p1, v0}, Lq7/y0;->u(Lq7/w0;Lq7/x0;)J

    move-result-wide v4

    sub-long/2addr v1, v4

    :cond_0
    iget-boolean v3, v3, Lq7/k;->k:Z

    if-eqz v3, :cond_1

    invoke-virtual {p0, p1, v0}, Lq7/y0;->t(Lq7/w0;Lq7/x0;)J

    move-result-wide p0

    sub-long/2addr v1, p0

    :cond_1
    return-wide v1
.end method

.method public final w(Ljava/lang/Object;)V
    .locals 3

    const/4 v0, 0x0

    const-string v1, "count"

    invoke-static {v0, v1}, Lk9/c;->i(ILjava/lang/String;)V

    iget-object v0, p0, Lq7/y0;->l:Lq7/k;

    invoke-virtual {v0, p1}, Lq7/k;->a(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lq7/y0;->k:Lr6/c;

    invoke-virtual {v0}, Lr6/c;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq7/x0;

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x1

    new-array v2, v2, [I

    iget-object p0, p0, Lq7/e;->i:Ljava/util/Comparator;

    invoke-virtual {v1, p0, p1, v2}, Lq7/x0;->q(Ljava/util/Comparator;Ljava/lang/Object;[I)Lq7/x0;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lr6/c;->g(Lq7/x0;Lq7/x0;)V

    return-void
.end method
