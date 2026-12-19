.class public final Lcom/honeyspace/transition/anim/AnimOpenProperties;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final cropCenterXEnd:I

.field private final cropCenterXStart:I

.field private final cropCenterYEnd:I

.field private final cropCenterYStart:I

.field private final cropHeightEnd:I

.field private final cropHeightStart:I

.field private final cropWidthEnd:I

.field private final cropWidthStart:I

.field private final dX:F

.field private final dY:F

.field private final finalAppIconScale:F

.field private final iconAlphaStart:F

.field private final initialAppIconScale:F


# direct methods
.method public constructor <init>(Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/view/View;IIZZ)V
    .locals 3

    const-string v0, "windowTargetBounds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "launcherIconBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float v1, v0, v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->initialAppIconScale:F

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->finalAppIconScale:F

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    sub-int/2addr v0, p4

    int-to-float p4, v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    sub-int/2addr v0, p5

    int-to-float p5, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    sub-float/2addr p4, v0

    iput p4, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->dX:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    sub-float/2addr p5, p2

    iput p5, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->dY:F

    if-eqz p6, :cond_0

    if-nez p7, :cond_0

    const/4 v2, 0x0

    :cond_0
    iput v2, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->iconAlphaStart:F

    sget-object p2, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const-string p4, "view.context.resources"

    invoke-static {p3, p4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p4, 0x6c

    const-string p5, "starting_surface_icon_size"

    invoke-virtual {p2, p5, p3, p4}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->getDimenByName(Ljava/lang/String;Landroid/content/res/Resources;I)I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result p3

    iput p3, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropCenterXStart:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p3

    iput p3, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropCenterYStart:I

    iput p2, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropWidthStart:I

    iput p2, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropHeightStart:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p2

    iput p2, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropWidthEnd:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p2

    iput p2, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropHeightEnd:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result p2

    iput p2, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropCenterXEnd:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    iput p1, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropCenterYEnd:I

    return-void
.end method


# virtual methods
.method public final getCropCenterXEnd$transition_release()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropCenterXEnd:I

    return p0
.end method

.method public final getCropCenterXStart$transition_release()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropCenterXStart:I

    return p0
.end method

.method public final getCropCenterYEnd$transition_release()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropCenterYEnd:I

    return p0
.end method

.method public final getCropCenterYStart$transition_release()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropCenterYStart:I

    return p0
.end method

.method public final getCropHeightEnd$transition_release()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropHeightEnd:I

    return p0
.end method

.method public final getCropHeightStart$transition_release()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropHeightStart:I

    return p0
.end method

.method public final getCropWidthEnd$transition_release()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropWidthEnd:I

    return p0
.end method

.method public final getCropWidthStart$transition_release()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->cropWidthStart:I

    return p0
.end method

.method public final getDX$transition_release()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->dX:F

    return p0
.end method

.method public final getDY$transition_release()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->dY:F

    return p0
.end method

.method public final getFinalAppIconScale$transition_release()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->finalAppIconScale:F

    return p0
.end method

.method public final getIconAlphaStart$transition_release()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->iconAlphaStart:F

    return p0
.end method

.method public final getInitialAppIconScale$transition_release()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/AnimOpenProperties;->initialAppIconScale:F

    return p0
.end method
