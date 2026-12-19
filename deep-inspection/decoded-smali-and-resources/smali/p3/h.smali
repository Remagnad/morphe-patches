.class public final Lp3/h;
.super Landroid/view/animation/Animation;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lp3/n;


# direct methods
.method public synthetic constructor <init>(Lp3/n;I)V
    .locals 0

    iput p2, p0, Lp3/h;->e:I

    iput-object p1, p0, Lp3/h;->h:Lp3/n;

    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 3

    iget p2, p0, Lp3/h;->e:I

    iget-object p0, p0, Lp3/h;->h:Lp3/n;

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p2, p0, Lp3/n;->F:I

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    iget v0, p0, Lp3/n;->G:I

    sub-int/2addr v0, p2

    add-int/lit8 v0, v0, 0x0

    int-to-float p2, v0

    mul-float/2addr p2, p1

    float-to-int p1, p2

    add-int/lit8 p1, p1, 0x0

    iget-object p2, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lp3/n;->setTargetOffsetTopAndBottom(I)V

    return-void

    :pswitch_1
    iget p2, p0, Lp3/n;->D:F

    neg-float v0, p2

    mul-float/2addr v0, p1

    add-float/2addr v0, p2

    const p2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, p2

    const p2, 0x3e4ccccd    # 0.2f

    add-float/2addr v0, p2

    iget-object p2, p0, Lp3/n;->B:Lp3/a;

    iget v1, p0, Lp3/n;->E:F

    neg-float v2, v1

    mul-float/2addr v2, p1

    add-float/2addr v2, v1

    invoke-virtual {p2, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object p2, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iget v1, p0, Lp3/n;->E:F

    neg-float v2, v1

    mul-float/2addr v2, p1

    add-float/2addr v2, v1

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v2, v1

    float-to-int v1, v2

    invoke-virtual {p2, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    invoke-virtual {p0, v0}, Lp3/n;->setAnimationProgress(F)V

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-nez p1, :cond_0

    iget-object p0, p0, Lp3/n;->I:Lp3/f;

    invoke-virtual {p0}, Lp3/f;->stop()V

    :cond_0
    return-void

    :pswitch_2
    invoke-virtual {p0, p1}, Lp3/n;->setAnimationProgress(F)V

    return-void

    :goto_0
    iget p2, p0, Lp3/n;->F:I

    add-int/lit8 p2, p2, 0x0

    int-to-float p2, p2

    mul-float/2addr p2, p1

    float-to-int p1, p2

    add-int/lit8 p1, p1, 0x0

    iget-object p2, p0, Lp3/n;->B:Lp3/a;

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lp3/n;->setTargetOffsetTopAndBottom(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
