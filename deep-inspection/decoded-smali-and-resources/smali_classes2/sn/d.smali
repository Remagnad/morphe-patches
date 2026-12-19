.class public final Lsn/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/u;


# instance fields
.field public final e:Lxn/j;

.field public h:Z

.field public i:J

.field public final synthetic j:Lsn/g;


# direct methods
.method public constructor <init>(Lsn/g;J)V
    .locals 1

    iput-object p1, p0, Lsn/d;->j:Lsn/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lxn/j;

    iget-object p1, p1, Lsn/g;->d:Lxn/g;

    invoke-interface {p1}, Lxn/u;->a()Lxn/x;

    move-result-object p1

    invoke-direct {v0, p1}, Lxn/j;-><init>(Lxn/x;)V

    iput-object v0, p0, Lsn/d;->e:Lxn/j;

    iput-wide p2, p0, Lsn/d;->i:J

    return-void
.end method


# virtual methods
.method public final R(Lxn/f;J)V
    .locals 6

    iget-boolean v0, p0, Lsn/d;->h:Z

    if-nez v0, :cond_2

    iget-wide v0, p1, Lxn/f;->h:J

    sget-object v2, Lon/c;->a:[B

    const-wide/16 v2, 0x0

    or-long v4, v2, p2

    cmp-long v4, v4, v2

    if-ltz v4, :cond_1

    cmp-long v4, v2, v0

    if-gtz v4, :cond_1

    sub-long/2addr v0, v2

    cmp-long v0, v0, p2

    if-ltz v0, :cond_1

    iget-wide v0, p0, Lsn/d;->i:J

    cmp-long v0, p2, v0

    if-gtz v0, :cond_0

    iget-object v0, p0, Lsn/d;->j:Lsn/g;

    iget-object v0, v0, Lsn/g;->d:Lxn/g;

    invoke-interface {v0, p1, p2, p3}, Lxn/u;->R(Lxn/f;J)V

    iget-wide v0, p0, Lsn/d;->i:J

    sub-long/2addr v0, p2

    iput-wide v0, p0, Lsn/d;->i:J

    return-void

    :cond_0
    new-instance p1, Ljava/net/ProtocolException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expected "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lsn/d;->i:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " bytes but received "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Lsn/d;->e:Lxn/j;

    return-object p0
.end method

.method public final close()V
    .locals 4

    iget-boolean v0, p0, Lsn/d;->h:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsn/d;->h:Z

    iget-wide v0, p0, Lsn/d;->i:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    iget-object v0, p0, Lsn/d;->j:Lsn/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lsn/d;->e:Lxn/j;

    iget-object v1, p0, Lxn/j;->e:Lxn/x;

    sget-object v2, Lxn/x;->d:Lxn/w;

    iput-object v2, p0, Lxn/j;->e:Lxn/x;

    invoke-virtual {v1}, Lxn/x;->a()Lxn/x;

    invoke-virtual {v1}, Lxn/x;->b()Lxn/x;

    const/4 p0, 0x3

    iput p0, v0, Lsn/g;->e:I

    return-void

    :cond_1
    new-instance p0, Ljava/net/ProtocolException;

    const-string v0, "unexpected end of stream"

    invoke-direct {p0, v0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final flush()V
    .locals 1

    iget-boolean v0, p0, Lsn/d;->h:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lsn/d;->j:Lsn/g;

    iget-object p0, p0, Lsn/g;->d:Lxn/g;

    invoke-interface {p0}, Lxn/g;->flush()V

    return-void
.end method
