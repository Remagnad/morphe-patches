.class public final Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager;->startCloseTransition(Landroid/content/ComponentName;ZLandroid/app/Activity;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $closeDelegate$inlined:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

.field final synthetic $closingComponentName$inlined:Landroid/content/ComponentName;

.field final synthetic $endCallback$inlined:Ljava/lang/Runnable;

.field final synthetic $this_apply$inlined:Landroid/animation/AnimatorSet;

.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/ComponentName;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/AnimatorSet;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;->$closingComponentName$inlined:Landroid/content/ComponentName;

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;->$endCallback$inlined:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;->$closeDelegate$inlined:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    iput-object p5, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;->$this_apply$inlined:Landroid/animation/AnimatorSet;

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
    .locals 10

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    new-instance v9, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;->$closingComponentName$inlined:Landroid/content/ComponentName;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;->$endCallback$inlined:Ljava/lang/Runnable;

    iget-object v5, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;->$closeDelegate$inlined:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    iget-object v6, p0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;->$this_apply$inlined:Landroid/animation/AnimatorSet;

    const/4 v7, 0x6

    const/4 v8, 0x0

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;-><init>(Landroid/content/ComponentName;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/Animator;ILkotlin/jvm/internal/f;)V

    invoke-static {p1, v9}, Lcom/honeyspace/transition/ShellTransitionManager;->access$setCloseGestureTransitionInfo$p(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;)V

    return-void
.end method
