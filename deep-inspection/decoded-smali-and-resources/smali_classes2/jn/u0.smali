.class public abstract Ljn/u0;
.super Ljn/f0;
.source "SourceFile"


# instance fields
.field public final b:Ljn/t0;


# direct methods
.method public constructor <init>(Lgn/b;)V
    .locals 1

    invoke-direct {p0, p1}, Ljn/f0;-><init>(Lgn/b;)V

    new-instance v0, Ljn/t0;

    invoke-interface {p1}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object p1

    invoke-direct {v0, p1}, Ljn/t0;-><init>(Lhn/g;)V

    iput-object v0, p0, Ljn/u0;->b:Ljn/t0;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Ljn/u0;->j()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljn/a;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljn/s0;

    return-object p0
.end method

.method public final b(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Ljn/s0;

    const-string p0, "$this$builderSize"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljn/s0;->d()I

    move-result p0

    return p0
.end method

.method public final c(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This method lead to boxing and must not be used, use writeContents instead"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 1

    const-string v0, "decoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljn/a;->e(Lin/c;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    iget-object p0, p0, Ljn/u0;->b:Ljn/t0;

    return-object p0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljn/s0;

    const-string p0, "$this$toResult"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljn/s0;->a()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final i(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Ljn/s0;

    const-string p0, "$this$insert"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This method lead to boxing and must not be used, use Builder.append instead"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public abstract j()Ljava/lang/Object;
.end method

.method public abstract k(Lln/m;Ljava/lang/Object;I)V
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 3

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljn/a;->d(Ljava/lang/Object;)I

    move-result v0

    check-cast p1, Lln/m;

    const-string v1, "descriptor"

    iget-object v2, p0, Ljn/u0;->b:Ljn/t0;

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lln/m;->a(Lhn/g;)Lln/m;

    move-result-object p1

    invoke-virtual {p0, p1, p2, v0}, Ljn/u0;->k(Lln/m;Ljava/lang/Object;I)V

    invoke-virtual {p1, v2}, Lln/m;->o(Lhn/g;)V

    return-void
.end method
