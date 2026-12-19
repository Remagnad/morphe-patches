.class public final synthetic Lcom/honeyspace/transition/anim/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p3, p0, Lcom/honeyspace/transition/anim/d;->e:I

    iput-object p1, p0, Lcom/honeyspace/transition/anim/d;->h:Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/transition/anim/d;->i:Ljava/lang/Object;

    iput-object p4, p0, Lcom/honeyspace/transition/anim/d;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 5

    iget v0, p0, Lcom/honeyspace/transition/anim/d;->e:I

    const-string v1, "it"

    const-string v2, "this$0"

    iget-object v3, p0, Lcom/honeyspace/transition/anim/d;->j:Ljava/lang/Object;

    iget-object v4, p0, Lcom/honeyspace/transition/anim/d;->i:Ljava/lang/Object;

    iget-object p0, p0, Lcom/honeyspace/transition/anim/d;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lfd/k;

    check-cast v4, Lcom/honeyspace/sdk/HoneyState;

    check-cast v3, Landroid/animation/ValueAnimator;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$state"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lfd/k;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    invoke-virtual {p0, v4, p1}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->y(Lcom/honeyspace/sdk/HoneyState;F)V

    return-void

    :pswitch_1
    check-cast p0, Lum/f;

    check-cast v4, Lvc/i;

    check-cast v3, Lcom/honeyspace/sdk/HoneyState;

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$honeyState"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "context.getHomeContext().resources"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-interface {p0, v0, v3, p1}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void

    :pswitch_2
    check-cast p0, Landroid/util/FloatProperty;

    check-cast v3, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    invoke-static {p0, v4, v3, p1}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->a(Landroid/util/FloatProperty;Ljava/lang/Object;Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_3
    check-cast p0, Landroid/graphics/Path;

    check-cast v4, Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    check-cast v3, Landroid/view/View;

    invoke-static {p0, v4, v3, p1}, Lcom/honeyspace/transition/floating/IconShape$PathShape;->a(Landroid/graphics/Path;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/view/View;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_4
    check-cast p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;

    check-cast v4, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    check-cast v3, Landroid/graphics/Rect;

    invoke-static {p0, v4, v3, p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->a(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/graphics/Rect;Landroid/animation/ValueAnimator;)V

    return-void

    :goto_0
    check-cast p0, Landroid/view/View;

    check-cast v4, Lxd/f1;

    check-cast v3, Landroid/animation/ValueAnimator;

    iget p1, v4, Lxd/f1;->m:F

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v1

    sub-float/2addr v0, v1

    mul-float/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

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
