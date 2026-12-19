.class public final Lqn/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lnn/a;

.field public b:Lr5/d;

.field public c:Lnn/d0;

.field public final d:Lnn/h;

.field public final e:Lnn/x;

.field public final f:Lqh/a;

.field public final g:Ljava/lang/Object;

.field public final h:Landroidx/appcompat/widget/v4;

.field public i:I

.field public j:Lqn/b;

.field public k:Z

.field public l:Z

.field public m:Z

.field public n:Lrn/d;


# direct methods
.method public constructor <init>(Lnn/h;Lnn/a;Lnn/x;Lqh/a;Ljava/lang/Object;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqn/e;->d:Lnn/h;

    iput-object p2, p0, Lqn/e;->a:Lnn/a;

    iput-object p3, p0, Lqn/e;->e:Lnn/x;

    iput-object p4, p0, Lqn/e;->f:Lqh/a;

    new-instance v0, Landroidx/appcompat/widget/v4;

    sget-object v1, Lqh/a;->h:Lqh/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lnn/h;->e:Lr6/c;

    invoke-direct {v0, p2, p1, p3, p4}, Landroidx/appcompat/widget/v4;-><init>(Lnn/a;Lr6/c;Lnn/x;Lqh/a;)V

    iput-object v0, p0, Lqn/e;->h:Landroidx/appcompat/widget/v4;

    iput-object p5, p0, Lqn/e;->g:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Lqn/b;Z)V
    .locals 1

    iget-object v0, p0, Lqn/e;->j:Lqn/b;

    if-nez v0, :cond_0

    iput-object p1, p0, Lqn/e;->j:Lqn/b;

    iput-boolean p2, p0, Lqn/e;->k:Z

    iget-object p1, p1, Lqn/b;->n:Ljava/util/ArrayList;

    new-instance p2, Lqn/d;

    iget-object v0, p0, Lqn/e;->g:Ljava/lang/Object;

    invoke-direct {p2, p0, v0}, Lqn/d;-><init>(Lqn/e;Ljava/lang/Object;)V

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public final declared-synchronized b()Lqn/b;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lqn/e;->j:Lqn/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final c(ZZZ)Ljava/net/Socket;
    .locals 4

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    iput-object v0, p0, Lqn/e;->n:Lrn/d;

    :cond_0
    const/4 p3, 0x1

    if-eqz p2, :cond_1

    iput-boolean p3, p0, Lqn/e;->l:Z

    :cond_1
    iget-object p2, p0, Lqn/e;->j:Lqn/b;

    if-eqz p2, :cond_9

    if-eqz p1, :cond_2

    iput-boolean p3, p2, Lqn/b;->k:Z

    :cond_2
    iget-object p1, p0, Lqn/e;->n:Lrn/d;

    if-nez p1, :cond_9

    iget-boolean p1, p0, Lqn/e;->l:Z

    if-nez p1, :cond_3

    iget-boolean p1, p2, Lqn/b;->k:Z

    if-eqz p1, :cond_9

    :cond_3
    iget-object p1, p2, Lqn/b;->n:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p2, :cond_8

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/Reference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, p0, :cond_7

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object p1, p0, Lqn/e;->j:Lqn/b;

    iget-object p1, p1, Lqn/b;->n:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lqn/e;->j:Lqn/b;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    iput-wide v2, p1, Lqn/b;->o:J

    sget-object p1, Lqh/a;->h:Lqh/a;

    iget-object p2, p0, Lqn/e;->j:Lqn/b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lqn/e;->d:Lnn/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v2, p2, Lqn/b;->k:Z

    if-nez v2, :cond_5

    iget v2, p1, Lnn/h;->a:I

    if-nez v2, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    move p3, v1

    goto :goto_2

    :cond_5
    :goto_1
    iget-object p1, p1, Lnn/h;->d:Ljava/util/ArrayDeque;

    invoke-virtual {p1, p2}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    :goto_2
    if-eqz p3, :cond_6

    iget-object p1, p0, Lqn/e;->j:Lqn/b;

    iget-object p1, p1, Lqn/b;->e:Ljava/net/Socket;

    goto :goto_3

    :cond_6
    move-object p1, v0

    :goto_3
    iput-object v0, p0, Lqn/e;->j:Lqn/b;

    move-object v0, p1

    goto :goto_4

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_9
    :goto_4
    return-object v0
