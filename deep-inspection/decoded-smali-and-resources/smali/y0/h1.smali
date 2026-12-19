.class public final Ly0/h1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/view/View;Leb/m2;Leb/d2;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Ly0/h1;->e:I

    .line 1
    iput-object p1, p0, Ly0/h1;->i:Ljava/lang/Object;

    iput-object p2, p0, Ly0/h1;->h:Ljava/lang/Object;

    iput-object p3, p0, Ly0/h1;->j:Ljava/lang/Object;

    .line 2
    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 3
    iput v0, p0, Ly0/h1;->e:I

    iput-object p1, p0, Ly0/h1;->j:Ljava/lang/Object;

    iput-object p2, p0, Ly0/h1;->h:Ljava/lang/Object;

    iput-object p3, p0, Ly0/h1;->i:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, Ly0/h1;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    iget-object p1, p0, Ly0/h1;->h:Ljava/lang/Object;

    check-cast p1, Ly0/k1;

    iget-object p0, p0, Ly0/h1;->i:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    invoke-interface {p1, p0}, Ly0/k1;->a(Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, Ly0/h1;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    return-void

    .line 15
    :pswitch_0
    iget-object p0, p0, Ly0/h1;->h:Ljava/lang/Object;

    check-cast p0, Ly0/k1;

    invoke-interface {p0}, Ly0/k1;->c()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 2

    iget v0, p0, Ly0/h1;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;Z)V

    return-void

    :pswitch_0
    const-string p2, "animation"

    .line 1
    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p1, p0, Ly0/h1;->i:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    .line 3
    iget-object p2, p0, Ly0/h1;->h:Ljava/lang/Object;

    check-cast p2, Leb/m2;

    .line 4
    iget-object v0, p2, Leb/m2;->p:Ljava/util/ArrayList;

    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 6
    iget-object p0, p0, Ly0/h1;->j:Ljava/lang/Object;

    check-cast p0, Leb/d2;

    .line 7
    iget-object v0, p0, Leb/d2;->b:Lcb/n;

    .line 8
    invoke-virtual {v0}, Lcb/n;->e()I

    move-result v0

    .line 9
    iget v1, p2, Leb/m2;->v:I

    .line 10
    rem-int/2addr v0, v1

    .line 11
    iget p0, p0, Leb/d2;->d:I

    .line 12
    invoke-static {p2, p0, v0, p1}, Leb/m2;->g(Leb/m2;IILandroid/view/View;)V

    :cond_0
    const/4 p0, 0x0

    .line 13
    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationX(F)V

    const/4 p0, 0x0

    .line 14
    iput-object p0, p2, Leb/m2;->u:Landroid/animation/AnimatorSet;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, Ly0/h1;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    iget-object p0, p0, Ly0/h1;->h:Ljava/lang/Object;

    check-cast p0, Ly0/k1;

    invoke-interface {p0}, Ly0/k1;->b()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
