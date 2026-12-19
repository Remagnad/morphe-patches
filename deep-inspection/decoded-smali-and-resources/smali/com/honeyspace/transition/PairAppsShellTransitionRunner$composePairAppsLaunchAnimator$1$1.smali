.class public final Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->composePairAppsLaunchAnimator(Landroid/window/TransitionInfo;Landroid/view/SurfaceControl$Transaction;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $t:Landroid/view/SurfaceControl$Transaction;

.field final synthetic this$0:Lcom/honeyspace/transition/PairAppsShellTransitionRunner;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/PairAppsShellTransitionRunner;Landroid/view/SurfaceControl$Transaction;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$1$1;->this$0:Lcom/honeyspace/transition/PairAppsShellTransitionRunner;

    iput-object p2, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$1$1;->$t:Landroid/view/SurfaceControl$Transaction;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$1$1;->this$0:Lcom/honeyspace/transition/PairAppsShellTransitionRunner;

    const-string v0, "end is called!!"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$1$1;->this$0:Lcom/honeyspace/transition/PairAppsShellTransitionRunner;

    invoke-virtual {p0}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->getEndRunnable()Ljava/lang/Runnable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$1$1;->this$0:Lcom/honeyspace/transition/PairAppsShellTransitionRunner;

    const-string v0, "start is called!!"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$1$1;->$t:Landroid/view/SurfaceControl$Transaction;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    :cond_0
    return-void
.end method
