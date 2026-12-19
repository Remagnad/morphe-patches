.class public final Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $screen:Lcom/honeyspace/sdk/HoneyScreen;

.field final synthetic $targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;->$screen:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object p3, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;->$targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 7

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;

    const-string v0, "onAnimationEnd"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->access$getNeedContentsAnimation$p(Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;->$screen:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->playContentAnimator$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZILjava/lang/Object;)V

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;->$targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {p1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->release()V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;

    invoke-virtual {p1}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->RECENTS_CLOSE:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;

    invoke-static {p1}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->access$getEndCallback$p(Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;)Lcom/honeyspace/transition/utils/RunnableList;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/RunnableList;->executeAllAndDestroy()V

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate$onAnimationStart$1$1;->this$0:Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;->setTargetView(Landroid/view/View;)V

    :cond_2
    return-void
.end method
