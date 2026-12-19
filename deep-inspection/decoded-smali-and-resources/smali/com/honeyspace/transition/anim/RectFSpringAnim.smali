.class public Lcom/honeyspace/transition/anim/RectFSpringAnim;
.super Lcom/honeyspace/transition/utils/ReleaseCheck;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion;,
        Lcom/honeyspace/transition/anim/RectFSpringAnim$DefaultSpringConfig;,
        Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;,
        Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;,
        Lcom/honeyspace/transition/anim/RectFSpringAnim$Tracking;
    }
.end annotation


# static fields
.field private static final CURRENT_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field public static final Companion:Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion;

.field public static final MAX_TOP_RATIO:F = 0.5f

.field private static final RECT_CENTER_X:Landroidx/dynamicanimation/animation/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/dynamicanimation/animation/o;"
        }
    .end annotation
.end field

.field private static final RECT_SCALE_PROGRESS:Landroidx/dynamicanimation/animation/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/dynamicanimation/animation/o;"
        }
    .end annotation
.end field

.field private static final RECT_Y:Landroidx/dynamicanimation/animation/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/dynamicanimation/animation/o;"
        }
    .end annotation
.end field

.field public static final TRACKING_BOTTOM:I = 0x2

.field public static final TRACKING_CENTER:I = 0x1

.field public static final TRACKING_DYNAMIC:I = 0x3

.field public static final TRACKING_TOP:I


# instance fields
.field private final animatorListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/animation/Animator$AnimatorListener;",
            ">;"
        }
    .end annotation
.end field

.field private animsStarted:Z

.field private currentCenterX:F

.field private final currentRect:Landroid/graphics/RectF;

.field private currentScaleProgress:F

.field private currentY:F

.field private final dampingX:F

.field private final dampingY:F

.field private final displayHeight:I

.field private final maxVelocityPxPerS:I

.field private final minVisChange:F

.field private final onUpdateListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;",
            ">;"
        }
    .end annotation
.end field

.field private final rectDamping:F

.field private rectScaleAnim:Landroidx/dynamicanimation/animation/q;

.field private rectScaleAnimEnded:Z

.field private final rectStiffness:F

.field private rectXAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/transition/anim/FlingSpringAnim<",
            "Lcom/honeyspace/transition/anim/RectFSpringAnim;",
            ">;"
        }
    .end annotation
.end field

.field private rectXAnimEnded:Z

.field private rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/transition/anim/FlingSpringAnim<",
            "Lcom/honeyspace/transition/anim/RectFSpringAnim;",
            ">;"
        }
    .end annotation
.end field

.field private rectYAnimEnded:Z

.field private final startRect:Landroid/graphics/RectF;

.field private final stiffnessX:F

.field private final stiffnessY:F

.field private final targetRect:Landroid/graphics/RectF;

.field private final tracking:I

