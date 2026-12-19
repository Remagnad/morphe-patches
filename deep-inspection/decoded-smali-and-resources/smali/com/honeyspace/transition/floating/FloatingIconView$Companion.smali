.class public final Lcom/honeyspace/transition/floating/FloatingIconView$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/floating/FloatingIconView;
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
    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/floating/FloatingIconView;ZLandroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getFloatingIconView$lambda$2(Lcom/honeyspace/transition/floating/FloatingIconView;ZLandroid/view/ViewGroup;)V

    return-void
.end method

.method public static final synthetic access$getLocationBoundsForView(Lcom/honeyspace/transition/floating/FloatingIconView$Companion;Landroid/view/View;Landroid/view/View;ZLandroid/graphics/RectF;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getLocationBoundsForView(Landroid/view/View;Landroid/view/View;ZLandroid/graphics/RectF;I)V

    return-void
.end method

.method public static synthetic b(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getFakeFloatingView$lambda$5(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/ViewGroup;)V

    return-void
.end method

.method private final getDescendantCoordRelativeToAncestor(Landroid/view/View;Landroid/view/View;[FZ)F
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    move-object v1, p2

    :goto_0
    invoke-static {v1, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v1, :cond_3

    invoke-static {v1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getScrollX()I

    move-result v2

    int-to-float v2, v2

    neg-float v2, v2

    invoke-virtual {v1}, Landroid/view/View;->getScrollY()I

    move-result v3

    int-to-float v3, v3

    neg-float v3, v3

    invoke-direct {p0, p3, v2, v3}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->offsetPoints([FFF)V

    :cond_0
    if-nez p4, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v2, p3}, Landroid/graphics/Matrix;->mapPoints([F)V

    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, p3, v2, v3}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->offsetPoints([FFF)V

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v2

    mul-float/2addr v0, v2

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.View"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    goto :goto_0

    :cond_3
    return v0
.end method

.method private final getDrawable(Lcom/honeyspace/sdk/transition/AnimatableIconView;Landroid/content/pm/LauncherActivityInfo;Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;
    .locals 0

    if-eqz p4, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->currentDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-interface {p1}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->isSuppliedIcon()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->currentDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$getAdaptiveAnimAllowed$cp()Z

    move-result p0

    if-eqz p0, :cond_4

    if-eqz p2, :cond_4

    sget-object p0, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/content/pm/LauncherActivityInfo;->semGetBadgedIconForIconTray(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_3

    sget-object p2, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    invoke-direct {p2, p0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->isTooLargeDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->currentDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :cond_2
    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0

    :cond_4
    return-object p3
.end method

.method public static synthetic getDrawable$default(Lcom/honeyspace/transition/floating/FloatingIconView$Companion;Lcom/honeyspace/sdk/transition/AnimatableIconView;Landroid/content/pm/LauncherActivityInfo;Landroid/graphics/drawable/Drawable;ZILjava/lang/Object;)Landroid/graphics/drawable/Drawable;
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getDrawable(Lcom/honeyspace/sdk/transition/AnimatableIconView;Landroid/content/pm/LauncherActivityInfo;Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private static final getFakeFloatingView$lambda$5(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/ViewGroup;)V
    .locals 1

    const-string v0, "$view"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$parent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/floating/FloatingIconView;->setEndRunnable(Ljava/lang/Runnable;)V

    invoke-static {p0, p1}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$finish(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public static synthetic getFloatingIconView$default(Lcom/honeyspace/transition/floating/FloatingIconView$Companion;Landroid/view/View;Landroid/graphics/drawable/Drawable;ILandroid/view/View;Landroid/content/Intent;Landroid/os/UserHandle;ZLandroid/graphics/RectF;ZZILjava/lang/Object;)Lcom/honeyspace/transition/floating/FloatingIconView;
    .locals 12

    move/from16 v0, p11

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move v11, v0

    goto :goto_0

    :cond_0
    move/from16 v11, p10

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-virtual/range {v1 .. v11}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getFloatingIconView(Landroid/view/View;Landroid/graphics/drawable/Drawable;ILandroid/view/View;Landroid/content/Intent;Landroid/os/UserHandle;ZLandroid/graphics/RectF;ZZ)Lcom/honeyspace/transition/floating/FloatingIconView;

    move-result-object v0

    return-object v0
.end method

.method private static final getFloatingIconView$lambda$2(Lcom/honeyspace/transition/floating/FloatingIconView;ZLandroid/view/ViewGroup;)V
    .locals 1

    const-string v0, "$view"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$parent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/floating/FloatingIconView;->setEndRunnable(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_2

    invoke-static {p0}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$getOriginalIcon$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    instance-of v0, p1, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->setIconVisible(Z)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    :goto_0
    invoke-static {p0, p2}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$finish(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/ViewGroup;)V

    goto :goto_1

    :cond_2
    invoke-static {p0, p2}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$finish(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/ViewGroup;)V

    :goto_1
    return-void
.end method

.method private final getIconLocationViaSize(Landroid/view/View;I)Landroid/graphics/Rect;
    .locals 3

    invoke-static {}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$isHorizontalIcon$cp()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p0

    sub-int/2addr p0, p2

    div-int/lit8 p0, p0, 0x2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    add-int v0, p1, p2

    add-int/2addr p2, p0

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, p1, p0, v0, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p0

    sub-int/2addr p0, p2

    div-int/lit8 p0, p0, 0x2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    sub-int/2addr v0, p2

    div-int/lit8 v0, v0, 0x2

    add-int v1, v0, p2

    add-int/2addr p2, p0

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v0, p0, v1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iget p0, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result p1

    invoke-virtual {v2, p0, p1}, Landroid/graphics/Rect;->offsetTo(II)V

    return-object v2
.end method

.method private final getIconOffset(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)I
    .locals 1

    instance-of p0, p1, Landroid/graphics/drawable/AdaptiveIconDrawable;

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    :cond_0
    new-instance p0, Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    float-to-int p2, p2

    invoke-direct {p0, p1, p1, v0, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    invoke-static {}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getExtraInsetFraction()F

    move-result p2

    mul-float/2addr p2, p1

    float-to-int p1, p2

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p2

    neg-int p2, p2

    int-to-float p2, p2

    invoke-static {}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getExtraInsetFraction()F

    move-result v0

    mul-float/2addr v0, p2

    float-to-int p2, v0

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Rect;->inset(II)V

    iget p0, p0, Landroid/graphics/Rect;->left:I

    return p0
.end method

.method private final getLocationBoundsForView(Landroid/view/View;Landroid/view/View;ZLandroid/graphics/RectF;I)V
    .locals 5

    const/4 v0, 0x1

    xor-int/2addr p3, v0

    invoke-direct {p0, p2, p5}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getIconLocationViaSize(Landroid/view/View;I)Landroid/graphics/Rect;

    move-result-object p5

    const/4 v1, 0x4

    new-array v1, v1, [F

    iget v2, p5, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    const/4 v3, 0x0

    aput v2, v1, v3

    iget v2, p5, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    aput v2, v1, v0

    iget v2, p5, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    const/4 v4, 0x2

    aput v2, v1, v4

    iget p5, p5, Landroid/graphics/Rect;->bottom:I

    int-to-float p5, p5

    const/4 v2, 0x3

    aput p5, v1, v2

    invoke-direct {p0, p1, p2, v1, p3}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getDescendantCoordRelativeToAncestor(Landroid/view/View;Landroid/view/View;[FZ)F

    aget p0, v1, v3

    aget p1, v1, v4

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    aget p1, v1, v0

    aget p2, v1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    aget p2, v1, v3

    aget p3, v1, v4

    invoke-static {p2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    aget p3, v1, v0

    aget p5, v1, v2

    invoke-static {p3, p5}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-virtual {p4, p0, p1, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private final getTargetIconDrawable(Lcom/honeyspace/sdk/transition/AnimatableIconView;Landroid/content/pm/LauncherActivityInfo;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;Z)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p5}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getDrawable(Lcom/honeyspace/sdk/transition/AnimatableIconView;Landroid/content/pm/LauncherActivityInfo;Landroid/graphics/drawable/Drawable;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of p2, p0, Landroid/graphics/drawable/DrawableWrapper;

    if-eqz p2, :cond_0

    check-cast p0, Landroid/graphics/drawable/DrawableWrapper;

    invoke-virtual {p0}, Landroid/graphics/drawable/DrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :cond_0
    instance-of p2, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-nez p2, :cond_1

    if-eqz p4, :cond_1

    invoke-interface {p1, p4}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->isBadgeDecoratedIcon(Landroid/content/Intent;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->currentDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_1
    instance-of p1, p0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz p1, :cond_2

    check-cast p0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    invoke-static {p0}, Lcom/honeyspace/transition/utils/DrawableExKt;->asFastAnimationDrawable(Landroid/graphics/drawable/AdaptiveIconDrawable;)Landroid/graphics/drawable/AdaptiveIconDrawable;

    move-result-object p0

    :cond_2
    :goto_0
    return-object p0
.end method

.method public static synthetic getTargetIconDrawable$default(Lcom/honeyspace/transition/floating/FloatingIconView$Companion;Lcom/honeyspace/sdk/transition/AnimatableIconView;Landroid/content/pm/LauncherActivityInfo;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;ZILjava/lang/Object;)Landroid/graphics/drawable/Drawable;
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getTargetIconDrawable(Lcom/honeyspace/sdk/transition/AnimatableIconView;Landroid/content/pm/LauncherActivityInfo;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private final isTooLargeDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p0

    if-lez p0, :cond_1

    const/16 p1, 0x3e8

    if-le p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private final offsetPoints([FFF)V
    .locals 2

    const/4 p0, 0x0

    :goto_0
    array-length v0, p1

    if-ge p0, v0, :cond_0

    aget v0, p1, p0

    add-float/2addr v0, p2

    aput v0, p1, p0

    add-int/lit8 v0, p0, 0x1

    aget v1, p1, v0

    add-float/2addr v1, p3

    aput v1, p1, v0

    add-int/lit8 p0, p0, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getViewCache()Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/ViewCache;->clear()V

    return-void
.end method

.method public final getFakeFloatingView(Landroid/view/View;Landroid/graphics/RectF;)Lcom/honeyspace/transition/floating/FloatingIconView;
    .locals 12

    const-string v0, "screen"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "positionOut"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getViewCache()Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object v1

    sget v2, Lcom/honeyspace/transition/R$layout;->floating_icon_view:I

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "screen.context"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v4, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/transition/utils/ViewCache;->getView$default(Lcom/honeyspace/transition/utils/ViewCache;ILandroid/content/Context;Landroid/view/ViewGroup;ZILjava/lang/Object;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-static {p0}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$recycle(Lcom/honeyspace/transition/floating/FloatingIconView;)V

    new-instance v0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    if-le v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v4, v6

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;-><init>(IIZF)V

    invoke-static {p0, v0}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setSp$p(Lcom/honeyspace/transition/floating/FloatingIconView;Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;)V

    invoke-static {p0}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$getClipIconView$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Lcom/honeyspace/transition/floating/ClipIconView;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$getSp$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v0, v2}, Lcom/honeyspace/transition/floating/ClipIconView;->init(Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;)V

    invoke-static {p0, v5}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setOpening$p(Lcom/honeyspace/transition/floating/FloatingIconView;Z)V

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    const/high16 v3, 0x42960000    # 75.0f

    sub-float/2addr v0, v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v6

    sub-float/2addr v4, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v2

    add-float/2addr v7, v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v6

    add-float/2addr v2, v3

    invoke-virtual {p2, v0, v4, v7, v2}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {p0, p2}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setPositionOut$p(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;)V

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Lf/e;

    const/16 v2, 0x15

    invoke-direct {v0, v2, p0, p1}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/floating/FloatingIconView;->setEndRunnable(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;

    invoke-direct {v9, p0, p2, v1}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;-><init>(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object p0

    :cond_1
    const-string p0, "sp"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    const-string p0, "clipIconView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getFloatingIconView(Landroid/view/View;Landroid/graphics/drawable/Drawable;ILandroid/view/View;Landroid/content/Intent;Landroid/os/UserHandle;ZLandroid/graphics/RectF;ZZ)Lcom/honeyspace/transition/floating/FloatingIconView;
    .locals 19

    move-object/from16 v6, p1

    move-object/from16 v0, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    const-string v1, "originalView"

    invoke-static {v6, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "screen"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "positionOut"

    invoke-static {v10, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v0

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getViewCache()Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object v12

    sget v13, Lcom/honeyspace/transition/R$layout;->floating_icon_view:I

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "originalView.context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v14

    const/16 v16, 0x0

    const/16 v17, 0x8

    const/16 v18, 0x0

    move-object v15, v5

    invoke-static/range {v12 .. v18}, Lcom/honeyspace/transition/utils/ViewCache;->getView$default(Lcom/honeyspace/transition/utils/ViewCache;ILandroid/content/Context;Landroid/view/ViewGroup;ZILjava/lang/Object;)Landroid/view/View;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-static {v12}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$recycle(Lcom/honeyspace/transition/floating/FloatingIconView;)V

    new-instance v0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v4

    const/4 v14, 0x0

    if-le v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v14

    :goto_0
    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v15

    invoke-static {v4, v15}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v15

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v13

    invoke-static {v15, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v4, v13

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;-><init>(IIZF)V

    invoke-static {v12, v0}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setSp$p(Lcom/honeyspace/transition/floating/FloatingIconView;Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;)V

    invoke-static {v12}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$getClipIconView$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Lcom/honeyspace/transition/floating/ClipIconView;

    move-result-object v0

    const/4 v13, 0x0

    if-eqz v0, :cond_b

    invoke-static {v12}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$getSp$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/floating/ClipIconView;->init(Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;)V

    instance-of v0, v6, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    if-eqz v0, :cond_1

    move-object v0, v6

    check-cast v0, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->getHorizontalStyle()Z

    move-result v0

    goto :goto_1

    :cond_1
    move v0, v14

    :goto_1
    invoke-static {v0}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setHorizontalIcon$cp(Z)V

    invoke-static {v12, v11}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setOpening$p(Lcom/honeyspace/transition/floating/FloatingIconView;Z)V

    invoke-static {v12, v6}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setOriginalIcon$p(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/View;)V

    invoke-static {v12, v10}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setPositionOut$p(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;)V

    if-eqz v7, :cond_2

    invoke-virtual/range {p5 .. p5}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    goto :goto_2

    :cond_2
    move-object v0, v13

    :goto_2
    invoke-static {v12, v6, v0}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setFakeAdaptiveAnimAllowed(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/View;Landroid/content/ComponentName;)V

    move-object v0, v12

    move-object v1, v5

    move-object/from16 v2, p1

    move/from16 v3, p9

    move-object/from16 v4, p8

    move-object v15, v5

    move/from16 v5, p3

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$matchPositionOf(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/View;Landroid/view/View;ZLandroid/graphics/RectF;I)V

    const/4 v5, 0x4

    invoke-virtual {v12, v5}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    invoke-virtual {v12, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v15, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/honeyspace/transition/floating/a;

    invoke-direct {v0, v12, v9, v15}, Lcom/honeyspace/transition/floating/a;-><init>(Lcom/honeyspace/transition/floating/FloatingIconView;ZLandroid/view/ViewGroup;)V

    invoke-virtual {v12, v0}, Lcom/honeyspace/transition/floating/FloatingIconView;->setEndRunnable(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$getAdaptiveAnimAllowed$cp()Z

    move-result v0

    if-eqz v0, :cond_5

    if-nez v8, :cond_3

    goto :goto_4

    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/content/pm/LauncherApps;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/LauncherApps;

    invoke-virtual {v0, v7, v8}, Landroid/content/pm/LauncherApps;->resolveActivity(Landroid/content/Intent;Landroid/os/UserHandle;)Landroid/content/pm/LauncherActivityInfo;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v2, 0x40000000    # 2.0f

    and-int/2addr v1, v2

    if-eqz v1, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    move v1, v14

    :goto_3
    invoke-static {v12, v1}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setSuspended$p(Lcom/honeyspace/transition/floating/FloatingIconView;Z)V

    move-object v2, v0

    goto :goto_5

    :cond_5
    :goto_4
    move-object v2, v13

    :goto_5
    move-object v8, v6

    check-cast v8, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    move-object/from16 v0, p0

    move-object v1, v8

    move-object/from16 v3, p2

    move-object/from16 v4, p5

    move v7, v5

    move/from16 v5, p10

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getTargetIconDrawable(Lcom/honeyspace/sdk/transition/AnimatableIconView;Landroid/content/pm/LauncherActivityInfo;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v1, v0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz v1, :cond_6

    invoke-static {}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$getAdaptiveAnimAllowed$cp()Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v13, 0x1

    goto :goto_6

    :cond_6
    move v13, v14

    :goto_6
    invoke-static {v12, v13}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setIsAdaptiveAnim(Lcom/honeyspace/transition/floating/FloatingIconView;Z)V

    move-object/from16 v1, p0

    invoke-direct {v1, v0, v10}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getIconOffset(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)I

    move-result v1

    invoke-static {v12, v0, v1, v8}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setIcon(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/drawable/Drawable;ILcom/honeyspace/sdk/transition/AnimatableIconView;)V

    invoke-virtual {v12, v14}, Landroid/view/View;->setVisibility(I)V

    invoke-static {v12}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$getOriginalIcon$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_9

    if-eqz v11, :cond_7

    if-eqz v9, :cond_7

    instance-of v1, v0, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    if-eqz v1, :cond_7

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    invoke-interface {v1}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->forceHideBadge()V

    :cond_7
    if-nez v11, :cond_9

    if-eqz v9, :cond_9

    invoke-static {v12}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$isSuspended$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Z

    move-result v1

    if-nez v1, :cond_9

    instance-of v1, v0, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    if-eqz v1, :cond_8

    check-cast v0, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    invoke-interface {v0, v14}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->setIconVisible(Z)V

    goto :goto_7

    :cond_8
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    :goto_7
    invoke-static {v12}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v13, 0x0

    new-instance v14, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;

    const/4 v7, 0x0

    move-object v0, v14

    move-object v1, v12

    move-object/from16 v2, p8

    move-object/from16 v3, p1

    move-object v4, v15

    move/from16 v5, p9

    move/from16 v6, p3

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;-><init>(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;Landroid/view/View;Landroid/view/ViewGroup;ZILkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    const/4 v1, 0x0

    move-object/from16 p0, v8

    move-object/from16 p1, v9

    move-object/from16 p2, v13

    move-object/from16 p3, v14

    move/from16 p4, v0

    move-object/from16 p5, v1

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v12

    :cond_a
    const-string v0, "sp"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v13

    :cond_b
    const-string v0, "clipIconView"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v13
.end method

.method public final getViewCache()Lcom/honeyspace/transition/utils/ViewCache;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$getViewCache$delegate$cp()Lmm/d;

    move-result-object p0

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/utils/ViewCache;

    return-object p0
.end method

.method public final preLoadIconView(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getViewCache()Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object v0

    sget v1, Lcom/honeyspace/transition/R$layout;->floating_icon_view:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, p2, v2}, Lcom/honeyspace/transition/utils/ViewCache;->getView(ILandroid/content/Context;Landroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getViewCache()Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object p0

    invoke-virtual {p0, v1, p1}, Lcom/honeyspace/transition/utils/ViewCache;->recycleView(ILandroid/view/View;)V

    return-void
.end method

.method public final setAdaptiveAnimAllowed(Z)V
    .locals 0

    invoke-static {p1}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$setAdaptiveAnimAllowed$cp(Z)V

    return-void
.end method
