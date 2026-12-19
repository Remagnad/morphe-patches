.class public abstract Ljn/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lin/c;
.implements Lin/a;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljn/o0;->a:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final A()S
    .locals 1

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljn/o0;->I(Ljava/lang/Object;)S

    move-result p0

    return p0
.end method

.method public final C()F
    .locals 1

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljn/o0;->H(Ljava/lang/Object;)F

    move-result p0

    return p0
.end method

.method public final D()D
    .locals 2

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljn/o0;->G(Ljava/lang/Object;)D

    move-result-wide v0

    return-wide v0
.end method

.method public abstract E(Ljava/lang/Object;)Z
.end method

.method public abstract F(Ljava/lang/Object;)B
.end method

.method public abstract G(Ljava/lang/Object;)D
.end method

.method public abstract H(Ljava/lang/Object;)F
.end method

.method public abstract I(Ljava/lang/Object;)S
.end method

.method public abstract J(Ljava/lang/Object;)Ljava/lang/String;
.end method

.method public K(Lhn/g;I)Ljava/lang/String;
    .locals 0

    const-string p0, "desc"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, p2}, Lhn/g;->g(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final L(Lhn/g;I)Ljava/lang/String;
    .locals 1

    const-string v0, "$this$getTag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->K(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "nestedName"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ljn/o0;->a:Ljava/util/ArrayList;

    const-string p2, "<this>"

    invoke-static {p0, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    check-cast p0, Ljava/lang/String;

    return-object p1
.end method

.method public final M()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Ljn/o0;->a:Ljava/util/ArrayList;

    invoke-static {v0}, Luh/a;->F(Ljava/util/List;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, p0, Ljn/o0;->b:Z

    return-object v0
.end method

.method public final b()Z
    .locals 1

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljn/o0;->E(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final c()C
    .locals 2

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    move-result-object v0

    check-cast p0, Lln/a;

    check-cast v0, Ljava/lang/String;

    const-string v1, "tag"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Lkn/v;->s()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldn/o;->P0(Ljava/lang/String;)C

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const-string v0, "char"

    invoke-static {p0, v0}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final d(Lhn/g;I)C
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    check-cast p0, Lln/a;

    invoke-virtual {p0, p1}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object p1

    :try_start_0
    invoke-virtual {p1}, Lkn/v;->s()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldn/o;->P0(Ljava/lang/String;)C

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const-string p1, "char"

    invoke-static {p0, p1}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final e(Lhn/g;I)S
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljn/o0;->I(Ljava/lang/Object;)S

    move-result p0

    return p0
.end method

.method public final g(Lhn/b;I)Ljava/lang/String;
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljn/o0;->J(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final h(Lhn/g;I)D
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljn/o0;->G(Ljava/lang/Object;)D

    move-result-wide p0

    return-wide p0
.end method

.method public final k()I
    .locals 2

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    move-result-object v0

    check-cast p0, Lln/a;

    check-cast v0, Ljava/lang/String;

    const-string v1, "tag"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Lkn/v;->s()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const-string v0, "int"

    invoke-static {p0, v0}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final m(Lhn/g;)I
    .locals 2

    const-string v0, "enumDescriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    move-result-object v0

    check-cast p0, Lln/a;

    check-cast v0, Ljava/lang/String;

    const-string v1, "tag"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object p0

    invoke-virtual {p0}, Lkn/v;->s()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lt5/f;->m(Ljava/lang/String;Lhn/g;)I

    move-result p0

    return p0
.end method

.method public final n(Lhn/g;I)Z
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljn/o0;->E(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final bridge synthetic o()V
    .locals 0

    return-void
.end method

.method public final p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deserializer"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lp8/t;

    const/16 v0, 0x10

    invoke-direct {p2, p0, p3, v0, p4}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p3, p0, Ljn/o0;->a:Ljava/util/ArrayList;

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Lp8/t;->invoke()Ljava/lang/Object;

    move-result-object p1

    iget-boolean p2, p0, Ljn/o0;->b:Z

    if-nez p2, :cond_0

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    :cond_0
    const/4 p2, 0x0

    iput-boolean p2, p0, Ljn/o0;->b:Z

    return-object p1
.end method

.method public final q()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljn/o0;->J(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final r()J
    .locals 2

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    move-result-object v0

    check-cast p0, Lln/a;

    check-cast v0, Ljava/lang/String;

    const-string v1, "tag"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Lkn/v;->s()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    const-string v0, "long"

    invoke-static {p0, v0}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final bridge synthetic t()V
    .locals 0

    return-void
.end method

.method public final u(Lhn/g;I)J
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    check-cast p0, Lln/a;

    invoke-virtual {p0, p1}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object p1

    :try_start_0
    invoke-virtual {p1}, Lkn/v;->s()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    const-string p1, "long"

    invoke-static {p0, p1}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final v(Lhn/g;I)I
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    check-cast p0, Lln/a;

    invoke-virtual {p0, p1}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object p1

    :try_start_0
    invoke-virtual {p1}, Lkn/v;->s()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const-string p1, "int"

    invoke-static {p0, p1}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final x()B
    .locals 1

    invoke-virtual {p0}, Ljn/o0;->M()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljn/o0;->F(Ljava/lang/Object;)B

    move-result p0

    return p0
.end method

.method public final y(Lhn/g;I)F
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljn/o0;->H(Ljava/lang/Object;)F

    move-result p0

    return p0
.end method

.method public final z(Lhn/g;I)B
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljn/o0;->L(Lhn/g;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljn/o0;->F(Ljava/lang/Object;)B

    move-result p0

    return p0
.end method
