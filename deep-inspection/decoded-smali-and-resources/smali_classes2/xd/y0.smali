.class public final synthetic Lxd/y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Landroid/animation/ValueAnimator;


# direct methods
.method public synthetic constructor <init>(ILandroid/view/View;Landroid/animation/ValueAnimator;)V
    .locals 0

    iput p1, p0, Lxd/y0;->e:I

    iput-object p2, p0, Lxd/y0;->h:Landroid/view/View;

    iput-object p3, p0, Lxd/y0;->i:Landroid/animation/ValueAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    iget p1, p0, Lxd/y0;->e:I

    iget-object v0, p0, Lxd/y0;->h:Landroid/view/View;

    iget-object p0, p0, Lxd/y0;->i:Landroid/animation/ValueAnimator;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setAlpha(F)V

    return-void

    :goto_0
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setAlpha(F)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
