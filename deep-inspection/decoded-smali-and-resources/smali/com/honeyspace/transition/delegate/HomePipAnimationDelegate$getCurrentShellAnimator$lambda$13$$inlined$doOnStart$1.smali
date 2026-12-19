.class public final Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnStart$1;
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
.field final synthetic $recentsAnimationTargets$delegate$inlined:Ljava/util/Map;

.field final synthetic $swipePipToHomeAnimator$inlined:Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnStart$1;->$swipePipToHomeAnimator$inlined:Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnStart$1;->$recentsAnimationTargets$delegate$inlined:Ljava/util/Map;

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
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 2

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnStart$1;->$recentsAnimationTargets$delegate$inlined:Ljava/util/Map;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->access$getCurrentShellAnimator$lambda$1(Ljava/util/Map;)Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnStart$1;->$swipePipToHomeAnimator$inlined:Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;

    invoke-virtual {p1, v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->addReleaseCheck(Lcom/honeyspace/transition/utils/ReleaseCheck;)V

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnStart$1;->$swipePipToHomeAnimator$inlined:Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate$getCurrentShellAnimator$lambda$13$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->access$getContext$p(Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;)Landroid/content/Context;

    move-result-object p0

    new-instance v0, Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p1, p0, v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->start(Landroid/content/Context;Landroid/graphics/PointF;)V

    return-void
.end method
