.class public abstract Lf3/m;
.super Lk/d;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lf3/d0;I)V
    .locals 2

    const/4 v0, 0x1

    const-string v1, "database"

    if-eq p2, v0, :cond_0

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lk/d;-><init>(Lf3/d0;)V

    return-void

    :cond_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lk/d;-><init>(Lf3/d0;)V

    return-void
.end method


# virtual methods
.method public abstract i(Lk3/j;Ljava/lang/Object;)V
.end method

.method public final j(Ljava/lang/Object;)I
    .locals 1

    invoke-virtual {p0}, Lk/d;->c()Lk3/j;

    move-result-object v0

    :try_start_0
    invoke-virtual {p0, v0, p1}, Lf3/m;->i(Lk3/j;Ljava/lang/Object;)V

    invoke-interface {v0}, Lk3/j;->l()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0, v0}, Lk/d;->h(Lk3/j;)V

    return p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0, v0}, Lk/d;->h(Lk3/j;)V

    throw p1
.end method

.method public final k(Ljava/lang/Object;)V
    .locals 1

    invoke-virtual {p0}, Lk/d;->c()Lk3/j;

    move-result-object v0

    :try_start_0
    invoke-virtual {p0, v0, p1}, Lf3/m;->i(Lk3/j;Ljava/lang/Object;)V

    invoke-interface {v0}, Lk3/j;->V()J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0, v0}, Lk/d;->h(Lk3/j;)V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0, v0}, Lk/d;->h(Lk3/j;)V

    throw p1
.end method

.method public final l(Ljava/util/List;)Lom/b;
    .locals 4

    const-string v0, "entities"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lk/d;->c()Lk3/j;

    move-result-object v0

    :try_start_0
    new-instance v1, Lom/b;

    invoke-direct {v1}, Lom/b;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lf3/m;->i(Lk3/j;Ljava/lang/Object;)V

    invoke-interface {v0}, Lk3/j;->V()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Lom/b;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {v1}, Luh/a;->g(Ljava/util/List;)Lom/b;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0, v0}, Lk/d;->h(Lk3/j;)V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0, v0}, Lk/d;->h(Lk3/j;)V

    throw p1
.end method
