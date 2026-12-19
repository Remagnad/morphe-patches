.class public final Ltn/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lrn/d;


# static fields
.field public static final f:Ljava/util/List;

.field public static final g:Ljava/util/List;


# instance fields
.field public final a:Lrn/g;

.field public final b:Lqn/e;

.field public final c:Ltn/u;

.field public d:Ltn/z;

.field public final e:Lnn/u;


# direct methods
.method public static constructor <clinit>()V
    .locals 12

    const-string v0, "connection"

    const-string v1, "host"

    const-string v2, "keep-alive"

    const-string v3, "proxy-connection"

    const-string v4, "te"

    const-string v5, "transfer-encoding"

    const-string v6, "encoding"

    const-string v7, "upgrade"

    const-string v8, ":method"

    const-string v9, ":path"

    const-string v10, ":scheme"

    const-string v11, ":authority"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lon/c;->n([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Ltn/i;->f:Ljava/util/List;

    const-string v1, "connection"

    const-string v2, "host"

    const-string v3, "keep-alive"

    const-string v4, "proxy-connection"

    const-string v5, "te"

    const-string v6, "transfer-encoding"

    const-string v7, "encoding"

    const-string v8, "upgrade"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lon/c;->n([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Ltn/i;->g:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lnn/t;Lrn/g;Lqn/e;Ltn/u;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ltn/i;->a:Lrn/g;

    iput-object p3, p0, Ltn/i;->b:Lqn/e;

    iput-object p4, p0, Ltn/i;->c:Ltn/u;

    sget-object p2, Lnn/u;->l:Lnn/u;

    iget-object p1, p1, Lnn/t;->h:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p2, Lnn/u;->k:Lnn/u;

    :goto_0
    iput-object p2, p0, Ltn/i;->e:Lnn/u;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object p0, p0, Ltn/i;->d:Ltn/z;

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ltn/z;->f:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ltn/z;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "reply before requesting the sink"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Ltn/z;->h:Ltn/x;

    invoke-virtual {p0}, Ltn/x;->close()V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final b(Lnn/a0;)Lnn/b0;
    .locals 4

    iget-object v0, p0, Ltn/i;->b:Lqn/e;

    iget-object v0, v0, Lqn/e;->f:Lqh/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "Content-Type"

    invoke-virtual {p1, v0}, Lnn/a0;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lrn/f;->a(Lnn/a0;)J

    move-result-wide v1

    new-instance p1, Ltn/h;

    iget-object v3, p0, Ltn/i;->d:Ltn/z;

    iget-object v3, v3, Ltn/z;->g:Ltn/y;

    invoke-direct {p1, p0, v3}, Ltn/h;-><init>(Ltn/i;Ltn/y;)V

    new-instance p0, Lnn/b0;

    sget-object v3, Lxn/m;->a:Ljava/util/logging/Logger;

    new-instance v3, Lxn/q;

    invoke-direct {v3, p1}, Lxn/q;-><init>(Lxn/v;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lnn/b0;-><init>(Ljava/lang/String;JLxn/q;)V

    return-object p0
.end method

.method public final c(Z)Lnn/z;
    .locals 10

    iget-object v0, p0, Ltn/i;->d:Ltn/z;

    monitor-enter v0

    :try_start_0
    iget-object v1, v0, Ltn/z;->i:Lnn/v;

    invoke-virtual {v1}, Lxn/d;->i()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_0
    :try_start_1
    iget-object v1, v0, Ltn/z;->e:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Ltn/z;->k:Ltn/b;

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ltn/z;->g()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    :try_start_2
    iget-object v1, v0, Ltn/z;->i:Lnn/v;

    invoke-virtual {v1}, Lnn/v;->o()V

    iget-object v1, v0, Ltn/z;->e:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, v0, Ltn/z;->e:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnn/o;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    iget-object p0, p0, Ltn/i;->e:Lnn/u;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v2, 0x14

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v2, v1, Lnn/o;->a:[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, 0x2

    div-int/2addr v2, v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, v4

    :goto_1
    if-ge v5, v2, :cond_3

    invoke-virtual {v1, v5}, Lnn/o;->d(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v5}, Lnn/o;->f(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, ":status"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "HTTP/1.1 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lq0/c;->g(Ljava/lang/String;)Lq0/c;

    move-result-object v6

    goto :goto_2

    :cond_1
    sget-object v9, Ltn/i;->g:Ljava/util/List;

    invoke-interface {v9, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    sget-object v9, Lqh/a;->h:Lqh/a;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    if-eqz v6, :cond_5

    new-instance v1, Lnn/z;

    invoke-direct {v1}, Lnn/z;-><init>()V

    iput-object p0, v1, Lnn/z;->b:Lnn/u;

    iget p0, v6, Lq0/c;->b:I

    iput p0, v1, Lnn/z;->c:I

    iget-object p0, v6, Lq0/c;->d:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iput-object p0, v1, Lnn/z;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    new-instance v0, Lc4/c;

    invoke-direct {v0, v3}, Lc4/c;-><init>(I)V

    iget-object v2, v0, Lc4/c;->a:Ljava/util/ArrayList;

    invoke-static {v2, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    iput-object v0, v1, Lnn/z;->f:Lc4/c;

    if-eqz p1, :cond_4

    sget-object p0, Lqh/a;->h:Lqh/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p0, v1, Lnn/z;->c:I

    const/16 p1, 0x64

    if-ne p0, p1, :cond_4

    return-object v4

    :cond_4
    return-object v1

    :cond_5
    new-instance p0, Ljava/net/ProtocolException;

    const-string p1, "Expected \':status\' header not present"

    invoke-direct {p0, p1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :try_start_3
    new-instance p0, Ltn/d0;

    iget-object p1, v0, Ltn/z;->k:Ltn/b;

    invoke-direct {p0, p1}, Ltn/d0;-><init>(Ltn/b;)V

    throw p0

    :catchall_0
    move-exception p0

    iget-object p1, v0, Ltn/z;->i:Lnn/v;

    invoke-virtual {p1}, Lnn/v;->o()V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final cancel()V
    .locals 2

    iget-object p0, p0, Ltn/i;->d:Ltn/z;

    if-eqz p0, :cond_1

    sget-object v0, Ltn/b;->m:Ltn/b;

    invoke-virtual {p0, v0}, Ltn/z;->d(Ltn/b;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Ltn/z;->d:Ltn/u;

    iget p0, p0, Ltn/z;->c:I

    invoke-virtual {v1, p0, v0}, Ltn/u;->e0(ILtn/b;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final d(Lnn/y;J)Lxn/u;
    .locals 0

    iget-object p0, p0, Ltn/i;->d:Ltn/z;

    monitor-enter p0

    :try_start_0
    iget-boolean p1, p0, Ltn/z;->f:Z

    if-nez p1, :cond_1

    invoke-virtual {p0}, Ltn/z;->e()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "reply before requesting the sink"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Ltn/z;->h:Ltn/x;

    return-object p0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final e()V
    .locals 0

    iget-object p0, p0, Ltn/i;->c:Ltn/u;

    invoke-virtual {p0}, Ltn/u;->flush()V

    return-void
.end method

.method public final f(Lnn/y;)V
    .locals 14

    iget-object v0, p0, Ltn/i;->d:Ltn/z;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p1, Lnn/y;->d:Landroidx/activity/result/j;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    iget-object v3, p1, Lnn/y;->c:Lnn/o;

    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, v3, Lnn/o;->a:[Ljava/lang/String;

    array-length v5, v5

    div-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x4

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v5, Ltn/c;

    sget-object v6, Ltn/c;->f:Lxn/i;

    iget-object v7, p1, Lnn/y;->b:Ljava/lang/String;

    invoke-direct {v5, v6, v7}, Ltn/c;-><init>(Lxn/i;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v5, Ltn/c;

    sget-object v6, Ltn/c;->g:Lxn/i;

    iget-object v7, p1, Lnn/y;->a:Lnn/p;

    invoke-static {v7}, Lgi/k;->M(Lnn/p;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v6, v8}, Ltn/c;-><init>(Lxn/i;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v5, "Host"

    invoke-virtual {p1, v5}, Lnn/y;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    new-instance v5, Ltn/c;

    sget-object v6, Ltn/c;->i:Lxn/i;

    invoke-direct {v5, v6, p1}, Ltn/c;-><init>(Lxn/i;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    new-instance p1, Ltn/c;

    sget-object v5, Ltn/c;->h:Lxn/i;

    iget-object v6, v7, Lnn/p;->a:Ljava/lang/String;

    invoke-direct {p1, v5, v6}, Ltn/c;-><init>(Lxn/i;Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, v3, Lnn/o;->a:[Ljava/lang/String;

    array-length p1, p1

    div-int/lit8 p1, p1, 0x2

    move v5, v2

    :goto_1
    if-ge v5, p1, :cond_4

    invoke-virtual {v3, v5}, Lnn/o;->d(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lxn/i;->d(Ljava/lang/String;)Lxn/i;

    move-result-object v6

    sget-object v7, Ltn/i;->f:Ljava/util/List;

    invoke-virtual {v6}, Lxn/i;->m()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    new-instance v7, Ltn/c;

    invoke-virtual {v3, v5}, Lnn/o;->f(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v6, v8}, Ltn/c;-><init>(Lxn/i;Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    iget-object p1, p0, Ltn/i;->c:Ltn/u;

    xor-int/lit8 v3, v0, 0x1

    const/4 v10, 0x0

    iget-object v5, p1, Ltn/u;->w:Ltn/a0;

    monitor-enter v5

    :try_start_0
    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    iget v6, p1, Ltn/u;->l:I

    const v7, 0x3fffffff    # 1.9999999f

    if-le v6, v7, :cond_5

    sget-object v6, Ltn/b;->l:Ltn/b;

    invoke-virtual {p1, v6}, Ltn/u;->b0(Ltn/b;)V

    :cond_5
    iget-boolean v6, p1, Ltn/u;->m:Z

    if-nez v6, :cond_c

    iget v12, p1, Ltn/u;->l:I

    add-int/lit8 v6, v12, 0x2

    iput v6, p1, Ltn/u;->l:I

    new-instance v13, Ltn/z;

    const/4 v11, 0x0

    move-object v6, v13

    move v7, v12

    move-object v8, p1

    move v9, v3

    invoke-direct/range {v6 .. v11}, Ltn/z;-><init>(ILtn/u;ZZLnn/o;)V

    if-eqz v0, :cond_7

    iget-wide v6, p1, Ltn/u;->s:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-eqz v0, :cond_7

    iget-wide v6, v13, Ltn/z;->b:J

    cmp-long v0, v6, v8

    if-nez v0, :cond_6

    goto :goto_2

    :cond_6
    move v1, v2

    :cond_7
    :goto_2
    invoke-virtual {v13}, Ltn/z;->f()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p1, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    iget-object v0, p1, Ltn/u;->w:Ltn/a0;

    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :try_start_3
    iget-boolean v2, v0, Ltn/a0;->k:Z

    if-nez v2, :cond_b

    invoke-virtual {v0, v12, v4, v3}, Ltn/a0;->a0(ILjava/util/ArrayList;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    monitor-exit v0

    monitor-exit v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v1, :cond_a

    iget-object p1, p1, Ltn/u;->w:Ltn/a0;

    monitor-enter p1

    :try_start_5
    iget-boolean v0, p1, Ltn/a0;->k:Z

    if-nez v0, :cond_9

    iget-object v0, p1, Ltn/a0;->e:Lxn/g;

    invoke-interface {v0}, Lxn/g;->flush()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p1

    goto :goto_3

    :cond_9
    :try_start_6
    new-instance p0, Ljava/io/IOException;

    const-string v0, "closed"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit p1

    throw p0

    :cond_a
    :goto_3
    iput-object v13, p0, Ltn/i;->d:Ltn/z;

    iget-object p1, v13, Ltn/z;->i:Lnn/v;

    iget-object v0, p0, Ltn/i;->a:Lrn/g;

    iget v0, v0, Lrn/g;->j:I

    int-to-long v0, v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, v2}, Lxn/x;->g(JLjava/util/concurrent/TimeUnit;)Lxn/x;

    iget-object p1, p0, Ltn/i;->d:Ltn/z;

    iget-object p1, p1, Ltn/z;->j:Lnn/v;

    iget-object p0, p0, Ltn/i;->a:Lrn/g;

    iget p0, p0, Lrn/g;->k:I

    int-to-long v0, p0

    invoke-virtual {p1, v0, v1, v2}, Lxn/x;->g(JLjava/util/concurrent/TimeUnit;)Lxn/x;

    return-void

    :catchall_1
    move-exception p0

    goto :goto_4

    :cond_b
    :try_start_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :goto_4
    :try_start_8
    monitor-exit v0

    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :cond_c
    :try_start_9
    new-instance p0, Ltn/a;

    invoke-direct {p0}, Ltn/a;-><init>()V

    throw p0

    :catchall_2
    move-exception p0

    monitor-exit p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :try_start_a
    throw p0

    :catchall_3
    move-exception p0

    monitor-exit v5
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw p0
.end method
