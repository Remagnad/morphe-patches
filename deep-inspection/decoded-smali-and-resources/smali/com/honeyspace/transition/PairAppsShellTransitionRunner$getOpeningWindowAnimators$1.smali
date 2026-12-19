.class public final Lcom/honeyspace/transition/PairAppsShellTransitionRunner$getOpeningWindowAnimators$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->getOpeningWindowAnimators([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$getOpeningWindowAnimators$1;->$targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner$getOpeningWindowAnimators$1;->$targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {p0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->release()V

    return-void
.end method
