.class public final Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getCurrentShellAnimator(Ljava/util/Map;)Landroid/animation/AnimatorSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $swipePipToHomeAnimator$inlined:Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnEnd$1;->$swipePipToHomeAnimator$inlined:Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnEnd$1;->$swipePipToHomeAnimator$inlined:Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;->getFinishTransaction()Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    const-string v0, "swipePipToHomeAnimator.finishTransaction"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->setPipSurfaceTransaction(Landroid/window/PictureInPictureSurfaceTransaction;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
