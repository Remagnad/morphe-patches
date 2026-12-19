.class public final Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $apps:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $nonApps:[Landroid/view/RemoteAnimationTarget;

.field final synthetic $screen:Lcom/honeyspace/sdk/HoneyScreen;

.field final synthetic $wallpapers:[Landroid/view/RemoteAnimationTarget;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;Lcom/honeyspace/sdk/HoneyScreen;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->$screen:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->$wallpapers:[Landroid/view/RemoteAnimationTarget;

    iput-object p5, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->$nonApps:[Landroid/view/RemoteAnimationTarget;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 7

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    const-string v0, "onAnimationEnd"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->access$getSideLaunchAnimator$p(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;)Landroid/animation/Animator;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/animation/Animator;->cancel()V

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->access$getNeedContentsAnimation$p(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->$screen:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->playContentAnimator$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZILjava/lang/Object;)V

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    invoke-virtual {p1}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->getTargetView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->setTargetView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    sget-object v1, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1$onAnimationEnd$1;->INSTANCE:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1$onAnimationEnd$1;

    invoke-virtual {p1, v1}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->setProgressCallback(Lum/c;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    invoke-virtual {p1}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->getEndCallback()Lcom/honeyspace/transition/utils/RunnableList;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/RunnableList;->executeAllAndClear()V

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    invoke-virtual {p1, v0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->setEndCallback(Lcom/honeyspace/transition/utils/RunnableList;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->$apps:[Landroid/view/RemoteAnimationTarget;

    invoke-static {p1, v0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->access$release(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;[Landroid/view/RemoteAnimationTarget;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->$wallpapers:[Landroid/view/RemoteAnimationTarget;

    invoke-static {p1, v0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->access$release(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;[Landroid/view/RemoteAnimationTarget;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->$nonApps:[Landroid/view/RemoteAnimationTarget;

    invoke-static {p1, p0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->access$release(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;[Landroid/view/RemoteAnimationTarget;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->access$getSideLaunchAnimator$p(Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;)Landroid/animation/Animator;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/Animator;->start()V

    :cond_0
    return-void
.end method
