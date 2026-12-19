.class public final Lhc/r2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhc/s2;

.field public final synthetic i:Lhc/p2;

.field public final synthetic j:Landroid/view/ViewPropertyAnimator;

.field public final synthetic k:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lhc/s2;Lhc/p2;Landroid/view/ViewPropertyAnimator;Landroid/view/View;I)V
    .locals 0

    iput p5, p0, Lhc/r2;->e:I

    iput-object p1, p0, Lhc/r2;->h:Lhc/s2;

    iput-object p2, p0, Lhc/r2;->i:Lhc/p2;

    iput-object p3, p0, Lhc/r2;->j:Landroid/view/ViewPropertyAnimator;

    iput-object p4, p0, Lhc/r2;->k:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 8

    iget v0, p0, Lhc/r2;->e:I

    iget-object v1, p0, Lhc/r2;->h:Lhc/s2;

    iget-object v2, p0, Lhc/r2;->i:Lhc/p2;

    const/4 v3, 0x0

    iget-object v4, p0, Lhc/r2;->k:Landroid/view/View;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    iget-object p0, p0, Lhc/r2;->j:Landroid/view/ViewPropertyAnimator;

    const-string v7, "animator"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v4, v3}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v4, v3}, Landroid/view/View;->setTranslationY(F)V

    iget-object p0, v2, Lhc/p2;->a:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v1, p0}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    iget-object p0, v1, Lhc/s2;->u:Ljava/util/ArrayList;

    iget-object p1, v2, Lhc/p2;->a:Landroidx/recyclerview/widget/t2;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Lhc/s2;->j()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v1}, Landroidx/recyclerview/widget/t1;->e()V

    :cond_0
    iget p0, v1, Lhc/s2;->v:I

    sget-object p1, Lhc/s2;->y:Landroid/animation/TimeInterpolator;

    and-int/lit8 p1, p0, 0x4

    if-eqz p1, :cond_1

    and-int/lit8 p0, p0, -0x5

    iput p0, v1, Lhc/s2;->v:I

    :cond_1
    return-void

    :goto_0
    invoke-static {p1, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v4, v3}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v4, v3}, Landroid/view/View;->setTranslationY(F)V

    iget-object p0, v2, Lhc/p2;->b:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v1, p0}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    iget-object p0, v1, Lhc/s2;->u:Ljava/util/ArrayList;

    iget-object p1, v2, Lhc/p2;->b:Landroidx/recyclerview/widget/t2;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Lhc/s2;->j()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {v1}, Landroidx/recyclerview/widget/t1;->e()V

    :cond_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 3

    iget v0, p0, Lhc/r2;->e:I

    iget-object v1, p0, Lhc/r2;->h:Lhc/s2;

    iget-object p0, p0, Lhc/r2;->i:Lhc/p2;

    const-string v2, "animator"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhc/p2;->a:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhc/p2;->b:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
