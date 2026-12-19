.class public final Ln5/c;
.super Lj5/k;
.source "SourceFile"


# instance fields
.field public final c:Ln5/c;

.field public final d:Lw8/h0;

.field public e:Ln5/c;

.field public f:Ljava/lang/String;

.field public g:Z


# direct methods
.method public constructor <init>(ILn5/c;Lw8/h0;)V
    .locals 0

    invoke-direct {p0}, Lj5/k;-><init>()V

    iput p1, p0, Lj5/k;->a:I

    iput-object p2, p0, Ln5/c;->c:Ln5/c;

    iput-object p3, p0, Ln5/c;->d:Lw8/h0;

    const/4 p1, -0x1

    iput p1, p0, Lj5/k;->b:I

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ln5/c;->f:Ljava/lang/String;

    return-object p0
.end method

.method public final f(Ljava/lang/String;)I
    .locals 3

    iget v0, p0, Lj5/k;->a:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    iget-boolean v0, p0, Ln5/c;->g:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Ln5/c;->g:Z

    iput-object p1, p0, Ln5/c;->f:Ljava/lang/String;

    iget-object v1, p0, Ln5/c;->d:Lw8/h0;

    if-eqz v1, :cond_2

    invoke-virtual {v1, p1}, Lw8/h0;->v(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object p0, v1, Lw8/h0;->a:Ljava/lang/Object;

    new-instance v0, Lj5/c;

    const-string v1, "Duplicate field \'"

    const-string v2, "\'"

    invoke-static {v1, p1, v2}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    instance-of v1, p0, Lj5/e;

    if-eqz v1, :cond_1

    check-cast p0, Lj5/e;

    :cond_1
    invoke-direct {v0, p1}, Lj5/c;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget p0, p0, Lj5/k;->b:I

    if-gez p0, :cond_3

    const/4 v0, 0x0

    :cond_3
    return v0

    :cond_4
    :goto_0
    const/4 p0, 0x4

    return p0
.end method

.method public final g()I
    .locals 4

    iget v0, p0, Lj5/k;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    iget-boolean v0, p0, Ln5/c;->g:Z

    if-nez v0, :cond_0

    const/4 p0, 0x5

    return p0

    :cond_0
    iput-boolean v1, p0, Ln5/c;->g:Z

    iget v0, p0, Lj5/k;->b:I

    add-int/2addr v0, v2

    iput v0, p0, Lj5/k;->b:I

    return v3

    :cond_1
    if-ne v0, v2, :cond_3

    iget v0, p0, Lj5/k;->b:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lj5/k;->b:I

    if-gez v0, :cond_2

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    return v1

    :cond_3
    iget v0, p0, Lj5/k;->b:I

    add-int/2addr v0, v2

    iput v0, p0, Lj5/k;->b:I

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    const/4 v1, 0x3

    :goto_1
    return v1
.end method
