.class public final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$1$1$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->getCurrentShellAnimator([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZ)Landroid/animation/AnimatorSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $_animSet:Landroid/animation/AnimatorSet;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/animation/AnimatorSet;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$1$1$1$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$1$1$1$1;->$_animSet:Landroid/animation/AnimatorSet;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$1$1$1$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    const-string v0, "spring onAnimationEnd"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$1$1$1$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$setSpringAnim$p(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Lcom/honeyspace/transition/anim/RectFSpringAnim;)V

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$getCurrentShellAnimator$1$1$1$1;->$_animSet:Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->end()V

    return-void
.end method
