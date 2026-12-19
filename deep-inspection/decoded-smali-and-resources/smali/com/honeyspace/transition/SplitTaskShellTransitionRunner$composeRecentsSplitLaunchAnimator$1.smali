.class public final Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->composeRecentsSplitLaunchAnimator(Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $appTargets:Lkotlin/jvm/internal/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/z;"
        }
    .end annotation
.end field

.field final synthetic $finishCallback:Ljava/lang/Runnable;

.field final synthetic $nonAppTargets:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $t:Landroid/view/SurfaceControl$Transaction;

.field final synthetic $wallpaperTargets:[Landroid/view/RemoteAnimationTarget;

.field final synthetic this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/z;Landroid/view/SurfaceControl$Transaction;Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Ljava/lang/Runnable;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/z;",
            "Landroid/view/SurfaceControl$Transaction;",
            "Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;",
            "Ljava/lang/Runnable;",
            "[",
            "Landroid/view/RemoteAnimationTarget;",
            "[",
            "Landroid/view/RemoteAnimationTarget;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$appTargets:Lkotlin/jvm/internal/z;

    iput-object p2, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$t:Landroid/view/SurfaceControl$Transaction;

    iput-object p3, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    iput-object p4, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$finishCallback:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$wallpaperTargets:[Landroid/view/RemoteAnimationTarget;

    iput-object p6, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$nonAppTargets:[Landroid/view/RemoteAnimationTarget;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    const-string v0, "onAnimationEnd"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    invoke-static {p1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->access$getSideLaunchAnimator$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;)Landroid/animation/Animator;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/animation/Animator;->cancel()V

    :cond_0
    const/16 p1, 0x31

    invoke-static {p1}, Lcom/android/systemui/shared/system/InteractionJankMonitorWrapper;->end(I)V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$finishCallback:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    invoke-virtual {p1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->getEndCallback()Lum/a;

    move-result-object p1

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    invoke-static {p1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->access$getAnimEndCallback$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;)Lum/a;

    move-result-object p1

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    invoke-virtual {p1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->getTargetView()Landroid/view/View;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    iget-object v0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$appTargets:Lkotlin/jvm/internal/z;

    iget-object v0, v0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, [Landroid/view/RemoteAnimationTarget;

    invoke-static {p1, v0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->access$release(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;[Landroid/view/RemoteAnimationTarget;)V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    iget-object v0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$wallpaperTargets:[Landroid/view/RemoteAnimationTarget;

    invoke-static {p1, v0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->access$release(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;[Landroid/view/RemoteAnimationTarget;)V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    iget-object v0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$nonAppTargets:[Landroid/view/RemoteAnimationTarget;

    invoke-static {p1, v0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->access$release(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;[Landroid/view/RemoteAnimationTarget;)V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    sget-object v0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1$onAnimationEnd$1;->INSTANCE:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1$onAnimationEnd$1;

    invoke-static {p1, v0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->access$setAnimStartCallback$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Lum/a;)V

    iget-object p0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    sget-object p1, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1$onAnimationEnd$2;->INSTANCE:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1$onAnimationEnd$2;

    invoke-static {p0, p1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->access$setAnimEndCallback$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;Lum/a;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 5

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$appTargets:Lkotlin/jvm/internal/z;

    iget-object p1, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    const-string v0, "appTargets"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, [Landroid/view/RemoteAnimationTarget;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    if-eqz v2, :cond_0

    iget-object v3, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$t:Landroid/view/SurfaceControl$Transaction;

    iget-object v2, v2, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->$t:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {p1}, Landroid/view/SurfaceControl$Transaction;->apply()V

    iget-object p1, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    invoke-static {p1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->access$getSideLaunchAnimator$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;)Landroid/animation/Animator;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner$composeRecentsSplitLaunchAnimator$1;->this$0:Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    invoke-static {p0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->access$getAnimStartCallback$p(Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;)Lum/a;

    move-result-object p0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method
