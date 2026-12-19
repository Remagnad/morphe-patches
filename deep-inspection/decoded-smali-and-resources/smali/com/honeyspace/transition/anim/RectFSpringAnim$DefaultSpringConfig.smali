.class public final Lcom/honeyspace/transition/anim/RectFSpringAnim$DefaultSpringConfig;
.super Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/anim/RectFSpringAnim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultSpringConfig"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/RectF;Landroid/graphics/RectF;I)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "startRect"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetRect"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;-><init>(Landroid/content/Context;Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->setTracking(I)V

    const/high16 v0, 0x430c0000    # 140.0f

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->setStiffnessX(F)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->setStiffnessY(F)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/transition/R$dimen;->swipe_up_rect_scale_higher_stiffness:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->setRectStiffness(F)V

    const v0, 0x3f4ccccd    # 0.8f

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->setDampingX(F)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->setDampingY(F)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/honeyspace/transition/R$dimen;->swipe_up_rect_scale_damping_ratio:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getFloat(I)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->setRectDamping(F)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->setStartRect(Landroid/graphics/RectF;)V

    invoke-virtual {p0, p3}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->setTargetRect(Landroid/graphics/RectF;)V

    invoke-virtual {p0, p4}, Lcom/honeyspace/transition/anim/RectFSpringAnim$SpringConfig;->setDisplayHeight(I)V

    return-void
.end method
