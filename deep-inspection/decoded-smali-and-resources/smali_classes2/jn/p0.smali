.class public final Ljn/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# instance fields
.field public final a:Ljn/y0;

.field public final b:Lgn/b;


# direct methods
.method public constructor <init>(Lgn/b;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljn/p0;->b:Lgn/b;

    new-instance v0, Ljn/y0;

    invoke-interface {p1}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object p1

    invoke-direct {v0, p1}, Ljn/y0;-><init>(Lhn/g;)V

    iput-object v0, p0, Ljn/p0;->a:Ljn/y0;

    return-void
.end method


# virtual methods
.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 1

    const-string v0, "decoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lin/c;->s()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Ljn/p0;->b:Lgn/b;

    invoke-interface {p1, p0}, Lin/c;->B(Lgn/a;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lin/c;->o()V

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    const-class v2, Ljn/p0;

    invoke-static {v2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v3

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v0

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    check-cast p1, Ljn/p0;

    iget-object p0, p0, Ljn/p0;->b:Lgn/b;

    iget-object p1, p1, Ljn/p0;->b:Lgn/b;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v1
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    iget-object p0, p0, Ljn/p0;->a:Ljn/y0;

    return-object p0
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Ljn/p0;->b:Lgn/b;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    iget-object p0, p0, Ljn/p0;->b:Lgn/b;

    check-cast p1, Lln/m;

    invoke-virtual {p1, p0, p2}, Lln/m;->l(Lgn/b;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    check-cast p1, Lln/m;

    iget-object p0, p1, Lln/m;->e:Lln/k;

    const-string p1, "null"

    invoke-virtual {p0, p1}, Lln/k;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    return-void
.end method
