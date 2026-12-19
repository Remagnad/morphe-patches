.class public final Lxn/e;
.super Ljava/io/InputStream;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lxn/h;


# direct methods
.method public synthetic constructor <init>(Lxn/h;I)V
    .locals 0

    iput p2, p0, Lxn/e;->e:I

    iput-object p1, p0, Lxn/e;->h:Lxn/h;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public final available()I
    .locals 5

    iget v0, p0, Lxn/e;->e:I

    const-wide/32 v1, 0x7fffffff

    iget-object p0, p0, Lxn/e;->h:Lxn/h;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lxn/f;

    iget-wide v3, p0, Lxn/f;->h:J

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :goto_0
    long-to-int p0, v0

    return p0

    :goto_1
    check-cast p0, Lxn/q;

    iget-boolean v0, p0, Lxn/q;->i:Z

    if-nez v0, :cond_0

    iget-object p0, p0, Lxn/q;->e:Lxn/f;

    iget-wide v3, p0, Lxn/f;->h:J

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "closed"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final close()V
    .locals 1

    iget v0, p0, Lxn/e;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    return-void

    :goto_0
    iget-object p0, p0, Lxn/e;->h:Lxn/h;

    check-cast p0, Lxn/q;

    invoke-virtual {p0}, Lxn/q;->close()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final read()I
    .locals 6

    iget v0, p0, Lxn/e;->e:I

    const/4 v1, -0x1

    const-wide/16 v2, 0x0

    iget-object p0, p0, Lxn/e;->h:Lxn/h;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    check-cast p0, Lxn/f;

    iget-wide v4, p0, Lxn/f;->h:J

    cmp-long v0, v4, v2

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lxn/f;->G()B

    move-result p0

    and-int/lit16 v1, p0, 0xff

    :cond_0
    return v1

    .line 2
    :goto_0
    check-cast p0, Lxn/q;

    iget-boolean v0, p0, Lxn/q;->i:Z

    if-nez v0, :cond_2

    .line 3
    iget-object v0, p0, Lxn/q;->e:Lxn/f;

    iget-wide v4, v0, Lxn/f;->h:J

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    .line 4
    iget-object p0, p0, Lxn/q;->h:Lxn/v;

    const-wide/16 v2, 0x2000

    invoke-interface {p0, v0, v2, v3}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long p0, v2, v4

    if-nez p0, :cond_1

    goto :goto_1

    .line 5
    :cond_1
    invoke-virtual {v0}, Lxn/f;->G()B

    move-result p0

    and-int/lit16 v1, p0, 0xff

    :goto_1
    return v1

    .line 6
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "closed"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final read([BII)I
    .locals 7

    iget v0, p0, Lxn/e;->e:I

    iget-object p0, p0, Lxn/e;->h:Lxn/h;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 7
    :pswitch_0
    check-cast p0, Lxn/f;

    invoke-virtual {p0, p1, p2, p3}, Lxn/f;->b0([BII)I

    move-result p0

    return p0

    .line 8
    :goto_0
    check-cast p0, Lxn/q;

    iget-boolean v0, p0, Lxn/q;->i:Z

    if-nez v0, :cond_1

    .line 9
    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v5, p3

    invoke-static/range {v1 .. v6}, Lxn/y;->a(JJJ)V

    .line 10
    iget-object v0, p0, Lxn/q;->e:Lxn/f;

    iget-wide v1, v0, Lxn/f;->h:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 11
    iget-object p0, p0, Lxn/q;->h:Lxn/v;

    const-wide/16 v1, 0x2000

    invoke-interface {p0, v0, v1, v2}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long p0, v1, v3

    if-nez p0, :cond_0

    const/4 p0, -0x1

    goto :goto_1

    .line 12
    :cond_0
    invoke-virtual {v0, p1, p2, p3}, Lxn/f;->b0([BII)I

    move-result p0

    :goto_1
    return p0

    .line 13
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lxn/e;->e:I

    const-string v1, ".inputStream()"

    iget-object p0, p0, Lxn/e;->h:Lxn/h;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    check-cast p0, Lxn/f;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    check-cast p0, Lxn/q;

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
