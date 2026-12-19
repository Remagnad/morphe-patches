.class public abstract Lln/a;
.super Ljn/o0;
.source "SourceFile"

# interfaces
.implements Lkn/h;


# instance fields
.field public final c:Lln/c;

.field public final d:Lkn/b;


# direct methods
.method public constructor <init>(Lkn/b;)V
    .locals 0

    invoke-direct {p0}, Ljn/o0;-><init>()V

    iput-object p1, p0, Lln/a;->d:Lkn/b;

    iget-object p1, p1, Lkn/b;->a:Lln/c;

    iput-object p1, p0, Lln/a;->c:Lln/c;

    return-void
.end method

.method public static final N(Lln/a;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to parse \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x27

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lln/a;->P()Lkn/j;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, -0x1

    invoke-static {p1, v0, p0}, Lt5/f;->f(Ljava/lang/String;ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0
.end method


# virtual methods
.method public final B(Lgn/a;)Ljava/lang/Object;
    .locals 1

    const-string v0, "deserializer"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lt5/f;->j(Lkn/h;Lgn/a;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final E(Ljava/lang/Object;)Z
    .locals 2

    check-cast p1, Ljava/lang/String;

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object v0

    iget-object v1, p0, Lln/a;->d:Lkn/b;

    iget-object v1, v1, Lkn/b;->a:Lln/c;

    iget-boolean v1, v1, Lln/c;->c:Z

    if-nez v1, :cond_1

    move-object v1, v0

    check-cast v1, Lkn/m;

    iget-boolean v1, v1, Lkn/m;->h:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Boolean literal for key \'"

    const-string v1, "\' should be unquoted.\nUse \'isLenient = true\' in \'Json {}` builder to accept non-compliant JSON."

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lln/a;->P()Lkn/j;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, -0x1

    invoke-static {p1, v0, p0}, Lt5/f;->f(Ljava/lang/String;ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :cond_1
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Lkn/v;->s()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lln/o;->b(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string p1, "boolean"

    invoke-static {p0, p1}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final F(Ljava/lang/Object;)B
    .locals 3

    check-cast p1, Ljava/lang/String;

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object p1

    const-string v0, "byte"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, Lkn/v;->s()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    const/16 v2, -0x80

    if-le v2, p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0x7f

    if-lt v2, p1, :cond_1

    int-to-byte p1, p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    :goto_0
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result p0

    return p0

    :cond_2
    :try_start_1
    invoke-static {p0, v0}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    invoke-static {p0, v0}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    throw v1
.end method

.method public final G(Ljava/lang/Object;)D
    .locals 3

    check-cast p1, Ljava/lang/String;

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Lkn/v;->s()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v2, p0, Lln/a;->d:Lkn/b;

    iget-object v2, v2, Lkn/b;->a:Lln/c;

    iget-boolean v2, v2, Lln/c;->j:Z

    if-nez v2, :cond_2

    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {p0}, Lln/a;->P()Lkn/j;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p1, p0}, Lt5/f;->b(Ljava/lang/Number;Ljava/lang/String;Ljava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :cond_2
    :goto_1
    return-wide v0

    :catch_0
    const-string p1, "double"

    invoke-static {p0, p1}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final H(Ljava/lang/Object;)F
    .locals 2

    check-cast p1, Ljava/lang/String;

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Lkn/v;->s()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v1, p0, Lln/a;->d:Lkn/b;

    iget-object v1, v1, Lkn/b;->a:Lln/c;

    iget-boolean v1, v1, Lln/c;->j:Z

    if-nez v1, :cond_2

    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p0}, Lln/a;->P()Lkn/j;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p1, p0}, Lt5/f;->b(Ljava/lang/Number;Ljava/lang/String;Ljava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :cond_2
    :goto_1
    return v0

    :catch_0
    const-string p1, "float"

    invoke-static {p0, p1}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final I(Ljava/lang/Object;)S
    .locals 3

    check-cast p1, Ljava/lang/String;

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object p1

    const-string v0, "short"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, Lkn/v;->s()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    const/16 v2, -0x8000

    if-le v2, p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0x7fff

    if-lt v2, p1, :cond_1

    int-to-short p1, p1

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    :goto_0
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result p0

    return p0

    :cond_2
    :try_start_1
    invoke-static {p0, v0}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    invoke-static {p0, v0}, Lln/a;->N(Lln/a;Ljava/lang/String;)V

    throw v1
.end method

.method public final J(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    check-cast p1, Ljava/lang/String;

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lln/a;->R(Ljava/lang/String;)Lkn/v;

    move-result-object v0

    iget-object v1, p0, Lln/a;->d:Lkn/b;

    iget-object v1, v1, Lkn/b;->a:Lln/c;

    iget-boolean v1, v1, Lln/c;->c:Z

    if-nez v1, :cond_1

    move-object v1, v0

    check-cast v1, Lkn/m;

    iget-boolean v1, v1, Lkn/m;->h:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "String literal for key \'"

    const-string v1, "\' should be quoted.\nUse \'isLenient = true\' in \'Json {}` builder to accept non-compliant JSON."

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lln/a;->P()Lkn/j;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, -0x1

    invoke-static {p1, v0, p0}, Lt5/f;->f(Ljava/lang/String;ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :cond_1
    :goto_0
    invoke-virtual {v0}, Lkn/v;->s()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public abstract O(Ljava/lang/String;)Lkn/j;
.end method

.method public final P()Lkn/j;
    .locals 2

    iget-object v0, p0, Ljn/o0;->a:Ljava/util/ArrayList;

    const-string v1, "<this>"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lln/a;->O(Ljava/lang/String;)Lkn/j;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lln/a;->Q()Lkn/j;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method public abstract Q()Lkn/j;
.end method

.method public final R(Ljava/lang/String;)Lkn/v;
    .locals 3

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lln/a;->O(Ljava/lang/String;)Lkn/j;

    move-result-object v0

    instance-of v1, v0, Lkn/v;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    check-cast v1, Lkn/v;

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected JsonPrimitive at "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", found "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lln/a;->P()Lkn/j;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, -0x1

    invoke-static {p1, v0, p0}, Lt5/f;->f(Ljava/lang/String;ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0
.end method

.method public f(Lhn/g;)V
    .locals 0

    const-string p0, "descriptor"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public i(Lhn/g;)Lin/a;
    .locals 10

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lln/a;->P()Lkn/j;

    move-result-object v0

    invoke-interface {p1}, Lhn/g;->e()Lhn/k;

    move-result-object v1

    sget-object v2, Lhn/l;->b:Lhn/l;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-class v3, Lkn/d;

    const-string v4, ", but had "

    const-string v5, " as the serialized body of "

    const-string v6, "Expected "

    const/4 v7, -0x1

    iget-object p0, p0, Lln/a;->d:Lkn/b;

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    instance-of v2, v1, Lhn/d;

    if-eqz v2, :cond_2

    :goto_0
    new-instance v1, Lln/h;

    instance-of v2, v0, Lkn/d;

    if-eqz v2, :cond_1

    check-cast v0, Lkn/d;

    invoke-direct {v1, p0, v0}, Lln/h;-><init>(Lkn/b;Lkn/d;)V

    goto/16 :goto_2

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lhn/g;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Lt5/f;->e(ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :cond_2
    sget-object v2, Lhn/l;->c:Lhn/l;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const-class v2, Lkn/r;

    if-eqz v1, :cond_8

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Lhn/g;->h(I)Lhn/g;

    move-result-object v1

    invoke-interface {v1}, Lhn/g;->e()Lhn/k;

    move-result-object v8

    instance-of v9, v8, Lhn/f;

    if-nez v9, :cond_6

    sget-object v9, Lhn/j;->a:Lhn/j;

    invoke-static {v8, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_1

    :cond_3
    iget-object v2, p0, Lkn/b;->a:Lln/c;

    iget-boolean v2, v2, Lln/c;->d:Z

    if-eqz v2, :cond_5

    new-instance v1, Lln/h;

    instance-of v2, v0, Lkn/d;

    if-eqz v2, :cond_4

    check-cast v0, Lkn/d;

    invoke-direct {v1, p0, v0}, Lln/h;-><init>(Lkn/b;Lkn/d;)V

    goto :goto_2

    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lhn/g;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Lt5/f;->e(ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :cond_5
    invoke-static {v1}, Lt5/f;->d(Lhn/g;)Lln/d;

    move-result-object p0

    throw p0

    :cond_6
    :goto_1
    new-instance v1, Lln/i;

    instance-of v3, v0, Lkn/r;

    if-eqz v3, :cond_7

    check-cast v0, Lkn/r;

    invoke-direct {v1, p0, v0}, Lln/i;-><init>(Lkn/b;Lkn/r;)V

    goto :goto_2

    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lhn/g;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Lt5/f;->e(ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :cond_8
    new-instance v1, Lln/g;

    instance-of v3, v0, Lkn/r;

    if-eqz v3, :cond_9

    check-cast v0, Lkn/r;

    const/4 p1, 0x0

    invoke-direct {v1, p0, v0, p1, p1}, Lln/g;-><init>(Lkn/b;Lkn/r;Ljava/lang/String;Lhn/g;)V

    :goto_2
    return-object v1

    :cond_9
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lhn/g;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Lt5/f;->e(ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0
.end method

.method public final j()Lkn/j;
    .locals 0

    invoke-virtual {p0}, Lln/a;->P()Lkn/j;

    move-result-object p0

    return-object p0
.end method

.method public final l()Lmn/a;
    .locals 0

    iget-object p0, p0, Lln/a;->d:Lkn/b;

    iget-object p0, p0, Lkn/b;->a:Lln/c;

    iget-object p0, p0, Lln/c;->k:Lmn/a;

    return-object p0
.end method

.method public final s()Z
    .locals 0

    invoke-virtual {p0}, Lln/a;->P()Lkn/j;

    move-result-object p0

    instance-of p0, p0, Lkn/o;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final w()Lkn/b;
    .locals 0

    iget-object p0, p0, Lln/a;->d:Lkn/b;

    return-object p0
.end method
