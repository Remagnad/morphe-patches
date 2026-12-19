.class public final Lxn/j;
.super Lxn/x;
.source "SourceFile"


# instance fields
.field public e:Lxn/x;


# direct methods
.method public constructor <init>(Lxn/x;)V
    .locals 0

    invoke-direct {p0}, Lxn/x;-><init>()V

    if-eqz p1, :cond_0

    iput-object p1, p0, Lxn/j;->e:Lxn/x;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "delegate == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Lxn/j;->e:Lxn/x;

    invoke-virtual {p0}, Lxn/x;->a()Lxn/x;

    move-result-object p0

    return-object p0
.end method

.method public final b()Lxn/x;
    .locals 0

    iget-object p0, p0, Lxn/j;->e:Lxn/x;

    invoke-virtual {p0}, Lxn/x;->b()Lxn/x;

    move-result-object p0

    return-object p0
.end method

.method public final c()J
    .locals 2

    iget-object p0, p0, Lxn/j;->e:Lxn/x;

    invoke-virtual {p0}, Lxn/x;->c()J

    move-result-wide v0

    return-wide v0
.end method

.method public final d(J)Lxn/x;
    .locals 0

    iget-object p0, p0, Lxn/j;->e:Lxn/x;

    invoke-virtual {p0, p1, p2}, Lxn/x;->d(J)Lxn/x;

    move-result-object p0

    return-object p0
.end method

.method public final e()Z
    .locals 0

    iget-object p0, p0, Lxn/j;->e:Lxn/x;

    invoke-virtual {p0}, Lxn/x;->e()Z

    move-result p0

    return p0
.end method

.method public final f()V
    .locals 0

    iget-object p0, p0, Lxn/j;->e:Lxn/x;

    invoke-virtual {p0}, Lxn/x;->f()V

    return-void
.end method

.method public final g(JLjava/util/concurrent/TimeUnit;)Lxn/x;
    .locals 0

    iget-object p0, p0, Lxn/j;->e:Lxn/x;

    invoke-virtual {p0, p1, p2, p3}, Lxn/x;->g(JLjava/util/concurrent/TimeUnit;)Lxn/x;

    move-result-object p0

    return-object p0
.end method
