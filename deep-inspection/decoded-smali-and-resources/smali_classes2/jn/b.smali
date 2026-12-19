.class public abstract Ljn/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lin/a;Ljava/lang/String;)Lgn/a;
    .locals 3

    const-string v0, "decoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lin/a;->l()Lmn/a;

    move-result-object p1

    check-cast p0, Lgn/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "baseClass"

    iget-object p0, p0, Lgn/e;->b:Lbn/c;

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lmn/a;->c:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgn/b;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v2, v0, Lgn/b;

    if-nez v2, :cond_1

    move-object v0, v1

    :cond_1
    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    iget-object p1, p1, Lmn/a;->d:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Luh/a;->K(ILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    move-object p0, v1

    :cond_3
    check-cast p0, Lum/c;

    if-eqz p0, :cond_4

    invoke-interface {p0, p2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lgn/a;

    :cond_4
    move-object v0, v1

    :goto_1
    return-object v0
.end method

.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 7

    const-string v0, "decoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lgn/e;

    iget-object v1, v0, Lgn/e;->a:Lhn/b;

    invoke-interface {p1, v1}, Lin/c;->i(Lhn/g;)Lin/a;

    move-result-object p1

    invoke-interface {p1}, Lin/a;->t()V

    const/4 v2, 0x0

    move-object v3, v2

    move-object v4, v3

    :goto_0
    invoke-interface {p1, v1}, Lin/a;->a(Lhn/g;)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_5

    if-eqz v5, :cond_4

    const/4 v3, 0x1

    if-eq v5, v3, :cond_1

    new-instance p0, Lgn/g;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invalid index in polymorphic deserialization of "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    const-string v4, "unknown class"

    :goto_1
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n Expected 0, 1 or DECODE_DONE(-1), but found "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lgn/g;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    if-eqz v4, :cond_3

    invoke-virtual {p0, p1, v4}, Ljn/b;->a(Lin/a;Ljava/lang/String;)Lgn/a;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {p1, v1, v5, v3, v2}, Lin/a;->p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_0

    :cond_2
    iget-object p0, v0, Lgn/e;->b:Lbn/c;

    invoke-static {v4, p0}, Luh/a;->m0(Ljava/lang/String;Lbn/c;)V

    throw v2

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Cannot read polymorphic value before its type token"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    invoke-interface {p1, v1, v5}, Lin/a;->g(Lhn/b;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_5
    if-eqz v3, :cond_6

    invoke-interface {p1, v1}, Lin/a;->f(Lhn/g;)V

    return-object v3

    :cond_6
    const-string p0, "Polymorphic value has not been read for class "

    invoke-static {p0, v4}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 4

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1, p2}, Lgi/k;->y(Ljn/b;Lin/d;Ljava/lang/Object;)Lgn/b;

    move-result-object v1

    check-cast p0, Lgn/e;

    check-cast p1, Lln/m;

    iget-object p0, p0, Lgn/e;->a:Lhn/b;

    invoke-virtual {p1, p0}, Lln/m;->a(Lhn/g;)Lln/m;

    move-result-object p1

    invoke-interface {v1}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v2

    invoke-interface {v2}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "descriptor"

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Lln/m;->e(Lhn/g;I)V

    invoke-virtual {p1, v2}, Lln/m;->n(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0, v1, p2}, Lln/m;->k(Lhn/g;ILgn/b;Ljava/lang/Object;)V

    invoke-virtual {p1, p0}, Lln/m;->o(Lhn/g;)V

    return-void
.end method
