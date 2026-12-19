.class public final Ltn/a0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field public static final m:Ljava/util/logging/Logger;


# instance fields
.field public final e:Lxn/g;

.field public final h:Z

.field public final i:Lxn/f;

.field public j:I

.field public k:Z

.field public final l:Ltn/e;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-class v0, Ltn/g;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Ltn/a0;->m:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Lxn/g;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltn/a0;->e:Lxn/g;

    iput-boolean p2, p0, Ltn/a0;->h:Z

    new-instance p1, Lxn/f;

    invoke-direct {p1}, Lxn/f;-><init>()V

    iput-object p1, p0, Ltn/a0;->i:Lxn/f;

    new-instance p2, Ltn/e;

    invoke-direct {p2, p1}, Ltn/e;-><init>(Lxn/f;)V

    iput-object p2, p0, Ltn/a0;->l:Ltn/e;

    const/16 p1, 0x4000

    iput p1, p0, Ltn/a0;->j:I

    return-void
.end method


# virtual methods
.method public final declared-synchronized N(Lf/o;)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ltn/a0;->k:Z

    if-nez v0, :cond_7

    iget v0, p0, Ltn/a0;->j:I

    iget v1, p1, Lf/o;->e:I

    and-int/lit8 v2, v1, 0x20

    if-eqz v2, :cond_0

    iget-object v0, p1, Lf/o;->h:Ljava/lang/Object;

    check-cast v0, [I

    const/4 v2, 0x5

    aget v0, v0, v2

    :cond_0
    iput v0, p0, Ltn/a0;->j:I

    and-int/lit8 v0, v1, 0x2

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eqz v0, :cond_1

    iget-object v0, p1, Lf/o;->h:Ljava/lang/Object;

    check-cast v0, [I

    aget v0, v0, v2

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    const/4 v4, 0x0

    if-eq v0, v3, :cond_6

    iget-object v0, p0, Ltn/a0;->l:Ltn/e;

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_2

    iget-object p1, p1, Lf/o;->h:Ljava/lang/Object;

    check-cast p1, [I

    aget p1, p1, v2

    goto :goto_1

    :cond_2
    move p1, v3

    :goto_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v1, 0x4000

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget v1, v0, Ltn/e;->d:I

    if-ne v1, p1, :cond_3

    goto :goto_2

    :cond_3
    if-ge p1, v1, :cond_4

    iget v1, v0, Ltn/e;->b:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Ltn/e;->b:I

    :cond_4
    iput-boolean v2, v0, Ltn/e;->c:Z

    iput p1, v0, Ltn/e;->d:I

    iget v1, v0, Ltn/e;->h:I

    if-ge p1, v1, :cond_6

    if-nez p1, :cond_5

    iget-object p1, v0, Ltn/e;->e:[Ltn/c;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, v0, Ltn/e;->e:[Ltn/c;

    array-length p1, p1

    add-int/2addr p1, v3

    iput p1, v0, Ltn/e;->f:I

    iput v4, v0, Ltn/e;->g:I

    iput v4, v0, Ltn/e;->h:I

    goto :goto_2

    :cond_5
    sub-int/2addr v1, p1

    invoke-virtual {v0, v1}, Ltn/e;->a(I)V

    :cond_6
    :goto_2
    const/4 p1, 0x4

    invoke-virtual {p0, v4, v4, p1, v2}, Ltn/a0;->Y(IIBB)V

    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {p1}, Lxn/g;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_7
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized U(ZILxn/f;I)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ltn/a0;->k:Z

    if-nez v0, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    int-to-byte p1, p1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    invoke-virtual {p0, p2, p4, v0, p1}, Ltn/a0;->Y(IIBB)V

    if-lez p4, :cond_1

    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    int-to-long v0, p4

    invoke-interface {p1, p3, v0, v1}, Lxn/u;->R(Lxn/f;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :cond_2
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final Y(IIBB)V
    .locals 3

    sget-object v0, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    sget-object v1, Ltn/a0;->m:Ljava/util/logging/Logger;

    invoke-virtual {v1, v0}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {v2, p1, p2, p3, p4}, Ltn/g;->a(ZIIBB)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_0
    iget v0, p0, Ltn/a0;->j:I

    const/4 v1, 0x1

    if-gt p2, v0, :cond_2

    const/high16 v0, -0x80000000

    and-int/2addr v0, p1

    if-nez v0, :cond_1

    ushr-int/lit8 v0, p2, 0x10

    and-int/lit16 v0, v0, 0xff

    iget-object p0, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {p0, v0}, Lxn/g;->r(I)Lxn/g;

    ushr-int/lit8 v0, p2, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-interface {p0, v0}, Lxn/g;->r(I)Lxn/g;

    and-int/lit16 p2, p2, 0xff

    invoke-interface {p0, p2}, Lxn/g;->r(I)Lxn/g;

    and-int/lit16 p2, p3, 0xff

    invoke-interface {p0, p2}, Lxn/g;->r(I)Lxn/g;

    and-int/lit16 p2, p4, 0xff

    invoke-interface {p0, p2}, Lxn/g;->r(I)Lxn/g;

    const p2, 0x7fffffff

    and-int/2addr p1, p2

    invoke-interface {p0, p1}, Lxn/g;->o(I)Lxn/g;

    return-void

    :cond_1
    new-array p0, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p0, v2

    sget-object p1, Ltn/g;->a:Lxn/i;

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "reserved bit set: %s"

    invoke-static {p2, p0}, Lon/c;->k(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p0, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p0, v1

    sget-object p1, Ltn/g;->a:Lxn/i;

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "FRAME_SIZE_ERROR length > %d: %d"

    invoke-static {p2, p0}, Lon/c;->k(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final declared-synchronized Z(ILtn/b;[B)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ltn/a0;->k:Z

    if-nez v0, :cond_2

    iget v0, p2, Ltn/b;->e:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    array-length v0, p3

    add-int/lit8 v0, v0, 0x8

    const/4 v1, 0x7

    invoke-virtual {p0, v2, v0, v1, v2}, Ltn/a0;->Y(IIBB)V

    iget-object v0, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {v0, p1}, Lxn/g;->o(I)Lxn/g;

    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    iget p2, p2, Ltn/b;->e:I

    invoke-interface {p1, p2}, Lxn/g;->o(I)Lxn/g;

    array-length p1, p3

    if-lez p1, :cond_0

    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {p1, p3}, Lxn/g;->P([B)Lxn/g;

    :cond_0
    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {p1}, Lxn/g;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_1
    :try_start_1
    const-string p1, "errorCode.httpCode == -1"

    new-array p2, v2, [Ljava/lang/Object;

    sget-object p3, Ltn/g;->a:Lxn/i;

    new-instance p3, Ljava/lang/IllegalArgumentException;

    invoke-static {p1, p2}, Lon/c;->k(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final a0(ILjava/util/ArrayList;Z)V
    .locals 7

    iget-boolean v0, p0, Ltn/a0;->k:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Ltn/a0;->l:Ltn/e;

    invoke-virtual {v0, p2}, Ltn/e;->d(Ljava/util/ArrayList;)V

    iget-object p2, p0, Ltn/a0;->i:Lxn/f;

    iget-wide v0, p2, Lxn/f;->h:J

    iget v2, p0, Ltn/a0;->j:I

    int-to-long v2, v2

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    int-to-long v3, v2

    cmp-long v5, v0, v3

    if-nez v5, :cond_0

    const/4 v6, 0x4

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    if-eqz p3, :cond_1

    or-int/lit8 p3, v6, 0x1

    int-to-byte v6, p3

    :cond_1
    const/4 p3, 0x1

    invoke-virtual {p0, p1, v2, p3, v6}, Ltn/a0;->Y(IIBB)V

    iget-object p3, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {p3, p2, v3, v4}, Lxn/u;->R(Lxn/f;J)V

    if-lez v5, :cond_2

    sub-long/2addr v0, v3

    invoke-virtual {p0, p1, v0, v1}, Ltn/a0;->e0(IJ)V

    :cond_2
    return-void

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final declared-synchronized b0(IIZ)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ltn/a0;->k:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    move p3, v0

    :goto_0
    const/16 v1, 0x8

    const/4 v2, 0x6

    invoke-virtual {p0, v0, v1, v2, p3}, Ltn/a0;->Y(IIBB)V

    iget-object p3, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {p3, p1}, Lxn/g;->o(I)Lxn/g;

    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {p1, p2}, Lxn/g;->o(I)Lxn/g;

    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {p1}, Lxn/g;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_1
    :try_start_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized c0(ILtn/b;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ltn/a0;->k:Z

    if-nez v0, :cond_1

    iget v0, p2, Ltn/b;->e:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x3

    invoke-virtual {p0, p1, v1, v2, v0}, Ltn/a0;->Y(IIBB)V

    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    iget p2, p2, Ltn/b;->e:I

    invoke-interface {p1, p2}, Lxn/g;->o(I)Lxn/g;

    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {p1}, Lxn/g;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized close()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Ltn/a0;->k:Z

    iget-object v0, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {v0}, Lxn/u;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized d0(IJ)V
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ltn/a0;->k:Z

    if-nez v0, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-wide/32 v2, 0x7fffffff

    cmp-long v0, p2, v2

    if-gtz v0, :cond_0

    const/4 v0, 0x4

    const/16 v2, 0x8

    invoke-virtual {p0, p1, v0, v2, v1}, Ltn/a0;->Y(IIBB)V

    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    long-to-int p2, p2

    invoke-interface {p1, p2}, Lxn/g;->o(I)Lxn/g;

    iget-object p1, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {p1}, Lxn/g;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    const-string p1, "windowSizeIncrement == 0 || windowSizeIncrement > 0x7fffffffL: %s"

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, v0, v1

    sget-object p2, Ltn/g;->a:Lxn/i;

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-static {p1, v0}, Lon/c;->k(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final e0(IJ)V
    .locals 5

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_1

    iget v2, p0, Ltn/a0;->j:I

    int-to-long v2, v2

    invoke-static {v2, v3, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    int-to-long v3, v2

    sub-long/2addr p2, v3

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x9

    invoke-virtual {p0, p1, v2, v1, v0}, Ltn/a0;->Y(IIBB)V

    iget-object v0, p0, Ltn/a0;->e:Lxn/g;

    iget-object v1, p0, Ltn/a0;->i:Lxn/f;

    invoke-interface {v0, v1, v3, v4}, Lxn/u;->R(Lxn/f;J)V

    goto :goto_0

    :cond_1
    return-void
.end method
