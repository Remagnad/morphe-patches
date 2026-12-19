.class public final Lxn/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/v;


# instance fields
.field public final e:Lxn/h;

.field public final h:Lxn/f;

.field public i:Lxn/r;

.field public j:I

.field public k:Z

.field public l:J


# direct methods
.method public constructor <init>(Lxn/h;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxn/o;->e:Lxn/h;

    invoke-interface {p1}, Lxn/h;->f()Lxn/f;

    move-result-object p1

    iput-object p1, p0, Lxn/o;->h:Lxn/f;

    iget-object p1, p1, Lxn/f;->e:Lxn/r;

    iput-object p1, p0, Lxn/o;->i:Lxn/r;

    if-eqz p1, :cond_0

    iget p1, p1, Lxn/r;->b:I

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    iput p1, p0, Lxn/o;->j:I

    return-void
.end method


# virtual methods
.method public final C(Lxn/f;J)J
    .locals 8

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_6

    iget-boolean v3, p0, Lxn/o;->k:Z

    if-nez v3, :cond_5

    iget-object v3, p0, Lxn/o;->i:Lxn/r;

    iget-object v4, p0, Lxn/o;->h:Lxn/f;

    if-eqz v3, :cond_1

    iget-object v5, v4, Lxn/f;->e:Lxn/r;

    if-ne v3, v5, :cond_0

    iget v3, p0, Lxn/o;->j:I

    iget v5, v5, Lxn/r;->b:I

    if-ne v3, v5, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Peek source is invalid because upstream source was used"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    if-nez v2, :cond_2

    return-wide v0

    :cond_2
    iget-wide v0, p0, Lxn/o;->l:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iget-object v2, p0, Lxn/o;->e:Lxn/h;

    invoke-interface {v2, v0, v1}, Lxn/h;->K(J)Z

    move-result v0

    if-nez v0, :cond_3

    const-wide/16 p0, -0x1

    return-wide p0

    :cond_3
    iget-object v0, p0, Lxn/o;->i:Lxn/r;

    if-nez v0, :cond_4

    iget-object v0, v4, Lxn/f;->e:Lxn/r;

    if-eqz v0, :cond_4

    iput-object v0, p0, Lxn/o;->i:Lxn/r;

    iget v0, v0, Lxn/r;->b:I

    iput v0, p0, Lxn/o;->j:I

    :cond_4
    iget-wide v0, v4, Lxn/f;->h:J

    iget-wide v2, p0, Lxn/o;->l:J

    sub-long/2addr v0, v2

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    iget-object v2, p0, Lxn/o;->h:Lxn/f;

    iget-wide v4, p0, Lxn/o;->l:J

    move-object v3, p1

    move-wide v6, p2

    invoke-virtual/range {v2 .. v7}, Lxn/f;->U(Lxn/f;JJ)V

    iget-wide v0, p0, Lxn/o;->l:J

    add-long/2addr v0, p2

    iput-wide v0, p0, Lxn/o;->l:J

    return-wide p2

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "byteCount < 0: "

    invoke-static {p1, p2, p3}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Lxn/o;->e:Lxn/h;

    invoke-interface {p0}, Lxn/v;->a()Lxn/x;

    move-result-object p0

    return-object p0
.end method

.method public final close()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lxn/o;->k:Z

    return-void
.end method
