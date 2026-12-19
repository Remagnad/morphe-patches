.class public final Ltn/r;
.super Lon/a;
.source "SourceFile"


# instance fields
.field public final synthetic h:I

.field public final i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ltn/r;[Ljava/lang/Object;Ltn/z;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ltn/r;->h:I

    .line 4
    iput-object p1, p0, Ltn/r;->j:Ljava/lang/Object;

    iput-object p3, p0, Ltn/r;->i:Ljava/lang/Object;

    const-string p1, "OkHttp %s stream %d"

    invoke-direct {p0, p1, p2}, Lon/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ltn/u;Ltn/w;)V
    .locals 2

    const/4 v0, 0x1

    iput v0, p0, Ltn/r;->h:I

    .line 1
    iput-object p1, p0, Ltn/r;->j:Ljava/lang/Object;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 2
    iget-object p1, p1, Ltn/u;->j:Ljava/lang/String;

    aput-object p1, v0, v1

    const-string p1, "OkHttp %s"

    invoke-direct {p0, p1, v0}, Lon/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3
    iput-object p2, p0, Ltn/r;->i:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    sget-object v0, Ltn/b;->i:Ltn/b;

    iget v1, p0, Ltn/r;->h:I

    iget-object v2, p0, Ltn/r;->j:Ljava/lang/Object;

    iget-object v3, p0, Ltn/r;->i:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    :try_start_0
    move-object p0, v2

    check-cast p0, Ltn/r;

    iget-object p0, p0, Ltn/r;->j:Ljava/lang/Object;

    check-cast p0, Ltn/u;

    iget-object p0, p0, Ltn/u;->h:Ltn/p;

    move-object v1, v3

    check-cast v1, Ltn/z;

    invoke-virtual {p0, v1}, Ltn/p;->b(Ltn/z;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-object v1, Lun/h;->a:Lun/h;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Http2Connection.Listener failure for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v2, Ltn/r;

    iget-object v2, v2, Ltn/r;->j:Ljava/lang/Object;

    check-cast v2, Ltn/u;

    iget-object v2, v2, Ltn/u;->j:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    invoke-virtual {v1, v4, v2, p0}, Lun/h;->l(ILjava/lang/String;Ljava/lang/Throwable;)V

    :try_start_1
    check-cast v3, Ltn/z;

    invoke-virtual {v3, v0}, Ltn/z;->c(Ltn/b;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_0
    return-void

    :goto_1
    sget-object v1, Ltn/b;->j:Ltn/b;

    :try_start_2
    move-object v4, v3

    check-cast v4, Ltn/w;

    invoke-virtual {v4, p0}, Ltn/w;->Y(Ltn/r;)V

    :goto_2
    move-object v4, v3

    check-cast v4, Ltn/w;

    const/4 v5, 0x0

    invoke-virtual {v4, v5, p0}, Ltn/w;->U(ZLtn/r;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_2

    :cond_0
    sget-object p0, Ltn/b;->h:Ltn/b;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    sget-object v0, Ltn/b;->m:Ltn/b;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    check-cast v2, Ltn/u;

    invoke-virtual {v2, p0, v0}, Ltn/u;->N(Ltn/b;Ltn/b;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception p0

    move-object v0, p0

    move-object p0, v1

    :goto_3
    :try_start_5
    check-cast v2, Ltn/u;

    invoke-virtual {v2, p0, v1}, Ltn/u;->N(Ltn/b;Ltn/b;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    check-cast v3, Ltn/w;

    invoke-static {v3}, Lon/c;->d(Ljava/io/Closeable;)V

    throw v0

    :catch_3
    :try_start_6
    check-cast v2, Ltn/u;

    invoke-virtual {v2, v0, v0}, Ltn/u;->N(Ltn/b;Ltn/b;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    :catch_4
    :goto_4
    check-cast v3, Ltn/w;

    invoke-static {v3}, Lon/c;->d(Ljava/io/Closeable;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
