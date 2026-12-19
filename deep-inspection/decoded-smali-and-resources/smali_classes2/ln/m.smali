.class public final Lln/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lin/d;
.implements Lin/b;


# instance fields
.field public final a:Lmn/a;

.field public final b:Lln/c;

.field public c:Z

.field public d:Z

.field public final e:Lln/k;

.field public final f:Lkn/b;

.field public final g:Lln/p;

.field public final h:[Lln/m;


# direct methods
.method public constructor <init>(Lln/k;Lkn/b;Lln/p;[Lln/m;)V
    .locals 1

    const-string v0, "composer"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "json"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lln/m;->e:Lln/k;

    iput-object p2, p0, Lln/m;->f:Lkn/b;

    iput-object p3, p0, Lln/m;->g:Lln/p;

    iput-object p4, p0, Lln/m;->h:[Lln/m;

    iget-object p1, p2, Lkn/b;->a:Lln/c;

    iget-object p2, p1, Lln/c;->k:Lmn/a;

    iput-object p2, p0, Lln/m;->a:Lmn/a;

    iput-object p1, p0, Lln/m;->b:Lln/c;

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p4, :cond_1

    aget-object p2, p4, p1

    if-nez p2, :cond_0

    if-eq p2, p0, :cond_1

    :cond_0
    aput-object p0, p4, p1

    :cond_1
    return-void
.end method


# virtual methods
.method public final a(Lhn/g;)Lln/m;
    .locals 5

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lln/m;->f:Lkn/b;

    invoke-static {v0, p1}, Lt5/f;->E(Lkn/b;Lhn/g;)Lln/p;

    move-result-object v1

    iget-char v2, v1, Lln/p;->i:C

    iget-object v3, p0, Lln/m;->e:Lln/k;

    if-eqz v2, :cond_0

    invoke-virtual {v3, v2}, Lln/k;->d(C)V

    const/4 v2, 0x1

    iput-boolean v2, v3, Lln/k;->b:Z

    iget v4, v3, Lln/k;->a:I

    add-int/2addr v4, v2

    iput v4, v3, Lln/k;->a:I

    :cond_0
    iget-boolean v2, p0, Lln/m;->d:Z

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    iput-boolean v2, p0, Lln/m;->d:Z

    invoke-virtual {v3}, Lln/k;->a()V

    iget-object v2, p0, Lln/m;->b:Lln/c;

    iget-object v2, v2, Lln/c;->i:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lln/m;->n(Ljava/lang/String;)V

    const/16 v2, 0x3a

    invoke-virtual {v3, v2}, Lln/k;->d(C)V

    invoke-virtual {v3}, Lln/k;->h()V

    invoke-interface {p1}, Lhn/g;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/m;->n(Ljava/lang/String;)V

    :cond_1
    iget-object p1, p0, Lln/m;->g:Lln/p;

    if-ne p1, v1, :cond_2

    return-object p0

    :cond_2
    iget-object p0, p0, Lln/m;->h:[Lln/m;

    if-eqz p0, :cond_3

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget-object p1, p0, p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    new-instance p1, Lln/m;

    invoke-direct {p1, v3, v0, v1, p0}, Lln/m;-><init>(Lln/k;Lkn/b;Lln/p;[Lln/m;)V

    :goto_0
    return-object p1
.end method

.method public final b(Z)V
    .locals 1

    iget-boolean v0, p0, Lln/m;->c:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/m;->n(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lln/m;->e:Lln/k;

    iget-object p0, p0, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    :goto_0
    return-void
.end method

.method public final c(B)V
    .locals 1

    iget-boolean v0, p0, Lln/m;->c:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/m;->n(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lln/m;->e:Lln/k;

    invoke-virtual {p0, p1}, Lln/k;->c(B)V

    :goto_0
    return-void
.end method

.method public final d(D)V
    .locals 2

    iget-boolean v0, p0, Lln/m;->c:Z

    iget-object v1, p0, Lln/m;->e:Lln/k;

    if-eqz v0, :cond_0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lln/m;->n(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, v1, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    :goto_0
    iget-object p0, p0, Lln/m;->b:Lln/c;

    iget-boolean p0, p0, Lln/c;->j:Z

    if-nez p0, :cond_3

    invoke-static {p1, p2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    iget-object p1, v1, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "composer.sb.toString()"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lt5/f;->c(Ljava/lang/Number;Ljava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :cond_3
    :goto_2
    return-void
.end method

.method public final e(Lhn/g;I)V
    .locals 7

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lln/m;->g:Lln/p;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/16 v1, 0x2c

    const/4 v2, 0x1

    iget-object v3, p0, Lln/m;->e:Lln/k;

    if-eq v0, v2, :cond_6

    const/4 v4, 0x0

    const/16 v5, 0x3a

    const/4 v6, 0x2

    if-eq v0, v6, :cond_3

    const/4 v6, 0x3

    if-eq v0, v6, :cond_1

    iget-boolean v0, v3, Lln/k;->b:Z

    if-nez v0, :cond_0

    invoke-virtual {v3, v1}, Lln/k;->d(C)V

    :cond_0
    invoke-virtual {v3}, Lln/k;->a()V

    invoke-interface {p1, p2}, Lhn/g;->g(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/m;->n(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Lln/k;->d(C)V

    invoke-virtual {v3}, Lln/k;->h()V

    goto :goto_1

    :cond_1
    if-nez p2, :cond_2

    iput-boolean v2, p0, Lln/m;->c:Z

    :cond_2
    if-ne p2, v2, :cond_8

    invoke-virtual {v3, v1}, Lln/k;->d(C)V

    invoke-virtual {v3}, Lln/k;->h()V

    iput-boolean v4, p0, Lln/m;->c:Z

    goto :goto_1

    :cond_3
    iget-boolean p1, v3, Lln/k;->b:Z

    if-nez p1, :cond_5

    rem-int/2addr p2, v6

    if-nez p2, :cond_4

    invoke-virtual {v3, v1}, Lln/k;->d(C)V

    invoke-virtual {v3}, Lln/k;->a()V

    goto :goto_0

    :cond_4
    invoke-virtual {v3, v5}, Lln/k;->d(C)V

    invoke-virtual {v3}, Lln/k;->h()V

    move v2, v4

    :goto_0
    iput-boolean v2, p0, Lln/m;->c:Z

    goto :goto_1

    :cond_5
    iput-boolean v2, p0, Lln/m;->c:Z

    invoke-virtual {v3}, Lln/k;->a()V

    goto :goto_1

    :cond_6
    iget-boolean p0, v3, Lln/k;->b:Z

    if-nez p0, :cond_7

    invoke-virtual {v3, v1}, Lln/k;->d(C)V

    :cond_7
    invoke-virtual {v3}, Lln/k;->a()V

    :cond_8
    :goto_1
    return-void
.end method

.method public final f(F)V
    .locals 2

    iget-boolean v0, p0, Lln/m;->c:Z

    iget-object v1, p0, Lln/m;->e:Lln/k;

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lln/m;->n(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, v1, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    :goto_0
    iget-object p0, p0, Lln/m;->b:Lln/c;

    iget-boolean p0, p0, Lln/c;->j:Z

    if-nez p0, :cond_3

    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    iget-object p1, v1, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "composer.sb.toString()"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lt5/f;->c(Ljava/lang/Number;Ljava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :cond_3
    :goto_2
    return-void
.end method

.method public final g(Lhn/g;IF)V
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lln/m;->e(Lhn/g;I)V

    invoke-virtual {p0, p3}, Lln/m;->f(F)V

    return-void
.end method

.method public final h(Ljn/y;)Lln/m;
    .locals 3

    const-string v0, "inlineDescriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lln/n;->a:Ljava/util/Set;

    iget-boolean v0, p1, Ljn/y;->l:Z

    if-eqz v0, :cond_0

    sget-object v0, Lln/n;->a:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    new-instance p1, Lln/m;

    new-instance v0, Lln/l;

    iget-object v1, p0, Lln/m;->e:Lln/k;

    iget-object v2, v1, Lln/k;->c:Ljava/lang/StringBuilder;

    iget-object v1, v1, Lln/k;->d:Lkn/b;

    invoke-direct {v0, v2, v1}, Lln/l;-><init>(Ljava/lang/StringBuilder;Lkn/b;)V

    const/4 v1, 0x0

    iget-object v2, p0, Lln/m;->f:Lkn/b;

    iget-object p0, p0, Lln/m;->g:Lln/p;

    invoke-direct {p1, v0, v2, p0, v1}, Lln/m;-><init>(Lln/k;Lkn/b;Lln/p;[Lln/m;)V

    move-object p0, p1

    :cond_1
    return-object p0
.end method

.method public final i(I)V
    .locals 1

    iget-boolean v0, p0, Lln/m;->c:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/m;->n(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lln/m;->e:Lln/k;

    invoke-virtual {p0, p1}, Lln/k;->e(I)V

    :goto_0
    return-void
.end method

.method public final j(J)V
    .locals 1

    iget-boolean v0, p0, Lln/m;->c:Z

    if-eqz v0, :cond_0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/m;->n(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lln/m;->e:Lln/k;

    invoke-virtual {p0, p1, p2}, Lln/k;->f(J)V

    :goto_0
    return-void
.end method

.method public final k(Lhn/g;ILgn/b;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "serializer"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lln/m;->e(Lhn/g;I)V

    invoke-virtual {p0, p3, p4}, Lln/m;->l(Lgn/b;Ljava/lang/Object;)V

    return-void
.end method

.method public final l(Lgn/b;Ljava/lang/Object;)V
    .locals 2

    const-string v0, "serializer"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Ljn/b;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lln/m;->f:Lkn/b;

    iget-object v1, v0, Lkn/b;->a:Lln/c;

    iget-boolean v1, v1, Lln/c;->h:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_4

    check-cast p1, Ljn/b;

    invoke-static {p1, p0, p2}, Lgi/k;->y(Ljn/b;Lin/d;Ljava/lang/Object;)Lgn/b;

    move-result-object p1

    iget-object v0, v0, Lkn/b;->a:Lln/c;

    iget-object v0, v0, Lln/c;->i:Ljava/lang/String;

    invoke-interface {p1}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v0

    invoke-interface {v0}, Lhn/g;->e()Lhn/k;

    move-result-object v0

    const-string v1, "kind"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v1, v0, Lhn/j;

    if-nez v1, :cond_3

    instance-of v1, v0, Lhn/f;

    if-nez v1, :cond_2

    instance-of v0, v0, Lhn/d;

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lln/m;->d:Z

    invoke-interface {p1, p0, p2}, Lgn/b;->serialize(Lin/d;Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Actual serializer for polymorphic cannot be polymorphic itself"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Primitives cannot be serialized polymorphically with \'type\' parameter. You can use \'JsonBuilder.useArrayPolymorphism\' instead"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Enums cannot be serialized polymorphically with \'type\' parameter. You can use \'JsonBuilder.useArrayPolymorphism\' instead"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "null cannot be cast to non-null type kotlin.Any"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    :goto_0
    invoke-interface {p1, p0, p2}, Lgn/b;->serialize(Lin/d;Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public final m(S)V
    .locals 1

    iget-boolean v0, p0, Lln/m;->c:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/m;->n(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lln/m;->e:Lln/k;

    invoke-virtual {p0, p1}, Lln/k;->g(S)V

    :goto_0
    return-void
.end method

.method public final n(Ljava/lang/String;)V
    .locals 1

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lln/m;->e:Lln/k;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lln/k;->c:Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Lln/o;->a(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void
.end method

.method public final o(Lhn/g;)V
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lln/m;->g:Lln/p;

    iget-char v0, p1, Lln/p;->j:C

    if-eqz v0, :cond_0

    iget-object p0, p0, Lln/m;->e:Lln/k;

    iget v0, p0, Lln/k;->a:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lln/k;->a:I

    invoke-virtual {p0}, Lln/k;->a()V

    iget-char p1, p1, Lln/p;->j:C

    invoke-virtual {p0, p1}, Lln/k;->d(C)V

    :cond_0
    return-void
.end method
