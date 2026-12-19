.class public final Lqn/b;
.super Ltn/p;
.source "SourceFile"


# instance fields
.field public final b:Lnn/h;

.field public final c:Lnn/d0;

.field public d:Ljava/net/Socket;

.field public e:Ljava/net/Socket;

.field public f:Lnn/n;

.field public g:Lnn/u;

.field public h:Ltn/u;

.field public i:Lxn/q;

.field public j:Lxn/p;

.field public k:Z

.field public l:I

.field public m:I

.field public final n:Ljava/util/ArrayList;

.field public o:J


# direct methods
.method public constructor <init>(Lnn/h;Lnn/d0;)V
    .locals 2

    invoke-direct {p0}, Ltn/p;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lqn/b;->m:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lqn/b;->n:Ljava/util/ArrayList;

    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lqn/b;->o:J

    iput-object p1, p0, Lqn/b;->b:Lnn/h;

    iput-object p2, p0, Lqn/b;->c:Lnn/d0;

    return-void
.end method


# virtual methods
.method public final a(Ltn/u;)V
    .locals 3

    iget-object v0, p0, Lqn/b;->b:Lnn/h;

    monitor-enter v0

    :try_start_0
    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v1, p1, Ltn/u;->u:Lf/o;

    iget v2, v1, Lf/o;->e:I

    and-int/lit8 v2, v2, 0x10

    if-eqz v2, :cond_0

    iget-object v1, v1, Lf/o;->h:Ljava/lang/Object;

    check-cast v1, [I

    const/4 v2, 0x4

    aget v1, v1, v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :cond_0
    const v1, 0x7fffffff

    :goto_0
    :try_start_2
    monitor-exit p1

    iput v1, p0, Lqn/b;->m:I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    goto :goto_1

    :catchall_1
    move-exception p0

    monitor-exit p1

    throw p0

    :goto_1
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public final b(Ltn/z;)V
    .locals 0

    sget-object p0, Ltn/b;->l:Ltn/b;

    invoke-virtual {p1, p0}, Ltn/z;->c(Ltn/b;)V

    return-void
.end method

.method public final c(IIIZLqh/a;)V
    .locals 9

    iget-object v0, p0, Lqn/b;->g:Lnn/u;

    if-nez v0, :cond_16

    iget-object v0, p0, Lqn/b;->c:Lnn/d0;

    iget-object v0, v0, Lnn/d0;->a:Lnn/a;

    iget-object v1, v0, Lnn/a;->f:Ljava/util/List;

    new-instance v2, Lqn/a;

    invoke-direct {v2, v1}, Lqn/a;-><init>(Ljava/util/List;)V

    iget-object v3, v0, Lnn/a;->i:Ljavax/net/ssl/SSLSocketFactory;

    if-nez v3, :cond_2

    sget-object v0, Lnn/i;->f:Lnn/i;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lqn/b;->c:Lnn/d0;

    iget-object v0, v0, Lnn/d0;->a:Lnn/a;

    iget-object v0, v0, Lnn/a;->a:Lnn/p;

    iget-object v0, v0, Lnn/p;->d:Ljava/lang/String;

    sget-object v1, Lun/h;->a:Lun/h;

    invoke-virtual {v1, v0}, Lun/h;->k(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lqn/c;

    new-instance p1, Ljava/net/UnknownServiceException;

    const-string p2, "CLEARTEXT communication to "

    const-string p3, " not permitted by network security policy"

    invoke-static {p2, v0, p3}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/net/UnknownServiceException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lqn/c;-><init>(Ljava/io/IOException;)V

    throw p0

    :cond_1
    new-instance p0, Lqn/c;

    new-instance p1, Ljava/net/UnknownServiceException;

    const-string p2, "CLEARTEXT communication not enabled for client"

    invoke-direct {p1, p2}, Ljava/net/UnknownServiceException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lqn/c;-><init>(Ljava/io/IOException;)V

    throw p0

    :cond_2
    iget-object v0, v0, Lnn/a;->e:Ljava/util/List;

    sget-object v1, Lnn/u;->l:Lnn/u;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    :goto_0
    const/4 v0, 0x0

    move-object v1, v0

    :goto_1
    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_0
    iget-object v5, p0, Lqn/b;->c:Lnn/d0;

    iget-object v6, v5, Lnn/d0;->a:Lnn/a;

    iget-object v6, v6, Lnn/a;->i:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz v6, :cond_3

    iget-object v5, v5, Lnn/d0;->b:Ljava/net/Proxy;

    invoke-virtual {v5}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v5

    sget-object v6, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    if-ne v5, v6, :cond_3

    move v5, v3

    goto :goto_2

    :cond_3
    move v5, v4

    :goto_2
    if-eqz v5, :cond_4

    invoke-virtual {p0, p1, p2, p3, p5}, Lqn/b;->e(IIILqh/a;)V

    iget-object v5, p0, Lqn/b;->d:Ljava/net/Socket;

    if-nez v5, :cond_5

    goto :goto_3

    :cond_4
    invoke-virtual {p0, p1, p2, p5}, Lqn/b;->d(IILqh/a;)V

    :cond_5
    invoke-virtual {p0, v2, p5}, Lqn/b;->f(Lqn/a;Lqh/a;)V

    iget-object v5, p0, Lqn/b;->c:Lnn/d0;

    iget-object v5, v5, Lnn/d0;->c:Ljava/net/InetSocketAddress;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_3
    iget-object p1, p0, Lqn/b;->c:Lnn/d0;

    iget-object p2, p1, Lnn/d0;->a:Lnn/a;

    iget-object p2, p2, Lnn/a;->i:Ljavax/net/ssl/SSLSocketFactory;

    if-eqz p2, :cond_6

    iget-object p1, p1, Lnn/d0;->b:Ljava/net/Proxy;

    invoke-virtual {p1}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object p1

    sget-object p2, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    if-ne p1, p2, :cond_6

    goto :goto_4

    :cond_6
    move v3, v4

    :goto_4
    if-eqz v3, :cond_8

    iget-object p1, p0, Lqn/b;->d:Ljava/net/Socket;

    if-eqz p1, :cond_7

    goto :goto_5

    :cond_7
    new-instance p0, Ljava/net/ProtocolException;

    const-string p1, "Too many tunnel connections attempted: 21"

    invoke-direct {p0, p1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    new-instance p1, Lqn/c;

    invoke-direct {p1, p0}, Lqn/c;-><init>(Ljava/io/IOException;)V

    throw p1

    :cond_8
    :goto_5
    iget-object p1, p0, Lqn/b;->h:Ltn/u;

    if-eqz p1, :cond_a

    iget-object p1, p0, Lqn/b;->b:Lnn/h;

    monitor-enter p1

    :try_start_1
    iget-object p2, p0, Lqn/b;->h:Ltn/u;

    monitor-enter p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object p3, p2, Ltn/u;->u:Lf/o;

    iget p4, p3, Lf/o;->e:I

    and-int/lit8 p4, p4, 0x10

    if-eqz p4, :cond_9

    iget-object p3, p3, Lf/o;->h:Ljava/lang/Object;

    check-cast p3, [I

    const/4 p4, 0x4

    aget p3, p3, p4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_6

    :cond_9
    const p3, 0x7fffffff

    :goto_6
    :try_start_3
    monitor-exit p2

    iput p3, p0, Lqn/b;->m:I

    monitor-exit p1

    goto :goto_7

    :catchall_0
    move-exception p0

    monitor-exit p2

    throw p0

    :catchall_1
    move-exception p0

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0

    :cond_a
    :goto_7
    return-void

    :catch_0
    move-exception v5

    iget-object v6, p0, Lqn/b;->e:Ljava/net/Socket;

    invoke-static {v6}, Lon/c;->e(Ljava/net/Socket;)V

    iget-object v6, p0, Lqn/b;->d:Ljava/net/Socket;

    invoke-static {v6}, Lon/c;->e(Ljava/net/Socket;)V

    iput-object v0, p0, Lqn/b;->e:Ljava/net/Socket;

    iput-object v0, p0, Lqn/b;->d:Ljava/net/Socket;

    iput-object v0, p0, Lqn/b;->i:Lxn/q;

    iput-object v0, p0, Lqn/b;->j:Lxn/p;

    iput-object v0, p0, Lqn/b;->f:Lnn/n;

    iput-object v0, p0, Lqn/b;->g:Lnn/u;

    iput-object v0, p0, Lqn/b;->h:Ltn/u;

    iget-object v6, p0, Lqn/b;->c:Lnn/d0;

    iget-object v6, v6, Lnn/d0;->c:Ljava/net/InetSocketAddress;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v1, :cond_b

    new-instance v1, Lqn/c;

    invoke-direct {v1, v5}, Lqn/c;-><init>(Ljava/io/IOException;)V

    goto :goto_8

    :cond_b
    iget-object v6, v1, Lqn/c;->e:Ljava/io/IOException;

    sget-object v7, Lon/c;->p:Ljava/lang/reflect/Method;

    if-eqz v7, :cond_c

    :try_start_4
    new-array v8, v3, [Ljava/lang/Object;

    aput-object v5, v8, v4

    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    :cond_c
    iput-object v5, v1, Lqn/c;->h:Ljava/io/IOException;

    :goto_8
    if-eqz p4, :cond_14

    iput-boolean v3, v2, Lqn/a;->d:Z

    iget-boolean v6, v2, Lqn/a;->c:Z

    if-nez v6, :cond_d

    goto :goto_9

    :cond_d
    instance-of v6, v5, Ljava/net/ProtocolException;

    if-eqz v6, :cond_e

    goto :goto_9

    :cond_e
    instance-of v6, v5, Ljava/io/InterruptedIOException;

    if-eqz v6, :cond_f

    goto :goto_9

    :cond_f
    instance-of v6, v5, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v6, :cond_10

    invoke-virtual {v5}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v7

    instance-of v7, v7, Ljava/security/cert/CertificateException;

    if-eqz v7, :cond_10

    goto :goto_9

    :cond_10
    instance-of v7, v5, Ljavax/net/ssl/SSLPeerUnverifiedException;

    if-eqz v7, :cond_11

    goto :goto_9

    :cond_11
    if-nez v6, :cond_13

    instance-of v6, v5, Ljavax/net/ssl/SSLProtocolException;

    if-nez v6, :cond_13

    instance-of v5, v5, Ljavax/net/ssl/SSLException;

    if-eqz v5, :cond_12

    goto :goto_a

    :cond_12
    :goto_9
    move v3, v4

    :cond_13
    :goto_a
    if-eqz v3, :cond_14

    goto/16 :goto_1

    :cond_14
    throw v1

    :cond_15
    new-instance p0, Lqn/c;

    new-instance p1, Ljava/net/UnknownServiceException;

    const-string p2, "H2_PRIOR_KNOWLEDGE cannot be used with HTTPS"

    invoke-direct {p1, p2}, Ljava/net/UnknownServiceException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lqn/c;-><init>(Ljava/io/IOException;)V

    throw p0

    :cond_16
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "already connected"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final d(IILqh/a;)V
    .locals 5

    iget-object v0, p0, Lqn/b;->c:Lnn/d0;

    iget-object v1, v0, Lnn/d0;->b:Ljava/net/Proxy;

    iget-object v2, v0, Lnn/d0;->c:Ljava/net/InetSocketAddress;

    invoke-virtual {v1}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v3

    sget-object v4, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;

    if-eq v3, v4, :cond_1

    invoke-virtual {v1}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v3

    sget-object v4, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    if-ne v3, v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0, v1}, Ljava/net/Socket;-><init>(Ljava/net/Proxy;)V

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, v0, Lnn/d0;->a:Lnn/a;

    iget-object v0, v0, Lnn/a;->c:Ljavax/net/SocketFactory;

    invoke-virtual {v0}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lqn/b;->d:Ljava/net/Socket;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p3, p0, Lqn/b;->d:Ljava/net/Socket;

    invoke-virtual {p3, p2}, Ljava/net/Socket;->setSoTimeout(I)V

    :try_start_0
    sget-object p2, Lun/h;->a:Lun/h;

    iget-object p3, p0, Lqn/b;->d:Ljava/net/Socket;

    invoke-virtual {p2, p3, v2, p1}, Lun/h;->g(Ljava/net/Socket;Ljava/net/InetSocketAddress;I)V
    :try_end_0
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object p1, p0, Lqn/b;->d:Ljava/net/Socket;

    invoke-static {p1}, Lxn/m;->b(Ljava/net/Socket;)Lxn/b;

    move-result-object p1

    new-instance p2, Lxn/q;

    invoke-direct {p2, p1}, Lxn/q;-><init>(Lxn/v;)V

    iput-object p2, p0, Lqn/b;->i:Lxn/q;

    iget-object p1, p0, Lqn/b;->d:Ljava/net/Socket;

    invoke-static {p1}, Lxn/m;->a(Ljava/net/Socket;)Lxn/a;

    move-result-object p1

    new-instance p2, Lxn/p;

    invoke-direct {p2, p1}, Lxn/p;-><init>(Lxn/u;)V

    iput-object p2, p0, Lqn/b;->j:Lxn/p;
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    const-string p1, "throw with null exception"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    :goto_2
    return-void

    :cond_2
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    new-instance p1, Ljava/net/ConnectException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Failed to connect to "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/net/ConnectException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw p1
.end method

.method public final e(IIILqh/a;)V
    .locals 11

    new-instance v0, Lw8/h;

    invoke-direct {v0}, Lw8/h;-><init>()V

    iget-object v1, p0, Lqn/b;->c:Lnn/d0;

    iget-object v2, v1, Lnn/d0;->a:Lnn/a;

    iget-object v2, v2, Lnn/a;->a:Lnn/p;

    invoke-virtual {v0, v2}, Lw8/h;->i(Lnn/p;)V

    const-string v2, "CONNECT"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lw8/h;->g(Ljava/lang/String;Landroidx/activity/result/j;)V

    iget-object v1, v1, Lnn/d0;->a:Lnn/a;

    iget-object v2, v1, Lnn/a;->a:Lnn/p;

    const/4 v4, 0x1

    invoke-static {v2, v4}, Lon/c;->l(Lnn/p;Z)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v0, Lw8/h;->j:Ljava/lang/Object;

    check-cast v5, Lc4/c;

    const-string v6, "Host"

    invoke-virtual {v5, v6, v2}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v0, Lw8/h;->j:Ljava/lang/Object;

    check-cast v2, Lc4/c;

    const-string v5, "Proxy-Connection"

    const-string v6, "Keep-Alive"

    invoke-virtual {v2, v5, v6}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v0, Lw8/h;->j:Ljava/lang/Object;

    check-cast v2, Lc4/c;

    const-string v5, "User-Agent"

    const-string v6, "okhttp/3.12.6"

    invoke-virtual {v2, v5, v6}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lw8/h;->a()Lnn/y;

    move-result-object v0

    new-instance v2, Lnn/z;

    invoke-direct {v2}, Lnn/z;-><init>()V

    iput-object v0, v2, Lnn/z;->a:Lnn/y;

    sget-object v5, Lnn/u;->i:Lnn/u;

    iput-object v5, v2, Lnn/z;->b:Lnn/u;

    const/16 v5, 0x197

    iput v5, v2, Lnn/z;->c:I

    const-string v6, "Preemptive Authenticate"

    iput-object v6, v2, Lnn/z;->d:Ljava/lang/String;

    sget-object v6, Lon/c;->c:Lnn/b0;

    iput-object v6, v2, Lnn/z;->g:Lnn/c0;

    const-wide/16 v6, -0x1

    iput-wide v6, v2, Lnn/z;->k:J

    iput-wide v6, v2, Lnn/z;->l:J

    iget-object v8, v2, Lnn/z;->f:Lc4/c;

    const-string v9, "Proxy-Authenticate"

    const-string v10, "OkHttp-Preemptive"

    invoke-virtual {v8, v9, v10}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Lnn/z;->a()Lnn/a0;

    iget-object v2, v1, Lnn/a;->d:Lnn/b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, p1, p2, p4}, Lqn/b;->d(IILqh/a;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p4, "CONNECT "

    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p4, v0, Lnn/y;->a:Lnn/p;

    invoke-static {p4, v4}, Lon/c;->l(Lnn/p;Z)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " HTTP/1.1"

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p4, Lsn/g;

    iget-object v2, p0, Lqn/b;->i:Lxn/q;

    iget-object v4, p0, Lqn/b;->j:Lxn/p;

    invoke-direct {p4, v3, v3, v2, v4}, Lsn/g;-><init>(Lnn/t;Lqn/e;Lxn/h;Lxn/g;)V

    invoke-virtual {v2}, Lxn/q;->a()Lxn/x;

    move-result-object v2

    int-to-long v3, p2

    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v3, v4, p2}, Lxn/x;->g(JLjava/util/concurrent/TimeUnit;)Lxn/x;

    iget-object v2, p0, Lqn/b;->j:Lxn/p;

    invoke-virtual {v2}, Lxn/p;->a()Lxn/x;

    move-result-object v2

    int-to-long v3, p3

    invoke-virtual {v2, v3, v4, p2}, Lxn/x;->g(JLjava/util/concurrent/TimeUnit;)Lxn/x;

    iget-object p3, v0, Lnn/y;->c:Lnn/o;

    invoke-virtual {p4, p3, p1}, Lsn/g;->i(Lnn/o;Ljava/lang/String;)V

    invoke-virtual {p4}, Lsn/g;->a()V

    const/4 p1, 0x0

    invoke-virtual {p4, p1}, Lsn/g;->c(Z)Lnn/z;

    move-result-object p1

    iput-object v0, p1, Lnn/z;->a:Lnn/y;

    invoke-virtual {p1}, Lnn/z;->a()Lnn/a0;

    move-result-object p1

    invoke-static {p1}, Lrn/f;->a(Lnn/a0;)J

    move-result-wide v2

    cmp-long p3, v2, v6

    if-nez p3, :cond_0

    const-wide/16 v2, 0x0

    :cond_0
    invoke-virtual {p4, v2, v3}, Lsn/g;->g(J)Lsn/e;

    move-result-object p3

    const p4, 0x7fffffff

    invoke-static {p3, p4, p2}, Lon/c;->r(Lxn/v;ILjava/util/concurrent/TimeUnit;)Z

    invoke-virtual {p3}, Lsn/e;->close()V

    const/16 p2, 0xc8

    iget p1, p1, Lnn/a0;->i:I

    if-eq p1, p2, :cond_2

    if-ne p1, v5, :cond_1

    iget-object p0, v1, Lnn/a;->d:Lnn/b;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Ljava/io/IOException;

    const-string p1, "Failed to authenticate with proxy"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p2, "Unexpected response code for CONNECT: "

    invoke-static {p2, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p1, p0, Lqn/b;->i:Lxn/q;

    iget-object p1, p1, Lxn/q;->e:Lxn/f;

    invoke-virtual {p1}, Lxn/f;->q()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p0, p0, Lqn/b;->j:Lxn/p;

    iget-object p0, p0, Lxn/p;->e:Lxn/f;

    invoke-virtual {p0}, Lxn/f;->q()Z

    move-result p0

    if-eqz p0, :cond_3

    return-void

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "TLS tunnel buffered too many bytes!"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final f(Lqn/a;Lqh/a;)V
    .locals 8

    iget-object v0, p0, Lqn/b;->c:Lnn/d0;

    iget-object v1, v0, Lnn/d0;->a:Lnn/a;

    iget-object v2, v1, Lnn/a;->i:Ljavax/net/ssl/SSLSocketFactory;

    sget-object v3, Lnn/u;->i:Lnn/u;

    if-nez v2, :cond_1

    sget-object p1, Lnn/u;->l:Lnn/u;

    iget-object p2, v1, Lnn/a;->e:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lqn/b;->d:Ljava/net/Socket;

    iput-object p2, p0, Lqn/b;->e:Ljava/net/Socket;

    iput-object p1, p0, Lqn/b;->g:Lnn/u;

    invoke-virtual {p0}, Lqn/b;->i()V

    return-void

    :cond_0
    iget-object p1, p0, Lqn/b;->d:Ljava/net/Socket;

    iput-object p1, p0, Lqn/b;->e:Ljava/net/Socket;

    iput-object v3, p0, Lqn/b;->g:Lnn/u;

    return-void

    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, v0, Lnn/d0;->a:Lnn/a;

    iget-object v0, p2, Lnn/a;->i:Ljavax/net/ssl/SSLSocketFactory;

    iget-object v1, p2, Lnn/a;->a:Lnn/p;

    const/4 v2, 0x0

    :try_start_0
    iget-object v4, p0, Lqn/b;->d:Ljava/net/Socket;

    iget-object v5, v1, Lnn/p;->d:Ljava/lang/String;

    iget v6, v1, Lnn/p;->e:I

    const/4 v7, 0x1

    invoke-virtual {v0, v4, v5, v6, v7}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/SSLSocket;
    :try_end_0
    .catch Ljava/lang/AssertionError; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p1, v0}, Lqn/a;->a(Ljavax/net/ssl/SSLSocket;)Lnn/i;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/AssertionError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v1, v1, Lnn/p;->d:Ljava/lang/String;

    iget-boolean p1, p1, Lnn/i;->b:Z

    if-eqz p1, :cond_2

    :try_start_2
    sget-object v4, Lun/h;->a:Lun/h;

    iget-object v5, p2, Lnn/a;->e:Ljava/util/List;

    invoke-virtual {v4, v0, v1, v5}, Lun/h;->f(Ljavax/net/ssl/SSLSocket;Ljava/lang/String;Ljava/util/List;)V

    :cond_2
    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->getSession()Ljavax/net/ssl/SSLSession;

    move-result-object v4

    invoke-static {v4}, Lnn/n;->a(Ljavax/net/ssl/SSLSession;)Lnn/n;

    move-result-object v5

    iget-object v6, p2, Lnn/a;->j:Ljavax/net/ssl/HostnameVerifier;

    invoke-interface {v6, v1, v4}, Ljavax/net/ssl/HostnameVerifier;->verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result v4
    :try_end_2
    .catch Ljava/lang/AssertionError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v6, v5, Lnn/n;->c:Ljava/util/List;

    if-nez v4, :cond_4

    :try_start_3
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result p0
    :try_end_3
    .catch Ljava/lang/AssertionError; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string p1, "Hostname "

    if-nez p0, :cond_3

    const/4 p0, 0x0

    :try_start_4
    invoke-interface {v6, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;

    new-instance p2, Ljavax/net/ssl/SSLPeerUnverifiedException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not verified:\n    certificate: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lnn/f;->b(Ljava/security/cert/X509Certificate;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n    DN: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object p1

    invoke-interface {p1}, Ljava/security/Principal;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n    subjectAltNames: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lwn/c;->a(Ljava/security/cert/X509Certificate;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljavax/net/ssl/SSLPeerUnverifiedException;-><init>(Ljava/lang/String;)V

    throw p2

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_3
    new-instance p0, Ljavax/net/ssl/SSLPeerUnverifiedException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not verified (no certificates)"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljavax/net/ssl/SSLPeerUnverifiedException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    iget-object p2, p2, Lnn/a;->k:Lnn/f;

    invoke-virtual {p2, v1, v6}, Lnn/f;->a(Ljava/lang/String;Ljava/util/List;)V

    if-eqz p1, :cond_5

    sget-object p1, Lun/h;->a:Lun/h;

    invoke-virtual {p1, v0}, Lun/h;->i(Ljavax/net/ssl/SSLSocket;)Ljava/lang/String;

    move-result-object v2

    :cond_5
    iput-object v0, p0, Lqn/b;->e:Ljava/net/Socket;

    invoke-static {v0}, Lxn/m;->b(Ljava/net/Socket;)Lxn/b;

    move-result-object p1

    new-instance p2, Lxn/q;

    invoke-direct {p2, p1}, Lxn/q;-><init>(Lxn/v;)V

    iput-object p2, p0, Lqn/b;->i:Lxn/q;

    iget-object p1, p0, Lqn/b;->e:Ljava/net/Socket;

    invoke-static {p1}, Lxn/m;->a(Ljava/net/Socket;)Lxn/a;

    move-result-object p1

    new-instance p2, Lxn/p;

    invoke-direct {p2, p1}, Lxn/p;-><init>(Lxn/u;)V

    iput-object p2, p0, Lqn/b;->j:Lxn/p;

    iput-object v5, p0, Lqn/b;->f:Lnn/n;

    if-eqz v2, :cond_6

    invoke-static {v2}, Lnn/u;->a(Ljava/lang/String;)Lnn/u;

    move-result-object v3

    :cond_6
    iput-object v3, p0, Lqn/b;->g:Lnn/u;
    :try_end_4
    .catch Ljava/lang/AssertionError; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    sget-object p1, Lun/h;->a:Lun/h;

    invoke-virtual {p1, v0}, Lun/h;->a(Ljavax/net/ssl/SSLSocket;)V

    iget-object p1, p0, Lqn/b;->g:Lnn/u;

    sget-object p2, Lnn/u;->k:Lnn/u;

    if-ne p1, p2, :cond_7

    invoke-virtual {p0}, Lqn/b;->i()V

    :cond_7
    return-void

    :catch_0
    move-exception p0

    move-object v2, v0

    goto :goto_0

    :catchall_1
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    :goto_0
    :try_start_5
    invoke-static {p0}, Lon/c;->p(Ljava/lang/AssertionError;)Z

    move-result p1

    if-eqz p1, :cond_8

    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_8
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_1
    move-object v0, v2

    :goto_2
    if-eqz v0, :cond_9

    sget-object p1, Lun/h;->a:Lun/h;

    invoke-virtual {p1, v0}, Lun/h;->a(Ljavax/net/ssl/SSLSocket;)V

    :cond_9
    invoke-static {v0}, Lon/c;->e(Ljava/net/Socket;)V

    throw p0
.end method

.method public final g(Lnn/a;Lnn/d0;)Z
    .locals 6

    iget-object v0, p0, Lqn/b;->n:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v1, p0, Lqn/b;->m:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_a

    iget-boolean v0, p0, Lqn/b;->k:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lqh/a;->h:Lqh/a;

    iget-object v1, p0, Lqn/b;->c:Lnn/d0;

    iget-object v3, v1, Lnn/d0;->a:Lnn/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3, p1}, Lnn/a;->a(Lnn/a;)Z

    move-result v0

    if-nez v0, :cond_1

    return v2

    :cond_1
    iget-object v0, p1, Lnn/a;->a:Lnn/p;

    iget-object v3, v0, Lnn/p;->d:Ljava/lang/String;

    iget-object v4, v1, Lnn/d0;->a:Lnn/a;

    iget-object v4, v4, Lnn/a;->a:Lnn/p;

    iget-object v4, v4, Lnn/p;->d:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    return v4

    :cond_2
    iget-object v3, p0, Lqn/b;->h:Ltn/u;

    if-nez v3, :cond_3

    return v2

    :cond_3
    if-nez p2, :cond_4

    return v2

    :cond_4
    iget-object v3, p2, Lnn/d0;->b:Ljava/net/Proxy;

    invoke-virtual {v3}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v3

    sget-object v5, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;

    if-eq v3, v5, :cond_5

    return v2

    :cond_5
    iget-object v3, v1, Lnn/d0;->b:Ljava/net/Proxy;

    invoke-virtual {v3}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v3

    sget-object v5, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;

    if-eq v3, v5, :cond_6

    return v2

    :cond_6
    iget-object v1, v1, Lnn/d0;->c:Ljava/net/InetSocketAddress;

    iget-object v3, p2, Lnn/d0;->c:Ljava/net/InetSocketAddress;

    invoke-virtual {v1, v3}, Ljava/net/InetSocketAddress;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object p2, p2, Lnn/d0;->a:Lnn/a;

    iget-object p2, p2, Lnn/a;->j:Ljavax/net/ssl/HostnameVerifier;

    sget-object v1, Lwn/c;->a:Lwn/c;

    if-eq p2, v1, :cond_8

    return v2

    :cond_8
    invoke-virtual {p0, v0}, Lqn/b;->j(Lnn/p;)Z

    move-result p2

    if-nez p2, :cond_9

    return v2

    :cond_9
    :try_start_0
    iget-object p1, p1, Lnn/a;->k:Lnn/f;

    iget-object p2, v0, Lnn/p;->d:Ljava/lang/String;

    iget-object p0, p0, Lqn/b;->f:Lnn/n;

    iget-object p0, p0, Lnn/n;->c:Ljava/util/List;

    invoke-virtual {p1, p2, p0}, Lnn/f;->a(Ljava/lang/String;Ljava/util/List;)V
    :try_end_0
    .catch Ljavax/net/ssl/SSLPeerUnverifiedException; {:try_start_0 .. :try_end_0} :catch_0

    return v4

    :catch_0
    :cond_a
    :goto_0
    return v2
.end method

.method public final h(Lnn/t;Lrn/g;Lqn/e;)Lrn/d;
    .locals 4

    iget-object v0, p0, Lqn/b;->h:Ltn/u;

    if-eqz v0, :cond_0

    new-instance v0, Ltn/i;

    iget-object p0, p0, Lqn/b;->h:Ltn/u;

    invoke-direct {v0, p1, p2, p3, p0}, Ltn/i;-><init>(Lnn/t;Lrn/g;Lqn/e;Ltn/u;)V

    return-object v0

    :cond_0
    iget-object v0, p0, Lqn/b;->e:Ljava/net/Socket;

    iget v1, p2, Lrn/g;->j:I

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    iget-object v0, p0, Lqn/b;->i:Lxn/q;

    invoke-virtual {v0}, Lxn/q;->a()Lxn/x;

    move-result-object v0

    int-to-long v1, v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lxn/x;->g(JLjava/util/concurrent/TimeUnit;)Lxn/x;

    iget-object v0, p0, Lqn/b;->j:Lxn/p;

    invoke-virtual {v0}, Lxn/p;->a()Lxn/x;

    move-result-object v0

    iget p2, p2, Lrn/g;->k:I

    int-to-long v1, p2

    invoke-virtual {v0, v1, v2, v3}, Lxn/x;->g(JLjava/util/concurrent/TimeUnit;)Lxn/x;

    new-instance p2, Lsn/g;

    iget-object v0, p0, Lqn/b;->i:Lxn/q;

    iget-object p0, p0, Lqn/b;->j:Lxn/p;

    invoke-direct {p2, p1, p3, v0, p0}, Lsn/g;-><init>(Lnn/t;Lqn/e;Lxn/h;Lxn/g;)V

    return-object p2
.end method

.method public final i()V
    .locals 8

    iget-object v0, p0, Lqn/b;->e:Ljava/net/Socket;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    new-instance v0, Ltn/n;

    invoke-direct {v0}, Ltn/n;-><init>()V

    iget-object v2, p0, Lqn/b;->e:Ljava/net/Socket;

    iget-object v3, p0, Lqn/b;->c:Lnn/d0;

    iget-object v3, v3, Lnn/d0;->a:Lnn/a;

    iget-object v3, v3, Lnn/a;->a:Lnn/p;

    iget-object v3, v3, Lnn/p;->d:Ljava/lang/String;

    iget-object v4, p0, Lqn/b;->i:Lxn/q;

    iget-object v5, p0, Lqn/b;->j:Lxn/p;

    iput-object v2, v0, Ltn/n;->a:Ljava/net/Socket;

    iput-object v3, v0, Ltn/n;->b:Ljava/lang/String;

    iput-object v4, v0, Ltn/n;->c:Lxn/h;

    iput-object v5, v0, Ltn/n;->d:Lxn/g;

    iput-object p0, v0, Ltn/n;->e:Ltn/p;

    iput v1, v0, Ltn/n;->f:I

    new-instance v2, Ltn/u;

    invoke-direct {v2, v0}, Ltn/u;-><init>(Ltn/n;)V

    iput-object v2, p0, Lqn/b;->h:Ltn/u;

    iget-object p0, v2, Ltn/u;->w:Ltn/a0;

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ltn/a0;->k:Z

    if-nez v0, :cond_9

    iget-boolean v0, p0, Ltn/a0;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x1

    if-nez v0, :cond_0

    monitor-exit p0

    goto :goto_0

    :cond_0
    :try_start_1
    sget-object v0, Ltn/a0;->m:Ljava/util/logging/Logger;

    sget-object v4, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v0, v4}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, ">> CONNECTION %s"

    new-array v5, v3, [Ljava/lang/Object;

    sget-object v6, Ltn/g;->a:Lxn/i;

    invoke-virtual {v6}, Lxn/i;->f()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {v4, v5}, Lon/c;->k(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Ltn/a0;->e:Lxn/g;

    sget-object v4, Ltn/g;->a:Lxn/i;

    iget-object v4, v4, Lxn/i;->e:[B

    invoke-virtual {v4}, [B->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-interface {v0, v4}, Lxn/g;->P([B)Lxn/g;

    iget-object v0, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {v0}, Lxn/g;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    :goto_0
    iget-object p0, v2, Ltn/u;->w:Ltn/a0;

    iget-object v0, v2, Ltn/u;->t:Lf/o;

    monitor-enter p0

    :try_start_2
    iget-boolean v4, p0, Ltn/a0;->k:Z

    if-nez v4, :cond_8

    iget v4, v0, Lf/o;->e:I

    invoke-static {v4}, Ljava/lang/Integer;->bitCount(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x6

    const/4 v5, 0x4

    invoke-virtual {p0, v1, v4, v5, v1}, Ltn/a0;->Y(IIBB)V

    move v4, v1

    :goto_1
    const/16 v6, 0xa

    if-ge v4, v6, :cond_6

    shl-int v6, v3, v4

    iget v7, v0, Lf/o;->e:I

    and-int/2addr v6, v7

    if-eqz v6, :cond_2

    move v6, v3

    goto :goto_2

    :cond_2
    move v6, v1

    :goto_2
    if-nez v6, :cond_3

    goto :goto_4

    :cond_3
    if-ne v4, v5, :cond_4

    const/4 v6, 0x3

    goto :goto_3

    :cond_4
    const/4 v6, 0x7

    if-ne v4, v6, :cond_5

    move v6, v5

    goto :goto_3

    :cond_5
    move v6, v4

    :goto_3
    iget-object v7, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {v7, v6}, Lxn/g;->j(I)Lxn/g;

    iget-object v6, p0, Ltn/a0;->e:Lxn/g;

    iget-object v7, v0, Lf/o;->h:Ljava/lang/Object;

    check-cast v7, [I

    aget v7, v7, v4

    invoke-interface {v6, v7}, Lxn/g;->o(I)Lxn/g;

    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_6
    iget-object v0, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {v0}, Lxn/g;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    iget-object p0, v2, Ltn/u;->t:Lf/o;

    invoke-virtual {p0}, Lf/o;->c()I

    move-result p0

    const v0, 0xffff

    if-eq p0, v0, :cond_7

    iget-object v3, v2, Ltn/u;->w:Ltn/a0;

    sub-int/2addr p0, v0

    int-to-long v4, p0

    invoke-virtual {v3, v1, v4, v5}, Ltn/a0;->d0(IJ)V

    :cond_7
    new-instance p0, Ljava/lang/Thread;

    iget-object v0, v2, Ltn/u;->x:Ltn/r;

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_8
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_9
    :try_start_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final j(Lnn/p;)Z
    .locals 4

    iget v0, p1, Lnn/p;->e:I

    iget-object v1, p0, Lqn/b;->c:Lnn/d0;

    iget-object v1, v1, Lnn/d0;->a:Lnn/a;

    iget-object v1, v1, Lnn/a;->a:Lnn/p;

    iget v2, v1, Lnn/p;->e:I

    const/4 v3, 0x0

    if-eq v0, v2, :cond_0

    return v3

    :cond_0
    iget-object p1, p1, Lnn/p;->d:Ljava/lang/String;

    iget-object v0, v1, Lnn/p;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iget-object p0, p0, Lqn/b;->f:Lnn/n;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lnn/n;->c:Ljava/util/List;

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;

    invoke-static {p1, p0}, Lwn/c;->c(Ljava/lang/String;Ljava/security/cert/X509Certificate;)Z

    move-result p0

    if-eqz p0, :cond_1

    move v3, v1

    :cond_1
    return v3

    :cond_2
    return v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Connection{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lqn/b;->c:Lnn/d0;

    iget-object v2, v1, Lnn/d0;->a:Lnn/a;

    iget-object v2, v2, Lnn/a;->a:Lnn/p;

    iget-object v2, v2, Lnn/p;->d:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lnn/d0;->a:Lnn/a;

    iget-object v2, v2, Lnn/a;->a:Lnn/p;

    iget v2, v2, Lnn/p;->e:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", proxy="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lnn/d0;->b:Ljava/net/Proxy;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " hostAddress="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v1, Lnn/d0;->c:Ljava/net/InetSocketAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " cipherSuite="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lqn/b;->f:Lnn/n;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lnn/n;->b:Lnn/g;

    goto :goto_0

    :cond_0
    const-string v1, "none"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " protocol="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lqn/b;->g:Lnn/u;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
