.class public final Lsn/c;
.super Lsn/a;
.source "SourceFile"


# instance fields
.field public final k:Lnn/p;

.field public l:J

.field public m:Z

.field public final synthetic n:Lsn/g;


# direct methods
.method public constructor <init>(Lsn/g;Lnn/p;)V
    .locals 2

    iput-object p1, p0, Lsn/c;->n:Lsn/g;

    invoke-direct {p0, p1}, Lsn/a;-><init>(Lsn/g;)V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lsn/c;->l:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lsn/c;->m:Z

    iput-object p2, p0, Lsn/c;->k:Lnn/p;

    return-void
.end method


# virtual methods
.method public final C(Lxn/f;J)J
    .locals 10

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_9

    iget-boolean v2, p0, Lsn/a;->h:Z

    if-nez v2, :cond_8

    iget-boolean v2, p0, Lsn/c;->m:Z

    const-wide/16 v3, -0x1

    if-nez v2, :cond_0

    return-wide v3

    :cond_0
    iget-wide v5, p0, Lsn/c;->l:J

    cmp-long v2, v5, v0

    const/4 v7, 0x0

    if-eqz v2, :cond_1

    cmp-long v2, v5, v3

    if-nez v2, :cond_5

    :cond_1
    const-string v2, "expected chunk size and optional extensions but was \""

    cmp-long v5, v5, v3

    iget-object v6, p0, Lsn/c;->n:Lsn/g;

    if-eqz v5, :cond_2

    iget-object v5, v6, Lsn/g;->c:Lxn/h;

    invoke-interface {v5}, Lxn/h;->M()Ljava/lang/String;

    :cond_2
    :try_start_0
    iget-object v5, v6, Lsn/g;->c:Lxn/h;

    invoke-interface {v5}, Lxn/h;->W()J

    move-result-wide v8

    iput-wide v8, p0, Lsn/c;->l:J

    iget-object v5, v6, Lsn/g;->c:Lxn/h;

    invoke-interface {v5}, Lxn/h;->M()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    iget-wide v8, p0, Lsn/c;->l:J

    cmp-long v8, v8, v0

    if-ltz v8, :cond_7

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, ";"

    invoke-virtual {v5, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v8, :cond_7

    :cond_3
    iget-wide v8, p0, Lsn/c;->l:J

    cmp-long v0, v8, v0

    if-nez v0, :cond_4

    iput-boolean v7, p0, Lsn/c;->m:Z

    iget-object v0, v6, Lsn/g;->a:Lnn/t;

    iget-object v0, v0, Lnn/t;->n:Lqh/a;

    invoke-virtual {v6}, Lsn/g;->h()Lnn/o;

    move-result-object v1

    iget-object v2, p0, Lsn/c;->k:Lnn/p;

    invoke-static {v0, v2, v1}, Lrn/f;->d(Lnn/k;Lnn/p;Lnn/o;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lsn/a;->N(Ljava/io/IOException;Z)V

    :cond_4
    iget-boolean v0, p0, Lsn/c;->m:Z

    if-nez v0, :cond_5

    return-wide v3

    :cond_5
    iget-wide v0, p0, Lsn/c;->l:J

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    invoke-super {p0, p1, p2, p3}, Lsn/a;->C(Lxn/f;J)J

    move-result-wide p1

    cmp-long p3, p1, v3

    if-eqz p3, :cond_6

    iget-wide v0, p0, Lsn/c;->l:J

    sub-long/2addr v0, p1

    iput-wide v0, p0, Lsn/c;->l:J

    return-wide p1

    :cond_6
    new-instance p1, Ljava/net/ProtocolException;

    const-string p2, "unexpected end of stream"

    invoke-direct {p1, p2}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v7}, Lsn/a;->N(Ljava/io/IOException;Z)V

    throw p1

    :cond_7
    :try_start_1
    new-instance p1, Ljava/net/ProtocolException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v0, p0, Lsn/c;->l:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\""

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/net/ProtocolException;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "byteCount < 0: "

    invoke-static {p1, p2, p3}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final close()V
    .locals 3

    iget-boolean v0, p0, Lsn/a;->h:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lsn/c;->m:Z

    if-eqz v0, :cond_1

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const/4 v1, 0x0

    const/16 v2, 0x64

    :try_start_0
    invoke-static {p0, v2, v0}, Lon/c;->r(Lxn/v;ILjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lsn/a;->N(Ljava/io/IOException;Z)V

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsn/a;->h:Z

    return-void
.end method
