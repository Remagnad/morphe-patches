.class public final Lsn/f;
.super Lsn/a;
.source "SourceFile"


# instance fields
.field public k:Z


# direct methods
.method public constructor <init>(Lsn/g;)V
    .locals 0

    invoke-direct {p0, p1}, Lsn/a;-><init>(Lsn/g;)V

    return-void
.end method


# virtual methods
.method public final C(Lxn/f;J)J
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_3

    iget-boolean v0, p0, Lsn/a;->h:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lsn/f;->k:Z

    const-wide/16 v1, -0x1

    if-eqz v0, :cond_0

    return-wide v1

    :cond_0
    invoke-super {p0, p1, p2, p3}, Lsn/a;->C(Lxn/f;J)J

    move-result-wide p1

    cmp-long p3, p1, v1

    if-nez p3, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lsn/f;->k:Z

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Lsn/a;->N(Ljava/io/IOException;Z)V

    return-wide v1

    :cond_1
    return-wide p1

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "byteCount < 0: "

    invoke-static {p1, p2, p3}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final close()V
    .locals 2

    iget-boolean v0, p0, Lsn/a;->h:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lsn/f;->k:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lsn/a;->N(Ljava/io/IOException;Z)V

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsn/a;->h:Z

    return-void
.end method
