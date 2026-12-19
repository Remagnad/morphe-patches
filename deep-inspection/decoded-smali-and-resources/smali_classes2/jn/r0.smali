.class public Ljn/r0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lhn/g;
.implements Ljn/k;


# instance fields
.field public a:I

.field public final b:[Ljava/lang/String;

.field public final c:[Ljava/util/List;

.field public final d:[Z

.field public final e:Lmm/j;

.field public final f:Lmm/j;

.field public final g:Lmm/j;

.field public final h:Lmm/j;

.field public final i:Ljava/lang/String;

.field public final j:Ljn/v;

.field public final k:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljn/v;I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljn/r0;->i:Ljava/lang/String;

    iput-object p2, p0, Ljn/r0;->j:Ljn/v;

    iput p3, p0, Ljn/r0;->k:I

    const/4 p1, -0x1

    iput p1, p0, Ljn/r0;->a:I

    new-array p1, p3, [Ljava/lang/String;

    const/4 p2, 0x0

    move v0, p2

    :goto_0
    if-ge v0, p3, :cond_0

    const-string v1, "[UNINITIALIZED]"

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iput-object p1, p0, Ljn/r0;->b:[Ljava/lang/String;

    iget p1, p0, Ljn/r0;->k:I

    new-array p3, p1, [Ljava/util/List;

    iput-object p3, p0, Ljn/r0;->c:[Ljava/util/List;

    new-array p1, p1, [Z

    iput-object p1, p0, Ljn/r0;->d:[Z

    new-instance p1, Ljn/q0;

    const/4 p3, 0x2

    invoke-direct {p1, p0, p3}, Ljn/q0;-><init>(Ljn/r0;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ljn/r0;->e:Lmm/j;

    new-instance p1, Ljn/q0;

    const/4 p3, 0x1

    invoke-direct {p1, p0, p3}, Ljn/q0;-><init>(Ljn/r0;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ljn/r0;->f:Lmm/j;

    new-instance p1, Ljn/q0;

    const/4 p3, 0x3

    invoke-direct {p1, p0, p3}, Ljn/q0;-><init>(Ljn/r0;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ljn/r0;->g:Lmm/j;

    new-instance p1, Ljn/q0;

    invoke-direct {p1, p0, p2}, Ljn/q0;-><init>(Ljn/r0;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ljn/r0;->h:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ljn/r0;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final b()Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Ljn/r0;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public final c()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final d(Ljava/lang/String;)I
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ljn/r0;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, -0x3

    :goto_0
    return p0
.end method

.method public final e()Lhn/k;
    .locals 0

    sget-object p0, Lhn/l;->a:Lhn/l;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    goto/16 :goto_2

    :cond_0
    instance-of v1, p1, Ljn/r0;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    :goto_0
    move v0, v2

    goto :goto_2

    :cond_1
    move-object v1, p1

    check-cast v1, Lhn/g;

    invoke-interface {v1}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ljn/r0;->i:Ljava/lang/String;

    invoke-static {v4, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    xor-int/2addr v3, v0

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    check-cast p1, Ljn/r0;

    invoke-virtual {p0}, Ljn/r0;->j()[Lhn/g;

    move-result-object v3

    invoke-virtual {p1}, Ljn/r0;->j()[Lhn/g;

    move-result-object p1

    invoke-static {v3, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    invoke-interface {v1}, Lhn/g;->f()I

    move-result p1

    iget v3, p0, Ljn/r0;->k:I

    if-eq v3, p1, :cond_4

    goto :goto_0

    :cond_4
    move p1, v2

    :goto_1
    if-ge p1, v3, :cond_7

    invoke-virtual {p0, p1}, Ljn/r0;->h(I)Lhn/g;

    move-result-object v4

    invoke-interface {v4}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, p1}, Lhn/g;->h(I)Lhn/g;

    move-result-object v5

    invoke-interface {v5}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v0

    if-eqz v4, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {p0, p1}, Ljn/r0;->h(I)Lhn/g;

    move-result-object v4

    invoke-interface {v4}, Lhn/g;->e()Lhn/k;

    move-result-object v4

    invoke-interface {v1, p1}, Lhn/g;->h(I)Lhn/g;

    move-result-object v5

    invoke-interface {v5}, Lhn/g;->e()Lhn/k;

    move-result-object v5

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v0

    if-eqz v4, :cond_6

    goto :goto_0

    :cond_6
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_7
    :goto_2
    return v0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Ljn/r0;->k:I

    return p0
.end method

.method public final g(I)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ljn/r0;->b:[Ljava/lang/String;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public final h(I)Lhn/g;
    .locals 0

    iget-object p0, p0, Ljn/r0;->f:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lgn/b;

    aget-object p0, p0, p1

    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Ljn/r0;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final i(Ljava/lang/String;)V
    .locals 3

    iget v0, p0, Ljn/r0;->a:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ljn/r0;->a:I

    iget-object v2, p0, Ljn/r0;->b:[Ljava/lang/String;

    aput-object p1, v2, v0

    iget-object p1, p0, Ljn/r0;->d:[Z

    aput-boolean v1, p1, v0

    iget-object p0, p0, Ljn/r0;->c:[Ljava/util/List;

    const/4 p1, 0x0

    aput-object p1, p0, v0

    return-void
.end method

.method public final j()[Lhn/g;
    .locals 0

    iget-object p0, p0, Ljn/r0;->g:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lhn/g;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Ljn/r0;->e:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    const-string v2, ", "

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ljn/r0;->i:Ljava/lang/String;

    const/16 v4, 0x28

    invoke-static {v0, v3, v4}, Li4/e;->k(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v3

    const-string v4, ")"

    new-instance v5, Ljc/q1;

    const/16 v0, 0x18

    invoke-direct {v5, v0, p0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    const/16 v6, 0x18

    invoke-static/range {v1 .. v6}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
