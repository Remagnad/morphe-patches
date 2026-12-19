.class public final Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final animateToFinalPosition(Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->getLeashController(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->animateToFinalPosition(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    return-void
.end method

.method public static final clearLeashInfo(Landroid/view/RemoteAnimationTarget;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;

    invoke-direct {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;-><init>()V

    invoke-virtual {v0, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->clear(Landroid/view/RemoteAnimationTarget;)V

    return-void
.end method

.method private static final getLeashApplier(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;

    invoke-direct {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;-><init>()V

    invoke-virtual {v0, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->getSurfaceTransactionApplier(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    move-result-object p0

    return-object p0
.end method

.method private static final getLeashController(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashController;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;

    invoke-direct {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;-><init>()V

    invoke-virtual {v0, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->getLeashController(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashController;

    move-result-object p0

    return-object p0
.end method

.method public static final getLeashInfo(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    new-instance v1, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;

    invoke-direct {v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;-><init>()V

    invoke-virtual {v1, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->getLeashInfo(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;-><init>(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    return-object v0
.end method

.method public static final setApplierView(Landroid/view/RemoteAnimationTarget;Landroid/view/View;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;

    invoke-direct {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->setTargetView(Landroid/view/RemoteAnimationTarget;Landroid/view/View;)V

    return-void
.end method

.method public static final setLeashInfo(Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->getLeashInfo(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object v0

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v1, p0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v2, "leash"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->asMatrix()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getSrcRect()Landroid/graphics/RectF;

    move-result-object v2

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getCornerRadius()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->getLeashApplier(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;->scheduleApply(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    sget-object v1, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->apply()V

    :cond_1
    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;

    invoke-direct {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;-><init>()V

    new-instance v1, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    invoke-direct {v1, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;-><init>(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->putLeashInfo(Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    :cond_2
    return-void
.end method

.method public static final updateLeashInfo(Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->getLeashController(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->updateLeashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    return-void
.end method
