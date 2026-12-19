.class public final Lxn/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/u;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lnn/v;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lxn/a;->e:I

    .line 1
    iput-object p2, p0, Lxn/a;->h:Ljava/lang/Object;

    iput-object p1, p0, Lxn/a;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lnn/v;Lxn/a;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lxn/a;->e:I

    .line 2
    iput-object p1, p0, Lxn/a;->i:Ljava/lang/Object;

    iput-object p2, p0, Lxn/a;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final R(Lxn/f;J)V
    .locals 10

    iget v0, p0, Lxn/a;->e:I

    iget-object v1, p0, Lxn/a;->h:Ljava/lang/Object;

    iget-object p0, p0, Lxn/a;->i:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    iget-wide v4, p1, Lxn/f;->h:J

    const-wide/16 v6, 0x0

    move-wide v8, p2

    invoke-static/range {v4 .. v9}, Lxn/y;->a(JJJ)V

    :goto_0
    cmp-long v0, p2, v2

    if-lez v0, :cond_2

    iget-object v0, p1, Lxn/f;->e:Lxn/r;

    move-wide v4, v2

    :goto_1
    const-wide/32 v6, 0x10000

    cmp-long v6, v4, v6

    if-gez v6, :cond_1

    iget v6, v0, Lxn/r;->c:I

    iget v7, v0, Lxn/r;->b:I

    sub-int/2addr v6, v7

    int-to-long v6, v6

    add-long/2addr v4, v6

    cmp-long v6, v4, p2

    if-ltz v6, :cond_0

    move-wide v4, p2

    goto :goto_2

    :cond_0
    iget-object v0, v0, Lxn/r;->f:Lxn/r;

    goto :goto_1

    :cond_1
    :goto_2
    move-object v0, p0

    check-cast v0, Lxn/d;

    invoke-virtual {v0}, Lxn/d;->i()V

    :try_start_0
    move-object v6, v1

    check-cast v6, Lxn/u;

    invoke-interface {v6, p1, v4, v5}, Lxn/u;->R(Lxn/f;J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr p2, v4

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lxn/d;->k(Z)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_3

    :catch_0
    move-exception p1

    :try_start_1
    check-cast p0, Lxn/d;

    invoke-virtual {p0, p1}, Lxn/d;->j(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p0

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_3
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lxn/d;->k(Z)V

    throw p0

    :cond_2
    return-void

    :goto_4
    iget-wide v4, p1, Lxn/f;->h:J

    const-wide/16 v6, 0x0

    move-wide v8, p2

    invoke-static/range {v4 .. v9}, Lxn/y;->a(JJJ)V

    :cond_3
    :goto_5
    cmp-long v0, p2, v2

    if-lez v0, :cond_4

    move-object v0, v1

    check-cast v0, Lxn/x;

    invoke-virtual {v0}, Lxn/x;->f()V

    iget-object v0, p1, Lxn/f;->e:Lxn/r;

    iget v4, v0, Lxn/r;->c:I

    iget v5, v0, Lxn/r;->b:I

    sub-int/2addr v4, v5

    int-to-long v4, v4

    invoke-static {p2, p3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    move-object v5, p0

    check-cast v5, Ljava/io/OutputStream;

    iget-object v6, v0, Lxn/r;->a:[B

    iget v7, v0, Lxn/r;->b:I

    invoke-virtual {v5, v6, v7, v4}, Ljava/io/OutputStream;->write([BII)V

    iget v5, v0, Lxn/r;->b:I

    add-int/2addr v5, v4

    iput v5, v0, Lxn/r;->b:I

    int-to-long v6, v4

    sub-long/2addr p2, v6

    iget-wide v8, p1, Lxn/f;->h:J

    sub-long/2addr v8, v6

    iput-wide v8, p1, Lxn/f;->h:J

    iget v4, v0, Lxn/r;->c:I

    if-ne v5, v4, :cond_3

    invoke-virtual {v0}, Lxn/r;->a()Lxn/r;

    move-result-object v4

    iput-object v4, p1, Lxn/f;->e:Lxn/r;

    invoke-static {v0}, Lxn/s;->X(Lxn/r;)V

    goto :goto_5

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final a()Lxn/x;
    .locals 1

    iget v0, p0, Lxn/a;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lxn/a;->i:Ljava/lang/Object;

    check-cast p0, Lxn/d;

    return-object p0

    :goto_0
    iget-object p0, p0, Lxn/a;->h:Ljava/lang/Object;

    check-cast p0, Lxn/x;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final close()V
    .locals 2

    iget v0, p0, Lxn/a;->e:I

    iget-object v1, p0, Lxn/a;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    move-object v0, v1

    check-cast v0, Lxn/d;

    invoke-virtual {v0}, Lxn/d;->i()V

    :try_start_0
    iget-object p0, p0, Lxn/a;->h:Ljava/lang/Object;

    check-cast p0, Lxn/u;

    invoke-interface {p0}, Lxn/u;->close()V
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
    check-cast v1, Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final flush()V
    .locals 2

    iget v0, p0, Lxn/a;->e:I

    iget-object v1, p0, Lxn/a;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    move-object v0, v1

    check-cast v0, Lxn/d;

    invoke-virtual {v0}, Lxn/d;->i()V

    :try_start_0
    iget-object p0, p0, Lxn/a;->h:Ljava/lang/Object;

    check-cast p0, Lxn/u;

    invoke-interface {p0}, Lxn/u;->flush()V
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
    check-cast v1, Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lxn/a;->e:I

    const-string v1, ")"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "AsyncTimeout.sink("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lxn/a;->h:Ljava/lang/Object;

    check-cast p0, Lxn/u;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "sink("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lxn/a;->i:Ljava/lang/Object;

    check-cast p0, Ljava/io/OutputStream;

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
