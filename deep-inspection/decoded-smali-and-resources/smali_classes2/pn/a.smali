.class public final Lpn/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lnn/q;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILnn/t;)V
    .locals 0

    iput p1, p0, Lpn/a;->a:I

    iput-object p2, p0, Lpn/a;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "Content-Length"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Content-Encoding"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Content-Type"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static c(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "Connection"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Keep-Alive"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Proxy-Authenticate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Proxy-Authorization"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "TE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Trailers"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Transfer-Encoding"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Upgrade"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static d(Lnn/a0;)Lnn/a0;
    .locals 1

    if-eqz p0, :cond_0

    iget-object v0, p0, Lnn/a0;->m:Lnn/c0;

    if-eqz v0, :cond_0

    new-instance v0, Lnn/z;

    invoke-direct {v0, p0}, Lnn/z;-><init>(Lnn/a0;)V

    const/4 p0, 0x0

    iput-object p0, v0, Lnn/z;->g:Lnn/c0;

    invoke-virtual {v0}, Lnn/z;->a()Lnn/a0;

    move-result-object p0

    :cond_0
    return-object p0
.end method


# virtual methods
.method public final a(Lrn/g;)Lnn/a0;
    .locals 13

    iget v0, p0, Lpn/a;->a:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    iget-object p0, p0, Lpn/a;->b:Ljava/lang/Object;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    iget-object v0, p1, Lrn/g;->f:Lnn/y;

    new-instance v1, Lzh/a;

    const/4 v2, 0x0

    const/16 v3, 0xa

    invoke-direct {v1, v0, v2, v3}, Lzh/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v4, v1, Lzh/a;->h:Ljava/lang/Object;

    check-cast v4, Lnn/y;

    if-eqz v4, :cond_1

    iget-object v4, v0, Lnn/y;->f:Lnn/d;

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    iget-object v4, v0, Lnn/y;->c:Lnn/o;

    invoke-static {v4}, Lnn/d;->a(Lnn/o;)Lnn/d;

    move-result-object v4

    iput-object v4, v0, Lnn/y;->f:Lnn/d;

    :goto_0
    iget-boolean v0, v4, Lnn/d;->j:Z

    if-eqz v0, :cond_1

    new-instance v1, Lzh/a;

    invoke-direct {v1, v2, v2, v3}, Lzh/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    :cond_1
    iget-object v0, v1, Lzh/a;->h:Ljava/lang/Object;

    check-cast v0, Lnn/y;

    iget-object v1, v1, Lzh/a;->i:Ljava/lang/Object;

    check-cast v1, Lnn/a0;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    if-nez v0, :cond_2

    if-nez v1, :cond_2

    new-instance p0, Lnn/z;

    invoke-direct {p0}, Lnn/z;-><init>()V

    iget-object p1, p1, Lrn/g;->f:Lnn/y;

    iput-object p1, p0, Lnn/z;->a:Lnn/y;

    sget-object p1, Lnn/u;->i:Lnn/u;

    iput-object p1, p0, Lnn/z;->b:Lnn/u;

    const/16 p1, 0x1f8

    iput p1, p0, Lnn/z;->c:I

    const-string p1, "Unsatisfiable Request (only-if-cached)"

    iput-object p1, p0, Lnn/z;->d:Ljava/lang/String;

    sget-object p1, Lon/c;->c:Lnn/b0;

    iput-object p1, p0, Lnn/z;->g:Lnn/c0;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lnn/z;->k:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lnn/z;->l:J

    invoke-virtual {p0}, Lnn/z;->a()Lnn/a0;

    move-result-object p0

    goto/16 :goto_4

    :cond_2
    if-nez v0, :cond_4

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lnn/z;

    invoke-direct {p0, v1}, Lnn/z;-><init>(Lnn/a0;)V

    invoke-static {v1}, Lpn/a;->d(Lnn/a0;)Lnn/a0;

    move-result-object p1

    if-eqz p1, :cond_3

    const-string v0, "cacheResponse"

    invoke-static {v0, p1}, Lnn/z;->b(Ljava/lang/String;Lnn/a0;)V

    :cond_3
    iput-object p1, p0, Lnn/z;->i:Lnn/a0;

    invoke-virtual {p0}, Lnn/z;->a()Lnn/a0;

    move-result-object p0

    goto/16 :goto_4

    :cond_4
    iget-object v3, p1, Lrn/g;->c:Lrn/d;

    iget-object v4, p1, Lrn/g;->d:Lqn/b;

    iget-object v5, p1, Lrn/g;->b:Lqn/e;

    invoke-virtual {p1, v0, v5, v3, v4}, Lrn/g;->a(Lnn/y;Lqn/e;Lrn/d;Lqn/b;)Lnn/a0;

    move-result-object p1

    if-eqz v1, :cond_e

    iget v0, p1, Lnn/a0;->i:I

    const/16 v3, 0x130

    if-ne v0, v3, :cond_d

    new-instance v0, Lnn/z;

    invoke-direct {v0, v1}, Lnn/z;-><init>(Lnn/a0;)V

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0x14

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v4, v1, Lnn/a0;->l:Lnn/o;

    iget-object v5, v4, Lnn/o;->a:[Ljava/lang/String;

    array-length v5, v5

    const/4 v6, 0x2

    div-int/2addr v5, v6

    const/4 v7, 0x0

    move v8, v7

    :goto_1
    iget-object v9, p1, Lnn/a0;->l:Lnn/o;

    if-ge v8, v5, :cond_8

    invoke-virtual {v4, v8}, Lnn/o;->d(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v8}, Lnn/o;->f(I)Ljava/lang/String;

    move-result-object v11

    const-string v12, "Warning"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    const-string v12, "1"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_2

    :cond_5
    invoke-static {v10}, Lpn/a;->b(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_6

    invoke-static {v10}, Lpn/a;->c(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-virtual {v9, v10}, Lnn/o;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_7

    :cond_6
    sget-object v9, Lqh/a;->h:Lqh/a;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_8
    iget-object v4, v9, Lnn/o;->a:[Ljava/lang/String;

    array-length v4, v4

    div-int/2addr v4, v6

    :goto_3
    if-ge v7, v4, :cond_a

    invoke-virtual {v9, v7}, Lnn/o;->d(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lpn/a;->b(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_9

    invoke-static {v5}, Lpn/a;->c(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9

    sget-object v8, Lqh/a;->h:Lqh/a;

    invoke-virtual {v9, v7}, Lnn/o;->f(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_a
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    new-instance v4, Lc4/c;

    invoke-direct {v4, v6}, Lc4/c;-><init>(I)V

    iget-object v5, v4, Lc4/c;->a:Ljava/util/ArrayList;

    invoke-static {v5, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    iput-object v4, v0, Lnn/z;->f:Lc4/c;

    iget-wide v3, p1, Lnn/a0;->q:J

    iput-wide v3, v0, Lnn/z;->k:J

    iget-wide v3, p1, Lnn/a0;->r:J

    iput-wide v3, v0, Lnn/z;->l:J

    invoke-static {v1}, Lpn/a;->d(Lnn/a0;)Lnn/a0;

    move-result-object v1

    if-eqz v1, :cond_b

    const-string v3, "cacheResponse"

    invoke-static {v3, v1}, Lnn/z;->b(Ljava/lang/String;Lnn/a0;)V

    :cond_b
    iput-object v1, v0, Lnn/z;->i:Lnn/a0;

    invoke-static {p1}, Lpn/a;->d(Lnn/a0;)Lnn/a0;

    move-result-object v1

    if-eqz v1, :cond_c

    const-string v3, "networkResponse"

    invoke-static {v3, v1}, Lnn/z;->b(Ljava/lang/String;Lnn/a0;)V

    :cond_c
    iput-object v1, v0, Lnn/z;->h:Lnn/a0;

    invoke-virtual {v0}, Lnn/z;->a()Lnn/a0;

    iget-object p1, p1, Lnn/a0;->m:Lnn/c0;

    invoke-virtual {p1}, Lnn/c0;->close()V

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v2

    :cond_d
    iget-object v0, v1, Lnn/a0;->m:Lnn/c0;

    invoke-static {v0}, Lon/c;->d(Ljava/io/Closeable;)V

    :cond_e
    new-instance v0, Lnn/z;

    invoke-direct {v0, p1}, Lnn/z;-><init>(Lnn/a0;)V

    invoke-static {v1}, Lpn/a;->d(Lnn/a0;)Lnn/a0;

    move-result-object v1

    if-eqz v1, :cond_f

    const-string v2, "cacheResponse"

    invoke-static {v2, v1}, Lnn/z;->b(Ljava/lang/String;Lnn/a0;)V

    :cond_f
    iput-object v1, v0, Lnn/z;->i:Lnn/a0;

    invoke-static {p1}, Lpn/a;->d(Lnn/a0;)Lnn/a0;

    move-result-object p1

    if-eqz p1, :cond_10

    const-string v1, "networkResponse"

    invoke-static {v1, p1}, Lnn/z;->b(Ljava/lang/String;Lnn/a0;)V

    :cond_10
    iput-object p1, v0, Lnn/z;->h:Lnn/a0;

    invoke-virtual {v0}, Lnn/z;->a()Lnn/a0;

    move-result-object p1

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    move-object p0, p1

    :goto_4
    return-object p0

    :goto_5
    iget-object v0, p1, Lrn/g;->f:Lnn/y;

    iget-object v7, p1, Lrn/g;->b:Lqn/e;

    iget-object v1, v0, Lnn/y;->b:Ljava/lang/String;

    const-string v2, "GET"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v6, v1, 0x1

    iget-object p0, p0, Lpn/a;->b:Ljava/lang/Object;

    check-cast p0, Lnn/t;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v2, p1, Lrn/g;->i:I

    iget v3, p1, Lrn/g;->j:I

    iget v4, p1, Lrn/g;->k:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v5, p0, Lnn/t;->z:Z

    move-object v1, v7

    :try_start_0
    invoke-virtual/range {v1 .. v6}, Lqn/e;->e(IIIZZ)Lqn/b;

    move-result-object v1

    invoke-virtual {v1, p0, p1, v7}, Lqn/b;->h(Lnn/t;Lrn/g;Lqn/e;)Lrn/d;

    move-result-object p0

    iget-object v1, v7, Lqn/e;->d:Lnn/h;

    monitor-enter v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iput-object p0, v7, Lqn/e;->n:Lrn/d;

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v7}, Lqn/e;->b()Lqn/b;

    move-result-object v1

    invoke-virtual {p1, v0, v7, p0, v1}, Lrn/g;->a(Lnn/y;Lqn/e;Lrn/d;Lqn/b;)Lnn/a0;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Lqn/c;

    invoke-direct {p1, p0}, Lqn/c;-><init>(Ljava/io/IOException;)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
