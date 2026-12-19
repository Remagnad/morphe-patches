.class public final Lxn/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/v;


# instance fields
.field public final e:Lxn/h;

.field public final h:Ljava/util/zip/Inflater;

.field public i:I

.field public j:Z


# direct methods
.method public constructor <init>(Lxn/q;Ljava/util/zip/Inflater;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxn/l;->e:Lxn/h;

    iput-object p2, p0, Lxn/l;->h:Ljava/util/zip/Inflater;

    return-void
.end method


# virtual methods
.method public final C(Lxn/f;J)J
    .locals 7

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_c

    iget-boolean v3, p0, Lxn/l;->j:Z

    if-nez v3, :cond_b

    if-nez v2, :cond_0

    return-wide v0

    :cond_0
    :goto_0
    iget-object v0, p0, Lxn/l;->h:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v1

    iget-object v2, p0, Lxn/l;->e:Lxn/h;

    const/4 v3, 0x1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    iget v1, p0, Lxn/l;->i:I

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->getRemaining()I

    move-result v4

    sub-int/2addr v1, v4

    iget v4, p0, Lxn/l;->i:I

    sub-int/2addr v4, v1

    iput v4, p0, Lxn/l;->i:I

    int-to-long v4, v1

    invoke-interface {v2, v4, v5}, Lxn/h;->J(J)V

    :goto_1
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->getRemaining()I

    move-result v1

    if-nez v1, :cond_a

    invoke-interface {v2}, Lxn/h;->q()Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v3

    goto :goto_3

    :cond_3
    invoke-interface {v2}, Lxn/h;->f()Lxn/f;

    move-result-object v1

    iget-object v1, v1, Lxn/f;->e:Lxn/r;

    iget v4, v1, Lxn/r;->c:I

    iget v5, v1, Lxn/r;->b:I

    sub-int/2addr v4, v5

    iput v4, p0, Lxn/l;->i:I

    iget-object v1, v1, Lxn/r;->a:[B

    invoke-virtual {v0, v1, v5, v4}, Ljava/util/zip/Inflater;->setInput([BII)V

    :goto_2
    const/4 v1, 0x0

    :goto_3
    :try_start_0
    invoke-virtual {p1, v3}, Lxn/f;->i0(I)Lxn/r;

    move-result-object v3

    iget v4, v3, Lxn/r;->c:I

    rsub-int v4, v4, 0x2000

    int-to-long v4, v4

    invoke-static {p2, p3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    iget-object v5, v3, Lxn/r;->a:[B

    iget v6, v3, Lxn/r;->c:I

    invoke-virtual {v0, v5, v6, v4}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v4

    if-lez v4, :cond_4

    iget p0, v3, Lxn/r;->c:I

    add-int/2addr p0, v4

    iput p0, v3, Lxn/r;->c:I

    iget-wide p2, p1, Lxn/f;->h:J

    int-to-long v0, v4

    add-long/2addr p2, v0

    iput-wide p2, p1, Lxn/f;->h:J

    return-wide v0

    :cond_4
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_4

    :cond_5
    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    new-instance p0, Ljava/io/EOFException;

    const-string p1, "source exhausted prematurely"

    invoke-direct {p0, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    :goto_4
    iget p2, p0, Lxn/l;->i:I

    if-nez p2, :cond_8

    goto :goto_5

    :cond_8
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->getRemaining()I

    move-result p3

    sub-int/2addr p2, p3

    iget p3, p0, Lxn/l;->i:I

    sub-int/2addr p3, p2

    iput p3, p0, Lxn/l;->i:I

    int-to-long p2, p2

    invoke-interface {v2, p2, p3}, Lxn/h;->J(J)V

    :goto_5
    iget p0, v3, Lxn/r;->b:I

    iget p2, v3, Lxn/r;->c:I

    if-ne p0, p2, :cond_9

    invoke-virtual {v3}, Lxn/r;->a()Lxn/r;

    move-result-object p0

    iput-object p0, p1, Lxn/f;->e:Lxn/r;

    invoke-static {v3}, Lxn/s;->X(Lxn/r;)V
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_9
    const-wide/16 p0, -0x1

    return-wide p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "?"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "byteCount < 0: "

    invoke-static {p1, p2, p3}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Lxn/l;->e:Lxn/h;

    invoke-interface {p0}, Lxn/v;->a()Lxn/x;

    move-result-object p0

    return-object p0
.end method

.method public final close()V
    .locals 1

    iget-boolean v0, p0, Lxn/l;->j:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lxn/l;->h:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lxn/l;->j:Z

    iget-object p0, p0, Lxn/l;->e:Lxn/h;

    invoke-interface {p0}, Ljava/nio/channels/Channel;->close()V

    return-void
.end method
