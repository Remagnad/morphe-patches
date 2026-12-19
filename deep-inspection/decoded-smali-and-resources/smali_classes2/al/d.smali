.class public final Lal/d;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:Landroid/animation/ValueAnimator;

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:F


# direct methods
.method public constructor <init>(Landroid/animation/ValueAnimator;Lel/b;F)V
    .locals 0

    iput-object p1, p0, Lal/d;->e:Landroid/animation/ValueAnimator;

    iput-object p2, p0, Lal/d;->h:Landroid/view/View;

    iput p3, p0, Lal/d;->i:F

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    iget-object p1, p0, Lal/d;->h:Landroid/view/View;

    iget v0, p0, Lal/d;->i:F

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    sget-boolean p1, Lxj/a;->x:Z

    if-eqz p1, :cond_0

    iget-object p0, p0, Lal/d;->e:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    const-string p1, "panel animation"

    invoke-static {p1, p0}, Landroid/os/Trace;->endAsyncSection(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    sget-boolean p1, Lxj/a;->x:Z

    if-eqz p1, :cond_0

    iget-object p0, p0, Lal/d;->e:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    const-string p1, "panel animation"

    invoke-static {p1, p0}, Landroid/os/Trace;->beginAsyncSection(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
