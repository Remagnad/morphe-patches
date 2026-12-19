.class public final synthetic Leb/j1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Leb/n1;

.field public final synthetic i:Z

.field public final synthetic j:Leb/m1;

.field public final synthetic k:Landroid/animation/ValueAnimator;


# direct methods
.method public synthetic constructor <init>(Leb/n1;ZLeb/m1;Landroid/animation/ValueAnimator;I)V
    .locals 0

    iput p5, p0, Leb/j1;->e:I

    iput-object p1, p0, Leb/j1;->h:Leb/n1;

    iput-boolean p2, p0, Leb/j1;->i:Z

    iput-object p3, p0, Leb/j1;->j:Leb/m1;

    iput-object p4, p0, Leb/j1;->k:Landroid/animation/ValueAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 8

    iget v0, p0, Leb/j1;->e:I

    const/high16 v1, 0x3f800000    # 1.0f

    iget-object v2, p0, Leb/j1;->k:Landroid/animation/ValueAnimator;

    iget-boolean v3, p0, Leb/j1;->i:Z

    const-string v4, "it"

    iget-object v5, p0, Leb/j1;->j:Leb/m1;

    const-string v6, "$animInfo"

    iget-object p0, p0, Leb/j1;->h:Leb/n1;

    const-string v7, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    invoke-static {p0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, v5, Leb/m1;->a:I

    if-eqz v3, :cond_0

    int-to-float p1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float/2addr p1, v0

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr p1, v0

    :goto_0
    iget-object p0, p0, Leb/n1;->k:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    iget p1, v5, Leb/m1;->b:I

    if-eqz v3, :cond_1

    int-to-float p1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float/2addr p1, v0

    goto :goto_1

    :cond_1
    int-to-float p1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr p1, v0

    :goto_1
    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    iget p1, v5, Leb/m1;->c:F

    if-eqz v3, :cond_2

    sub-float v0, v1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v4

    mul-float/2addr v4, v0

    add-float/2addr v4, p1

    goto :goto_2

    :cond_2
    sub-float p1, v1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float v4, v1, v0

    :goto_2
    invoke-virtual {p0, v4}, Landroid/view/View;->setScaleX(F)V

    iget p1, v5, Leb/m1;->d:F

    if-eqz v3, :cond_3

    sub-float/2addr v1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, v1

    add-float/2addr v0, p1

    goto :goto_3

    :cond_3
    sub-float p1, v1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float v0, v1, v0

    :goto_3
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    return-void

    :goto_4
    invoke-static {p0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Leb/n1;->n:Landroid/widget/ImageView;

    if-eqz p0, :cond_8

    iget p1, v5, Leb/m1;->a:I

    if-eqz v3, :cond_4

    int-to-float p1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float/2addr p1, v0

    goto :goto_5

    :cond_4
    int-to-float p1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr p1, v0

    :goto_5
    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    iget p1, v5, Leb/m1;->b:I

    if-eqz v3, :cond_5

    int-to-float p1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float/2addr p1, v0

    goto :goto_6

    :cond_5
    int-to-float p1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr p1, v0

    :goto_6
    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    iget p1, v5, Leb/m1;->c:F

    if-eqz v3, :cond_6

    sub-float v0, v1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v4

    mul-float/2addr v4, v0

    add-float/2addr v4, p1

    goto :goto_7

    :cond_6
    sub-float p1, v1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float v4, v1, v0

    :goto_7
    invoke-virtual {p0, v4}, Landroid/view/View;->setScaleX(F)V

    iget p1, v5, Leb/m1;->d:F

    if-eqz v3, :cond_7

    sub-float/2addr v1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, v1

    add-float/2addr v0, p1

    goto :goto_8

    :cond_7
    sub-float p1, v1, p1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float v0, v1, v0

    :goto_8
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    :cond_8
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
