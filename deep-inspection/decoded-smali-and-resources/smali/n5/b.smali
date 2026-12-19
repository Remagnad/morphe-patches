.class public final Ln5/b;
.super Lj5/k;
.source "SourceFile"


# instance fields
.field public final c:Ln5/b;

.field public final d:Lw8/h0;

.field public e:Ln5/b;

.field public f:Ljava/lang/String;

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(Ln5/b;Lw8/h0;III)V
    .locals 0

    invoke-direct {p0}, Lj5/k;-><init>()V

    iput-object p1, p0, Ln5/b;->c:Ln5/b;

    iput-object p2, p0, Ln5/b;->d:Lw8/h0;

    iput p3, p0, Lj5/k;->a:I

    iput p4, p0, Ln5/b;->g:I

    iput p5, p0, Ln5/b;->h:I

    const/4 p1, -0x1

    iput p1, p0, Lj5/k;->b:I

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ln5/b;->f:Ljava/lang/String;

    return-object p0
.end method

.method public final f(II)Ln5/b;
    .locals 8

    iget-object v0, p0, Ln5/b;->e:Ln5/b;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    new-instance v0, Ln5/b;

    iget-object v2, p0, Ln5/b;->d:Lw8/h0;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Lw8/h0;

    iget-object v2, v2, Lw8/h0;->a:Ljava/lang/Object;

    invoke-direct {v1, v2}, Lw8/h0;-><init>(Ljava/lang/Object;)V

    :goto_0
    move-object v4, v1

    const/4 v5, 0x1

    move-object v2, v0

    move-object v3, p0

    move v6, p1

    move v7, p2

    invoke-direct/range {v2 .. v7}, Ln5/b;-><init>(Ln5/b;Lw8/h0;III)V

    iput-object v0, p0, Ln5/b;->e:Ln5/b;

    goto :goto_1

    :cond_1
    const/4 p0, 0x1

    iput p0, v0, Lj5/k;->a:I

    const/4 p0, -0x1

    iput p0, v0, Lj5/k;->b:I

    iput p1, v0, Ln5/b;->g:I

    iput p2, v0, Ln5/b;->h:I

    iput-object v1, v0, Ln5/b;->f:Ljava/lang/String;

    iget-object p0, v0, Ln5/b;->d:Lw8/h0;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lw8/h0;->A()V

    :cond_2
    :goto_1
    return-object v0
.end method

.method public final g(II)Ln5/b;
    .locals 8

    iget-object v0, p0, Ln5/b;->e:Ln5/b;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    new-instance v0, Ln5/b;

    iget-object v2, p0, Ln5/b;->d:Lw8/h0;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Lw8/h0;

    iget-object v2, v2, Lw8/h0;->a:Ljava/lang/Object;

    invoke-direct {v1, v2}, Lw8/h0;-><init>(Ljava/lang/Object;)V

    :goto_0
    move-object v4, v1

    const/4 v5, 0x2

    move-object v2, v0

    move-object v3, p0

    move v6, p1

    move v7, p2

    invoke-direct/range {v2 .. v7}, Ln5/b;-><init>(Ln5/b;Lw8/h0;III)V

    iput-object v0, p0, Ln5/b;->e:Ln5/b;

    return-object v0

    :cond_1
    const/4 p0, 0x2

    iput p0, v0, Lj5/k;->a:I

    const/4 p0, -0x1

    iput p0, v0, Lj5/k;->b:I

    iput p1, v0, Ln5/b;->g:I

    iput p2, v0, Ln5/b;->h:I

    iput-object v1, v0, Ln5/b;->f:Ljava/lang/String;

    iget-object p0, v0, Ln5/b;->d:Lw8/h0;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lw8/h0;->A()V

    :cond_2
    return-object v0
.end method

.method public final h(Ljava/lang/String;)V
    .locals 3

    iput-object p1, p0, Ln5/b;->f:Ljava/lang/String;

    iget-object p0, p0, Ln5/b;->d:Lw8/h0;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lw8/h0;->v(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lw8/h0;->a:Ljava/lang/Object;

    new-instance v0, Lj5/g;

    instance-of v1, p0, Lj5/i;

    if-eqz v1, :cond_0

    check-cast p0, Lj5/i;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string v1, "Duplicate field \'"

    const-string v2, "\'"

    invoke-static {v1, p1, v2}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method