.end method

.method public final d(IIIZ)Lqn/b;
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lqn/e;->d:Lnn/h;

    monitor-enter v1

    :try_start_0
    iget-boolean v2, v0, Lqn/e;->l:Z

    if-nez v2, :cond_2d

    iget-object v2, v0, Lqn/e;->n:Lrn/d;

    if-nez v2, :cond_2c

    iget-boolean v2, v0, Lqn/e;->m:Z

    if-nez v2, :cond_2b

    iget-object v2, v0, Lqn/e;->j:Lqn/b;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_0

    iget-boolean v6, v2, Lqn/b;->k:Z

    if-eqz v6, :cond_0

    invoke-virtual {v0, v4, v4, v5}, Lqn/e;->c(ZZZ)Ljava/net/Socket;

    move-result-object v6

    goto :goto_0

    :cond_0
    move-object v6, v3

    :goto_0
    iget-object v7, v0, Lqn/e;->j:Lqn/b;

    if-eqz v7, :cond_1

    move-object v2, v3

    goto :goto_1

    :cond_1
    move-object v7, v3

    :goto_1
    iget-boolean v8, v0, Lqn/e;->k:Z

    if-nez v8, :cond_2

    move-object v2, v3

    :cond_2
    if-nez v7, :cond_4

    sget-object v8, Lqh/a;->h:Lqh/a;

    iget-object v9, v0, Lqn/e;->d:Lnn/h;

    iget-object v10, v0, Lqn/e;->a:Lnn/a;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v10, v0, v3}, Lqh/a;->u(Lnn/h;Lnn/a;Lqn/e;Lnn/d0;)V

    iget-object v8, v0, Lqn/e;->j:Lqn/b;

    if-eqz v8, :cond_3

    move-object v7, v8

    move v8, v5

    goto :goto_2

    :cond_3
    iget-object v8, v0, Lqn/e;->c:Lnn/d0;

    move-object v9, v8

    move v8, v4

    goto :goto_3

    :cond_4
    move v8, v4

    :goto_2
    move-object v9, v3

    :goto_3
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    invoke-static {v6}, Lon/c;->e(Ljava/net/Socket;)V

    if-eqz v2, :cond_5

    iget-object v1, v0, Lqn/e;->f:Lqh/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_5
    if-eqz v8, :cond_6

    iget-object v1, v0, Lqn/e;->f:Lqh/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_6
    if-eqz v7, :cond_7

    iget-object v1, v0, Lqn/e;->j:Lqn/b;

    iget-object v1, v1, Lqn/b;->c:Lnn/d0;

    iput-object v1, v0, Lqn/e;->c:Lnn/d0;

    return-object v7

    :cond_7
    if-nez v9, :cond_1f

    iget-object v1, v0, Lqn/e;->b:Lr5/d;

    if-eqz v1, :cond_9

    iget v2, v1, Lr5/d;->b:I

    iget-object v1, v1, Lr5/d;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_8

    move v1, v5

    goto :goto_4

    :cond_8
    move v1, v4

    :goto_4
    if-nez v1, :cond_1f

    :cond_9
    iget-object v1, v0, Lqn/e;->h:Landroidx/appcompat/widget/v4;

    iget v2, v1, Landroidx/appcompat/widget/v4;->b:I

    iget-object v6, v1, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v2, v6, :cond_a

    move v2, v5

    goto :goto_5

    :cond_a
    move v2, v4

    :goto_5
    if-nez v2, :cond_c

    iget-object v2, v1, Landroidx/appcompat/widget/v4;->i:Ljava/io/Serializable;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_6

    :cond_b
    move v2, v4

    goto :goto_7

    :cond_c
    :goto_6
    move v2, v5

    :goto_7
    if-eqz v2, :cond_1e

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_8
    iget v6, v1, Landroidx/appcompat/widget/v4;->b:I

    iget-object v10, v1, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v6, v10, :cond_d

    move v6, v5

    goto :goto_9

    :cond_d
    move v6, v4

    :goto_9
    if-eqz v6, :cond_1c

    iget v6, v1, Landroidx/appcompat/widget/v4;->b:I

    iget-object v10, v1, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v6, v10, :cond_e

    move v6, v5

    goto :goto_a

    :cond_e
    move v6, v4

    :goto_a
    const-string v10, "No route to "

    if-eqz v6, :cond_1b

    iget-object v6, v1, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    iget v11, v1, Landroidx/appcompat/widget/v4;->b:I

    add-int/lit8 v12, v11, 0x1

    iput v12, v1, Landroidx/appcompat/widget/v4;->b:I

    invoke-interface {v6, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/net/Proxy;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    iput-object v11, v1, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v11

    sget-object v12, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;

    if-eq v11, v12, :cond_12

    invoke-virtual {v6}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v11

    sget-object v12, Ljava/net/Proxy$Type;->SOCKS:Ljava/net/Proxy$Type;

    if-ne v11, v12, :cond_f

    goto :goto_c

    :cond_f
    invoke-virtual {v6}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    move-result-object v11

    instance-of v12, v11, Ljava/net/InetSocketAddress;

    if-eqz v12, :cond_11

    check-cast v11, Ljava/net/InetSocketAddress;

    invoke-virtual {v11}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v12

    if-nez v12, :cond_10

    invoke-virtual {v11}, Ljava/net/InetSocketAddress;->getHostName()Ljava/lang/String;

    move-result-object v12

    goto :goto_b

    :cond_10
    invoke-virtual {v12}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v12

    :goto_b
    invoke-virtual {v11}, Ljava/net/InetSocketAddress;->getPort()I

    move-result v11

    goto :goto_d

    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Proxy.address() is not an InetSocketAddress: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    :goto_c
    iget-object v11, v1, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v11, Lnn/a;

    iget-object v11, v11, Lnn/a;->a:Lnn/p;

    iget-object v12, v11, Lnn/p;->d:Ljava/lang/String;

    iget v11, v11, Lnn/p;->e:I

    :goto_d
    if-lt v11, v5, :cond_1a

    const v13, 0xffff

    if-gt v11, v13, :cond_1a

    invoke-virtual {v6}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v10

    sget-object v13, Ljava/net/Proxy$Type;->SOCKS:Ljava/net/Proxy$Type;

    if-ne v10, v13, :cond_13

    iget-object v10, v1, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    invoke-static {v12, v11}, Ljava/net/InetSocketAddress;->createUnresolved(Ljava/lang/String;I)Ljava/net/InetSocketAddress;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_13
    iget-object v10, v1, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    check-cast v10, Lqh/a;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v10, v1, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v10, Lnn/a;

    iget-object v10, v10, Lnn/a;->b:Lnn/m;

    check-cast v10, Lqh/a;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v12, :cond_19

    :try_start_1
    invoke-static {v12}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_18

    iget-object v12, v1, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    check-cast v12, Lqh/a;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v12

    move v13, v4

    :goto_e
    if-ge v13, v12, :cond_14

    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/net/InetAddress;

    iget-object v15, v1, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    check-cast v15, Ljava/util/List;

    new-instance v3, Ljava/net/InetSocketAddress;

    invoke-direct {v3, v14, v11}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-interface {v15, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    const/4 v3, 0x0

    goto :goto_e

    :cond_14
    :goto_f
    iget-object v3, v1, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    move v10, v4

    :goto_10
    if-ge v10, v3, :cond_16

    new-instance v11, Lnn/d0;

    iget-object v12, v1, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v12, Lnn/a;

    iget-object v13, v1, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    check-cast v13, Ljava/util/List;

    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/net/InetSocketAddress;

    invoke-direct {v11, v12, v6, v13}, Lnn/d0;-><init>(Lnn/a;Ljava/net/Proxy;Ljava/net/InetSocketAddress;)V

    iget-object v12, v1, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    check-cast v12, Lr6/c;

    monitor-enter v12

    :try_start_2
    iget-object v13, v12, Lr6/c;->h:Ljava/lang/Object;

    check-cast v13, Ljava/util/Set;

    invoke-interface {v13, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v12

    if-eqz v13, :cond_15

    iget-object v12, v1, Landroidx/appcompat/widget/v4;->i:Ljava/io/Serializable;

    check-cast v12, Ljava/util/List;

    invoke-interface {v12, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_15
    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_11
    add-int/lit8 v10, v10, 0x1

    goto :goto_10

    :catchall_0
    move-exception v0

    monitor-exit v12

    throw v0

    :cond_16
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_17

    goto/16 :goto_12

    :cond_17
    const/4 v3, 0x0

    goto/16 :goto_8

    :cond_18
    new-instance v0, Ljava/net/UnknownHostException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v1, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v1, Lnn/a;

    iget-object v1, v1, Lnn/a;->b:Lnn/m;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " returned no addresses for "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/UnknownHostException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/net/UnknownHostException;

    const-string v2, "Broken system behaviour for dns lookup of "

    invoke-virtual {v2, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/net/UnknownHostException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw v1

    :cond_19
    new-instance v0, Ljava/net/UnknownHostException;

    const-string v1, "hostname == null"

    invoke-direct {v0, v1}, Ljava/net/UnknownHostException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1a
    new-instance v0, Ljava/net/SocketException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "; port is out of range"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1b
    new-instance v0, Ljava/net/SocketException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v3, Lnn/a;

    iget-object v3, v3, Lnn/a;->a:Lnn/p;

    iget-object v3, v3, Lnn/p;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "; exhausted proxy configurations: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1c
    :goto_12
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1d

    iget-object v3, v1, Landroidx/appcompat/widget/v4;->i:Ljava/io/Serializable;

    check-cast v3, Ljava/util/List;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v1, Landroidx/appcompat/widget/v4;->i:Ljava/io/Serializable;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    :cond_1d
    new-instance v1, Lr5/d;

    invoke-direct {v1, v2}, Lr5/d;-><init>(Ljava/util/ArrayList;)V

    iput-object v1, v0, Lqn/e;->b:Lr5/d;

    move v1, v5

    goto :goto_13

    :cond_1e
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_1f
    move v1, v4

    :goto_13
    iget-object v2, v0, Lqn/e;->d:Lnn/h;

    monitor-enter v2

    :try_start_3
    iget-boolean v3, v0, Lqn/e;->m:Z

    if-nez v3, :cond_2a

    if-eqz v1, :cond_21

    iget-object v1, v0, Lqn/e;->b:Lr5/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/util/ArrayList;

    iget-object v1, v1, Lr5/d;->a:Ljava/util/List;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    move v6, v4

    :goto_14
    if-ge v6, v1, :cond_21

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lnn/d0;

    sget-object v11, Lqh/a;->h:Lqh/a;

    iget-object v12, v0, Lqn/e;->d:Lnn/h;

    iget-object v13, v0, Lqn/e;->a:Lnn/a;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12, v13, v0, v10}, Lqh/a;->u(Lnn/h;Lnn/a;Lqn/e;Lnn/d0;)V

    iget-object v11, v0, Lqn/e;->j:Lqn/b;

    if-eqz v11, :cond_20

    iput-object v10, v0, Lqn/e;->c:Lnn/d0;

    move v8, v5

    move-object v7, v11

    goto :goto_15

    :cond_20
    add-int/lit8 v6, v6, 0x1

    goto :goto_14

    :cond_21
    :goto_15
    if-nez v8, :cond_25

    if-nez v9, :cond_24

    iget-object v1, v0, Lqn/e;->b:Lr5/d;

    iget v3, v1, Lr5/d;->b:I

    iget-object v6, v1, Lr5/d;->a:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_22

    move v3, v5

    goto :goto_16

    :cond_22
    move v3, v4

    :goto_16
    if-eqz v3, :cond_23

    iget-object v3, v1, Lr5/d;->a:Ljava/util/List;

    iget v6, v1, Lr5/d;->b:I

    add-int/lit8 v7, v6, 0x1

    iput v7, v1, Lr5/d;->b:I

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lnn/d0;

    goto :goto_17

    :cond_23
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_24
    :goto_17
    iput-object v9, v0, Lqn/e;->c:Lnn/d0;

    iput v4, v0, Lqn/e;->i:I

    new-instance v7, Lqn/b;

    iget-object v1, v0, Lqn/e;->d:Lnn/h;

    invoke-direct {v7, v1, v9}, Lqn/b;-><init>(Lnn/h;Lnn/d0;)V

    invoke-virtual {v0, v7, v4}, Lqn/e;->a(Lqn/b;Z)V

    :cond_25
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v8, :cond_26

    iget-object v0, v0, Lqn/e;->f:Lqh/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v7

    :cond_26
    iget-object v15, v0, Lqn/e;->f:Lqh/a;

    move-object v10, v7

    move/from16 v11, p1

    move/from16 v12, p2

    move/from16 v13, p3

    move/from16 v14, p4

    invoke-virtual/range {v10 .. v15}, Lqn/b;->c(IIIZLqh/a;)V

    sget-object v1, Lqh/a;->h:Lqh/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Lqn/e;->d:Lnn/h;

    iget-object v1, v1, Lnn/h;->e:Lr6/c;

    iget-object v2, v7, Lqn/b;->c:Lnn/d0;

    invoke-virtual {v1, v2}, Lr6/c;->h(Lnn/d0;)V

    iget-object v1, v0, Lqn/e;->d:Lnn/h;

    monitor-enter v1

    :try_start_4
    iput-boolean v5, v0, Lqn/e;->k:Z

    sget-object v2, Lqh/a;->h:Lqh/a;

    iget-object v3, v0, Lqn/e;->d:Lnn/h;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v2, v3, Lnn/h;->f:Z

    if-nez v2, :cond_27

    iput-boolean v5, v3, Lnn/h;->f:Z

    sget-object v2, Lnn/h;->g:Ljava/util/concurrent/ThreadPoolExecutor;

    iget-object v6, v3, Lnn/h;->c:Landroidx/activity/e;

    invoke-virtual {v2, v6}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    :cond_27
    iget-object v2, v3, Lnn/h;->d:Ljava/util/ArrayDeque;

    invoke-virtual {v2, v7}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-object v2, v7, Lqn/b;->h:Ltn/u;

    if-eqz v2, :cond_28

    move v4, v5

    :cond_28
    if-eqz v4, :cond_29

    sget-object v2, Lqh/a;->h:Lqh/a;

    iget-object v3, v0, Lqn/e;->d:Lnn/h;

    iget-object v4, v0, Lqn/e;->a:Lnn/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v4, v0}, Lqh/a;->s(Lnn/h;Lnn/a;Lqn/e;)Ljava/net/Socket;

    move-result-object v3

    iget-object v7, v0, Lqn/e;->j:Lqn/b;

    goto :goto_18

    :catchall_1
    move-exception v0

    goto :goto_19

    :cond_29
    const/4 v3, 0x0

    :goto_18
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    invoke-static {v3}, Lon/c;->e(Ljava/net/Socket;)V

    iget-object v0, v0, Lqn/e;->f:Lqh/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v7

    :goto_19
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :cond_2a
    :try_start_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Canceled"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_2
    move-exception v0

    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v0

    :cond_2b
    :try_start_7
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Canceled"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "codec != null"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "released"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_3
    move-exception v0

    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    throw v0
.end method

.method public final e(IIIZZ)Lqn/b;
    .locals 5

    :goto_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lqn/e;->d(IIIZ)Lqn/b;

    move-result-object v0

    iget-object v1, p0, Lqn/e;->d:Lnn/h;

    monitor-enter v1

    :try_start_0
    iget v2, v0, Lqn/b;->l:I

    if-nez v2, :cond_0

    monitor-exit v1

    return-object v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    iget-object v1, v0, Lqn/b;->e:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, v0, Lqn/b;->e:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->isInputShutdown()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, v0, Lqn/b;->e:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->isOutputShutdown()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, v0, Lqn/b;->h:Ltn/u;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    monitor-enter v1

    :try_start_1
    iget-boolean v3, v1, Ltn/u;->m:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    xor-int/2addr v2, v3

    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_2
    if-eqz p5, :cond_5

    :try_start_2
    iget-object v1, v0, Lqn/b;->e:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getSoTimeout()I

    move-result v1
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    iget-object v3, v0, Lqn/b;->e:Ljava/net/Socket;

    invoke-virtual {v3, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    iget-object v3, v0, Lqn/b;->i:Lxn/q;

    invoke-virtual {v3}, Lxn/q;->q()Z

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v3, :cond_3

    :try_start_4
    iget-object v3, v0, Lqn/b;->e:Ljava/net/Socket;

    invoke-virtual {v3, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    goto :goto_1

    :cond_3
    iget-object v3, v0, Lqn/b;->e:Ljava/net/Socket;

    invoke-virtual {v3, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    goto :goto_2

    :catchall_1
    move-exception v3

    iget-object v4, v0, Lqn/b;->e:Ljava/net/Socket;

    invoke-virtual {v4, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    throw v3
    :try_end_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_4
    :goto_1
    const/4 v2, 0x0

    :catch_1
    :cond_5
    :goto_2
    if-nez v2, :cond_6

    invoke-virtual {p0}, Lqn/e;->f()V

    goto :goto_0

    :cond_6
    return-object v0

    :catchall_2
    move-exception p0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0
.end method

.method public final f()V
    .locals 4

    iget-object v0, p0, Lqn/e;->d:Lnn/h;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lqn/e;->j:Lqn/b;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v3}, Lqn/e;->c(ZZZ)Ljava/net/Socket;

    move-result-object v2

    iget-object v3, p0, Lqn/e;->j:Lqn/b;

    if-eqz v3, :cond_0

    const/4 v1, 0x0

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2}, Lon/c;->e(Ljava/net/Socket;)V

    if-eqz v1, :cond_1

    iget-object p0, p0, Lqn/e;->f:Lqh/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public final g()V
    .locals 5

    iget-object v0, p0, Lqn/e;->d:Lnn/h;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lqn/e;->j:Lqn/b;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v2, v3}, Lqn/e;->c(ZZZ)Ljava/net/Socket;

    move-result-object v2

    iget-object v3, p0, Lqn/e;->j:Lqn/b;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    move-object v1, v4

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2}, Lon/c;->e(Ljava/net/Socket;)V

    if-eqz v1, :cond_1

    sget-object v0, Lqh/a;->h:Lqh/a;

    iget-object v1, p0, Lqn/e;->e:Lnn/x;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v4}, Lnn/x;->g(Ljava/io/IOException;)Ljava/io/IOException;

    iget-object v0, p0, Lqn/e;->f:Lqh/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lqn/e;->f:Lqh/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public final h(Ljava/io/IOException;)V
    .locals 6

    iget-object v0, p0, Lqn/e;->d:Lnn/h;

    monitor-enter v0

    :try_start_0
    instance-of v1, p1, Ltn/d0;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    check-cast p1, Ltn/d0;

    iget-object p1, p1, Ltn/d0;->e:Ltn/b;

    sget-object v1, Ltn/b;->l:Ltn/b;

    if-ne p1, v1, :cond_0

    iget p1, p0, Lqn/e;->i:I

    add-int/2addr p1, v3

    iput p1, p0, Lqn/e;->i:I

    if-le p1, v3, :cond_6

    iput-object v4, p0, Lqn/e;->c:Lnn/d0;

    goto :goto_1

    :cond_0
    sget-object v1, Ltn/b;->m:Ltn/b;

    if-eq p1, v1, :cond_6

    iput-object v4, p0, Lqn/e;->c:Lnn/d0;

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lqn/e;->j:Lqn/b;

    if-eqz v1, :cond_6

    iget-object v5, v1, Lqn/b;->h:Ltn/u;

    if-eqz v5, :cond_2

    move v5, v3

    goto :goto_0

    :cond_2
    move v5, v2

    :goto_0
    if-eqz v5, :cond_3

    instance-of v5, p1, Ltn/a;

    if-eqz v5, :cond_6

    :cond_3
    iget v1, v1, Lqn/b;->l:I

    if-nez v1, :cond_5

    iget-object v1, p0, Lqn/e;->c:Lnn/d0;

    if-eqz v1, :cond_4

    if-eqz p1, :cond_4

    iget-object v5, p0, Lqn/e;->h:Landroidx/appcompat/widget/v4;

    invoke-virtual {v5, v1, p1}, Landroidx/appcompat/widget/v4;->b(Lnn/d0;Ljava/io/IOException;)V

    :cond_4
    iput-object v4, p0, Lqn/e;->c:Lnn/d0;

    :cond_5
    :goto_1
    move p1, v3

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_4

    :cond_6
    move p1, v2

    :goto_2
    iget-object v1, p0, Lqn/e;->j:Lqn/b;

    invoke-virtual {p0, p1, v2, v3}, Lqn/e;->c(ZZZ)Ljava/net/Socket;

    move-result-object p1

    iget-object v2, p0, Lqn/e;->j:Lqn/b;

    if-nez v2, :cond_8

    iget-boolean v2, p0, Lqn/e;->k:Z

    if-nez v2, :cond_7

    goto :goto_3

    :cond_7
    move-object v4, v1

    :cond_8
    :goto_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {p1}, Lon/c;->e(Ljava/net/Socket;)V

    if-eqz v4, :cond_9

    iget-object p0, p0, Lqn/e;->f:Lqh/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_9
    return-void

    :goto_4
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public final i(ZLrn/d;Ljava/io/IOException;)V
    .locals 3

    const-string v0, "expected "

    iget-object v1, p0, Lqn/e;->f:Lqh/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lqn/e;->d:Lnn/h;

    monitor-enter v1

    if-eqz p2, :cond_5

    :try_start_0
    iget-object v2, p0, Lqn/e;->n:Lrn/d;

    if-ne p2, v2, :cond_5

    const/4 p2, 0x1

    if-nez p1, :cond_0

    iget-object v0, p0, Lqn/e;->j:Lqn/b;

    iget v2, v0, Lqn/b;->l:I

    add-int/2addr v2, p2

    iput v2, v0, Lqn/b;->l:I

    :cond_0
    iget-object v0, p0, Lqn/e;->j:Lqn/b;

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, p2}, Lqn/e;->c(ZZZ)Ljava/net/Socket;

    move-result-object p1

    iget-object p2, p0, Lqn/e;->j:Lqn/b;

    const/4 v2, 0x0

    if-eqz p2, :cond_1

    move-object v0, v2

    :cond_1
    iget-boolean p2, p0, Lqn/e;->l:Z

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {p1}, Lon/c;->e(Ljava/net/Socket;)V

    if-eqz v0, :cond_2

    iget-object p1, p0, Lqn/e;->f:Lqh/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_2
    if-eqz p3, :cond_3

    sget-object p1, Lqh/a;->h:Lqh/a;

    iget-object p2, p0, Lqn/e;->e:Lnn/x;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2, p3}, Lnn/x;->g(Ljava/io/IOException;)Ljava/io/IOException;

    iget-object p0, p0, Lqn/e;->f:Lqh/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :cond_3
    if-eqz p2, :cond_4

    sget-object p1, Lqh/a;->h:Lqh/a;

    iget-object p2, p0, Lqn/e;->e:Lnn/x;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2, v2}, Lnn/x;->g(Ljava/io/IOException;)Ljava/io/IOException;

    iget-object p0, p0, Lqn/e;->f:Lqh/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_4
    :goto_0
    return-void

    :cond_5
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lqn/e;->n:Lrn/d;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " but was "

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lqn/e;->b()Lqn/b;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lqn/b;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lqn/e;->a:Lnn/a;

    invoke-virtual {p0}, Lnn/a;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method
