.class public abstract Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/anim/RectFSpringAnim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "SpringConfig"
.end annotation


# instance fields
.field private dampingX:F

.field private dampingY:F

.field private displayHeight:I

.field private maxVelocityPxPerS:I

.field private minVisChange:F

.field private rectDamping:F

.field private rectStiffness:F

.field private startRect:Landroid/graphics/RectF;

.field private stiffnessX:F

.field private stiffnessY:F

.field private targetRect:Landroid/graphics/RectF;

.field private tracking:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "startRect"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetRect"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->startRect:Landroid/graphics/RectF;

    iput-object p3, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/honeyspace/transition/R$dimen;->swipe_up_fling_min_visible_change:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->minVisChange:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/transition/R$dimen;->swipe_up_max_velocity:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->maxVelocityPxPerS:I

    return-void
.end method

.method public static synthetic getTracking$annotations()V
    .locals 0

    return-void
.end method


# virtual methods
.method public final getDampingX()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->dampingX:F

    return p0
.end method

.method public final getDampingY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->dampingY:F

    return p0
.end method

.method public final getDisplayHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->displayHeight:I

    return p0
.end method

.method public final getMaxVelocityPxPerS()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->maxVelocityPxPerS:I

    return p0
.end method

.method public final getMinVisChange()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->minVisChange:F

    return p0
.end method

.method public final getRectDamping()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->rectDamping:F

    return p0
.end method

.method public final getRectStiffness()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->rectStiffness:F

    return p0
.end method

.method public final getStartRect()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->startRect:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getStiffnessX()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->stiffnessX:F

    return p0
.end method

.method public final getStiffnessY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->stiffnessY:F

    return p0
.end method

.method public final getTargetRect()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->targetRect:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getTracking()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->tracking:I

    return p0
.end method

.method public final setDampingX(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->dampingX:F

    return-void
.end method

.method public final setDampingY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->dampingY:F

    return-void
.end method

.method public final setDisplayHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->displayHeight:I

    return-void
.end method

.method public final setMaxVelocityPxPerS(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->maxVelocityPxPerS:I

    return-void
.end method

.method public final setMinVisChange(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->minVisChange:F

    return-void
.end method

.method public final setRectDamping(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->rectDamping:F

    return-void
.end method

.method public final setRectStiffness(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->rectStiffness:F

    return-void
.end method

.method public final setStartRect(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->startRect:Landroid/graphics/RectF;

    return-void
.end method

.method public final setStiffnessX(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->stiffnessX:F

    return-void
.end method

.method public final setStiffnessY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->stiffnessY:F

    return-void
.end method

.method public final setTargetRect(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->targetRect:Landroid/graphics/RectF;

    return-void
.end method

.method public final setTracking(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->tracking:I

    return-void
.end method
