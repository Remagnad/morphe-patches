.class public final Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$playCancelAnimation$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->playCancelAnimation(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getAppWindowAnimator$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Landroid/animation/ValueAnimator;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->access$getAnimSet$p(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;)Landroid/animation/AnimatorSet;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->cancel()V

    return-void

    :cond_0
    const-string p0, "animSet"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    const-string p0, "appWindowAnimator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method
