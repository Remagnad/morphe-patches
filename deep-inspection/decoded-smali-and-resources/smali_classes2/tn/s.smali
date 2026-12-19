.class public final Ltn/s;
.super Lon/a;
.source "SourceFile"


# instance fields
.field public final synthetic h:Z

.field public final synthetic i:Lf/o;

.field public final synthetic j:Ltn/r;


# direct methods
.method public varargs constructor <init>(Ltn/r;[Ljava/lang/Object;Lf/o;)V
    .locals 0

    iput-object p1, p0, Ltn/s;->j:Ltn/r;

    const/4 p1, 0x0

    iput-boolean p1, p0, Ltn/s;->h:Z

    iput-object p3, p0, Ltn/s;->i:Lf/o;

    const-string p1, "OkHttp %s ACK Settings"

    invoke-direct {p0, p1, p2}, Lon/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 12

    iget-object v0, p0, Ltn/s;->j:Ltn/r;

    iget-boolean v1, p0, Ltn/s;->h:Z

    iget-object p0, p0, Ltn/s;->i:Lf/o;

    iget-object v2, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast v2, Ltn/u;

    iget-object v2, v2, Ltn/u;->w:Ltn/a0;

    monitor-enter v2

    :try_start_0
    iget-object v3, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast v3, Ltn/u;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v4, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast v4, Ltn/u;

    iget-object v4, v4, Ltn/u;->u:Lf/o;

    invoke-virtual {v4}, Lf/o;->c()I

    move-result v4

    const/4 v5, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast v1, Ltn/u;

    iget-object v1, v1, Ltn/u;->u:Lf/o;

    iput v5, v1, Lf/o;->e:I

    iget-object v1, v1, Lf/o;->h:Ljava/lang/Object;

    check-cast v1, [I

    invoke-static {v1, v5}, Ljava/util/Arrays;->fill([II)V

    :cond_0
    iget-object v1, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast v1, Ltn/u;

    iget-object v1, v1, Ltn/u;->u:Lf/o;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move v6, v5

    :goto_0
    const/16 v7, 0xa

    const/4 v8, 0x1

    if-ge v6, v7, :cond_3

    shl-int v7, v8, v6

    iget v9, p0, Lf/o;->e:I

    and-int/2addr v7, v9

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_1
    move v8, v5

    :goto_1
    if-nez v8, :cond_2

    goto :goto_2

    :cond_2
    iget-object v7, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast v7, [I

    aget v7, v7, v6

    invoke-virtual {v1, v6, v7}, Lf/o;->f(II)V

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    goto/16 :goto_6

    :cond_3
    iget-object p0, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast p0, Ltn/u;

    iget-object p0, p0, Ltn/u;->u:Lf/o;

    invoke-virtual {p0}, Lf/o;->c()I

    move-result p0

    const-wide/16 v6, 0x0

    const/4 v1, -0x1

    const/4 v9, 0x0

    if-eq p0, v1, :cond_4

    if-eq p0, v4, :cond_4

    sub-int/2addr p0, v4

    int-to-long v10, p0

    iget-object p0, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast p0, Ltn/u;

    iget-object p0, p0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_5

    iget-object p0, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast p0, Ltn/u;

    iget-object p0, p0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    iget-object v1, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast v1, Ltn/u;

    iget-object v1, v1, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    new-array v1, v1, [Ltn/z;

    invoke-interface {p0, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    move-object v9, p0

    check-cast v9, [Ltn/z;

    goto :goto_3

    :cond_4
    move-wide v10, v6

    :cond_5
    :goto_3
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object p0, v0, Ltn/r;->j:Ljava/lang/Object;

    move-object v1, p0

    check-cast v1, Ltn/u;

    iget-object v1, v1, Ltn/u;->w:Ltn/a0;

    check-cast p0, Ltn/u;

    iget-object p0, p0, Ltn/u;->u:Lf/o;

    invoke-virtual {v1, p0}, Ltn/a0;->N(Lf/o;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    :catch_0
    :try_start_3
    iget-object p0, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast p0, Ltn/u;

    invoke-virtual {p0}, Ltn/u;->U()V

    :goto_4
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v9, :cond_7

    array-length p0, v9

    move v1, v5

    :goto_5
    if-ge v1, p0, :cond_7

    aget-object v2, v9, v1

    monitor-enter v2

    :try_start_4
    iget-wide v3, v2, Ltn/z;->b:J

    add-long/2addr v3, v10

    iput-wide v3, v2, Ltn/z;->b:J

    cmp-long v3, v10, v6

    if-lez v3, :cond_6

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    :cond_6
    monitor-exit v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :catchall_1
    move-exception p0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0

    :cond_7
    sget-object p0, Ltn/u;->z:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Ltn/t;

    new-array v2, v8, [Ljava/lang/Object;

    iget-object v3, v0, Ltn/r;->j:Ljava/lang/Object;

    check-cast v3, Ltn/u;

    iget-object v3, v3, Ltn/u;->j:Ljava/lang/String;

    aput-object v3, v2, v5

    invoke-direct {v1, v0, v2}, Ltn/t;-><init>(Ltn/r;[Ljava/lang/Object;)V

    invoke-virtual {p0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void

    :goto_6
    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw p0

    :catchall_2
    move-exception p0

    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p0
.end method
