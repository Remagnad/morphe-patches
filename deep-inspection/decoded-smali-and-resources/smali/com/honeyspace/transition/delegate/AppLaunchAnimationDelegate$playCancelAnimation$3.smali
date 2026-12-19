.class public final Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->playCancelAnimation(Landroid/animation/AnimatorSet;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$3;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$3;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getAppWindowAnimator$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Landroid/animation/ValueAnimator;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    return-void

    :cond_0
    const-string p0, "appWindowAnimator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
