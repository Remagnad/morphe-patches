.class public final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getCurrentShellAnimator([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZ)Landroid/animation/AnimatorSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $apps$inlined:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $nonApps$inlined:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $wallpapers$inlined:[Landroid/view/RemoteAnimationTarget;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->$apps$inlined:[Landroid/view/RemoteAnimationTarget;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->$wallpapers$inlined:[Landroid/view/RemoteAnimationTarget;

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->$nonApps$inlined:[Landroid/view/RemoteAnimationTarget;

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
    .locals 4

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    const-string v0, "animatorSet end"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->$apps$inlined:[Landroid/view/RemoteAnimationTarget;

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->$wallpapers$inlined:[Landroid/view/RemoteAnimationTarget;

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->$nonApps$inlined:[Landroid/view/RemoteAnimationTarget;

    const/4 v3, 0x1

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;-><init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V

    invoke-virtual {p1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->release()V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$setTargetView$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$getFloatingWidgetViewFinishRunnable$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    invoke-static {p0, v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$setFloatingWidgetViewFinishRunnable$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Ljava/lang/Runnable;)V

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
