.class public final synthetic Leb/a3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Z

.field public final synthetic i:Landroid/animation/ValueAnimator;

.field public final synthetic j:Lcom/honeyspace/common/log/LogTag;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Leb/u1;Landroidx/databinding/ViewDataBinding;ZLandroid/animation/ValueAnimator;I)V
    .locals 0

    .line 1
    iput p5, p0, Leb/a3;->e:I

    iput-object p1, p0, Leb/a3;->j:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Leb/a3;->k:Ljava/lang/Object;

    iput-boolean p3, p0, Leb/a3;->h:Z

    iput-object p4, p0, Leb/a3;->i:Landroid/animation/ValueAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lfd/k;Landroid/animation/ValueAnimator;ZLfd/j;)V
    .locals 1

    .line 2
    const/4 v0, 0x2

    iput v0, p0, Leb/a3;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leb/a3;->j:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Leb/a3;->i:Landroid/animation/ValueAnimator;

    iput-boolean p3, p0, Leb/a3;->h:Z

    iput-object p4, p0, Leb/a3;->k:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 8

    iget v0, p0, Leb/a3;->e:I

    const/high16 v1, 0x3f800000    # 1.0f

    const-string v2, "$binding"

    iget-object v3, p0, Leb/a3;->i:Landroid/animation/ValueAnimator;

    iget-boolean v4, p0, Leb/a3;->h:Z

    const-string v5, "it"

    const-string v6, "this$0"

    iget-object v7, p0, Leb/a3;->k:Ljava/lang/Object;

    iget-object p0, p0, Leb/a3;->j:Lcom/honeyspace/common/log/LogTag;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_8

    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    check-cast v7, Lbb/s;

    sget v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->u:I

    invoke-static {p0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p1, p0, Leb/u1;->i:Z

    if-eqz p1, :cond_2

    iget-object p0, v7, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    instance-of p1, p0, Lbb/k;

    if-eqz p1, :cond_0

    check-cast p0, Lbb/k;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_9

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr p1, v1

    sub-float/2addr v1, p1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v1

    :goto_1
    iget-object p0, p0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_5

    :cond_2
    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object p1

    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    if-eqz v4, :cond_4

    mul-float/2addr v0, v1

    sub-float v0, v1, v0

    :cond_4
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :goto_2
    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object p1

    if-nez p1, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    if-eqz v4, :cond_6

    mul-float/2addr v0, v1

    sub-float v0, v1, v0

    :cond_6
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :goto_3
    invoke-virtual {p0}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object p0

    if-nez p0, :cond_7

    goto :goto_5

    :cond_7
    if-eqz v4, :cond_8

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr p1, v1

    sub-float/2addr v1, p1

    goto :goto_4

    :cond_8
    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v1

    :goto_4
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_9
    :goto_5
    return-void

    :pswitch_1
    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    check-cast v7, Lbb/q;

    sget v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->w:I

    invoke-static {p0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p0, p0, Leb/u1;->i:Z

    if-eqz p0, :cond_d

    iget-object p0, v7, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    if-eqz p0, :cond_b

    check-cast p0, Lbb/k;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    if-eqz v4, :cond_a

    mul-float/2addr p1, v1

    sub-float p1, v1, p1

    :cond_a
    iget-object p0, p0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_b
    iget-object p0, v7, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    if-eqz p0, :cond_11

    check-cast p0, Lbb/m;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    if-eqz v4, :cond_c

    mul-float/2addr p1, v1

    sub-float p1, v1, p1

    :cond_c
    iget-object p0, p0, Lbb/m;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_6

    :cond_d
    iget-object p0, v7, Lbb/q;->n:Lbb/o;

    iget-object p0, p0, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    if-eqz v4, :cond_e

    mul-float/2addr p1, v1

    sub-float p1, v1, p1

    :cond_e
    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p0

    if-eqz v4, :cond_f

    mul-float/2addr p0, v1

    sub-float p0, v1, p0

    :cond_f
    iget-object p1, v7, Lbb/q;->e:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p0

    if-eqz v4, :cond_10

    mul-float/2addr p0, v1

    sub-float p0, v1, p0

    :cond_10
    iget-object p1, v7, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_11
    :goto_6
    iget-object p0, v7, Lbb/q;->q:Lhb/i0;

    if-eqz p0, :cond_13

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    if-eqz v4, :cond_12

    goto :goto_7

    :cond_12
    mul-float/2addr p1, v1

    sub-float p1, v1, p1

    :goto_7
    iget-object p0, p0, Lhb/i0;->w:Landroidx/lifecycle/MutableLiveData;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_13
    return-void

    :goto_8
    check-cast p0, Lfd/k;

    check-cast v7, Lfd/j;

    invoke-static {p0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$animInfo"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    iget-object p1, p0, Lfd/k;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v4, :cond_14

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    goto :goto_9

    :cond_14
    sget-object p1, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p1

    :goto_9
    invoke-virtual {p0, p1, v7}, Lfd/k;->b(FLfd/j;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
