.class public final Llf/m;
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

    iput p2, p0, Llf/m;->e:I

    iput-object p1, p0, Llf/m;->h:Llf/r;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Float;
    .locals 2

    iget v0, p0, Llf/m;->e:I

    iget-object p0, p0, Llf/m;->h:Llf/r;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x1

    int-to-float v0, v0

    .line 75
    invoke-virtual {p0}, Llf/r;->t()F

    move-result p0

    div-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 76
    :goto_0
    invoke-virtual {p0}, Llf/r;->w()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Llf/r;->s()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Llf/r;->t()F

    move-result p0

    mul-float/2addr p0, v1

    add-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x11
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Llf/m;->e:I

    const v1, 0x7f0703df

    iget-object p0, p0, Llf/m;->h:Llf/r;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 31
    :pswitch_1
    invoke-virtual {p0}, Llf/r;->Q()I

    move-result v0

    const v1, 0x7f0901f6

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 32
    :pswitch_2
    invoke-virtual {p0}, Llf/r;->q()I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result v0

    invoke-virtual {p0}, Llf/r;->R()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    sub-int/2addr v0, v1

    .line 33
    invoke-virtual {p0}, Llf/r;->d()I

    move-result p0

    add-int/2addr p0, v0

    .line 34
    div-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 35
    :pswitch_3
    invoke-virtual {p0}, Llf/r;->r()I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result v0

    invoke-virtual {p0}, Llf/r;->R()Landroid/graphics/Point;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Point;->x:I

    sub-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 36
    :pswitch_4
    invoke-virtual {p0}, Llf/r;->Q()I

    move-result v0

    const v1, 0x7f0901c1

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 37
    :pswitch_5
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f0901c6

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 38
    :pswitch_6
    invoke-virtual {p0, v1}, Llf/r;->O(I)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result v0

    int-to-float v0, v0

    .line 39
    sget-object v1, Lcom/honeyspace/ui/common/FontScaleMapper;->INSTANCE:Lcom/honeyspace/ui/common/FontScaleMapper;

    .line 40
    iget-object p0, p0, Llf/r;->a:Landroid/content/Context;

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/FontScaleMapper;->getScaleValueForZoom(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p0, v0

    float-to-int p0, p0

    .line 41
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_7
    const v0, 0x7f07098a

    .line 42
    invoke-virtual {p0, v0}, Llf/r;->O(I)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_8
    const v0, 0x7f070988

    .line 43
    invoke-virtual {p0, v0}, Llf/r;->O(I)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_9
    const v0, 0x7f0703e6

    .line 44
    invoke-virtual {p0, v0}, Llf/r;->O(I)I

    move-result v0

    int-to-float v0, v0

    .line 45
    sget-object v1, Lcom/honeyspace/ui/common/FontScaleMapper;->INSTANCE:Lcom/honeyspace/ui/common/FontScaleMapper;

    iget-object p0, p0, Llf/r;->a:Landroid/content/Context;

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/FontScaleMapper;->getScaleValue(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p0, v0

    float-to-int p0, p0

    .line 46
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 47
    :pswitch_a
    invoke-virtual {p0}, Llf/r;->Q()I

    move-result v0

    const v1, 0x7f09015a

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 48
    :pswitch_b
    invoke-virtual {p0, v1}, Llf/r;->O(I)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result v0

    int-to-float v0, v0

    .line 49
    sget-object v1, Lcom/honeyspace/ui/common/FontScaleMapper;->INSTANCE:Lcom/honeyspace/ui/common/FontScaleMapper;

    .line 50
    iget-object p0, p0, Llf/r;->a:Landroid/content/Context;

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/FontScaleMapper;->getScaleValueForZoom(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p0, v0

    float-to-int p0, p0

    .line 51
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_c
    const v0, 0x7f0703dd

    .line 52
    invoke-virtual {p0, v0}, Llf/r;->O(I)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result v0

    int-to-float v0, v0

    .line 53
    sget-object v1, Lcom/honeyspace/ui/common/FontScaleMapper;->INSTANCE:Lcom/honeyspace/ui/common/FontScaleMapper;

    .line 54
    iget-object p0, p0, Llf/r;->a:Landroid/content/Context;

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/FontScaleMapper;->getScaleValueForZoom(Landroid/content/Context;)F

    move-result p0

    mul-float/2addr p0, v0

    float-to-int p0, p0

    .line 55
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_d
    const v0, 0x7f0703db

    .line 56
    invoke-virtual {p0, v0}, Llf/r;->O(I)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_e
    const v0, 0x7f0703da

    .line 57
    invoke-virtual {p0, v0}, Llf/r;->O(I)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 58
    :pswitch_f
    invoke-virtual {p0}, Llf/r;->n()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->G()I

    move-result p0

    sub-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 59
    :pswitch_10
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f09003a

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 60
    :pswitch_11
    invoke-virtual {p0}, Llf/r;->Q()I

    move-result v0

    const v1, 0x7f090032

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 61
    :pswitch_12
    invoke-virtual {p0}, Llf/r;->g()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 62
    :pswitch_13
    invoke-virtual {p0}, Llf/r;->C()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 63
    :pswitch_14
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->i()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Llf/r;->f()I

    move-result p0

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 64
    :pswitch_15
    invoke-virtual {p0}, Llf/r;->r()I

    move-result v0

    const v1, 0x7f09007d

    .line 65
    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result v0

    .line 66
    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result v0

    invoke-virtual {p0}, Llf/r;->s()I

    move-result p0

    sub-int/2addr v0, p0

    .line 67
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 68
    :pswitch_16
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f090079

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 69
    :pswitch_17
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f0901ca

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result v0

    invoke-virtual {p0, v0}, Llf/r;->v(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 70
    :pswitch_18
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f090071

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 71
    :pswitch_19
    invoke-virtual {p0}, Llf/r;->a()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 72
    :pswitch_1a
    invoke-virtual {p0}, Llf/r;->y()I

    move-result v0

    invoke-virtual {p0}, Llf/r;->a()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Llf/r;->c()I

    move-result p0

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 73
    :pswitch_1b
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f090075

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 74
    :goto_0
    invoke-virtual {p0}, Llf/r;->j()I

    move-result v0

    const v1, 0x7f0901cf

    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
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
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Llf/m;->e:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 3
    :pswitch_2
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 4
    :pswitch_3
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 5
    :pswitch_4
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 6
    :pswitch_5
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 7
    :pswitch_6
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 8
    :pswitch_7
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 9
    :pswitch_8
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 10
    :pswitch_9
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 11
    :pswitch_a
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 12
    :pswitch_b
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 13
    :pswitch_c
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 14
    :pswitch_d
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 15
    :pswitch_e
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 16
    :pswitch_f
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_10
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 18
    :pswitch_11
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 19
    :pswitch_12
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 20
    :pswitch_13
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 21
    :pswitch_14
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 22
    :pswitch_15
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 23
    :pswitch_16
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 24
    :pswitch_17
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 25
    :pswitch_18
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 26
    :pswitch_19
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 27
    :pswitch_1a
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 28
    :pswitch_1b
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 29
    :pswitch_1c
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 30
    :goto_0
    invoke-virtual {p0}, Llf/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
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
