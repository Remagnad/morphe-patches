.class public final synthetic Leb/e3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Z

.field public final synthetic i:Landroid/animation/ValueAnimator;

.field public final synthetic j:Leb/h3;


# direct methods
.method public synthetic constructor <init>(Leb/h3;ZLandroid/animation/ValueAnimator;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Leb/e3;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leb/e3;->j:Leb/h3;

    iput-boolean p2, p0, Leb/e3;->h:Z

    iput-object p3, p0, Leb/e3;->i:Landroid/animation/ValueAnimator;

    return-void
.end method

.method public synthetic constructor <init>(ZLandroid/animation/ValueAnimator;Leb/h3;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, Leb/e3;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Leb/e3;->h:Z

    iput-object p2, p0, Leb/e3;->i:Landroid/animation/ValueAnimator;

    iput-object p3, p0, Leb/e3;->j:Leb/h3;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    iget v0, p0, Leb/e3;->e:I

    const/4 v1, 0x1

    iget-object v2, p0, Leb/e3;->i:Landroid/animation/ValueAnimator;

    iget-boolean v3, p0, Leb/e3;->h:Z

    const-string v4, "it"

    iget-object p0, p0, Leb/e3;->j:Leb/h3;

    const-string v5, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-static {p0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    goto :goto_0

    :cond_0
    int-to-float p1, v1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float/2addr p1, v0

    :goto_0
    iget-object p0, p0, Leb/h3;->e:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void

    :goto_1
    invoke-static {p0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v3, :cond_1

    const p1, 0x3f333333    # 0.7f

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    const p1, 0x3e99999a    # 0.3f

    add-float/2addr v0, p1

    goto :goto_2

    :cond_1
    int-to-float p1, v1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float v0, p1, v0

    :goto_2
    iget-object p0, p0, Leb/h3;->e:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
