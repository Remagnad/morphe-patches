.class public final Ltn/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/u;


# instance fields
.field public final e:Lxn/f;

.field public h:Z

.field public i:Z

.field public final synthetic j:Ltn/z;


# direct methods
.method public constructor <init>(Ltn/z;)V
    .locals 0

    iput-object p1, p0, Ltn/x;->j:Ltn/z;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lxn/f;

    invoke-direct {p1}, Lxn/f;-><init>()V

    iput-object p1, p0, Ltn/x;->e:Lxn/f;

    return-void
.end method


# virtual methods
.method public final N(Z)V
    .locals 11

    iget-object v0, p0, Ltn/x;->j:Ltn/z;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ltn/x;->j:Ltn/z;

    iget-object v1, v1, Ltn/z;->j:Lnn/v;

    invoke-virtual {v1}, Lxn/d;->i()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :goto_0
    :try_start_1
    iget-object v1, p0, Ltn/x;->j:Ltn/z;

    iget-wide v2, v1, Ltn/z;->b:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gtz v2, :cond_0

    iget-boolean v2, p0, Ltn/x;->i:Z

    if-nez v2, :cond_0

    iget-boolean v2, p0, Ltn/x;->h:Z

    if-nez v2, :cond_0

    iget-object v2, v1, Ltn/z;->k:Ltn/b;

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ltn/z;->g()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :cond_0
    :try_start_2
    iget-object v1, v1, Ltn/z;->j:Lnn/v;

    invoke-virtual {v1}, Lnn/v;->o()V

    iget-object v1, p0, Ltn/x;->j:Ltn/z;

    invoke-virtual {v1}, Ltn/z;->b()V

    iget-object v1, p0, Ltn/x;->j:Ltn/z;

    iget-wide v1, v1, Ltn/z;->b:J

    iget-object v3, p0, Ltn/x;->e:Lxn/f;

    iget-wide v3, v3, Lxn/f;->h:J

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    iget-object v1, p0, Ltn/x;->j:Ltn/z;

    iget-wide v2, v1, Ltn/z;->b:J

    sub-long/2addr v2, v9

    iput-wide v2, v1, Ltn/z;->b:J

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    iget-object v0, v1, Ltn/z;->j:Lnn/v;

    invoke-virtual {v0}, Lxn/d;->i()V

    :try_start_3
    iget-object v0, p0, Ltn/x;->j:Ltn/z;

    iget-object v5, v0, Ltn/z;->d:Ltn/u;

    iget v6, v0, Ltn/z;->c:I

    if-eqz p1, :cond_1

    iget-object p1, p0, Ltn/x;->e:Lxn/f;

    iget-wide v0, p1, Lxn/f;->h:J

    cmp-long p1, v9, v0

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    move v7, p1

    iget-object v8, p0, Ltn/x;->e:Lxn/f;

    invoke-virtual/range {v5 .. v10}, Ltn/u;->d0(IZLxn/f;J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    iget-object p0, p0, Ltn/x;->j:Ltn/z;

    iget-object p0, p0, Ltn/z;->j:Lnn/v;

    invoke-virtual {p0}, Lnn/v;->o()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p0, p0, Ltn/x;->j:Ltn/z;

    iget-object p0, p0, Ltn/z;->j:Lnn/v;

    invoke-virtual {p0}, Lnn/v;->o()V

    throw p1

    :catchall_1
    move-exception p1

    :try_start_4
    iget-object p0, p0, Ltn/x;->j:Ltn/z;

    iget-object p0, p0, Ltn/z;->j:Lnn/v;

    invoke-virtual {p0}, Lnn/v;->o()V

    throw p1

    :catchall_2
    move-exception p0

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p0
.end method

.method public final R(Lxn/f;J)V
    .locals 3

    iget-object v0, p0, Ltn/x;->e:Lxn/f;

    invoke-virtual {v0, p1, p2, p3}, Lxn/f;->R(Lxn/f;J)V

    :goto_0
    iget-wide p1, v0, Lxn/f;->h:J

    const-wide/16 v1, 0x4000

    cmp-long p1, p1, v1

    if-ltz p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltn/x;->N(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Ltn/x;->j:Ltn/z;

    iget-object p0, p0, Ltn/z;->j:Lnn/v;

    return-object p0
.end method

.method public final close()V
    .locals 13

    iget-object v0, p0, Ltn/x;->j:Ltn/z;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Ltn/x;->h:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v0, p0, Ltn/x;->j:Ltn/z;

    iget-object v1, v0, Ltn/z;->h:Ltn/x;

    iget-boolean v1, v1, Ltn/x;->i:Z

    const/4 v2, 0x1

    if-nez v1, :cond_2

    iget-object v1, p0, Ltn/x;->e:Lxn/f;

    iget-wide v3, v1, Lxn/f;->h:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_1

    :goto_0
    iget-object v0, p0, Ltn/x;->e:Lxn/f;

    iget-wide v0, v0, Lxn/f;->h:J

    cmp-long v0, v0, v5

    if-lez v0, :cond_2

    invoke-virtual {p0, v2}, Ltn/x;->N(Z)V

    goto :goto_0

    :cond_1
    iget-object v7, v0, Ltn/z;->d:Ltn/u;

    iget v8, v0, Ltn/z;->c:I

    const/4 v9, 0x1

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    invoke-virtual/range {v7 .. v12}, Ltn/u;->d0(IZLxn/f;J)V

    :cond_2
    iget-object v1, p0, Ltn/x;->j:Ltn/z;

    monitor-enter v1

    :try_start_1
    iput-boolean v2, p0, Ltn/x;->h:Z

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, p0, Ltn/x;->j:Ltn/z;

    iget-object v0, v0, Ltn/z;->d:Ltn/u;

    invoke-virtual {v0}, Ltn/u;->flush()V

    iget-object p0, p0, Ltn/x;->j:Ltn/z;

    invoke-virtual {p0}, Ltn/z;->a()V

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public final flush()V
    .locals 4

    iget-object v0, p0, Ltn/x;->j:Ltn/z;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ltn/x;->j:Ltn/z;

    invoke-virtual {v1}, Ltn/z;->b()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    iget-object v0, p0, Ltn/x;->e:Lxn/f;

    iget-wide v0, v0, Lxn/f;->h:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ltn/x;->N(Z)V

    iget-object v0, p0, Ltn/x;->j:Ltn/z;

    iget-object v0, v0, Ltn/z;->d:Ltn/u;

    invoke-virtual {v0}, Ltn/u;->flush()V

    goto :goto_0

    :cond_0
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
