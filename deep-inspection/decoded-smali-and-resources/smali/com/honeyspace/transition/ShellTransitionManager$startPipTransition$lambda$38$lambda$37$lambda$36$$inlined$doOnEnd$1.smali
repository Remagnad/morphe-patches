.class public final Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager;->startPipTransition(Ljava/util/Map;Landroid/app/Activity;Lum/c;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $endCallback$inlined:Lum/c;

.field final synthetic $pipDelegate$inlined:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Lum/c;Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnEnd$1;->$endCallback$inlined:Lum/c;

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnEnd$1;->$pipDelegate$inlined:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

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

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string v0, "startCloseTransition endCallback run"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnEnd$1;->$endCallback$inlined:Lum/c;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnEnd$1;->$pipDelegate$inlined:Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;->getContentOverlay()Landroid/view/SurfaceControl;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-interface {p1, p0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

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
