.class public final Lq6/b;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# static fields
.field public static final synthetic l:I


# instance fields
.field public final synthetic e:I

.field public h:Z

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Lqe/k;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lq6/b;->e:I

    .line 1
    iput-object p1, p0, Lq6/b;->i:Ljava/lang/Object;

    iput-object p2, p0, Lq6/b;->j:Ljava/lang/Object;

    iput-object p3, p0, Lq6/b;->k:Ljava/lang/Object;

    .line 2
    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/transformation/FabTransformationBehavior;ZLandroid/view/View;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lq6/b;->e:I

    .line 3
    iput-object p1, p0, Lq6/b;->k:Ljava/lang/Object;

    iput-boolean p2, p0, Lq6/b;->h:Z

    iput-object p3, p0, Lq6/b;->i:Ljava/lang/Object;

    iput-object p4, p0, Lq6/b;->j:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, Lq6/b;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lq6/b;->h:Z

    return-void

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 6

    iget v0, p0, Lq6/b;->e:I

    const/4 v1, 0x0

    iget-object v2, p0, Lq6/b;->j:Ljava/lang/Object;

    iget-object v3, p0, Lq6/b;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-boolean p0, p0, Lq6/b;->h:Z

    if-nez p0, :cond_0

    check-cast v3, Landroid/view/View;

    const/4 p0, 0x4

    invoke-virtual {v3, p0}, Landroid/view/View;->setVisibility(I)V

    check-cast v2, Landroid/view/View;

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {v2, p0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void

    :goto_0
    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    check-cast v2, Landroid/view/View;

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p1

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.touchcontroller.ItemTouchHelperListener"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lqe/a;

    iget-object v2, p0, Lq6/b;->k:Ljava/lang/Object;

    check-cast v2, Lqe/k;

    iget v4, v2, Lqe/k;->t:I

    check-cast v0, Lie/u0;

    const/4 v5, 0x1

    invoke-virtual {v0, p1, v4, v5}, Lie/u0;->f(IIZ)V

    iput-boolean v1, v2, Lqe/k;->k:Z

    invoke-virtual {v2}, Lqe/k;->c()Loe/a;

    move-result-object v0

    invoke-interface {v0}, Loe/a;->c()Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, v2, Lqe/k;->t:I

    if-ge p1, v0, :cond_1

    add-int/lit8 v0, v0, -0x1

    :cond_1
    invoke-virtual {v3, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_2
    invoke-virtual {v2}, Lqe/k;->f()V

    iput-boolean v1, v2, Lqe/k;->K:Z

    iget-boolean p0, p0, Lq6/b;->h:Z

    if-nez p0, :cond_3

    new-instance p0, Lcom/honeyspace/ui/common/widget/a;

    const/16 p1, 0x10

    invoke-direct {p0, p1, v3}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v3, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, Lq6/b;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    iget-boolean p1, p0, Lq6/b;->h:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lq6/b;->i:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lq6/b;->j:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
