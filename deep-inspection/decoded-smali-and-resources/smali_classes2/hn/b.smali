.class public final Lhn/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lhn/g;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lhn/g;

.field public final c:Lbn/c;


# direct methods
.method public constructor <init>(Lhn/h;Lbn/c;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhn/b;->b:Lhn/g;

    iput-object p2, p0, Lhn/b;->c:Lbn/c;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lhn/h;->h:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3c

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    check-cast p2, Lkotlin/jvm/internal/e;

    invoke-virtual {p2}, Lkotlin/jvm/internal/e;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3e

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lhn/b;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhn/b;->a:Ljava/lang/String;

    return-object p0
.end method

.method public final c()Z
    .locals 0

    iget-object p0, p0, Lhn/b;->b:Lhn/g;

    invoke-interface {p0}, Lhn/g;->c()Z

    move-result p0

    return p0
.end method

.method public final d(Ljava/lang/String;)I
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhn/b;->b:Lhn/g;

    invoke-interface {p0, p1}, Lhn/g;->d(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final e()Lhn/k;
    .locals 0

    iget-object p0, p0, Lhn/b;->b:Lhn/g;

    invoke-interface {p0}, Lhn/g;->e()Lhn/k;

    move-result-object p0

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, Lhn/b;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    check-cast p1, Lhn/b;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object v1, p0, Lhn/b;->b:Lhn/g;

    iget-object v2, p1, Lhn/b;->b:Lhn/g;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p1, p1, Lhn/b;->c:Lbn/c;

    iget-object p0, p0, Lhn/b;->c:Lbn/c;

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public final f()I
    .locals 0

    iget-object p0, p0, Lhn/b;->b:Lhn/g;

    invoke-interface {p0}, Lhn/g;->f()I

    move-result p0

    return p0
.end method

.method public final g(I)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhn/b;->b:Lhn/g;

    invoke-interface {p0, p1}, Lhn/g;->g(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final h(I)Lhn/g;
    .locals 0

    iget-object p0, p0, Lhn/b;->b:Lhn/g;

    invoke-interface {p0, p1}, Lhn/g;->h(I)Lhn/g;

    move-result-object p0

    return-object p0
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Lhn/b;->c:Lbn/c;

    check-cast v0, Lkotlin/jvm/internal/e;

    invoke-virtual {v0}, Lkotlin/jvm/internal/e;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lhn/b;->a:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ContextDescriptor(kClass: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lhn/b;->c:Lbn/c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", original: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lhn/b;->b:Lhn/g;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
