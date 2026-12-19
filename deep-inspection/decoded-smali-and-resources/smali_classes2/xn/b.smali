.class public final Lxn/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/v;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Lxn/x;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lxn/b;->e:I

    .line 1
    iput-object p2, p0, Lxn/b;->h:Ljava/lang/Object;

    iput-object p1, p0, Lxn/b;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lnn/v;Lxn/b;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lxn/b;->e:I

    .line 2
    iput-object p1, p0, Lxn/b;->i:Ljava/lang/Object;

    iput-object p2, p0, Lxn/b;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final C(Lxn/f;J)J
    .locals 6

    const/4 v0, 0x0

    iget v1, p0, Lxn/b;->e:I

    const/4 v2, 0x1

    iget-object v3, p0, Lxn/b;->h:Ljava/lang/Object;

    iget-object p0, p0, Lxn/b;->i:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    move-object v1, p0

    check-cast v1, Lxn/d;

    invoke-virtual {v1}, Lxn/d;->i()V

    :try_start_0
    check-cast v3, Lxn/v;

    invoke-interface {v3, p1, p2, p3}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1, v2}, Lxn/d;->k(Z)V

    return-wide p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_1
    check-cast p0, Lxn/d;

    invoke-virtual {p0, p1}, Lxn/d;->j(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p0

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    invoke-virtual {v1, v0}, Lxn/d;->k(Z)V

    throw p0

    :goto_1
    const-wide/16 v4, 0x0

    cmp-long v1, p2, v4

    if-ltz v1, :cond_4

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    :try_start_2
    check-cast v3, Lxn/x;

    invoke-virtual {v3}, Lxn/x;->f()V

    invoke-virtual {p1, v2}, Lxn/f;->i0(I)Lxn/r;

    move-result-object v1

    iget v3, v1, Lxn/r;->c:I

    rsub-int v3, v3, 0x2000

    int-to-long v3, v3

    invoke-static {p2, p3, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    long-to-int p2, p2

    check-cast p0, Ljava/io/InputStream;

    iget-object p3, v1, Lxn/r;->a:[B

    iget v3, v1, Lxn/r;->c:I

    invoke-virtual {p0, p3, v3, p2}, Ljava/io/InputStream;->read([BII)I

    move-result p0

    const/4 p2, -0x1

    if-ne p0, p2, :cond_1

    const-wide/16 v4, -0x1

    goto :goto_2

    :cond_1
    iget p2, v1, Lxn/r;->c:I

    add-int/2addr p2, p0

    iput p2, v1, Lxn/r;->c:I

    iget-wide p2, p1, Lxn/f;->h:J

    int-to-long v4, p0

    add-long/2addr p2, v4

    iput-wide p2, p1, Lxn/f;->h:J
    :try_end_2
    .catch Ljava/lang/AssertionError; {:try_start_2 .. :try_end_2} :catch_1

    :goto_2
    return-wide v4

    :catch_1
    move-exception p0

    sget-object p1, Lxn/m;->a:Ljava/util/logging/Logger;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string p2, "getsockname failed"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    move v0, v2

    :cond_2
    if-eqz v0, :cond_3

    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_3
    throw p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "byteCount < 0: "

    invoke-static {p1, p2, p3}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final a()Lxn/x;
    .locals 1

    iget v0, p0, Lxn/b;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lxn/b;->i:Ljava/lang/Object;

    check-cast p0, Lxn/d;

    return-object p0

    :goto_0
    iget-object p0, p0, Lxn/b;->h:Ljava/lang/Object;

    check-cast p0, Lxn/x;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final close()V
    .locals 2

    iget v0, p0, Lxn/b;->e:I

    iget-object v1, p0, Lxn/b;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    move-object v0, v1

    check-cast v0, Lxn/d;

    invoke-virtual {v0}, Lxn/d;->i()V

    :try_start_0
    iget-object p0, p0, Lxn/b;->h:Ljava/lang/Object;

    check-cast p0, Lxn/v;

    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Lxn/d;->k(Z)V

    return-void

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    :try_start_1
    check-cast v1, Lxn/d;

    invoke-virtual {v1, p0}, Lxn/d;->j(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p0

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lxn/d;->k(Z)V

    throw p0

    :goto_1
    check-cast v1, Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lxn/b;->e:I

    const-string v1, ")"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "AsyncTimeout.source("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lxn/b;->h:Ljava/lang/Object;

    check-cast p0, Lxn/v;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "source("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lxn/b;->i:Ljava/lang/Object;

    check-cast p0, Ljava/io/InputStream;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
