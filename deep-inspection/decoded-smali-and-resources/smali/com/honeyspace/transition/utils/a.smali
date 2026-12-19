.class public final synthetic Lcom/honeyspace/transition/utils/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Z

.field public final synthetic h:Lcom/honeyspace/sdk/HoneyScreen;

.field public final synthetic i:Landroid/view/RemoteAnimationTarget;


# direct methods
.method public synthetic constructor <init>(ZLcom/honeyspace/sdk/HoneyScreen;Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/honeyspace/transition/utils/a;->e:Z

    iput-object p2, p0, Lcom/honeyspace/transition/utils/a;->h:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object p3, p0, Lcom/honeyspace/transition/utils/a;->i:Landroid/view/RemoteAnimationTarget;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/utils/a;->h:Lcom/honeyspace/sdk/HoneyScreen;

    iget-object v1, p0, Lcom/honeyspace/transition/utils/a;->i:Landroid/view/RemoteAnimationTarget;

    iget-boolean p0, p0, Lcom/honeyspace/transition/utils/a;->e:Z

    invoke-static {p0, v0, v1, p1}, Lcom/honeyspace/transition/utils/HomeLaunchTransitionFromRecents;->a(ZLcom/honeyspace/sdk/HoneyScreen;Landroid/view/RemoteAnimationTarget;Landroid/animation/ValueAnimator;)V

    return-void
.end method
