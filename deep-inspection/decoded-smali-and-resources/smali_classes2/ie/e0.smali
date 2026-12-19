.class public final Lie/e0;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lie/j0;

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Landroid/view/View;

.field public final synthetic j:Lum/a;

.field public final synthetic k:Z


# direct methods
.method public constructor <init>(Lie/j0;Landroid/view/View;Landroid/view/View;Lum/a;Z)V
    .locals 0

    iput-object p1, p0, Lie/e0;->e:Lie/j0;

    iput-object p2, p0, Lie/e0;->h:Landroid/view/View;

    iput-object p3, p0, Lie/e0;->i:Landroid/view/View;

    iput-object p4, p0, Lie/e0;->j:Lum/a;

    iput-boolean p5, p0, Lie/e0;->k:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "enteringAnimator end"

    iget-object v0, p0, Lie/e0;->e:Lie/j0;

    invoke-static {v0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p1, 0x0

    iget-object v1, p0, Lie/e0;->h:Landroid/view/View;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Landroid/view/View;->setTranslationX(F)V

    :cond_0
    iget-object v1, p0, Lie/e0;->i:Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1}, Landroid/view/View;->setTranslationX(F)V

    :cond_1
    iget-object p1, p0, Lie/e0;->j:Lum/a;

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    iget-boolean p0, p0, Lie/e0;->k:Z

    if-eqz p0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->isInTouchMode()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->requestFocusFromTouch()Z

    :cond_2
    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "enteringAnimator start"

    iget-object p0, p0, Lie/e0;->e:Lie/j0;

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
