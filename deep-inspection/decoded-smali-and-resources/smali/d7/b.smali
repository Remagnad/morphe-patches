.class public final Ld7/b;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Z

.field public final synthetic i:Landroid/view/View;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/google/android/material/transformation/FabTransformationScrimBehavior;ZLandroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ld7/b;->e:I

    .line 2
    iput-object p1, p0, Ld7/b;->j:Ljava/lang/Object;

    iput-boolean p2, p0, Ld7/b;->h:Z

    iput-object p3, p0, Ld7/b;->i:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lie/f;Lum/a;ZI)V
    .locals 0

    .line 1
    iput p4, p0, Ld7/b;->e:I

    iput-object p1, p0, Ld7/b;->i:Landroid/view/View;

    iput-object p2, p0, Ld7/b;->j:Ljava/lang/Object;

    iput-boolean p3, p0, Ld7/b;->h:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 6

    iget v0, p0, Ld7/b;->e:I

    iget-object v1, p0, Ld7/b;->j:Ljava/lang/Object;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const-string v4, "animation"

    iget-object v5, p0, Ld7/b;->i:Landroid/view/View;

    iget-boolean p0, p0, Ld7/b;->h:Z

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lie/x;

    invoke-virtual {v5, v3}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v5, v2}, Landroid/view/View;->setAlpha(F)V

    check-cast v1, Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    if-eqz p0, :cond_1

    invoke-virtual {v5}, Lie/f;->getNextTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    invoke-virtual {v5}, Landroid/view/View;->isInTouchMode()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v5}, Landroid/view/View;->requestFocusFromTouch()Z

    :cond_1
    return-void

    :pswitch_1
    if-nez p0, :cond_2

    const/4 p0, 0x4

    invoke-virtual {v5, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void

    :goto_0
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lie/y1;

    invoke-virtual {v5, v3}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v5, v2}, Landroid/view/View;->setAlpha(F)V

    check-cast v1, Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    if-eqz p0, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->isInTouchMode()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->requestFocusFromTouch()Z

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, Ld7/b;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    iget-boolean p1, p0, Ld7/b;->h:Z

    if-eqz p1, :cond_0

    iget-object p0, p0, Ld7/b;->i:Landroid/view/View;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
