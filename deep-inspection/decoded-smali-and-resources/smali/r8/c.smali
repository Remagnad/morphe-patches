.class public final synthetic Lr8/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Z

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Leb/n1;ZLandroid/animation/ValueAnimator;)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    iput v0, p0, Lr8/c;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr8/c;->i:Ljava/lang/Object;

    iput-boolean p2, p0, Lr8/c;->h:Z

    iput-object p3, p0, Lr8/c;->j:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ZI)V
    .locals 0

    .line 2
    iput p4, p0, Lr8/c;->e:I

    iput-object p1, p0, Lr8/c;->i:Ljava/lang/Object;

    iput-object p2, p0, Lr8/c;->j:Ljava/lang/Object;

    iput-boolean p3, p0, Lr8/c;->h:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ZLcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 3
    const/4 v0, 0x5

    iput v0, p0, Lr8/c;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lr8/c;->h:Z

    iput-object p2, p0, Lr8/c;->i:Ljava/lang/Object;

    iput-object p3, p0, Lr8/c;->j:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    iget v0, p0, Lr8/c;->e:I

    const-string v1, "null cannot be cast to non-null type kotlin.Float"

    const-string v2, "it"

    const-string v3, "this$0"

    iget-boolean v4, p0, Lr8/c;->h:Z

    iget-object v5, p0, Lr8/c;->j:Ljava/lang/Object;

    iget-object p0, p0, Lr8/c;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    check-cast p0, Lfd/k;

    check-cast v5, Landroid/animation/ValueAnimator;

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    iget-object p0, p0, Lfd/k;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->O:Landroidx/lifecycle/MutableLiveData;

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {v0, p1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p1

    :goto_0
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void

    :pswitch_1
    check-cast p0, Lxb/m0;

    check-cast v5, Landroid/animation/ValueAnimator;

    iget-object p1, p0, Lxb/m0;->z:Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {p0}, Lxb/m0;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {v5}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    invoke-virtual {p0}, Lxb/m0;->d()Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    move-result-object p0

    xor-int/lit8 p1, v4, 0x1

    invoke-virtual {v5}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->f(FZ)V

    return-void

    :pswitch_2
    check-cast p0, Leb/n1;

    check-cast v5, Landroid/animation/ValueAnimator;

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Leb/n1;->n:Landroid/widget/ImageView;

    if-eqz p0, :cond_3

    const/high16 p1, 0x3f800000    # 1.0f

    if-eqz v4, :cond_2

    invoke-virtual {v5}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sub-float/2addr p1, v0

    goto :goto_1

    :cond_2
    invoke-virtual {v5}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr p1, v0

    :goto_1
    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_3
    return-void

    :pswitch_3
    check-cast p0, Ljava/util/ArrayList;

    check-cast v5, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-static {p0, v5, v4, p1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->b(Ljava/util/ArrayList;Lcom/honeyspace/transition/utils/SurfaceTransaction;ZLandroid/animation/ValueAnimator;)V

    return-void

    :pswitch_4
    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen;

    check-cast v5, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    const-string v0, "$type"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/4 v0, 0x0

    invoke-interface {p0, v5, p1, v0, v4}, Lcom/honeyspace/sdk/HoneyScreen;->playContentAnimator(Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZ)V

    return-void

    :goto_2
    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    check-cast v5, Landroid/animation/ValueAnimator;

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v4, :cond_4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->p:Landroidx/lifecycle/MutableLiveData;

    goto :goto_3

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->n:Landroidx/lifecycle/MutableLiveData;

    :goto_3
    invoke-virtual {v5}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
