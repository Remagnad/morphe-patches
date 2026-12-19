.class public final Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;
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
.field final synthetic $anim:Landroid/animation/AnimatorSet;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->$anim:Landroid/animation/AnimatorSet;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->onAnimationStart$lambda$0(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;)V

    return-void
.end method

.method private static final onAnimationStart$lambda$0(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$anim"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getAppWindowAnimator$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Landroid/animation/ValueAnimator;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->cancel()V

    return-void

    :cond_0
    const-string p0, "appWindowAnimator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 9

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    const-string v0, "playCancelAnimation start by gesture"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getAppEnterUpdateListener$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    move-result-object p1

    const-string v0, "appEnterUpdateListener"

    const/4 v1, 0x0

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->getFloatingIconView()Lcom/honeyspace/transition/floating/FloatingIconView;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getAppEnterUpdateListener$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->getFloatingIconView()Lcom/honeyspace/transition/floating/FloatingIconView;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/transition/floating/FloatingIconView;->fastFinish()V

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getCancelAnimationDelegate$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;

    move-result-object v2

    if-eqz v2, :cond_5

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getRootView$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getAppTargetsByGesture(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)[Landroid/view/RemoteAnimationTarget;

    move-result-object v4

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getWallpaperTargetsByGesture(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)[Landroid/view/RemoteAnimationTarget;

    move-result-object v5

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getAppEnterUpdateListener$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->getCurrentRect()Landroid/graphics/RectF;

    move-result-object v6

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->access$getAppEnterUpdateListener$p(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;)Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->getCornerRadius()F

    move-result v7

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->this$0:Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->$anim:Landroid/animation/AnimatorSet;

    new-instance v8, Lf/e;

    const/16 v0, 0x14

    invoke-direct {v8, v0, p1, p0}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface/range {v2 .. v8}, Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;->startCancelAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLjava/lang/Runnable;)V

    return-void

    :cond_2
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    const-string p0, "rootView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    const-string p0, "cancelAnimationDelegate"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
