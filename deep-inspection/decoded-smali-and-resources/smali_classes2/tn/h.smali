.class public final Ltn/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/v;


# instance fields
.field public final e:Lxn/v;

.field public h:Z

.field public i:J

.field public final synthetic j:Ltn/i;


# direct methods
.method public constructor <init>(Ltn/i;Ltn/y;)V
    .locals 0

    iput-object p1, p0, Ltn/h;->j:Ltn/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    iput-object p2, p0, Ltn/h;->e:Lxn/v;

    const/4 p1, 0x0

    iput-boolean p1, p0, Ltn/h;->h:Z

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Ltn/h;->i:J

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "delegate == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final C(Lxn/f;J)J
    .locals 2

    :try_start_0
    iget-object v0, p0, Ltn/h;->e:Lxn/v;

    invoke-interface {v0, p1, p2, p3}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long p3, p1, v0

    if-lez p3, :cond_0

    iget-wide v0, p0, Ltn/h;->i:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Ltn/h;->i:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-wide p1

    :catch_0
    move-exception p1

    iget-boolean p2, p0, Ltn/h;->h:Z

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    iput-boolean p2, p0, Ltn/h;->h:Z

    iget-object p0, p0, Ltn/h;->j:Ltn/i;

    iget-object p2, p0, Ltn/i;->b:Lqn/e;

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p0, p1}, Lqn/e;->i(ZLrn/d;Ljava/io/IOException;)V

    :goto_0
    throw p1
.end method

.method public final N()V
    .locals 0

    iget-object p0, p0, Ltn/h;->e:Lxn/v;

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    return-void
.end method

.method public final U()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Ltn/h;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Ltn/h;->e:Lxn/v;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Ltn/h;->e:Lxn/v;

    invoke-interface {p0}, Lxn/v;->a()Lxn/x;

    move-result-object p0

    return-object p0
.end method

.method public final close()V
    .locals 3

    invoke-virtual {p0}, Ltn/h;->N()V

    iget-boolean v0, p0, Ltn/h;->h:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Ltn/h;->h:Z

    iget-object p0, p0, Ltn/h;->j:Ltn/i;

    iget-object v0, p0, Ltn/i;->b:Lqn/e;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lqn/e;->i(ZLrn/d;Ljava/io/IOException;)V

    :goto_0
    return-void
.end method

.method public final bridge synthetic toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Ltn/h;->U()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
