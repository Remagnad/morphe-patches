.class public final Lhn/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lhn/g;
.implements Ljn/k;


# instance fields
.field public final a:Ljava/util/HashSet;

.field public final b:[Ljava/lang/String;

.field public final c:[Lhn/g;

.field public final d:[Ljava/util/List;

.field public final e:Ljava/util/Map;

.field public final f:[Lhn/g;

.field public final g:Lmm/j;

.field public final h:Ljava/lang/String;

.field public final i:Lhn/k;

.field public final j:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Lhn/k;ILjava/util/List;Lhn/a;)V
    .locals 2

    const-string v0, "serialName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhn/h;->h:Ljava/lang/String;

    iput-object p2, p0, Lhn/h;->i:Lhn/k;

    iput p3, p0, Lhn/h;->j:I

    iget-object p1, p5, Lhn/a;->a:Lnm/o;

    iget-object p1, p5, Lhn/a;->b:Ljava/util/ArrayList;

    const-string p2, "<this>"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p3, Ljava/util/HashSet;

    const/16 v0, 0xc

    invoke-static {p1, v0}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-static {v0}, Lzn/a;->Q(I)I

    move-result v0

    invoke-direct {p3, v0}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {p1, p3}, Lnm/m;->T0(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    iput-object p3, p0, Lhn/h;->a:Ljava/util/HashSet;

    const/4 p3, 0x0

    new-array v0, p3, [Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type kotlin.Array<T>"

    if-eqz p1, :cond_3

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lhn/h;->b:[Ljava/lang/String;

    iget-object p1, p5, Lhn/a;->d:Ljava/util/ArrayList;

    invoke-static {p1}, Ltm/a;->n(Ljava/util/List;)[Lhn/g;

    move-result-object p1

    iput-object p1, p0, Lhn/h;->c:[Lhn/g;

    iget-object p1, p5, Lhn/a;->e:Ljava/util/ArrayList;

    new-array v1, p3, [Ljava/util/List;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    check-cast p1, [Ljava/util/List;

    iput-object p1, p0, Lhn/h;->d:[Ljava/util/List;

    iget-object p1, p5, Lhn/a;->f:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p5

    new-array p5, p5, [Z

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    add-int/lit8 v1, p3, 0x1

    aput-boolean v0, p5, p3

    move p3, v1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lhn/h;->b:[Ljava/lang/String;

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Lnm/i;

    new-instance p3, Lgf/a;

    const/16 p5, 0x13

    invoke-direct {p3, p5, p1}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-direct {p2, p3}, Lnm/i;-><init>(Lgf/a;)V

    new-instance p1, Ljava/util/ArrayList;

    const/16 p3, 0xa

    invoke-static {p2, p3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result p3

    invoke-direct {p1, p3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p2}, Lnm/i;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lnm/r;

    iget-object p5, p3, Lnm/r;->b:Ljava/lang/Object;

    iget p3, p3, Lnm/r;->a:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-instance v0, Lmm/f;

    invoke-direct {v0, p5, p3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lnm/u;->y0(Ljava/util/List;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lhn/h;->e:Ljava/util/Map;

    invoke-static {p4}, Ltm/a;->n(Ljava/util/List;)[Lhn/g;

    move-result-object p1

    iput-object p1, p0, Lhn/h;->f:[Lhn/g;

    new-instance p1, Lgf/a;

    const/16 p2, 0x16

    invoke-direct {p1, p2, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lhn/h;->g:Lmm/j;

    return-void

    :cond_2
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhn/h;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final b()Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lhn/h;->a:Ljava/util/HashSet;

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

    iget-object p0, p0, Lhn/h;->e:Ljava/util/Map;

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

    iget-object p0, p0, Lhn/h;->i:Lhn/k;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    goto :goto_2

    :cond_0
    instance-of v1, p1, Lhn/h;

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

    iget-object v4, p0, Lhn/h;->h:Ljava/lang/String;

    invoke-static {v4, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    xor-int/2addr v3, v0

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    check-cast p1, Lhn/h;

    iget-object v3, p0, Lhn/h;->f:[Lhn/g;

    iget-object p1, p1, Lhn/h;->f:[Lhn/g;

    invoke-static {v3, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    invoke-interface {v1}, Lhn/g;->f()I

    move-result p1

    iget v3, p0, Lhn/h;->j:I

    if-eq v3, p1, :cond_4

    goto :goto_0

    :cond_4
    move p1, v2

    :goto_1
    if-ge p1, v3, :cond_7

    iget-object v4, p0, Lhn/h;->c:[Lhn/g;

    aget-object v5, v4, p1

    invoke-interface {v5}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, p1}, Lhn/g;->h(I)Lhn/g;

    move-result-object v6

    invoke-interface {v6}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    xor-int/2addr v5, v0

    if-eqz v5, :cond_5

    goto :goto_0

    :cond_5
    aget-object v4, v4, p1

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

    iget p0, p0, Lhn/h;->j:I

    return p0
.end method

.method public final g(I)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhn/h;->b:[Ljava/lang/String;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public final h(I)Lhn/g;
    .locals 0

    iget-object p0, p0, Lhn/h;->c:[Lhn/g;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Lhn/h;->g:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    iget v1, p0, Lhn/h;->j:I

    invoke-static {v0, v1}, Lk9/c;->X0(II)Lan/c;

    move-result-object v2

    const-string v3, ", "

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lhn/h;->h:Ljava/lang/String;

    const/16 v4, 0x28

    invoke-static {v0, v1, v4}, Li4/e;->k(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v4

    const-string v5, ")"

    new-instance v6, Ljc/q1;

    const/16 v0, 0x17

    invoke-direct {v6, v0, p0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    const/16 v7, 0x18

    invoke-static/range {v2 .. v7}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
