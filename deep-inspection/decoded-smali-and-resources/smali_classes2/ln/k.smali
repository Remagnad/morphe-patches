.class public Lln/k;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:Z

.field public final c:Ljava/lang/StringBuilder;

.field public final d:Lkn/b;


# direct methods
.method public constructor <init>(Ljava/lang/StringBuilder;Lkn/b;)V
    .locals 1

    const-string v0, "sb"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "json"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lln/k;->c:Ljava/lang/StringBuilder;

    iput-object p2, p0, Lln/k;->d:Lkn/b;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lln/k;->b:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lln/k;->b:Z

    iget-object v1, p0, Lln/k;->d:Lkn/b;

    iget-object v2, v1, Lkn/b;->a:Lln/c;

    iget-boolean v2, v2, Lln/c;->e:Z

    if-eqz v2, :cond_0

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Lln/k;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lln/k;->a:I

    :goto_0
    if-ge v0, v2, :cond_0

    iget-object v3, v1, Lkn/b;->a:Lln/c;

    iget-object v3, v3, Lln/c;->f:Ljava/lang/String;

    invoke-virtual {p0, v3}, Lln/k;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final b(Ljava/lang/String;)Ljava/lang/StringBuilder;
    .locals 1

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public c(B)V
    .locals 0

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    iget-object p0, p0, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final d(C)V
    .locals 0

    iget-object p0, p0, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method public e(I)V
    .locals 0

    iget-object p0, p0, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    return-void
.end method

.method public f(J)V
    .locals 0

    iget-object p0, p0, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    return-void
.end method

.method public g(S)V
    .locals 0

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    iget-object p0, p0, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final h()V
    .locals 1

    iget-object v0, p0, Lln/k;->d:Lkn/b;

    iget-object v0, v0, Lkn/b;->a:Lln/c;

    iget-boolean v0, v0, Lln/c;->e:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lln/k;->d(C)V

    :cond_0
    return-void
.end method
