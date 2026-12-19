.class public final Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$Companion;
    }
.end annotation


# static fields
.field private static final BLUR_AMOUNT:I = 0x28

.field private static final BLUR_DURATION_MS:J = 0xfaL

.field public static final Companion:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$Companion;

.field private static final HOME_ANIM_TO_OVERVIEW_DURATION:J = 0xbeL

.field private static final LEASH_LAUNCHER_LAYER:I = 0x1

.field private static final LEASH_OVERLAY_LAYER:I = 0x3

.field private static final LEASH_RECENT_LAYER:I = 0x2


# instance fields
.field private appearedRecentTarget:Landroid/view/RemoteAnimationTarget;

.field private final apps:[Landroid/view/RemoteAnimationTarget;

.field private final croppedInset:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private homeToRecentAnimator:Landroid/animation/Animator;

.field private lastUpdateInfo:Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

.field private final listCroppedInset:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final nonApps:[Landroid/view/RemoteAnimationTarget;

.field private overlayBlurOn:Z

.field private final tag:Ljava/lang/String;

.field private final targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

.field private windowBoundsInsets:Landroid/graphics/Insets;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->Companion:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/PointF;Landroid/graphics/PointF;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 6

    const-string v0, "targets"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "apps"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nonApps"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "typeSceneScale"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listSceneScale"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apps:[Landroid/view/RemoteAnimationTarget;

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->nonApps:[Landroid/view/RemoteAnimationTarget;

    const-string p1, "LeashUpdater"

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->tag:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-static {p1, p1, p1, p1}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object p3

    const-string v0, "of(0, 0, 0, 0)"

    invoke-static {p3, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->windowBoundsInsets:Landroid/graphics/Insets;

    array-length p3, p2

    move v0, p1

    move v1, v0

    :goto_0
    if-ge v0, p3, :cond_0

    aget-object v2, p2, v0

    add-int/lit8 v3, v1, 0x1

    new-instance v4, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v2, v2, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v5, "target.leash"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    const v5, 0x7fffffff

    sub-int/2addr v5, v1

    invoke-virtual {v2, v5}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setLayer(I)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-virtual {v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->apply()V

    add-int/lit8 v0, v0, 0x1

    move v1, v3

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apps:[Landroid/view/RemoteAnimationTarget;

    new-instance p3, Ljava/util/ArrayList;

    array-length v0, p2

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    array-length v0, p2

    move v1, p1

    :goto_1
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, v2, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-direct {v3, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    new-instance v4, Landroid/graphics/RectF;

    iget-object v2, v2, Landroid/view/RemoteAnimationTarget;->contentInsets:Landroid/graphics/Rect;

    invoke-direct {v4, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-static {v3, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-interface {p3, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    iget-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apps:[Landroid/view/RemoteAnimationTarget;

    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    array-length v1, p2

    :goto_2
    if-ge p1, v1, :cond_2

    aget-object v2, p2, p1

    new-instance v3, Landroid/graphics/RectF;

    iget-object v2, v2, Landroid/view/RemoteAnimationTarget;->startBounds:Landroid/graphics/Rect;

    invoke-direct {v3, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v2

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRectF(Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-static {v3, v4, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->removeWindowInsets(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apps:[Landroid/view/RemoteAnimationTarget;

    invoke-direct {p0, p1, p3, v0, p4}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getCroppedInsets([Landroid/view/RemoteAnimationTarget;Ljava/util/List;Ljava/util/List;Landroid/graphics/PointF;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->croppedInset:Ljava/util/List;

    iget-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apps:[Landroid/view/RemoteAnimationTarget;

    invoke-direct {p0, p1, p3, v0, p5}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getCroppedInsets([Landroid/view/RemoteAnimationTarget;Ljava/util/List;Ljava/util/List;Landroid/graphics/PointF;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->listCroppedInset:Ljava/util/List;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/view/RemoteAnimationTarget;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->leashOverLayBlurAnimation$lambda$30$lambda$29$lambda$28(Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/view/RemoteAnimationTarget;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final apply(Landroid/view/View;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V
    .locals 0

    invoke-static {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashControllerKtKt;->getValidSurfaceControl(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance p1, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct {p1, p0}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;->scheduleApply(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    invoke-virtual {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->apply()V

    :cond_1
    return-void
.end method

.method public static synthetic b(Landroid/view/RemoteAnimationTarget;Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->playHomeToRecentAnimation$lambda$11$lambda$10(Landroid/view/RemoteAnimationTarget;Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final getCroppedInsets([Landroid/view/RemoteAnimationTarget;Ljava/util/List;Ljava/util/List;Landroid/graphics/PointF;)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/view/RemoteAnimationTarget;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Landroid/graphics/PointF;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    array-length v1, v0

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_2

    array-length v1, v0

    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    array-length v2, v0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v5, v0, v3

    add-int/lit8 v6, v4, 0x1

    move-object/from16 v7, p3

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/RectF;

    move-object/from16 v9, p4

    invoke-static {v8, v9}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaleRectSize(Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v8

    invoke-static {v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Landroid/graphics/RectF;)F

    move-result v12

    sget-object v10, Lcom/honeyspace/ui/common/taskScene/AutoFitType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/AutoFitType;

    move-object/from16 v8, p2

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Landroid/graphics/RectF;

    const/4 v13, 0x0

    const/4 v14, 0x4

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lcom/honeyspace/ui/common/taskScene/FitType;->getSrcShrinkCropBounds$default(Lcom/honeyspace/ui/common/taskScene/FitType;Landroid/graphics/RectF;FIILjava/lang/Object;)Landroid/graphics/RectF;

    move-result-object v4

    new-instance v10, Landroid/graphics/RectF;

    iget-object v5, v5, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-direct {v10, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-static {v10, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->between(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_0

    :cond_1
    return-object v1

    :cond_2
    :goto_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apps:[Landroid/view/RemoteAnimationTarget;

    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    array-length v2, v0

    :goto_2
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    return-object v1
.end method

.method public static synthetic leashOverLayBlurAnimation$default(Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;ZJIILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const-wide/16 p2, 0xfa

    :cond_0
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_1

    const/4 p4, 0x3

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->leashOverLayBlurAnimation(ZJI)V

    return-void
.end method

.method private static final leashOverLayBlurAnimation$lambda$30$lambda$29$lambda$28(Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/view/RemoteAnimationTarget;Landroid/animation/ValueAnimator;)V
    .locals 2

    const-string v0, "$transaction"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$_target"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object p0

    iget-object v0, p1, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    const-string v1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {p2, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, v0, p2}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setBackgroundBlurRadius(Landroid/view/SurfaceControl;I)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    iget-object p1, p1, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->setOpaque(Landroid/view/SurfaceControl;Z)Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->apply()V

    return-void
.end method

.method private static final playHomeToRecentAnimation$lambda$11$lambda$10(Landroid/view/RemoteAnimationTarget;Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/animation/ValueAnimator;)V
    .locals 4

    const-string v0, "$transaction"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    const-string v1, "it.leash"

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object p0

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v2

    invoke-virtual {p0, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :cond_0
    if-eqz p1, :cond_1

    iget-object p0, p1, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object p0

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :cond_1
    invoke-virtual {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->apply()V

    return-void
.end method

.method public static synthetic updateAppTarget$default(Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;Landroid/graphics/RectF;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;Landroid/view/View;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->updateAppTarget(Landroid/graphics/RectF;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apps:[Landroid/view/RemoteAnimationTarget;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    invoke-static {v4}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->clearLeashInfo(Landroid/view/RemoteAnimationTarget;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->nonApps:[Landroid/view/RemoteAnimationTarget;

    array-length v0, p0

    :goto_1
    if-ge v2, v0, :cond_1

    aget-object v1, p0, v2

    invoke-static {v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->clearLeashInfo(Landroid/view/RemoteAnimationTarget;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public final getAppearedRecentTarget()Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->appearedRecentTarget:Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public final getApps()[Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apps:[Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public final getLastUpdateInfo()Lcom/honeyspace/gesture/recentsanimation/LeashInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->lastUpdateInfo:Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    return-object p0
.end method

.method public final getWindowBoundsInsets()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->windowBoundsInsets:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final hideAppearedLeashOverlayTarget(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getLeashOverlayTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v0, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v2, "it.leash"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setHide()Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apply(Landroid/view/View;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    const-string p1, "hideAppearedLeashOverlayTarget"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final hideHomeTarget(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getHomeTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v2, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v3, "it.leash"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setHide()Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apply(Landroid/view/View;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    iget-object p1, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hideHomeTarget, leash : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final hideRecentTarget(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getRecentTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v2, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v3, "recents.leash"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setHide()Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apply(Landroid/view/View;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    iget-object v0, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hideRecentTarget, hide leash : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", targetView: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final leashOverLayBlurAnimation(ZJI)V
    .locals 6

    iget-boolean v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->overlayBlurOn:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "leashOverLayBlurAnimation, blurOn: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->overlayBlurOn:Z

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getLeashOverlayTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    if-eqz v0, :cond_3

    const/16 v1, 0x28

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    move v3, v2

    goto :goto_0

    :cond_1
    move v3, v1

    :goto_0
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    new-instance p1, Lcom/honeyspace/transition/utils/ReleaseCheck;

    invoke-direct {p1}, Lcom/honeyspace/transition/utils/ReleaseCheck;-><init>()V

    const/4 v4, 0x1

    invoke-virtual {p1, v4}, Lcom/honeyspace/transition/utils/ReleaseCheck;->setCanRelease(Z)V

    const/4 v5, 0x2

    new-array v5, v5, [I

    aput v3, v5, v2

    aput v1, v5, v4

    invoke-static {v5}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object p3, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v2, "_target.leash"

    invoke-static {p3, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object p3

    invoke-virtual {p3, p4}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setLayer(I)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    new-instance p3, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnStart$1;

    invoke-direct {p3, p1, p2}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/transition/utils/ReleaseCheck;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    invoke-virtual {v1, p3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p3, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnEnd$1;

    invoke-direct {p3, p2, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater$leashOverLayBlurAnimation$lambda$30$lambda$29$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/transition/utils/SurfaceTransaction;Lcom/honeyspace/transition/utils/ReleaseCheck;)V

    invoke-virtual {v1, p3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p3, Lcom/honeyspace/gesture/recentsanimation/a;

    invoke-direct {p3, p2, v0}, Lcom/honeyspace/gesture/recentsanimation/a;-><init>(Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/view/RemoteAnimationTarget;)V

    invoke-virtual {v1, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->addReleaseCheck(Lcom/honeyspace/transition/utils/ReleaseCheck;)V

    :cond_3
    return-void
.end method

.method public final playHomeToRecentAnimation()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getHomeTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getRecentTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    const/4 v3, 0x2

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->homeToRecentAnimator:Landroid/animation/Animator;

    const-wide/16 v4, 0xbe

    invoke-virtual {v3, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance p0, Lcom/honeyspace/gesture/recentsanimation/b;

    invoke-direct {p0, v0, v1, v2}, Lcom/honeyspace/gesture/recentsanimation/b;-><init>(Landroid/view/RemoteAnimationTarget;Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    invoke-virtual {v3, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final setAppearedRecentTarget(Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->appearedRecentTarget:Landroid/view/RemoteAnimationTarget;

    return-void
.end method

.method public final setLastUpdateInfo(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->lastUpdateInfo:Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    return-void
.end method

.method public final setWindowBoundsInsets(Landroid/graphics/Insets;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->windowBoundsInsets:Landroid/graphics/Insets;

    return-void
.end method

.method public final showAppearedLeashOverlayTarget(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getLeashOverlayTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v0, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v2, "it.leash"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setLayer(I)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apply(Landroid/view/View;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    const-string p1, "showAppearedLeashOverlayTarget"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final showAppearedRecentTarget(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->appearedRecentTarget:Landroid/view/RemoteAnimationTarget;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v2, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v3, "appered.leash"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setLayer(I)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setShow()Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apply(Landroid/view/View;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    iget-object p1, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "showAppearedTarget, leash : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final showAppearedTargets(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;)V
    .locals 5

    const-string v0, "appeared"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p2, v2

    iget-object v3, v3, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v4, "appear.leash"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setShow()Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apply(Landroid/view/View;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    const-string p1, "showAppearedTargets"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final showHomeTarget(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getHomeTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v2, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v3, "it.leash"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setLayer(I)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setShow()Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apply(Landroid/view/View;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    iget-object p1, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "showHomeTarget, leash : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final showRecentTarget(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getRecentTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v1}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v2, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v3, "recents.leash"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setLayer(I)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setShow()Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apply(Landroid/view/View;Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    iget-object v0, v0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "showRecentTarget, show leash : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", targetView: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final targetRelease()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->homeToRecentAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->homeToRecentAnimator:Landroid/animation/Animator;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targets:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {p0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->release()V

    return-void
.end method

.method public final updateAppTarget(Landroid/graphics/RectF;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;Landroid/view/View;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    const-string v2, "drawPosition"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "windowBounds"

    move-object/from16 v10, p2

    invoke-static {v10, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "leashInfo"

    invoke-static {v8, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v11, v0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->apps:[Landroid/view/RemoteAnimationTarget;

    array-length v12, v11

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_0
    if-ge v14, v12, :cond_0

    aget-object v7, v11, v14

    add-int/lit8 v16, v15, 0x1

    invoke-virtual {v8, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->setDrawPosition(Landroid/graphics/RectF;)V

    iget-object v4, v7, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    const-string v2, "target.localBounds"

    invoke-static {v4, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, v7, Landroid/view/RemoteAnimationTarget;->startBounds:Landroid/graphics/Rect;

    const-string v2, "target.startBounds"

    invoke-static {v5, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v7, Landroid/view/RemoteAnimationTarget;->contentInsets:Landroid/graphics/Rect;

    const-string v2, "target.contentInsets"

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v7, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getStagePosition()I

    move-result v17

    move-object/from16 v2, p3

    move-object/from16 v3, p2

    move-object v13, v7

    move/from16 v7, v17

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->setInfo(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;I)V

    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->croppedInset:Ljava/util/List;

    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {v8, v2}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->setCroppedInset(Landroid/graphics/RectF;)V

    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->listCroppedInset:Ljava/util/List;

    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-virtual {v8, v2}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->setListCroppedInset(Landroid/graphics/RectF;)V

    invoke-static {v13, v9}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->setApplierView(Landroid/view/RemoteAnimationTarget;Landroid/view/View;)V

    invoke-static {v13, v8}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->updateLeashInfo(Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    add-int/lit8 v14, v14, 0x1

    move/from16 v15, v16

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->nonApps:[Landroid/view/RemoteAnimationTarget;

    array-length v2, v1

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v2, :cond_1

    aget-object v3, v1, v13

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getStartBounds()Landroid/graphics/RectF;

    move-result-object v4

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v4, v5}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    invoke-static {v3, v9}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->setApplierView(Landroid/view/RemoteAnimationTarget;Landroid/view/View;)V

    invoke-static {v3, v8}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->updateLeashInfo(Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_1
    iput-object v8, v0, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->lastUpdateInfo:Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    return-void
.end method
