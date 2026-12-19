.class public final Landroidx/recyclerview/widget/l;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/recyclerview/widget/t2;

.field public final synthetic i:Landroid/view/View;

.field public final synthetic j:Landroid/view/ViewPropertyAnimator;

.field public final synthetic k:Landroidx/recyclerview/widget/y2;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/r;Landroidx/recyclerview/widget/t2;Landroid/view/View;Landroid/view/ViewPropertyAnimator;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Landroidx/recyclerview/widget/l;->e:I

    .line 2
    iput-object p1, p0, Landroidx/recyclerview/widget/l;->k:Landroidx/recyclerview/widget/y2;

    iput-object p2, p0, Landroidx/recyclerview/widget/l;->h:Landroidx/recyclerview/widget/t2;

    iput-object p3, p0, Landroidx/recyclerview/widget/l;->i:Landroid/view/View;

    iput-object p4, p0, Landroidx/recyclerview/widget/l;->j:Landroid/view/ViewPropertyAnimator;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/recyclerview/widget/y2;Landroidx/recyclerview/widget/t2;Landroid/view/ViewPropertyAnimator;Landroid/view/View;I)V
    .locals 0

    .line 1
    iput p5, p0, Landroidx/recyclerview/widget/l;->e:I

    iput-object p1, p0, Landroidx/recyclerview/widget/l;->k:Landroidx/recyclerview/widget/y2;

    iput-object p2, p0, Landroidx/recyclerview/widget/l;->h:Landroidx/recyclerview/widget/t2;

    iput-object p3, p0, Landroidx/recyclerview/widget/l;->j:Landroid/view/ViewPropertyAnimator;

    iput-object p4, p0, Landroidx/recyclerview/widget/l;->i:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, Landroidx/recyclerview/widget/l;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    iget-object p0, p0, Landroidx/recyclerview/widget/l;->i:Landroid/view/View;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 7

    iget v0, p0, Landroidx/recyclerview/widget/l;->e:I

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    iget-object v3, p0, Landroidx/recyclerview/widget/l;->i:Landroid/view/View;

    iget-object v4, p0, Landroidx/recyclerview/widget/l;->h:Landroidx/recyclerview/widget/t2;

    iget-object v5, p0, Landroidx/recyclerview/widget/l;->k:Landroidx/recyclerview/widget/y2;

    const/4 v6, 0x0

    iget-object p0, p0, Landroidx/recyclerview/widget/l;->j:Landroid/view/ViewPropertyAnimator;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, v6}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    check-cast v5, Landroidx/recyclerview/widget/r;

    invoke-virtual {v5, v4}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    iget-object p0, v5, Landroidx/recyclerview/widget/r;->r:Ljava/util/ArrayList;

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v5}, Landroidx/recyclerview/widget/r;->r()V

    iget p0, v5, Landroidx/recyclerview/widget/r;->v:I

    and-int/lit8 p1, p0, 0x8

    if-eqz p1, :cond_0

    const/16 p1, -0x9

    and-int/2addr p0, p1

    iput p0, v5, Landroidx/recyclerview/widget/r;->v:I

    :cond_0
    iget p0, v5, Landroidx/recyclerview/widget/r;->v:I

    and-int/lit8 p1, p0, 0x10

    if-eqz p1, :cond_1

    const/16 p1, -0x11

    and-int/2addr p0, p1

    iput p0, v5, Landroidx/recyclerview/widget/r;->v:I

    :cond_1
    return-void

    :pswitch_1
    invoke-virtual {p0, v6}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    check-cast v5, Landroidx/recyclerview/widget/r;

    invoke-virtual {v5, v4}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    iget-object p0, v5, Landroidx/recyclerview/widget/r;->t:Ljava/util/ArrayList;

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v5}, Landroidx/recyclerview/widget/r;->r()V

    iget p0, v5, Landroidx/recyclerview/widget/r;->v:I

    and-int/lit8 p1, p0, 0x1

    if-eqz p1, :cond_2

    and-int/2addr p0, v1

    iput p0, v5, Landroidx/recyclerview/widget/r;->v:I

    :cond_2
    return-void

    :goto_0
    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setScaleY(F)V

    check-cast v5, Lhc/s2;

    invoke-virtual {v5, v4}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    iget-object p0, v5, Lhc/s2;->t:Ljava/util/ArrayList;

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v5}, Lhc/s2;->j()Z

    move-result p0

    if-nez p0, :cond_3

    invoke-virtual {v5}, Landroidx/recyclerview/widget/t1;->e()V

    :cond_3
    iget p0, v5, Lhc/s2;->v:I

    sget-object p1, Lhc/s2;->y:Landroid/animation/TimeInterpolator;

    and-int/lit8 p1, p0, 0x1

    if-eqz p1, :cond_4

    and-int/2addr p0, v1

    iput p0, v5, Lhc/s2;->v:I

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, Landroidx/recyclerview/widget/l;->e:I

    iget-object p0, p0, Landroidx/recyclerview/widget/l;->k:Landroidx/recyclerview/widget/y2;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/recyclerview/widget/r;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :pswitch_1
    check-cast p0, Landroidx/recyclerview/widget/r;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :goto_0
    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lhc/s2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
