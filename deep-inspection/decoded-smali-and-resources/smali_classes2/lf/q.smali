.class public final Llf/q;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Llf/r;


# direct methods
.method public synthetic constructor <init>(Llf/r;I)V
    .locals 0

    iput p2, p0, Llf/q;->e:I

    iput-object p1, p0, Llf/q;->h:Llf/r;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Float;
    .locals 6

    iget v0, p0, Llf/q;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    iget-object p0, p0, Llf/q;->h:Llf/r;

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_2

    .line 57
    :sswitch_0
    invoke-virtual {p0}, Llf/r;->K()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    if-nez v3, :cond_1

    move-object v2, p0

    :cond_1
    if-eqz v2, :cond_2

    .line 58
    invoke-virtual {p0}, Llf/r;->I()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Llf/r;->k()F

    move-result v1

    div-float v1, v0, v1

    sub-float/2addr v1, v0

    int-to-float v0, v5

    div-float/2addr v1, v0

    .line 59
    invoke-virtual {p0}, Llf/r;->K()I

    move-result v0

    .line 60
    iget-object v2, p0, Llf/r;->L:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    add-int/2addr v2, v0

    .line 61
    invoke-virtual {p0}, Llf/r;->g()I

    move-result p0

    sub-int/2addr v2, p0

    int-to-float p0, v2

    sub-float v1, p0, v1

    .line 62
    :cond_2
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 63
    :sswitch_1
    invoke-virtual {p0}, Llf/r;->J()I

    move-result v0

    int-to-float v0, v0

    .line 64
    iget-object v1, p0, Llf/r;->L:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    int-to-float v1, v1

    .line 65
    invoke-virtual {p0}, Llf/r;->k()F

    move-result p0

    mul-float/2addr p0, v1

    add-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 66
    :sswitch_2
    invoke-virtual {p0}, Llf/r;->q()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Llf/r;->t()F

    move-result v1

    div-float v1, v0, v1

    sub-float/2addr v1, v0

    int-to-float v0, v5

    div-float/2addr v1, v0

    .line 67
    invoke-virtual {p0}, Llf/r;->y()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->u()I

    move-result v2

    add-int/2addr v2, v0

    .line 68
    invoke-virtual {p0}, Llf/r;->i()I

    move-result p0

    sub-int/2addr v2, p0

    int-to-float p0, v2

    sub-float/2addr p0, v1

    .line 69
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 70
    :sswitch_3
    invoke-virtual {p0}, Llf/r;->x()I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    move v3, v4

    :goto_1
    if-nez v3, :cond_4

    move-object v2, p0

    :cond_4
    if-eqz v2, :cond_5

    .line 71
    invoke-virtual {p0}, Llf/r;->r()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Llf/r;->t()F

    move-result v1

    div-float v1, v0, v1

    sub-float/2addr v1, v0

    int-to-float v0, v5

    div-float/2addr v1, v0

    .line 72
    invoke-virtual {p0}, Llf/r;->x()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->s()I

    move-result v2

    add-int/2addr v2, v0

    .line 73
    invoke-virtual {p0}, Llf/r;->g()I

    move-result p0

    sub-int/2addr v2, p0

    int-to-float p0, v2

    sub-float v1, p0, v1

    .line 74
    :cond_5
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 75
    :goto_2
    invoke-virtual {p0}, Llf/r;->H()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Llf/r;->k()F

    move-result v1

    div-float v1, v0, v1

    sub-float/2addr v1, v0

    int-to-float v0, v5

    div-float/2addr v1, v0

    .line 76
    invoke-virtual {p0}, Llf/r;->L()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->u()I

    move-result v2

    add-int/2addr v2, v0

    .line 77
    invoke-virtual {p0}, Llf/r;->i()I

    move-result p0

    sub-int/2addr v2, p0

    int-to-float p0, v2

    sub-float/2addr p0, v1

    .line 78
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x1 -> :sswitch_2
        0xf -> :sswitch_1
        0x12 -> :sswitch_0
    .end sparse-switch
.end method

