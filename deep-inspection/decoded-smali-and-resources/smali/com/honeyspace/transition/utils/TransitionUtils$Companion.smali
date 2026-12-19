.class public final Lcom/honeyspace/transition/utils/TransitionUtils$Companion;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/utils/TransitionUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;-><init>()V

    return-void
.end method

.method public static synthetic areAllTargetsTranslucent$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->areAllTargetsTranslucent([Landroid/view/RemoteAnimationTarget;I)Z

    move-result p0

    return p0
.end method

.method private final getProgress(FFF)F
    .locals 0

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    sub-float/2addr p3, p2

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    div-float/2addr p0, p1

    return p0
.end method

.method private final getScreenSize(I)Landroid/graphics/Rect;
    .locals 2

    rem-int/lit8 p1, p1, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    new-instance p1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getScreenHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getScreenWidth()I

    move-result p0

    invoke-direct {p1, v1, v1, v0, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getScreenWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getScreenHeight()I

    move-result p0

    invoke-direct {p1, v1, v1, v0, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    :goto_0
    return-object p1
.end method

.method private final getTargetSize(Landroid/view/RemoteAnimationTarget;I)Landroid/graphics/Rect;
    .locals 2

    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p1, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iget-object v1, p1, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    if-eqz v1, :cond_0

    iget-object p1, p1, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_0

    :cond_0
    iget-object v1, p1, Landroid/view/RemoteAnimationTarget;->position:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object p1, p1, Landroid/view/RemoteAnimationTarget;->position:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Rect;->offsetTo(II)V

    :goto_0
    if-eqz p2, :cond_2

    rem-int/lit8 p1, p2, 0x2

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getScreenHeight()I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getScreenWidth()I

    move-result v1

    rsub-int/lit8 p2, p2, 0x4

    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->rotateBounds$transition_release(Landroid/graphics/Rect;III)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getScreenWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getScreenHeight()I

    move-result v1

    rsub-int/lit8 p2, p2, 0x4

    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->rotateBounds$transition_release(Landroid/graphics/Rect;III)V

    :cond_2
    :goto_1
    return-object v0
.end method

.method public static synthetic getWindowTargetBounds$default(Lcom/honeyspace/transition/utils/TransitionUtils$Companion;[Landroid/view/RemoteAnimationTarget;IIZILjava/lang/Object;)Landroid/graphics/Rect;
    .locals 1

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move p4, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getWindowTargetBounds([Landroid/view/RemoteAnimationTarget;IIZ)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method private final pxFromDp(FLandroid/util/DisplayMetrics;)I
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1
    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->pxFromDp(FLandroid/util/DisplayMetrics;F)I

    move-result p0

    return p0
.end method

.method private final pxFromDp(FLandroid/util/DisplayMetrics;F)I
    .locals 1

    const/4 v0, 0x1

    .line 2
    invoke-static {v0, p1, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    mul-float/2addr p2, p3

    const/4 p3, 0x0

    cmpg-float p1, p1, p3

    if-gez p1, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    .line 3
    :cond_0
    invoke-direct {p0, p2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->roundPxValueFromFloat(F)I

    move-result p0

    :goto_0
    return p0
.end method

.method private final roundPxValueFromFloat(F)I
    .locals 4

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    sub-double/2addr v0, v2

    double-to-float p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v0, 0x38d1b717    # 1.0E-4f

    cmpg-float p0, p0, v0

    if-gez p0, :cond_0

    add-float/2addr p1, v0

    :cond_0
    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final areAllTargetsTranslucent([Landroid/view/RemoteAnimationTarget;I)Z
    .locals 5

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    iget v4, v3, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne v4, p2, :cond_0

    iget-boolean v0, v3, Landroid/view/RemoteAnimationTarget;->isTranslucent:Z

    :cond_0
    if-eqz v0, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "areAllTargetsTranslucent - "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v0
.end method

.method public final boundToRange(FFF)F
    .locals 0

    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public final getCroppedInset(Landroid/view/RemoteAnimationTarget;F)Landroid/graphics/RectF;
    .locals 7

    const-string p0, "<this>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p1, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    const-string v0, "localBounds"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p1, Landroid/view/RemoteAnimationTarget;->contentInsets:Landroid/graphics/Rect;

    const-string v2, "contentInsets"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->insets(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p0

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    sget-object v1, Lcom/honeyspace/ui/common/taskScene/AutoFitType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/AutoFitType;

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move v3, p2

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskScene/FitType;->getSrcShrinkCropBounds$default(Lcom/honeyspace/ui/common/taskScene/FitType;Landroid/graphics/RectF;FIILjava/lang/Object;)Landroid/graphics/RectF;

    move-result-object p0

    iget-object p1, p1, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-static {p2, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->between(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public final getDimenByName(Ljava/lang/String;Landroid/content/res/Resources;I)I
    .locals 2

    const-string v0, "res"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dimen"

    const-string v1, "android"

    invoke-virtual {p2, p1, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_0

    :cond_0
    int-to-float p1, p3

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->pxFromDp(FLandroid/util/DisplayMetrics;)I

    move-result p0

    :goto_0
    return p0
.end method

.method public final getRotationChange([Landroid/view/RemoteAnimationTarget;II)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    iget v4, v3, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne v4, p2, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    move v4, v0

    :goto_1
    if-eqz v4, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_2
    if-nez v3, :cond_3

    goto :goto_3

    :cond_3
    iget-object p1, v3, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    iget-object p1, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {p1}, Landroid/app/WindowConfiguration;->getDisplayRotation()I

    move-result p1

    sub-int p2, p1, p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[getRotationChange] home-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", app-"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-gez p2, :cond_4

    add-int/lit8 p2, p2, 0x4

    :cond_4
    return p2

    :cond_5
    :goto_3
    return v0
.end method

.method public final getScreenHeight()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/utils/TransitionUtils;->access$getScreenHeight$cp()I

    move-result p0

    return p0
.end method

.method public final getScreenWidth()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/utils/TransitionUtils;->access$getScreenWidth$cp()I

    move-result p0

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/utils/TransitionUtils;->access$getTag$cp()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getWindowTargetBounds([Landroid/view/RemoteAnimationTarget;IIZ)Landroid/graphics/Rect;
    .locals 7

    const/4 v0, 0x1

    xor-int/2addr p4, v0

    if-eqz p1, :cond_5

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, p1, v4

    iget v6, v5, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne v6, p4, :cond_0

    move v6, v0

    goto :goto_1

    :cond_0
    move v6, v3

    :goto_1
    if-eqz v6, :cond_1

    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-gt p1, v0, :cond_4

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    sget-object p1, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    invoke-static {v1}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/view/RemoteAnimationTarget;

    invoke-direct {p1, p4, p2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getTargetSize(Landroid/view/RemoteAnimationTarget;I)Landroid/graphics/Rect;

    move-result-object p1

    goto :goto_3

    :cond_4
    :goto_2
    sget-object p1, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    invoke-direct {p1, p3}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getScreenSize(I)Landroid/graphics/Rect;

    move-result-object p1

    :goto_3
    if-nez p1, :cond_6

    :cond_5
    invoke-direct {p0, p3}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getScreenSize(I)Landroid/graphics/Rect;

    move-result-object p1

    :cond_6
    return-object p1
.end method

.method public final init(Landroid/view/View;)V
    .locals 1

    const-string v0, "target"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->setScreenWidth(I)V

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->setScreenHeight(I)V

    return-void
.end method

.method public final isLauncherClosing([Landroid/view/RemoteAnimationTarget;)Z
    .locals 2

    if-eqz p1, :cond_2

    invoke-static {p1}, Lzn/a;->O([Ljava/lang/Object;)Lx0/f;

    move-result-object p0

    :cond_0
    invoke-virtual {p0}, Lx0/f;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lx0/f;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/RemoteAnimationTarget;

    iget v0, p1, Landroid/view/RemoteAnimationTarget;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object p1, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz p1, :cond_1

    iget-object p1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-static {}, Lcom/honeyspace/transition/utils/TransitionUtils;->access$getLauncherComponentName$cp()Landroid/content/ComponentName;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public final mapBoundToRange(FFFFFLandroid/view/animation/Interpolator;)F
    .locals 7

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->boundToRange(FFF)F

    move-result v1

    invoke-static {p6}, Lgi/k;->j(Ljava/lang/Object;)V

    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result p0

    return p0
.end method

.method public final mapRange(FFF)F
    .locals 0

    invoke-static {p3, p2, p1, p2}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p0

    return p0
.end method

.method public final mapToRange(FFFFFLandroid/view/animation/Interpolator;)F
    .locals 3

    const-string v0, "interpolator"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    cmpg-float v0, p2, p3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_3

    cmpg-float v0, p4, p5

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getProgress(FFF)F

    move-result p1

    invoke-interface {p6, p1}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p1

    invoke-virtual {p0, p1, p4, p5}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapRange(FFF)F

    move-result p0

    return p0

    :cond_3
    :goto_2
    const-string p1, "mapToRange: range has 0 length"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return p4
.end method

.method public final rotateBounds$transition_release(Landroid/graphics/Rect;III)V
    .locals 1

    const-string p0, "inOutBounds"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    rem-int/lit8 p4, p4, 0x4

    add-int/lit8 p4, p4, 0x4

    rem-int/lit8 p4, p4, 0x4

    iget p0, p1, Landroid/graphics/Rect;->left:I

    const/4 v0, 0x1

    if-eq p4, v0, :cond_2

    const/4 v0, 0x2

    if-eq p4, v0, :cond_1

    const/4 p2, 0x3

    if-eq p4, p2, :cond_0

    return-void

    :cond_0
    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    sub-int p2, p3, p2

    iput p2, p1, Landroid/graphics/Rect;->left:I

    iget p2, p1, Landroid/graphics/Rect;->right:I

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    iget p2, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr p3, p2

    iput p3, p1, Landroid/graphics/Rect;->right:I

    iput p0, p1, Landroid/graphics/Rect;->top:I

    return-void

    :cond_1
    iget p3, p1, Landroid/graphics/Rect;->right:I

    sub-int p3, p2, p3

    iput p3, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr p2, p0

    iput p2, p1, Landroid/graphics/Rect;->right:I

    return-void

    :cond_2
    iget p3, p1, Landroid/graphics/Rect;->top:I

    iput p3, p1, Landroid/graphics/Rect;->left:I

    iget p3, p1, Landroid/graphics/Rect;->right:I

    sub-int p3, p2, p3

    iput p3, p1, Landroid/graphics/Rect;->top:I

    iget p3, p1, Landroid/graphics/Rect;->bottom:I

    iput p3, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr p2, p0

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method public final scaleRectAboutCenter(Landroid/graphics/Rect;F)V
    .locals 3

    const-string p0, "r"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 p0, 0x3f800000    # 1.0f

    cmpg-float p0, p2, p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    neg-int v1, p0

    neg-int v2, v0

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    iget v1, p1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    mul-float/2addr v1, p2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p1, Landroid/graphics/Rect;->left:I

    iget v1, p1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p1, Landroid/graphics/Rect;->top:I

    iget v1, p1, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p1, Landroid/graphics/Rect;->right:I

    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v1, v2

    float-to-int p2, v1

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1, p0, v0}, Landroid/graphics/Rect;->offset(II)V

    :cond_1
    return-void
.end method

.method public final scaleRectFAboutCenter(Landroid/graphics/RectF;F)V
    .locals 1

    const-string v0, "r"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0, p1, p2, p2}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->scaleRectFAboutCenter(Landroid/graphics/RectF;FF)V

    return-void
.end method

.method public final scaleRectFAboutCenter(Landroid/graphics/RectF;FF)V
    .locals 3

    const-string p0, "r"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p0

    .line 3
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    neg-float v1, p0

    neg-float v2, v0

    .line 4
    invoke-virtual {p1, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 5
    iget v1, p1, Landroid/graphics/RectF;->left:F

    mul-float/2addr v1, p2

    iput v1, p1, Landroid/graphics/RectF;->left:F

    .line 6
    iget v1, p1, Landroid/graphics/RectF;->top:F

    mul-float/2addr v1, p3

    iput v1, p1, Landroid/graphics/RectF;->top:F

    .line 7
    iget v1, p1, Landroid/graphics/RectF;->right:F

    mul-float/2addr v1, p2

    iput v1, p1, Landroid/graphics/RectF;->right:F

    .line 8
    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    .line 9
    invoke-virtual {p1, p0, v0}, Landroid/graphics/RectF;->offset(FF)V

    return-void
.end method

.method public final setScreenHeight(I)V
    .locals 0

    invoke-static {p1}, Lcom/honeyspace/transition/utils/TransitionUtils;->access$setScreenHeight$cp(I)V

    return-void
.end method

.method public final setScreenWidth(I)V
    .locals 0

    invoke-static {p1}, Lcom/honeyspace/transition/utils/TransitionUtils;->access$setScreenWidth$cp(I)V

    return-void
.end method

.method public final transformMatrix(Landroid/graphics/RectF;I)Landroid/graphics/Matrix;
    .locals 2

    const-string p0, "windowBounds"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Landroid/graphics/Matrix;

    invoke-direct {p0}, Landroid/graphics/Matrix;-><init>()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_2

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    const/4 v0, 0x3

    if-eq p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p2, 0x42b40000    # 90.0f

    invoke-virtual {p0, p2}, Landroid/graphics/Matrix;->postRotate(F)Z

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    invoke-virtual {p0, p1, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    :cond_1
    const/high16 p2, 0x43340000    # 180.0f

    invoke-virtual {p0, p2}, Landroid/graphics/Matrix;->postRotate(F)Z

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    invoke-virtual {p0, p2, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    :cond_2
    const/high16 p2, -0x3d4c0000    # -90.0f

    invoke-virtual {p0, p2}, Landroid/graphics/Matrix;->postRotate(F)Z

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    invoke-virtual {p0, v1, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :goto_0
    return-object p0
.end method
