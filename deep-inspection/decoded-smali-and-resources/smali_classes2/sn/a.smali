.class public abstract Lsn/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/v;


# instance fields
.field public final e:Lxn/j;

.field public h:Z

.field public i:J

.field public final synthetic j:Lsn/g;


# direct methods
.method public constructor <init>(Lsn/g;)V
    .locals 2

    iput-object p1, p0, Lsn/a;->j:Lsn/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lxn/j;

    iget-object p1, p1, Lsn/g;->c:Lxn/h;

    invoke-interface {p1}, Lxn/v;->a()Lxn/x;

    move-result-object p1

    invoke-direct {v0, p1}, Lxn/j;-><init>(Lxn/x;)V

    iput-object v0, p0, Lsn/a;->e:Lxn/j;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lsn/a;->i:J

    return-void
.end method


# virtual methods
.method public C(Lxn/f;J)J
    .locals 2

    :try_start_0
    iget-object v0, p0, Lsn/a;->j:Lsn/g;

    iget-object v0, v0, Lsn/g;->c:Lxn/h;

    invoke-interface {v0, p1, p2, p3}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long p3, p1, v0

    if-lez p3, :cond_0

    iget-wide v0, p0, Lsn/a;->i:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lsn/a;->i:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-wide p1

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lsn/a;->N(Ljava/io/IOException;Z)V

    throw p1
.end method

.method public final N(Ljava/io/IOException;Z)V
    .locals 4

    iget-object v0, p0, Lsn/a;->j:Lsn/g;

    iget v1, v0, Lsn/g;->e:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    return-void

    :cond_0
    const/4 v3, 0x5

    if-ne v1, v3, :cond_2

    iget-object p0, p0, Lsn/a;->e:Lxn/j;

    iget-object v1, p0, Lxn/j;->e:Lxn/x;

    sget-object v3, Lxn/x;->d:Lxn/w;

    iput-object v3, p0, Lxn/j;->e:Lxn/x;

    invoke-virtual {v1}, Lxn/x;->a()Lxn/x;

    invoke-virtual {v1}, Lxn/x;->b()Lxn/x;

    iput v2, v0, Lsn/g;->e:I

    iget-object p0, v0, Lsn/g;->b:Lqn/e;

    if-eqz p0, :cond_1

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p0, p2, v0, p1}, Lqn/e;->i(ZLrn/d;Ljava/io/IOException;)V

    :cond_1
    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "state: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, v0, Lsn/g;->e:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Lsn/a;->e:Lxn/j;

    return-object p0
.end method
