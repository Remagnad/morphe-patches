.class public final synthetic Lcom/honeyspace/gesture/recentsanimation/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Landroid/view/RemoteAnimationTarget;

.field public final synthetic h:Landroid/view/RemoteAnimationTarget;

.field public final synthetic i:Lcom/honeyspace/transition/utils/SurfaceTransaction;


# direct methods
.method public synthetic constructor <init>(Landroid/view/RemoteAnimationTarget;Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/b;->e:Landroid/view/RemoteAnimationTarget;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/b;->h:Landroid/view/RemoteAnimationTarget;

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/b;->i:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/b;->h:Landroid/view/RemoteAnimationTarget;

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/b;->i:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/b;->e:Landroid/view/RemoteAnimationTarget;

    invoke-static {p0, v0, v1, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->b(Landroid/view/RemoteAnimationTarget;Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/animation/ValueAnimator;)V

    return-void
.end method
