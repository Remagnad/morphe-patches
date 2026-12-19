.class public abstract Lq6/i;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public e:Z

.field public h:F

.field public i:F

.field public final synthetic j:Lq6/j;


# direct methods
.method public constructor <init>(Lq6/l;)V
    .locals 0

    iput-object p1, p0, Lq6/i;->j:Lq6/j;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    iget p1, p0, Lq6/i;->i:F

    float-to-int p1, p1

    int-to-float p1, p1

    iget-object v0, p0, Lq6/i;->j:Lq6/j;

    iget-object v0, v0, Lq6/j;->b:Lw6/h;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lw6/h;->j(F)V

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lq6/i;->e:Z

    return-void
.end method

.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    iget-boolean v0, p0, Lq6/i;->e:Z

    iget-object v1, p0, Lq6/i;->j:Lq6/j;

    if-nez v0, :cond_1

    iget-object v0, v1, Lq6/j;->b:Lw6/h;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lw6/h;->e:Lw6/g;

    iget v0, v0, Lw6/g;->n:F

    :goto_0
    iput v0, p0, Lq6/i;->h:F

    move-object v0, p0

    check-cast v0, Lq6/h;

    iget v3, v0, Lq6/h;->k:I

    iget-object v0, v0, Lq6/h;->l:Lq6/j;

    packed-switch v3, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    iget v2, v0, Lq6/j;->h:F

    iget v0, v0, Lq6/j;->j:F

    goto :goto_1

    :pswitch_1
    iget v2, v0, Lq6/j;->h:F

    iget v0, v0, Lq6/j;->i:F

    :goto_1
    add-float/2addr v2, v0

    goto :goto_3

    :goto_2
    iget v2, v0, Lq6/j;->h:F

    :goto_3
    :pswitch_2
    iput v2, p0, Lq6/i;->i:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lq6/i;->e:Z

    :cond_1
    iget v0, p0, Lq6/i;->h:F

    iget p0, p0, Lq6/i;->i:F

    sub-float/2addr p0, v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr p1, p0

    add-float/2addr p1, v0

    float-to-int p0, p1

    int-to-float p0, p0

    iget-object p1, v1, Lq6/j;->b:Lw6/h;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p0}, Lw6/h;->j(F)V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
