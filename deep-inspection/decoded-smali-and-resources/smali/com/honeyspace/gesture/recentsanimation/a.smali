.class public final synthetic Lcom/honeyspace/gesture/recentsanimation/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Lcom/honeyspace/transition/utils/SurfaceTransaction;

.field public final synthetic h:Landroid/view/RemoteAnimationTarget;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/a;->e:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/a;->h:Landroid/view/RemoteAnimationTarget;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/a;->e:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/a;->h:Landroid/view/RemoteAnimationTarget;

    invoke-static {v0, p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->a(Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/view/RemoteAnimationTarget;Landroid/animation/ValueAnimator;)V

    return-void
.end method