.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Llf/q;->e:I

    iget-object p0, p0, Llf/q;->h:Llf/r;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 30
    :pswitch_1
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f09031a

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 31
    :pswitch_2
    invoke-virtual {p0}, Llf/r;->Q()I

    move-result v0

    const v1, 0x7f0901fe

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 32
    :pswitch_3
    invoke-virtual {p0}, Llf/r;->M()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->n()I

    move-result v1

    invoke-virtual {p0}, Llf/r;->G()I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    add-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 33
    :pswitch_4
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f0902a2

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 34
    :pswitch_5
    invoke-virtual {p0}, Llf/r;->Q()I

    move-result v0

    const v1, 0x7f0901f9

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 35
    :pswitch_6
    invoke-virtual {p0}, Llf/r;->H()I

    move-result v0

    int-to-float v0, v0

    .line 36
    invoke-virtual {p0}, Llf/r;->k()F

    move-result v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    .line 37
    invoke-virtual {p0}, Llf/r;->R()Landroid/graphics/Point;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 38
    :pswitch_7
    invoke-virtual {p0}, Llf/r;->I()I

    move-result v0

    int-to-float v0, v0

    .line 39
    invoke-virtual {p0}, Llf/r;->k()F

    move-result v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    .line 40
    invoke-virtual {p0}, Llf/r;->R()Landroid/graphics/Point;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 41
    :pswitch_8
    invoke-virtual {p0}, Llf/r;->Q()I

    move-result v0

    const v1, 0x7f09028e

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 42
    :pswitch_9
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f090294

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 43
    :pswitch_a
    invoke-virtual {p0}, Llf/r;->Q()I

    move-result v0

    const v1, 0x7f090242

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 44
    :pswitch_b
    invoke-virtual {p0}, Llf/r;->A()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->C()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v0

    .line 45
    invoke-virtual {p0}, Llf/r;->B()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->E()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    add-int/2addr p0, v0

    sub-int/2addr v1, p0

    .line 46
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 47
    :pswitch_c
    invoke-virtual {p0}, Llf/r;->A()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->C()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v0

    .line 48
    invoke-virtual {p0}, Llf/r;->z()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->D()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    add-int/2addr p0, v0

    sub-int/2addr v1, p0

    .line 49
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 50
    :pswitch_d
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f0901e2

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 51
    :pswitch_e
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f0901e6

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 52
    :pswitch_f
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f0901bd

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 53
    :pswitch_10
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f0900f4

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 54
    :pswitch_11
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f0901d3

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 55
    :pswitch_12
    invoke-virtual {p0}, Llf/r;->A()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->T()I

    move-result p0

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 56
    :goto_0
    invoke-virtual {p0}, Llf/r;->g()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->n()I

    move-result v1

    invoke-virtual {p0}, Llf/r;->G()I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    add-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, Llf/q;->e:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 2
    :pswitch_1
    new-instance v0, Landroid/graphics/Point;

    .line 3
    iget-object p0, p0, Llf/q;->h:Llf/r;

    invoke-virtual {p0}, Llf/r;->Q()I

    move-result v1

    invoke-virtual {p0}, Llf/r;->g()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Llf/r;->h()I

    move-result v2

    sub-int/2addr v1, v2

    .line 4
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v2

    invoke-virtual {p0}, Llf/r;->f()I

    move-result v3

    sub-int/2addr v2, v3

    .line 5
    invoke-virtual {p0}, Llf/r;->A()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Llf/r;->i()I

    move-result p0

    sub-int/2addr v2, p0

    .line 6
    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    return-object v0

    .line 7
    :pswitch_2
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 8
    :pswitch_3
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 9
    :pswitch_4
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 10
    :pswitch_5
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 11
    :pswitch_6
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 12
    :pswitch_7
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 13
    :pswitch_8
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 14
    :pswitch_9
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 15
    :pswitch_a
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 16
    :pswitch_b
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_c
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 18
    :pswitch_d
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 19
    :pswitch_e
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 20
    :pswitch_f
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 21
    :pswitch_10
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 22
    :pswitch_11
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 23
    :pswitch_12
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 24
    :pswitch_13
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 25
    :pswitch_14
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 26
    :pswitch_15
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 27
    :pswitch_16
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 28
    :pswitch_17
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 29
    :goto_0
    invoke-virtual {p0}, Llf/q;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
