.class public final Lha/m;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lha/n;


# direct methods
.method public synthetic constructor <init>(Lha/n;I)V
    .locals 0

    iput p2, p0, Lha/m;->e:I

    iput-object p1, p0, Lha/m;->h:Lha/n;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Float;
    .locals 3

    iget v0, p0, Lha/m;->e:I

    const/high16 v1, 0x40000000    # 2.0f

    iget-object p0, p0, Lha/m;->h:Lha/n;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 39
    :pswitch_1
    invoke-virtual {p0}, Lha/n;->n()I

    move-result v0

    .line 40
    iget-object v2, p0, Lha/n;->d:Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 41
    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Insets;->top:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    .line 42
    invoke-virtual {p0}, Lha/n;->k()I

    move-result v2

    invoke-virtual {p0, v2}, Lha/n;->q(I)I

    move-result v2

    invoke-virtual {p0}, Lha/n;->k()I

    move-result p0

    sub-int/2addr v2, p0

    int-to-float p0, v2

    div-float/2addr p0, v1

    sub-float/2addr v0, p0

    .line 43
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 44
    :pswitch_2
    invoke-virtual {p0}, Lha/n;->B()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 45
    invoke-virtual {p0}, Lha/n;->r()F

    move-result v1

    invoke-virtual {p0}, Lha/n;->s()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    add-float/2addr v1, v2

    .line 46
    iget-object p0, p0, Lha/n;->d:Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 47
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    int-to-float p0, p0

    add-float/2addr v1, p0

    int-to-float p0, v0

    sub-float/2addr p0, v1

    .line 48
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 49
    :goto_0
    invoke-virtual {p0}, Lha/n;->g()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lha/n;->g()I

    move-result v2

    int-to-float v2, v2

    .line 50
    iget p0, p0, Lha/n;->m:F

    mul-float/2addr v2, p0

    sub-float/2addr v0, v2

    div-float/2addr v0, v1

    .line 51
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lha/m;->e:I

    iget-object p0, p0, Lha/m;->h:Lha/n;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_1

    .line 1
    :pswitch_1
    invoke-virtual {p0}, Lha/n;->C()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 2
    :pswitch_2
    iget-object p0, p0, Lha/n;->d:Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 3
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->right:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 4
    :pswitch_3
    invoke-virtual {p0}, Lha/n;->D()I

    move-result v0

    invoke-virtual {p0}, Lha/n;->i()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 5
    iget-boolean v1, p0, Lha/n;->g:Z

    if-eqz v1, :cond_0

    .line 6
    invoke-virtual {p0}, Lha/n;->A()I

    move-result v1

    .line 7
    invoke-virtual {p0}, Lha/n;->D()I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    add-int/2addr v0, p0

    .line 8
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 9
    :pswitch_4
    iget-object p0, p0, Lha/n;->d:Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 10
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->left:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 11
    :pswitch_5
    invoke-virtual {p0}, Lha/n;->m()I

    move-result v0

    int-to-float v0, v0

    .line 12
    iget-object v1, p0, Lha/n;->v:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    int-to-float v1, v1

    .line 13
    invoke-virtual {p0}, Lha/n;->u()F

    move-result p0

    mul-float/2addr p0, v1

    add-float/2addr p0, v0

    float-to-int p0, p0

    .line 14
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 15
    :pswitch_6
    iget v0, p0, Lha/n;->c:I

    const v1, 0x7f090280

    .line 16
    invoke-virtual {p0, v1, v0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_7
    invoke-virtual {p0}, Lha/n;->k()I

    move-result v0

    invoke-virtual {p0, v0}, Lha/n;->q(I)I

    move-result v0

    invoke-virtual {p0}, Lha/n;->e()I

    move-result p0

    sub-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 18
    :pswitch_8
    invoke-virtual {p0}, Lha/n;->l()I

    move-result v0

    invoke-virtual {p0, v0}, Lha/n;->q(I)I

    move-result v0

    invoke-virtual {p0}, Lha/n;->f()I

    move-result p0

    sub-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 19
    :pswitch_9
    iget v0, p0, Lha/n;->b:I

    const v1, 0x7f09028e

    .line 20
    invoke-virtual {p0, v1, v0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 21
    :pswitch_a
    iget v0, p0, Lha/n;->c:I

    const v1, 0x7f090294

    .line 22
    invoke-virtual {p0, v1, v0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 23
    :goto_1
    iget-boolean v0, p0, Lha/n;->f:Z

    if-eqz v0, :cond_1

    .line 24
    invoke-virtual {p0}, Lha/n;->D()I

    move-result v0

    invoke-virtual {p0}, Lha/n;->A()I

    move-result p0

    goto :goto_2

    :cond_1
    invoke-virtual {p0}, Lha/n;->A()I

    move-result v0

    invoke-virtual {p0}, Lha/n;->D()I

    move-result p0

    :goto_2
    sub-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lha/m;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 25
    :pswitch_0
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 26
    :pswitch_1
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 27
    :pswitch_2
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 28
    :pswitch_3
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 29
    :pswitch_4
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 30
    :pswitch_5
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 31
    :pswitch_6
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 32
    :pswitch_7
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 33
    :pswitch_8
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 34
    :pswitch_9
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 35
    :pswitch_a
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 36
    :pswitch_b
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 37
    :pswitch_c
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 38
    :goto_0
    invoke-virtual {p0}, Lha/m;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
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
