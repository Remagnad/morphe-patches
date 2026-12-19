.class public final Lcom/honeyspace/transition/remote/RemoteFadeOutAnimationListener;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private firstFrame:Z

.field private final target:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/floating/FloatingIconView;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;)V
    .locals 2

    const-string v0, "floatingView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/transition/remote/RemoteFadeOutAnimationListener;->firstFrame:Z

    new-instance v0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    const/4 v1, 0x0

    invoke-direct {v0, p2, p3, v1, p1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;-><init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V

    iput-object v0, p0, Lcom/honeyspace/transition/remote/RemoteFadeOutAnimationListener;->target:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    const-string v0, "valueAnimator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    invoke-direct {v0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;-><init>()V

    iget-boolean v1, p0, Lcom/honeyspace/transition/remote/RemoteFadeOutAnimationListener;->firstFrame:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/honeyspace/transition/remote/RemoteFadeOutAnimationListener;->target:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getUnfilteredApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    if-eqz v1, :cond_0

    array-length v3, v1

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v1, v4

    iget-object v5, v5, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v5}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->show(Landroid/view/SurfaceControl;)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    iput-boolean v2, p0, Lcom/honeyspace/transition/remote/RemoteFadeOutAnimationListener;->firstFrame:Z

    :cond_1
    const/4 v1, 0x1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    sub-float/2addr v1, p1

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteFadeOutAnimationListener;->target:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {p0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object p0

    array-length p1, p0

    :goto_1
    if-ge v2, p1, :cond_2

    aget-object v3, p0, v2

    iget-object v3, v3, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v3, v1}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setAlpha(Landroid/view/SurfaceControl;F)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->apply()V

    return-void
.end method
