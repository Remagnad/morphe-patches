.class public final Lrn/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lnn/q;


# instance fields
.field public final a:Lnn/t;

.field public volatile b:Lqn/e;

.field public c:Ljava/lang/Object;

.field public volatile d:Z


# direct methods
.method public constructor <init>(Lnn/t;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrn/h;->a:Lnn/t;

    return-void
.end method

.method public static e(Lnn/a0;I)I
    .locals 1

    const-string v0, "Retry-After"

    invoke-virtual {p0, v0}, Lnn/a0;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return p1

    :cond_0
    const-string p1, "\\d+"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1
    const p0, 0x7fffffff

    return p0
.end method

.method public static f(Lnn/a0;Lnn/p;)Z
    .locals 2

    iget-object p0, p0, Lnn/a0;->e:Lnn/y;

    iget-object p0, p0, Lnn/y;->a:Lnn/p;

    iget-object v0, p0, Lnn/p;->d:Ljava/lang/String;

    iget-object v1, p1, Lnn/p;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lnn/p;->e:I

    iget v1, p1, Lnn/p;->e:I

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lnn/p;->a:Ljava/lang/String;

    iget-object p1, p1, Lnn/p;->a:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final a(Lrn/g;)Lnn/a0;
    .locals 14

    iget-object v0, p1, Lrn/g;->f:Lnn/y;

    iget-object v7, p1, Lrn/g;->g:Lnn/x;

    iget-object v8, p1, Lrn/g;->h:Lqh/a;

    new-instance v9, Lqn/e;

    iget-object v1, p0, Lrn/h;->a:Lnn/t;

    iget-object v2, v1, Lnn/t;->v:Lnn/h;

    iget-object v1, v0, Lnn/y;->a:Lnn/p;

    invoke-virtual {p0, v1}, Lrn/h;->b(Lnn/p;)Lnn/a;

    move-result-object v3

    iget-object v6, p0, Lrn/h;->c:Ljava/lang/Object;

    move-object v1, v9

    move-object v4, v7

    move-object v5, v8

    invoke-direct/range {v1 .. v6}, Lqn/e;-><init>(Lnn/h;Lnn/a;Lnn/x;Lqh/a;Ljava/lang/Object;)V

    iput-object v9, p0, Lrn/h;->b:Lqn/e;

    const/4 v10, 0x0

    const/4 v11, 0x0

    move v2, v10

    move-object v1, v11

    :goto_0
    iget-boolean v3, p0, Lrn/h;->d:Z

    if-nez v3, :cond_9

    :try_start_0
    invoke-virtual {p1, v0, v9, v11, v11}, Lrn/g;->a(Lnn/y;Lqn/e;Lrn/d;Lqn/b;)Lnn/a0;

    move-result-object v0
    :try_end_0
    .catch Lqn/c; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_1

    new-instance v3, Lnn/z;

    invoke-direct {v3, v0}, Lnn/z;-><init>(Lnn/a0;)V

    new-instance v0, Lnn/z;

    invoke-direct {v0, v1}, Lnn/z;-><init>(Lnn/a0;)V

    iput-object v11, v0, Lnn/z;->g:Lnn/c0;

    invoke-virtual {v0}, Lnn/z;->a()Lnn/a0;

    move-result-object v0

    iget-object v1, v0, Lnn/a0;->m:Lnn/c0;

    if-nez v1, :cond_0

    iput-object v0, v3, Lnn/z;->j:Lnn/a0;

    invoke-virtual {v3}, Lnn/z;->a()Lnn/a0;

    move-result-object v0

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "priorResponse.body != null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_1
    :try_start_1
    iget-object v1, v9, Lqn/e;->c:Lnn/d0;

    invoke-virtual {p0, v0, v1}, Lrn/h;->c(Lnn/a0;Lnn/d0;)Lnn/y;

    move-result-object v12
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v12, :cond_2

    invoke-virtual {v9}, Lqn/e;->g()V

    return-object v0

    :cond_2
    iget-object v1, v0, Lnn/a0;->m:Lnn/c0;

    invoke-static {v1}, Lon/c;->d(Ljava/io/Closeable;)V

    add-int/lit8 v13, v2, 0x1

    const/16 v1, 0x14

    if-gt v13, v1, :cond_5

    iget-object v1, v12, Lnn/y;->a:Lnn/p;

    invoke-static {v0, v1}, Lrn/h;->f(Lnn/a0;Lnn/p;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v9}, Lqn/e;->g()V

    new-instance v9, Lqn/e;

    iget-object v1, p0, Lrn/h;->a:Lnn/t;

    iget-object v2, v1, Lnn/t;->v:Lnn/h;

    iget-object v1, v12, Lnn/y;->a:Lnn/p;

    invoke-virtual {p0, v1}, Lrn/h;->b(Lnn/p;)Lnn/a;

    move-result-object v3

    iget-object v6, p0, Lrn/h;->c:Ljava/lang/Object;

    move-object v1, v9

    move-object v4, v7

    move-object v5, v8

    invoke-direct/range {v1 .. v6}, Lqn/e;-><init>(Lnn/h;Lnn/a;Lnn/x;Lqh/a;Ljava/lang/Object;)V

    iput-object v9, p0, Lrn/h;->b:Lqn/e;

    goto :goto_2

    :cond_3
    iget-object v1, v9, Lqn/e;->d:Lnn/h;

    monitor-enter v1

    :try_start_2
    iget-object v2, v9, Lqn/e;->n:Lrn/d;

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v2, :cond_4

    :goto_2
    move-object v1, v0

    move-object v0, v12

    move v2, v13

    goto :goto_0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Closing the body of "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " didn\'t close its backing stream. Bad interceptor?"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0

    :cond_5
    invoke-virtual {v9}, Lqn/e;->g()V

    new-instance p0, Ljava/net/ProtocolException;

    const-string p1, "Too many follow-up requests: "

    invoke-static {p1, v13}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    invoke-virtual {v9}, Lqn/e;->g()V

    throw p0

    :catchall_1
    move-exception p0

    goto :goto_4

    :catch_1
    move-exception v3

    :try_start_4
    instance-of v4, v3, Ltn/a;

    if-nez v4, :cond_6

    const/4 v4, 0x1

    goto :goto_3

    :cond_6
    move v4, v10

    :goto_3
    invoke-virtual {p0, v3, v9, v4, v0}, Lrn/h;->d(Ljava/io/IOException;Lqn/e;ZLnn/y;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto/16 :goto_0

    :cond_7
    throw v3

    :catch_2
    move-exception v3

    iget-object v4, v3, Lqn/c;->h:Ljava/io/IOException;

    invoke-virtual {p0, v4, v9, v10, v0}, Lrn/h;->d(Ljava/io/IOException;Lqn/e;ZLnn/y;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto/16 :goto_0

    :cond_8
    iget-object p0, v3, Lqn/c;->e:Ljava/io/IOException;

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_4
    invoke-virtual {v9, v11}, Lqn/e;->h(Ljava/io/IOException;)V

    invoke-virtual {v9}, Lqn/e;->g()V

    throw p0

    :cond_9
    invoke-virtual {v9}, Lqn/e;->g()V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "Canceled"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final b(Lnn/p;)Lnn/a;
    .locals 13

    iget-object v0, p1, Lnn/p;->a:Ljava/lang/String;

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object p0, p0, Lrn/h;->a:Lnn/t;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnn/t;->p:Ljavax/net/ssl/SSLSocketFactory;

    iget-object v1, p0, Lnn/t;->r:Lwn/c;

    iget-object v2, p0, Lnn/t;->s:Lnn/f;

    move-object v6, v0

    move-object v7, v1

    move-object v8, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move-object v6, v0

    move-object v7, v6

    move-object v8, v7

    :goto_0
    new-instance v0, Lnn/a;

    iget-object v2, p1, Lnn/p;->d:Ljava/lang/String;

    iget v3, p1, Lnn/p;->e:I

    iget-object v4, p0, Lnn/t;->w:Lqh/a;

    iget-object v5, p0, Lnn/t;->o:Ljavax/net/SocketFactory;

    iget-object v9, p0, Lnn/t;->t:Lqh/a;

    iget-object v10, p0, Lnn/t;->h:Ljava/util/List;

    iget-object v11, p0, Lnn/t;->i:Ljava/util/List;

    iget-object v12, p0, Lnn/t;->m:Ljava/net/ProxySelector;

    move-object v1, v0

    invoke-direct/range {v1 .. v12}, Lnn/a;-><init>(Ljava/lang/String;ILqh/a;Ljavax/net/SocketFactory;Ljavax/net/ssl/SSLSocketFactory;Lwn/c;Lnn/f;Lqh/a;Ljava/util/List;Ljava/util/List;Ljava/net/ProxySelector;)V

    return-object v0
.end method

.method public final c(Lnn/a0;Lnn/d0;)Lnn/y;
    .locals 7

    iget-object v0, p1, Lnn/a0;->e:Lnn/y;

    iget-object v1, v0, Lnn/y;->b:Ljava/lang/String;

    const/4 v2, 0x0

    const/16 v3, 0x133

    const-string v4, "GET"

    iget-object p0, p0, Lrn/h;->a:Lnn/t;

    iget v5, p1, Lnn/a0;->i:I

    if-eq v5, v3, :cond_a

    const/16 v3, 0x134

    if-eq v5, v3, :cond_a

    const/16 v3, 0x191

    if-eq v5, v3, :cond_9

    const/16 v3, 0x1f7

    iget-object v6, p1, Lnn/a0;->p:Lnn/a0;

    if-eq v5, v3, :cond_6

    const/16 v3, 0x197

    if-eq v5, v3, :cond_4

    const/16 p2, 0x198

    if-eq v5, p2, :cond_0

    packed-switch v5, :pswitch_data_0

    return-object v2

    :cond_0
    iget-boolean p0, p0, Lnn/t;->z:Z

    if-nez p0, :cond_1

    return-object v2

    :cond_1
    if-eqz v6, :cond_2

    iget p0, v6, Lnn/a0;->i:I

    if-ne p0, p2, :cond_2

    return-object v2

    :cond_2
    const/4 p0, 0x0

    invoke-static {p1, p0}, Lrn/h;->e(Lnn/a0;I)I

    move-result p0

    if-lez p0, :cond_3

    return-object v2

    :cond_3
    return-object v0

    :cond_4
    iget-object p1, p2, Lnn/d0;->b:Ljava/net/Proxy;

    invoke-virtual {p1}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object p1

    sget-object p2, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    if-ne p1, p2, :cond_5

    iget-object p0, p0, Lnn/t;->t:Lqh/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v2

    :cond_5
    new-instance p0, Ljava/net/ProtocolException;

    const-string p1, "Received HTTP_PROXY_AUTH (407) code while not using proxy"

    invoke-direct {p0, p1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    if-eqz v6, :cond_7

    iget p0, v6, Lnn/a0;->i:I

    if-ne p0, v3, :cond_7

    return-object v2

    :cond_7
    const p0, 0x7fffffff

    invoke-static {p1, p0}, Lrn/h;->e(Lnn/a0;I)I

    move-result p0

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    return-object v2

    :cond_9
    iget-object p0, p0, Lnn/t;->u:Lqh/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v2

    :cond_a
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_b

    const-string p2, "HEAD"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_b

    return-object v2

    :cond_b
    :pswitch_0
    iget-boolean p2, p0, Lnn/t;->y:Z

    if-nez p2, :cond_c

    return-object v2

    :cond_c
    const-string p2, "Location"

    invoke-virtual {p1, p2}, Lnn/a0;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_d

    return-object v2

    :cond_d
    iget-object v3, v0, Lnn/y;->a:Lnn/p;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    new-instance v5, Landroidx/appcompat/widget/v4;

    invoke-direct {v5}, Landroidx/appcompat/widget/v4;-><init>()V

    invoke-virtual {v5, v3, p2}, Landroidx/appcompat/widget/v4;->e(Lnn/p;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v5, v2

    :goto_0
    if-eqz v5, :cond_e

    invoke-virtual {v5}, Landroidx/appcompat/widget/v4;->a()Lnn/p;

    move-result-object p2

    goto :goto_1

    :cond_e
    move-object p2, v2

    :goto_1
    if-nez p2, :cond_f

    return-object v2

    :cond_f
    iget-object v3, v3, Lnn/p;->a:Ljava/lang/String;

    iget-object v5, p2, Lnn/p;->a:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    iget-boolean p0, p0, Lnn/t;->x:Z

    if-nez p0, :cond_10

    return-object v2

    :cond_10
    new-instance p0, Lw8/h;

    invoke-direct {p0, v0}, Lw8/h;-><init>(Lnn/y;)V

    invoke-static {v1}, Lgi/k;->L(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13

    const-string v3, "PROPFIND"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_11

    invoke-virtual {p0, v4, v2}, Lw8/h;->g(Ljava/lang/String;Landroidx/activity/result/j;)V

    goto :goto_2

    :cond_11
    if-eqz v5, :cond_12

    iget-object v2, v0, Lnn/y;->d:Landroidx/activity/result/j;

    :cond_12
    invoke-virtual {p0, v1, v2}, Lw8/h;->g(Ljava/lang/String;Landroidx/activity/result/j;)V

    :goto_2
    if-nez v5, :cond_13

    const-string v0, "Transfer-Encoding"

    invoke-virtual {p0, v0}, Lw8/h;->h(Ljava/lang/String;)V

    const-string v0, "Content-Length"

    invoke-virtual {p0, v0}, Lw8/h;->h(Ljava/lang/String;)V

    const-string v0, "Content-Type"

    invoke-virtual {p0, v0}, Lw8/h;->h(Ljava/lang/String;)V

    :cond_13
    invoke-static {p1, p2}, Lrn/h;->f(Lnn/a0;Lnn/p;)Z

    move-result p1

    if-nez p1, :cond_14

    const-string p1, "Authorization"

    invoke-virtual {p0, p1}, Lw8/h;->h(Ljava/lang/String;)V

    :cond_14
    invoke-virtual {p0, p2}, Lw8/h;->i(Lnn/p;)V

    invoke-virtual {p0}, Lw8/h;->a()Lnn/y;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x12c
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final d(Ljava/io/IOException;Lqn/e;ZLnn/y;)Z
    .locals 1

    invoke-virtual {p2, p1}, Lqn/e;->h(Ljava/io/IOException;)V

    iget-object p0, p0, Lrn/h;->a:Lnn/t;

    iget-boolean p0, p0, Lnn/t;->z:Z

    const/4 p4, 0x0

    if-nez p0, :cond_0

    return p4

    :cond_0
    if-eqz p3, :cond_1

    instance-of p0, p1, Ljava/io/FileNotFoundException;

    if-eqz p0, :cond_1

    return p4

    :cond_1
    instance-of p0, p1, Ljava/net/ProtocolException;

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    instance-of p0, p1, Ljava/io/InterruptedIOException;

    if-eqz p0, :cond_3

    instance-of p0, p1, Ljava/net/SocketTimeoutException;

    if-eqz p0, :cond_5

    if-nez p3, :cond_5

    goto :goto_1

    :cond_3
    instance-of p0, p1, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz p0, :cond_4

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    instance-of p0, p0, Ljava/security/cert/CertificateException;

    if-eqz p0, :cond_4

    goto :goto_0

    :cond_4
    instance-of p0, p1, Ljavax/net/ssl/SSLPeerUnverifiedException;

    if-eqz p0, :cond_6

    :cond_5
    :goto_0
    move p0, p4

    goto :goto_2

    :cond_6
    :goto_1
    move p0, v0

    :goto_2
    if-nez p0, :cond_7

    return p4

    :cond_7
    iget-object p0, p2, Lqn/e;->c:Lnn/d0;

    if-nez p0, :cond_e

    iget-object p0, p2, Lqn/e;->b:Lr5/d;

    if-eqz p0, :cond_9

    iget p1, p0, Lr5/d;->b:I

    iget-object p0, p0, Lr5/d;->a:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ge p1, p0, :cond_8

    move p0, v0

    goto :goto_3

    :cond_8
    move p0, p4

    :goto_3
    if-nez p0, :cond_e

    :cond_9
    iget-object p0, p2, Lqn/e;->h:Landroidx/appcompat/widget/v4;

    iget p1, p0, Landroidx/appcompat/widget/v4;->b:I

    iget-object p2, p0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_a

    move p1, v0

    goto :goto_4

    :cond_a
    move p1, p4

    :goto_4
    if-nez p1, :cond_c

    iget-object p0, p0, Landroidx/appcompat/widget/v4;->i:Ljava/io/Serializable;

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_5

    :cond_b
    move p0, p4

    goto :goto_6

    :cond_c
    :goto_5
    move p0, v0

    :goto_6
    if-eqz p0, :cond_d

    goto :goto_7

    :cond_d
    move p0, p4

    goto :goto_8

    :cond_e
    :goto_7
    move p0, v0

    :goto_8
    if-nez p0, :cond_f

    return p4

    :cond_f
    return v0
.end method
