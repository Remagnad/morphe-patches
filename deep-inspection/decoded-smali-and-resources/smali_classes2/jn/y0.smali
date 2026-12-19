.class public final Ljn/y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lhn/g;
.implements Ljn/k;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/util/Set;

.field public final c:Lhn/g;


# direct methods
.method public constructor <init>(Lhn/g;)V
    .locals 2

    const-string v0, "original"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljn/y0;->c:Lhn/g;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljn/y0;->a:Ljava/lang/String;

    invoke-static {p1}, Ltm/a;->d(Lhn/g;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Ljn/y0;->b:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ljn/y0;->a:Ljava/lang/String;

    return-object p0
.end method

.method public final b()Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Ljn/y0;->b:Ljava/util/Set;

    return-object p0
.end method

.method public final c()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final d(Ljava/lang/String;)I
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ljn/y0;->c:Lhn/g;

    invoke-interface {p0, p1}, Lhn/g;->d(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final e()Lhn/k;
    .locals 0

    iget-object p0, p0, Ljn/y0;->c:Lhn/g;

    invoke-interface {p0}, Lhn/g;->e()Lhn/k;

    move-result-object p0

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Ljn/y0;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Ljn/y0;

    iget-object p1, p1, Ljn/y0;->c:Lhn/g;

    iget-object p0, p0, Ljn/y0;->c:Lhn/g;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v0

    if-eqz p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final f()I
    .locals 0

    iget-object p0, p0, Ljn/y0;->c:Lhn/g;

    invoke-interface {p0}, Lhn/g;->f()I

    move-result p0

    return p0
.end method

.method public final g(I)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ljn/y0;->c:Lhn/g;

    invoke-interface {p0, p1}, Lhn/g;->g(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final h(I)Lhn/g;
    .locals 0

    iget-object p0, p0, Ljn/y0;->c:Lhn/g;

    invoke-interface {p0, p1}, Lhn/g;->h(I)Lhn/g;

    move-result-object p0

    return-object p0
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Ljn/y0;->c:Lhn/g;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    mul-int/lit8 p0, p0, 0x1f

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Ljn/y0;->c:Lhn/g;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x3f

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
