.class public final Lcom/honeyspace/transition/ShellTransitionManager$startCancelAnimation$lambda$46$lambda$45$lambda$44$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager;->startCancelAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $endCallback$inlined:Ljava/lang/Runnable;

.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCancelAnimation$lambda$46$lambda$45$lambda$44$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCancelAnimation$lambda$46$lambda$45$lambda$44$$inlined$doOnEnd$1;->$endCallback$inlined:Ljava/lang/Runnable;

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

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCancelAnimation$lambda$46$lambda$45$lambda$44$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string v0, "startCancelAnimation endCallback run"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCancelAnimation$lambda$46$lambda$45$lambda$44$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$setCancelCloseTransitionInfo$p(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;)V

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCancelAnimation$lambda$46$lambda$45$lambda$44$$inlined$doOnEnd$1;->$endCallback$inlined:Ljava/lang/Runnable;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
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
