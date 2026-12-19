.class public final Lnn/w;
.super Lon/a;
.source "SourceFile"


# instance fields
.field public final h:Lnn/e;

.field public final synthetic i:Lnn/x;


# direct methods
.method public constructor <init>(Lnn/x;Lnn/e;)V
    .locals 2

    iput-object p1, p0, Lnn/w;->i:Lnn/x;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p1}, Lnn/x;->f()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "OkHttp %s"

    invoke-direct {p0, p1, v0}, Lon/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p2, p0, Lnn/w;->h:Lnn/e;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 7

    iget-object v0, p0, Lnn/w;->h:Lnn/e;

    const-string v1, "canceled due to "

    const-string v2, "Callback failure for "

    iget-object v3, p0, Lnn/w;->i:Lnn/x;

    iget-object v4, v3, Lnn/x;->i:Lnn/v;

    iget-object v5, v3, Lnn/x;->e:Lnn/t;

    invoke-virtual {v4}, Lxn/d;->i()V

    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {v3}, Lnn/x;->d()Lnn/a0;

    move-result-object v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v6, 0x1

    :try_start_1
    invoke-interface {v0, v3, v4}, Lnn/e;->a(Lnn/x;Lnn/a0;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v2

    move v4, v6

    goto :goto_0

    :catch_0
    move-exception v1

    move v4, v6

    goto :goto_1

    :catchall_1
    move-exception v2

    :goto_0
    :try_start_2
    invoke-virtual {v3}, Lnn/x;->a()V

    if-nez v4, :cond_0

    new-instance v4, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v3, v4}, Lnn/e;->b(Lnn/x;Ljava/io/IOException;)V

    :cond_0
    throw v2

    :catch_1
    move-exception v1

    :goto_1
    invoke-virtual {v3, v1}, Lnn/x;->g(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v1

    if-eqz v4, :cond_1

    sget-object v0, Lun/h;->a:Lun/h;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lnn/x;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v0, v3, v2, v1}, Lun/h;->l(ILjava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_1
    iget-object v2, v3, Lnn/x;->j:Lqh/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, v3, v1}, Lnn/e;->b(Lnn/x;Ljava/io/IOException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_2
    iget-object v0, v5, Lnn/t;->e:Lnn/l;

    invoke-virtual {v0, p0}, Lnn/l;->b(Lnn/w;)V

    return-void

    :catchall_2
    move-exception v0

    iget-object v1, v5, Lnn/t;->e:Lnn/l;

    invoke-virtual {v1, p0}, Lnn/l;->b(Lnn/w;)V

    throw v0
.end method
