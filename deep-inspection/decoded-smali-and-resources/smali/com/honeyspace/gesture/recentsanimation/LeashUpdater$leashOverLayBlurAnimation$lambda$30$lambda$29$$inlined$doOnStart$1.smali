.class public final Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnStart$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->leashOverLayBlurAnimation(ZJI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $releaseCheck$inlined:Lcom/honeyspace/transition/utils/ReleaseCheck;

.field final synthetic $transaction$inlined:Lcom/honeyspace/transition/utils/SurfaceTransaction;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/utils/ReleaseCheck;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnStart$1;->$releaseCheck$inlined:Lcom/honeyspace/transition/utils/ReleaseCheck;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnStart$1;->$transaction$inlined:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnStart$1;->$releaseCheck$inlined:Lcom/honeyspace/transition/utils/ReleaseCheck;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/honeyspace/transition/utils/ReleaseCheck;->setCanRelease(Z)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnStart$1;->$transaction$inlined:Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setEarlyWakeupStart()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-void
.end method