.field private final trackingTopRatio:F


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->Companion:Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion;

    new-instance v0, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion$RECT_CENTER_X$1;

    invoke-direct {v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion$RECT_CENTER_X$1;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->RECT_CENTER_X:Landroidx/dynamicanimation/animation/o;

    new-instance v0, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion$RECT_Y$1;

    invoke-direct {v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion$RECT_Y$1;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->RECT_Y:Landroidx/dynamicanimation/animation/o;

    new-instance v0, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion$RECT_SCALE_PROGRESS$1;

    invoke-direct {v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$Companion$RECT_SCALE_PROGRESS$1;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->RECT_SCALE_PROGRESS:Landroidx/dynamicanimation/animation/o;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3f666666    # 0.9f

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->CURRENT_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;)V
    .locals 3

    const-string v0, "config"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/utils/ReleaseCheck;-><init>()V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentRect:Landroid/graphics/RectF;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->onUpdateListeners:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->animatorListeners:Ljava/util/List;

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getStartRect()Landroid/graphics/RectF;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->startRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getTargetRect()Landroid/graphics/RectF;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentCenterX:F

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getMinVisChange()F

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->minVisChange:F

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getMaxVelocityPxPerS()I

    move-result v1

    iput v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->maxVelocityPxPerS:I

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/honeyspace/transition/utils/ReleaseCheck;->setCanRelease(Z)V

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getTracking()I

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->tracking:I

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getStiffnessX()F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->stiffnessX:F

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getStiffnessY()F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->stiffnessY:F

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getRectStiffness()F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectStiffness:F

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getDampingX()F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->dampingX:F

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getDampingY()F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->dampingY:F

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getRectDamping()F

    move-result v2

    iput v2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectDamping:F

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->getDisplayHeight()I

    move-result p1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->displayHeight:I

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->getTrackingTopRatio()F

    move-result p1

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->trackingTopRatio:F

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->getTrackedYFromRect(Landroid/graphics/RectF;)F

    move-result p1

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    return-void
.end method

.method public static final synthetic access$getCURRENT_SCALE_INTERPOLATOR$cp()Landroid/view/animation/PathInterpolator;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->CURRENT_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    return-object v0
.end method

.method public static final synthetic access$getCurrentCenterX$p(Lcom/honeyspace/transition/anim/RectFSpringAnim;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentCenterX:F

    return p0
.end method

.method public static final synthetic access$getCurrentScaleProgress$p(Lcom/honeyspace/transition/anim/RectFSpringAnim;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentScaleProgress:F

    return p0
.end method

.method public static final synthetic access$getCurrentY$p(Lcom/honeyspace/transition/anim/RectFSpringAnim;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    return p0
.end method

.method public static final synthetic access$onUpdate(Lcom/honeyspace/transition/anim/RectFSpringAnim;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->onUpdate()V

    return-void
.end method

.method public static final synthetic access$setCurrentCenterX$p(Lcom/honeyspace/transition/anim/RectFSpringAnim;F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentCenterX:F

    return-void
.end method

.method public static final synthetic access$setCurrentScaleProgress$p(Lcom/honeyspace/transition/anim/RectFSpringAnim;F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentScaleProgress:F

    return-void
.end method

.method public static final synthetic access$setCurrentY$p(Lcom/honeyspace/transition/anim/RectFSpringAnim;F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    return-void
.end method

.method public static synthetic b(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->start$lambda$1(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void
.end method

.method public static synthetic c(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->start$lambda$0(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void
.end method

.method public static synthetic d(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->start$lambda$2(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void
.end method

.method private final dynamicY(Landroid/graphics/RectF;)F
    .locals 1

    iget v0, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->trackingTopRatio:F

    mul-float/2addr p1, p0

    add-float/2addr p1, v0

    return p1
.end method

.method private final getTrackedYFromRect(Landroid/graphics/RectF;)F
    .locals 2

    iget v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->tracking:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->dynamicY(Landroid/graphics/RectF;)F

    move-result p0

    goto :goto_0

    :cond_1
    iget p0, p1, Landroid/graphics/RectF;->bottom:F

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p0

    goto :goto_0

    :cond_3
    iget p0, p1, Landroid/graphics/RectF;->top:F

    :goto_0
    return p0
.end method

.method public static synthetic getTracking$annotations()V
    .locals 0

    return-void
.end method

.method private final getTrackingTopRatio()F
    .locals 3

    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    iget-object v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->displayHeight:I

    int-to-float p0, p0

    div-float/2addr v1, p0

    const/4 p0, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1, p0, v2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapRange(FFF)F

    move-result p0

    return p0
.end method

.method private final isEnded()Z
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectXAnimEnded:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnimEnded:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectScaleAnimEnded:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final maybeOnEnd()V
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->animsStarted:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->animsStarted:Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/utils/ReleaseCheck;->setCanRelease(Z)V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->animatorListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/Animator$AnimatorListener;

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-interface {v0, v1}, Landroid/animation/Animator$AnimatorListener;->onAnimationEnd(Landroid/animation/Animator;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final onTargetPositionChanged()V
    .locals 12

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectXAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    const-string v1, "rectXAnim"

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->getTargetPosition()F

    move-result v0

    iget-object v3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    cmpg-float v0, v0, v3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_0

    move v0, v4

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectXAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentCenterX:F

    iget-object v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual {v0, v1, v5, v4}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->updatePosition(FFZ)V

    goto :goto_1

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_1
    iget v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->tracking:I

    const-string v1, "rectYAnim"

    if-eqz v0, :cond_f

    if-eq v0, v4, :cond_b

    const/4 v5, 0x2

    if-eq v0, v5, :cond_7

    const/4 v5, 0x3

    if-eq v0, v5, :cond_3

    goto/16 :goto_2

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->getTargetPosition()F

    move-result v0

    iget-object v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-direct {p0, v5}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->dynamicY(Landroid/graphics/RectF;)F

    move-result v5

    cmpg-float v0, v0, v5

    if-nez v0, :cond_4

    move v3, v4

    :cond_4
    if-nez v3, :cond_12

    iget-object v4, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v4, :cond_5

    iget v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->dynamicY(Landroid/graphics/RectF;)F

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->updatePosition$default(Lcom/honeyspace/transition/anim/FlingSpringAnim;FFZILjava/lang/Object;)V

    goto/16 :goto_2

    :cond_5
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_6
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_7
    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->getTargetPosition()F

    move-result v0

    iget-object v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    iget v8, v5, Landroid/graphics/RectF;->bottom:F

    cmpg-float v0, v0, v8

    if-nez v0, :cond_8

    move v3, v4

    :cond_8
    if-nez v3, :cond_12

    iget-object v6, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v6, :cond_9

    iget v7, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    const/4 v9, 0x0

    const/4 v10, 0x4

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->updatePosition$default(Lcom/honeyspace/transition/anim/FlingSpringAnim;FFZILjava/lang/Object;)V

    goto :goto_2

    :cond_9
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_a
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_b
    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->getTargetPosition()F

    move-result v0

    iget-object v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    cmpg-float v0, v0, v5

    if-nez v0, :cond_c

    move v3, v4

    :cond_c
    if-nez v3, :cond_12

    iget-object v4, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v4, :cond_d

    iget v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->updatePosition$default(Lcom/honeyspace/transition/anim/FlingSpringAnim;FFZILjava/lang/Object;)V

    goto :goto_2

    :cond_d
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_e
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_f
    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->getTargetPosition()F

    move-result v0

    iget-object v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    iget v8, v5, Landroid/graphics/RectF;->top:F

    cmpg-float v0, v0, v8

    if-nez v0, :cond_10

    move v3, v4

    :cond_10
    if-nez v3, :cond_12

    iget-object v6, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v6, :cond_11

    iget v7, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    const/4 v9, 0x0

    const/4 v10, 0x4

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->updatePosition$default(Lcom/honeyspace/transition/anim/FlingSpringAnim;FFZILjava/lang/Object;)V

    goto :goto_2

    :cond_11
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_12
    :goto_2
    return-void

    :cond_13
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_14
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method private final onUpdate()V
    .locals 8

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->onUpdateListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_6

    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    iget v2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentScaleProgress:F

    iget-object v3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->startRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapRange(FFF)F

    move-result v2

    iget v3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->tracking:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    sget-object v3, Lcom/honeyspace/transition/anim/RectFSpringAnim;->CURRENT_SCALE_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    iget v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentScaleProgress:F

    invoke-virtual {v3, v5}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result v3

    goto :goto_0

    :cond_1
    iget v3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentScaleProgress:F

    :goto_0
    iget-object v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->startRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    iget-object v6, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    invoke-virtual {v0, v3, v5, v6}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapRange(FFF)F

    move-result v0

    iget v3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->tracking:I

    const/4 v5, 0x2

    if-eqz v3, :cond_5

    if-eq v3, v1, :cond_4

    if-eq v3, v5, :cond_3

    if-eq v3, v4, :cond_2

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentCenterX:F

    int-to-float v4, v5

    div-float/2addr v2, v4

    sub-float v4, v3, v2

    iget v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    iget v6, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->trackingTopRatio:F

    mul-float v7, v0, v6

    sub-float v7, v5, v7

    add-float/2addr v3, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    mul-float/2addr v2, v0

    add-float/2addr v2, v5

    invoke-virtual {v1, v4, v7, v3, v2}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentCenterX:F

    int-to-float v4, v5

    div-float/2addr v2, v4

    sub-float v4, v3, v2

    iget v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    sub-float v0, v5, v0

    add-float/2addr v3, v2

    invoke-virtual {v1, v4, v0, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_1

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentCenterX:F

    int-to-float v4, v5

    div-float/2addr v2, v4

    sub-float v5, v3, v2

    iget v6, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    div-float/2addr v0, v4

    sub-float v4, v6, v0

    add-float/2addr v3, v2

    add-float/2addr v6, v0

    invoke-virtual {v1, v5, v4, v3, v6}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_1

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentCenterX:F

    int-to-float v4, v5

    div-float/2addr v2, v4

    sub-float v4, v3, v2

    iget v5, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    add-float/2addr v3, v2

    add-float/2addr v0, v5

    invoke-virtual {v1, v4, v5, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    :goto_1
    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->onUpdateListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;

    iget-object v2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentScaleProgress:F

    invoke-interface {v1, v2, v3}, Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;->onUpdate(Landroid/graphics/RectF;F)V

    goto :goto_2

    :cond_6
    return-void
.end method

.method private static final start$lambda$0(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectXAnimEnded:Z

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->maybeOnEnd()V

    return-void
.end method

.method private static final start$lambda$1(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnimEnded:Z

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->maybeOnEnd()V

    return-void
.end method

.method private static final start$lambda$2(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectScaleAnimEnded:Z

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->maybeOnEnd()V

    return-void
.end method

.method private final windowAnimScale(Landroid/content/Context;)F
    .locals 0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method


# virtual methods
.method public final addAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    const-string v0, "animatorListener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->animatorListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final addOnUpdateListener(Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;)V
    .locals 1

    const-string v0, "onUpdateListener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->onUpdateListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final animateToFinalPosition(Landroid/graphics/Rect;)V
    .locals 1

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->onTargetPositionChanged()V

    :cond_0
    return-void
.end method

.method public final cancel()V
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->animsStarted:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->onUpdateListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;

    invoke-interface {v1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;->onCancel()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->end()V

    return-void
.end method

.method public final end()V
    .locals 8

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->animsStarted:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectXAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->end()V

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->end()V

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectScaleAnim:Landroidx/dynamicanimation/animation/q;

    const-string v3, "rectScaleAnim"

    if-eqz v0, :cond_2

    iget-object v4, v0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    iget-wide v4, v4, Landroidx/dynamicanimation/animation/r;->b:D

    const-wide/16 v6, 0x0

    cmpl-double v4, v4, v6

    if-lez v4, :cond_0

    move v4, v1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_5

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/q;->l()V

    goto :goto_1

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    const-string p0, "rectYAnim"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    const-string p0, "rectXAnim"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    :goto_1
    iput-boolean v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectXAnimEnded:Z

    iput-boolean v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnimEnded:Z

    iput-boolean v1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectScaleAnimEnded:Z

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->maybeOnEnd()V

    return-void
.end method

.method public final getTracking()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim;->tracking:I

    return p0
.end method

.method public final start(Landroid/content/Context;Landroid/graphics/PointF;)V
    .locals 21

    move-object/from16 v13, p0

    move-object/from16 v14, p2

    const-string v0, "context"

    move-object/from16 v15, p1

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "velocityPxPerMs"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v12, Lcom/honeyspace/transition/anim/c;

    const/4 v11, 0x0

    invoke-direct {v12, v13, v11}, Lcom/honeyspace/transition/anim/c;-><init>(Lcom/honeyspace/transition/anim/RectFSpringAnim;I)V

    new-instance v10, Lcom/honeyspace/transition/anim/c;

    const/4 v9, 0x1

    invoke-direct {v10, v13, v9}, Lcom/honeyspace/transition/anim/c;-><init>(Lcom/honeyspace/transition/anim/RectFSpringAnim;I)V

    iget v0, v14, Landroid/graphics/PointF;->x:F

    const/16 v1, 0x3e8

    int-to-float v1, v1

    mul-float/2addr v0, v1

    iget v2, v14, Landroid/graphics/PointF;->y:F

    mul-float/2addr v2, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->maxVelocityPxPerS:I

    invoke-static {v1, v3}, Lxn/s;->n(FI)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    mul-float v6, v0, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->maxVelocityPxPerS:I

    invoke-static {v0, v1}, Lxn/s;->n(FI)I

    move-result v0

    int-to-float v0, v0

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v1

    mul-float v16, v1, v0

    iget v4, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentCenterX:F

    iget-object v0, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v17

    new-instance v7, Lcom/honeyspace/transition/anim/FlingSpringAnim;

    sget-object v3, Lcom/honeyspace/transition/anim/RectFSpringAnim;->RECT_CENTER_X:Landroidx/dynamicanimation/animation/o;

    iget v2, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->minVisChange:F

    iget v1, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->dampingX:F

    iget v0, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->stiffnessX:F

    move/from16 v18, v0

    move-object v0, v7

    move/from16 v19, v1

    move-object/from16 v1, p0

    move/from16 v20, v2

    move-object/from16 v2, p1

    move-object v15, v7

    move/from16 v7, v20

    move/from16 v9, v17

    move-object/from16 v17, v10

    move/from16 v10, v19

    move/from16 v11, v18

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/transition/anim/FlingSpringAnim;-><init>(Ljava/lang/Object;Landroid/content/Context;Landroidx/dynamicanimation/animation/o;FFFFFFFFLandroidx/dynamicanimation/animation/h;)V

    iput-object v15, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectXAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    iget v4, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->currentY:F

    iget-object v0, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->targetRect:Landroid/graphics/RectF;

    invoke-direct {v13, v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->getTrackedYFromRect(Landroid/graphics/RectF;)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v9

    new-instance v15, Lcom/honeyspace/transition/anim/FlingSpringAnim;

    sget-object v3, Lcom/honeyspace/transition/anim/RectFSpringAnim;->RECT_Y:Landroidx/dynamicanimation/animation/o;

    iget v7, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->minVisChange:F

    iget v10, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->dampingY:F

    iget v11, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->stiffnessY:F

    move-object v0, v15

    move/from16 v6, v16

    move-object/from16 v12, v17

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/transition/anim/FlingSpringAnim;-><init>(Ljava/lang/Object;Landroid/content/Context;Landroidx/dynamicanimation/animation/o;FFFFFFFFLandroidx/dynamicanimation/animation/h;)V

    iput-object v15, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    iget-object v0, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->startRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    new-instance v2, Landroidx/dynamicanimation/animation/q;

    sget-object v3, Lcom/honeyspace/transition/anim/RectFSpringAnim;->RECT_SCALE_PROGRESS:Landroidx/dynamicanimation/animation/o;

    invoke-direct {v2, v13, v3}, Landroidx/dynamicanimation/animation/q;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V

    new-instance v3, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v3, v1}, Landroidx/dynamicanimation/animation/r;-><init>(F)V

    iget v4, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectDamping:F

    invoke-virtual {v3, v4}, Landroidx/dynamicanimation/animation/r;->a(F)V

    iget v4, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectStiffness:F

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->windowAnimScale(Landroid/content/Context;)F

    move-result v5

    div-float/2addr v4, v5

    invoke-virtual {v3, v4}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iput-object v3, v2, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    iget v3, v14, Landroid/graphics/PointF;->y:F

    mul-float/2addr v3, v0

    iput v3, v2, Landroidx/dynamicanimation/animation/k;->a:F

    iput v1, v2, Landroidx/dynamicanimation/animation/k;->g:F

    invoke-virtual {v2, v0}, Landroidx/dynamicanimation/animation/k;->e(F)V

    new-instance v0, Lcom/honeyspace/transition/anim/c;

    const/4 v1, 0x2

    invoke-direct {v0, v13, v1}, Lcom/honeyspace/transition/anim/c;-><init>(Lcom/honeyspace/transition/anim/RectFSpringAnim;I)V

    invoke-virtual {v2, v0}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    iput-object v2, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectScaleAnim:Landroidx/dynamicanimation/animation/q;

    const/4 v0, 0x0

    invoke-virtual {v13, v0}, Lcom/honeyspace/transition/utils/ReleaseCheck;->setCanRelease(Z)V

    const/4 v0, 0x1

    iput-boolean v0, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->animsStarted:Z

    iget-object v0, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectXAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->start()V

    iget-object v0, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectYAnim:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->start()V

    iget-object v0, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->rectScaleAnim:Landroidx/dynamicanimation/animation/q;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/q;->i()V

    iget-object v0, v13, Lcom/honeyspace/transition/anim/RectFSpringAnim;->animatorListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/animation/Animator$AnimatorListener;

    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-interface {v1, v2}, Landroid/animation/Animator$AnimatorListener;->onAnimationStart(Landroid/animation/Animator;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->end()V

    :cond_1
    return-void

    :cond_2
    const-string v0, "rectScaleAnim"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    const-string v0, "rectYAnim"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    const-string v0, "rectXAnim"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
