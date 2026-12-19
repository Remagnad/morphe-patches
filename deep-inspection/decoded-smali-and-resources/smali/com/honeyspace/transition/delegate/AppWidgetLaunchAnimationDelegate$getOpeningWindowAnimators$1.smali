.class public final Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->getOpeningWindowAnimators([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Z)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $openingTargets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$1;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$1;->$openingTargets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$1;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    const-string v0, "[WidgetLaunch] END"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$1;->$openingTargets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {p0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->release()V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate$getOpeningWindowAnimators$1;->this$0:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    const-string p1, "[WidgetLaunch] START"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
