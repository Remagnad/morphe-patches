.class public final Lal/a;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public e:Z

.field public final synthetic h:I

.field public final synthetic i:Lal/b;


# direct methods
.method public constructor <init>(Lal/b;I)V
    .locals 0

    iput-object p1, p0, Lal/a;->i:Lal/b;

    iput p2, p0, Lal/a;->h:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lal/a;->e:Z

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lal/a;->e:Z

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    iget-boolean p1, p0, Lal/a;->e:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lal/a;->i:Lal/b;

    iget-object v0, p1, Lal/b;->c:Ldl/c;

    iget p0, p0, Lal/a;->h:I

    invoke-virtual {v0, p0}, Ldl/c;->a(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Lal/b;->e(F)V

    iget-object p0, p1, Lal/b;->a:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lwk/j;->g(Z)V

    :cond_0
    return-void
.end method
