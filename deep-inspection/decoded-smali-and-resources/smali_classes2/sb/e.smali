.class public final Lsb/e;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lsb/f;


# direct methods
.method public synthetic constructor <init>(Lsb/f;I)V
    .locals 0

    iput p2, p0, Lsb/e;->e:I

    iput-object p1, p0, Lsb/e;->h:Lsb/f;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/graphics/drawable/Drawable;
    .locals 2

    iget v0, p0, Lsb/e;->e:I

    iget-object p0, p0, Lsb/e;->h:Lsb/f;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 20
    :pswitch_1
    invoke-virtual {p0}, Lsb/f;->e()I

    move-result v0

    const v1, 0x7f080184

    invoke-static {p0, v1, v0}, Lsb/f;->a(Lsb/f;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 21
    :pswitch_2
    invoke-virtual {p0}, Lsb/f;->e()I

    move-result v0

    const v1, 0x7f080183

    invoke-static {p0, v1, v0}, Lsb/f;->a(Lsb/f;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 22
    :pswitch_3
    invoke-virtual {p0}, Lsb/f;->e()I

    move-result v0

    const v1, 0x7f080182

    invoke-static {p0, v1, v0}, Lsb/f;->a(Lsb/f;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 23
    :goto_0
    invoke-virtual {p0}, Lsb/f;->e()I

    move-result v0

    const v1, 0x7f080185

    invoke-static {p0, v1, v0}, Lsb/f;->a(Lsb/f;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lsb/e;->e:I

    iget-object p0, p0, Lsb/e;->h:Lsb/f;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 1
    :pswitch_1
    invoke-virtual {p0}, Lsb/f;->j()I

    move-result v0

    invoke-virtual {p0}, Lsb/f;->g()I

    move-result v1

    sub-int/2addr v0, v1

    .line 2
    invoke-virtual {p0}, Lsb/f;->e()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lsb/f;->f()I

    move-result p0

    sub-int/2addr v0, p0

    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 4
    :pswitch_2
    invoke-virtual {p0}, Lsb/f;->k()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 5
    :pswitch_3
    invoke-virtual {p0}, Lsb/f;->k()I

    move-result v0

    .line 6
    iget-object p0, p0, Lsb/f;->e:Lmm/j;

    .line 7
    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    add-int/2addr p0, v0

    .line 8
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 9
    :pswitch_4
    iget-object p0, p0, Lsb/f;->b:Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 10
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 11
    :pswitch_5
    invoke-virtual {p0}, Lsb/f;->c()I

    move-result v0

    invoke-virtual {p0}, Lsb/f;->l()I

    move-result p0

    sub-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 12
    :pswitch_6
    iget-object v0, p0, Lsb/f;->b:Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 13
    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->left:I

    .line 14
    iget-object p0, p0, Lsb/f;->b:Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 15
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 16
    :goto_0
    iget-object v0, p0, Lsb/f;->b:Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 17
    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->right:I

    .line 18
    iget-object p0, p0, Lsb/f;->b:Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 19
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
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

    iget v0, p0, Lsb/e;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 24
    :pswitch_0
    invoke-virtual {p0}, Lsb/e;->invoke()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 25
    :pswitch_1
    invoke-virtual {p0}, Lsb/e;->invoke()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 26
    :pswitch_2
    invoke-virtual {p0}, Lsb/e;->invoke()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 27
    :pswitch_3
    invoke-virtual {p0}, Lsb/e;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 28
    :pswitch_4
    invoke-virtual {p0}, Lsb/e;->invoke()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 29
    :pswitch_5
    invoke-virtual {p0}, Lsb/e;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 30
    :pswitch_6
    invoke-virtual {p0}, Lsb/e;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 31
    :pswitch_7
    invoke-virtual {p0}, Lsb/e;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 32
    :pswitch_8
    invoke-virtual {p0}, Lsb/e;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 33
    :pswitch_9
    invoke-virtual {p0}, Lsb/e;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 34
    :goto_0
    invoke-virtual {p0}, Lsb/e;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
