.class public final Lln/j;
.super Lzl/b;
.source "SourceFile"

# interfaces
.implements Lkn/h;


# instance fields
.field public final i:Lmn/a;

.field public j:I

.field public final k:Lln/c;

.field public final l:Lkn/b;

.field public final m:Lln/p;

.field public final n:Lln/f;


# direct methods
.method public constructor <init>(Lkn/b;Lln/p;Lln/f;)V
    .locals 1

    const-string v0, "json"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reader"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lzl/b;-><init>()V

    iput-object p1, p0, Lln/j;->l:Lkn/b;

    iput-object p2, p0, Lln/j;->m:Lln/p;

    iput-object p3, p0, Lln/j;->n:Lln/f;

    iget-object p1, p1, Lkn/b;->a:Lln/c;

    iget-object p2, p1, Lln/c;->k:Lmn/a;

    iput-object p2, p0, Lln/j;->i:Lmn/a;

    const/4 p2, -0x1

    iput p2, p0, Lln/j;->j:I

    iput-object p1, p0, Lln/j;->k:Lln/c;

    return-void
.end method


# virtual methods
.method public final A()S
    .locals 3

    iget-object p0, p0, Lln/j;->n:Lln/f;

    invoke-virtual {p0}, Lln/f;->h()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to parse type \'short\' for input \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x27

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lln/f;->a:I

    invoke-virtual {p0, v1, v0}, Lln/f;->c(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final B(Lgn/a;)Ljava/lang/Object;
    .locals 1

    const-string v0, "deserializer"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lt5/f;->j(Lkn/h;Lgn/a;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final C()F
    .locals 4

    iget-object v0, p0, Lln/j;->n:Lln/f;

    invoke-virtual {v0}, Lln/f;->h()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :try_start_0
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p0, p0, Lln/j;->l:Lkn/b;

    iget-object p0, p0, Lkn/b;->a:Lln/c;

    iget-boolean p0, p0, Lln/c;->j:Z

    if-nez p0, :cond_2

    invoke-static {v1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-static {v0, p0}, Lt5/f;->F(Lln/f;Ljava/lang/Number;)V

    throw v2

    :cond_2
    :goto_1
    return v1

    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "Failed to parse type \'float\' for input \'"

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iget v1, v0, Lln/f;->a:I

    invoke-virtual {v0, v1, p0}, Lln/f;->c(ILjava/lang/String;)V

    throw v2
.end method

.method public final D()D
    .locals 5

    iget-object v0, p0, Lln/j;->n:Lln/f;

    invoke-virtual {v0}, Lln/f;->h()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :try_start_0
    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p0, p0, Lln/j;->l:Lkn/b;

    iget-object p0, p0, Lkn/b;->a:Lln/c;

    iget-boolean p0, p0, Lln/c;->j:Z

    if-nez p0, :cond_2

    invoke-static {v3, v4}, Ljava/lang/Double;->isInfinite(D)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-static {v0, p0}, Lt5/f;->F(Lln/f;Ljava/lang/Number;)V

    throw v2

    :cond_2
    :goto_1
    return-wide v3

    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "Failed to parse type \'double\' for input \'"

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iget v1, v0, Lln/f;->a:I

    invoke-virtual {v0, v1, p0}, Lln/f;->c(ILjava/lang/String;)V

    throw v2
.end method

.method public final a(Lhn/g;)I
    .locals 14

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lln/j;->n:Lln/f;

    iget-byte v1, v0, Lln/f;->b:B

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x4

    if-ne v1, v6, :cond_2

    iget v7, p0, Lln/j;->j:I

    if-eq v7, v3, :cond_0

    move v7, v4

    goto :goto_0

    :cond_0
    move v7, v2

    :goto_0
    iget v8, v0, Lln/f;->a:I

    if-eqz v7, :cond_1

    invoke-virtual {v0}, Lln/f;->g()V

    goto :goto_1

    :cond_1
    const-string p0, "Unexpected leading comma"

    invoke-virtual {v0, v8, p0}, Lln/f;->c(ILjava/lang/String;)V

    throw v5

    :cond_2
    :goto_1
    iget-object v7, p0, Lln/j;->m:Lln/p;

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    const-string v8, "Unexpected trailing comma"

    if-eq v7, v4, :cond_1e

    const/4 v9, 0x5

    const/4 v10, 0x2

    if-eq v7, v10, :cond_16

    const/4 v10, 0x3

    if-eq v7, v10, :cond_14

    if-ne v1, v6, :cond_4

    invoke-virtual {v0}, Lln/f;->f()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    iget p0, v0, Lln/f;->a:I

    invoke-virtual {v0, p0, v8}, Lln/f;->c(ILjava/lang/String;)V

    throw v5

    :cond_4
    :goto_2
    invoke-virtual {v0}, Lln/f;->f()Z

    move-result v1

    if-eqz v1, :cond_22

    iget v1, p0, Lln/j;->j:I

    add-int/2addr v1, v4

    iput v1, p0, Lln/j;->j:I

    invoke-virtual {p0}, Lln/j;->q()Ljava/lang/String;

    move-result-object v1

    iget-byte v7, v0, Lln/f;->b:B

    if-ne v7, v9, :cond_13

    invoke-virtual {v0}, Lln/f;->g()V

    invoke-interface {p1, v1}, Lhn/g;->d(Ljava/lang/String;)I

    move-result v7

    const/4 v9, -0x3

    iget-object v10, p0, Lln/j;->k:Lln/c;

    if-eq v7, v9, :cond_a

    iget-boolean v11, v10, Lln/c;->g:Z

    if-eqz v11, :cond_9

    invoke-interface {p1, v7}, Lhn/g;->h(I)Lhn/g;

    move-result-object v11

    iget-byte v12, v0, Lln/f;->b:B

    const/16 v13, 0xa

    if-ne v12, v13, :cond_5

    invoke-interface {v11}, Lhn/g;->c()Z

    move-result v12

    if-nez v12, :cond_5

    goto :goto_4

    :cond_5
    invoke-interface {v11}, Lhn/g;->e()Lhn/k;

    move-result-object v12

    sget-object v13, Lhn/j;->a:Lhn/j;

    invoke-static {v12, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8

    iget-byte v12, v0, Lln/f;->b:B

    if-eq v12, v4, :cond_7

    iget-boolean v13, v10, Lln/c;->c:Z

    if-eqz v13, :cond_6

    if-eqz v12, :cond_7

    :cond_6
    move-object v12, v5

    goto :goto_3

    :cond_7
    invoke-virtual {v0, v2}, Lln/f;->i(Z)Ljava/lang/String;

    move-result-object v12

    :goto_3
    if-eqz v12, :cond_8

    invoke-interface {v11, v12}, Lhn/g;->d(Ljava/lang/String;)I

    move-result v11

    if-ne v11, v9, :cond_8

    :goto_4
    move v9, v4

    goto :goto_5

    :cond_8
    move v9, v2

    :goto_5
    if-eqz v9, :cond_9

    move v7, v2

    goto :goto_6

    :cond_9
    move v2, v7

    goto/16 :goto_f

    :cond_a
    move v7, v4

    :goto_6
    if-eqz v7, :cond_c

    iget-boolean v7, v10, Lln/c;->b:Z

    if-eqz v7, :cond_b

    goto :goto_7

    :cond_b
    const-string p0, "Encountered an unknown key \'"

    const-string p1, "\'.\nUse \'ignoreUnknownKeys = true\' in \'Json {}\' builder to ignore unknown keys."

    invoke-static {p0, v1, p1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iget p1, v0, Lln/f;->a:I

    invoke-virtual {v0, p1, p0}, Lln/f;->c(ILjava/lang/String;)V

    throw v5

    :cond_c
    :goto_7
    iget-byte v1, v0, Lln/f;->b:B

    const/16 v7, 0x8

    const/4 v9, 0x6

    if-eq v1, v9, :cond_d

    if-eq v1, v7, :cond_d

    invoke-virtual {v0}, Lln/f;->g()V

    goto :goto_9

    :cond_d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :cond_e
    iget-byte v10, v0, Lln/f;->b:B

    iget-object v11, v0, Lln/f;->g:Ljava/lang/String;

    packed-switch v10, :pswitch_data_0

    goto :goto_8

    :pswitch_0
    invoke-static {v1}, Lnm/m;->N0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->byteValue()B

    move-result v10

    if-ne v10, v7, :cond_f

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v10

    add-int/2addr v10, v3

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_8

    :cond_f
    iget p0, v0, Lln/f;->a:I

    const-string p1, "found ] instead of }"

    invoke-static {p1, p0, v11}, Lt5/f;->f(Ljava/lang/String;ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :pswitch_1
    invoke-static {v1}, Lnm/m;->N0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->byteValue()B

    move-result v10

    if-ne v10, v9, :cond_10

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v10

    add-int/2addr v10, v3

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_8

    :cond_10
    iget p0, v0, Lln/f;->a:I

    const-string p1, "found } instead of ]"

    invoke-static {p1, p0, v11}, Lt5/f;->f(Ljava/lang/String;ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0

    :pswitch_2
    invoke-static {v10}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_8
    invoke-virtual {v0}, Lln/f;->g()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    xor-int/2addr v10, v4

    if-nez v10, :cond_e

    :goto_9
    iget-byte v1, v0, Lln/f;->b:B

    if-ne v1, v6, :cond_12

    invoke-virtual {v0}, Lln/f;->g()V

    invoke-virtual {v0}, Lln/f;->f()Z

    move-result v1

    iget v7, v0, Lln/f;->a:I

    if-eqz v1, :cond_11

    goto :goto_a

    :cond_11
    invoke-virtual {v0, v7, v8}, Lln/f;->c(ILjava/lang/String;)V

    throw v5

    :cond_12
    :goto_a
    const/4 v9, 0x5

    goto/16 :goto_2

    :cond_13
    iget p0, v0, Lln/f;->c:I

    const-string p1, "Expected \':\'"

    invoke-virtual {v0, p0, p1}, Lln/f;->c(ILjava/lang/String;)V

    throw v5

    :cond_14
    iget p1, p0, Lln/j;->j:I

    add-int/2addr p1, v4

    iput p1, p0, Lln/j;->j:I

    if-eqz p1, :cond_25

    if-eq p1, v4, :cond_15

    goto/16 :goto_e

    :cond_15
    move v2, v4

    goto/16 :goto_f

    :cond_16
    if-eq v1, v6, :cond_18

    iget p1, p0, Lln/j;->j:I

    rem-int/2addr p1, v10

    if-ne p1, v4, :cond_18

    iget-byte p1, v0, Lln/f;->b:B

    const/4 v7, 0x7

    if-ne p1, v7, :cond_17

    goto :goto_b

    :cond_17
    iget p0, v0, Lln/f;->c:I

    const-string p1, "Expected end of the object or comma"

    invoke-virtual {v0, p0, p1}, Lln/f;->c(ILjava/lang/String;)V

    throw v5

    :cond_18
    :goto_b
    iget p1, p0, Lln/j;->j:I

    rem-int/2addr p1, v10

    if-nez p1, :cond_1a

    iget-byte p1, v0, Lln/f;->b:B

    const/4 v7, 0x5

    if-ne p1, v7, :cond_19

    invoke-virtual {v0}, Lln/f;->g()V

    goto :goto_c

    :cond_19
    iget p0, v0, Lln/f;->c:I

    const-string p1, "Expected \':\' after the key"

    invoke-virtual {v0, p0, p1}, Lln/f;->c(ILjava/lang/String;)V

    throw v5

    :cond_1a
    :goto_c
    invoke-virtual {v0}, Lln/f;->f()Z

    move-result p1

    if-nez p1, :cond_1d

    if-eq v1, v6, :cond_1b

    move v2, v4

    :cond_1b
    iget p0, v0, Lln/f;->a:I

    if-eqz v2, :cond_1c

    goto :goto_e

    :cond_1c
    invoke-virtual {v0, p0, v8}, Lln/f;->c(ILjava/lang/String;)V

    throw v5

    :cond_1d
    iget p1, p0, Lln/j;->j:I

    add-int/lit8 v2, p1, 0x1

    iput v2, p0, Lln/j;->j:I

    goto :goto_f

    :cond_1e
    if-eq v1, v6, :cond_20

    iget p1, p0, Lln/j;->j:I

    if-eq p1, v3, :cond_20

    iget-byte p1, v0, Lln/f;->b:B

    const/16 v7, 0x9

    if-ne p1, v7, :cond_1f

    goto :goto_d

    :cond_1f
    iget p0, v0, Lln/f;->c:I

    const-string p1, "Expected end of the array or comma"

    invoke-virtual {v0, p0, p1}, Lln/f;->c(ILjava/lang/String;)V

    throw v5

    :cond_20
    :goto_d
    invoke-virtual {v0}, Lln/f;->f()Z

    move-result p1

    if-nez p1, :cond_24

    if-eq v1, v6, :cond_21

    move v2, v4

    :cond_21
    iget p0, v0, Lln/f;->a:I

    if-eqz v2, :cond_23

    :cond_22
    :goto_e
    move v2, v3

    goto :goto_f

    :cond_23
    invoke-virtual {v0, p0, v8}, Lln/f;->c(ILjava/lang/String;)V

    throw v5

    :cond_24
    iget p1, p0, Lln/j;->j:I

    add-int/lit8 v2, p1, 0x1

    iput v2, p0, Lln/j;->j:I

    :cond_25
    :goto_f
    return v2

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method public final b()Z
    .locals 4

    iget-object v0, p0, Lln/j;->k:Lln/c;

    iget-boolean v0, v0, Lln/c;->c:Z

    const/4 v1, 0x0

    iget-object p0, p0, Lln/j;->n:Lln/f;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lln/f;->h()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-byte v0, p0, Lln/f;->b:B

    if-nez v0, :cond_2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lln/f;->i(Z)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lln/o;->b(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to parse type \'boolean\' for input \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x27

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lln/f;->d(Lln/f;Ljava/lang/String;)V

    throw v1

    :cond_2
    const-string v0, "Expected start of the unquoted boolean literal.\nUse \'isLenient = true\' in \'Json {}` builder to accept non-compliant JSON."

    iget v2, p0, Lln/f;->c:I

    invoke-virtual {p0, v2, v0}, Lln/f;->c(ILjava/lang/String;)V

    throw v1
.end method

.method public final c()C
    .locals 3

    iget-object p0, p0, Lln/j;->n:Lln/f;

    invoke-virtual {p0}, Lln/f;->h()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Ldn/o;->P0(Ljava/lang/String;)C

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to parse type \'char\' for input \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x27

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lln/f;->a:I

    invoke-virtual {p0, v1, v0}, Lln/f;->c(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final f(Lhn/g;)V
    .locals 2

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lln/j;->m:Lln/p;

    iget-char v0, p1, Lln/p;->j:C

    if-eqz v0, :cond_1

    iget-object p0, p0, Lln/j;->n:Lln/f;

    iget-byte v0, p0, Lln/f;->b:B

    iget-byte v1, p1, Lln/p;->h:B

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lln/f;->g()V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expected \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-char p1, p1, Lln/p;->j:C

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p1, 0x27

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget v0, p0, Lln/f;->c:I

    invoke-virtual {p0, v0, p1}, Lln/f;->c(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final i(Lhn/g;)Lin/a;
    .locals 5

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lln/j;->l:Lkn/b;

    invoke-static {v0, p1}, Lt5/f;->E(Lkn/b;Lhn/g;)Lln/p;

    move-result-object v1

    iget-char v2, v1, Lln/p;->i:C

    iget-object v3, p0, Lln/j;->n:Lln/f;

    if-eqz v2, :cond_1

    iget-byte v2, v3, Lln/f;->b:B

    iget-byte v4, v1, Lln/p;->e:B

    if-ne v2, v4, :cond_0

    invoke-virtual {v3}, Lln/f;->g()V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Expected \'"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-char v0, v1, Lln/p;->i:C

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v0, ", kind: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lhn/g;->e()Lhn/k;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p1, 0x27

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iget p1, v3, Lln/f;->c:I

    invoke-virtual {v3, p1, p0}, Lln/f;->c(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3

    const/4 v2, 0x3

    if-eq p1, v2, :cond_3

    iget-object p1, p0, Lln/j;->m:Lln/p;

    if-ne p1, v1, :cond_2

    goto :goto_1

    :cond_2
    new-instance p0, Lln/j;

    invoke-direct {p0, v0, v1, v3}, Lln/j;-><init>(Lkn/b;Lln/p;Lln/f;)V

    goto :goto_1

    :cond_3
    new-instance p0, Lln/j;

    invoke-direct {p0, v0, v1, v3}, Lln/j;-><init>(Lkn/b;Lln/p;Lln/f;)V

    :goto_1
    return-object p0
.end method

.method public final j()Lkn/j;
    .locals 2

    new-instance v0, Lf/w0;

    iget-object v1, p0, Lln/j;->l:Lkn/b;

    iget-object v1, v1, Lkn/b;->a:Lln/c;

    iget-object p0, p0, Lln/j;->n:Lln/f;

    invoke-direct {v0, v1, p0}, Lf/w0;-><init>(Lln/c;Lln/f;)V

    invoke-virtual {v0}, Lf/w0;->a()Lkn/j;

    move-result-object p0

    return-object p0
.end method

.method public final k()I
    .locals 3

    iget-object p0, p0, Lln/j;->n:Lln/f;

    invoke-virtual {p0}, Lln/f;->h()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to parse type \'int\' for input \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x27

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lln/f;->a:I

    invoke-virtual {p0, v1, v0}, Lln/f;->c(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final l()Lmn/a;
    .locals 0

    iget-object p0, p0, Lln/j;->i:Lmn/a;

    return-object p0
.end method

.method public final m(Lhn/g;)I
    .locals 1

    const-string v0, "enumDescriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lln/j;->q()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lt5/f;->m(Ljava/lang/String;Lhn/g;)I

    move-result p0

    return p0
.end method

.method public final o()V
    .locals 2

    iget-object p0, p0, Lln/j;->n:Lln/f;

    iget-byte v0, p0, Lln/f;->b:B

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lln/f;->g()V

    return-void

    :cond_0
    iget v0, p0, Lln/f;->c:I

    const-string v1, "Expected \'null\' literal"

    invoke-virtual {p0, v0, v1}, Lln/f;->c(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final q()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lln/j;->k:Lln/c;

    iget-boolean v0, v0, Lln/c;->c:Z

    iget-object p0, p0, Lln/j;->n:Lln/f;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lln/f;->h()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lln/f;->j()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public final r()J
    .locals 3

    iget-object p0, p0, Lln/j;->n:Lln/f;

    invoke-virtual {p0}, Lln/f;->h()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to parse type \'long\' for input \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x27

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lln/f;->a:I

    invoke-virtual {p0, v1, v0}, Lln/f;->c(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final s()Z
    .locals 1

    iget-object p0, p0, Lln/j;->n:Lln/f;

    iget-byte p0, p0, Lln/f;->b:B

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final t()V
    .locals 0

    return-void
.end method

.method public final w()Lkn/b;
    .locals 0

    iget-object p0, p0, Lln/j;->l:Lkn/b;

    return-object p0
.end method

.method public final x()B
    .locals 3

    iget-object p0, p0, Lln/j;->n:Lln/f;

    invoke-virtual {p0}, Lln/f;->h()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to parse type \'byte\' for input \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x27

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lln/f;->a:I

    invoke-virtual {p0, v1, v0}, Lln/f;->c(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
