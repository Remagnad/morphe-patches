.class public final Landroidx/recyclerview/widget/o;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/recyclerview/widget/p;

.field public final synthetic i:Landroid/view/ViewPropertyAnimator;

.field public final synthetic j:Landroid/view/View;

.field public final synthetic k:Landroidx/recyclerview/widget/r;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/r;Landroidx/recyclerview/widget/p;Landroid/view/ViewPropertyAnimator;Landroid/view/View;I)V
    .locals 0

    iput p5, p0, Landroidx/recyclerview/widget/o;->e:I

    iput-object p1, p0, Landroidx/recyclerview/widget/o;->k:Landroidx/recyclerview/widget/r;

    iput-object p2, p0, Landroidx/recyclerview/widget/o;->h:Landroidx/recyclerview/widget/p;

    iput-object p3, p0, Landroidx/recyclerview/widget/o;->i:Landroid/view/ViewPropertyAnimator;

    iput-object p4, p0, Landroidx/recyclerview/widget/o;->j:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 6

    iget p1, p0, Landroidx/recyclerview/widget/o;->e:I

    iget-object v0, p0, Landroidx/recyclerview/widget/o;->k:Landroidx/recyclerview/widget/r;

    iget-object v1, p0, Landroidx/recyclerview/widget/o;->h:Landroidx/recyclerview/widget/p;

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/recyclerview/widget/o;->j:Landroid/view/View;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    iget-object p0, p0, Landroidx/recyclerview/widget/o;->i:Landroid/view/ViewPropertyAnimator;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setTranslationY(F)V

    iget-object p0, v1, Landroidx/recyclerview/widget/p;->a:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    iget-object p0, v0, Landroidx/recyclerview/widget/r;->u:Ljava/util/ArrayList;

    iget-object p1, v1, Landroidx/recyclerview/widget/p;->a:Landroidx/recyclerview/widget/t2;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Landroidx/recyclerview/widget/r;->r()V

    iget p0, v0, Landroidx/recyclerview/widget/r;->v:I

    and-int/lit8 p1, p0, 0x4

    if-eqz p1, :cond_0

    const/4 p1, -0x5

    and-int/2addr p0, p1

    iput p0, v0, Landroidx/recyclerview/widget/r;->v:I

    :cond_0
    return-void

    :goto_0
    invoke-virtual {p0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setTranslationY(F)V

    iget-object p0, v1, Landroidx/recyclerview/widget/p;->b:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    iget-object p0, v0, Landroidx/recyclerview/widget/r;->u:Ljava/util/ArrayList;

    iget-object p1, v1, Landroidx/recyclerview/widget/p;->b:Landroidx/recyclerview/widget/t2;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Landroidx/recyclerview/widget/r;->r()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    iget p1, p0, Landroidx/recyclerview/widget/o;->e:I

    iget-object v0, p0, Landroidx/recyclerview/widget/o;->k:Landroidx/recyclerview/widget/r;

    iget-object p0, p0, Landroidx/recyclerview/widget/o;->h:Landroidx/recyclerview/widget/p;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Landroidx/recyclerview/widget/p;->a:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :goto_0
    iget-object p0, p0, Landroidx/recyclerview/widget/p;->b:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
