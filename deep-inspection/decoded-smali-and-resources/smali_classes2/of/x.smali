.class public final Lof/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final e:F

.field public final h:F

.field public final i:F

.field public final j:F

.field public final synthetic k:Lof/y;


# direct methods
.method public constructor <init>(Lof/y;FFFF)V
    .locals 0

    iput-object p1, p0, Lof/x;->k:Lof/y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lof/x;->e:F

    iput p3, p0, Lof/x;->h:F

    iput p4, p0, Lof/x;->i:F

    iput p5, p0, Lof/x;->j:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    iget v1, p0, Lof/x;->h:F

    mul-float/2addr v0, v1

    sget-object v1, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result v2

    iget v3, p0, Lof/x;->e:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v0

    iget-object v0, p0, Lof/x;->k:Lof/y;

    iput v2, v0, Lof/y;->i:F

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v2

    iget v3, p0, Lof/x;->j:F

    mul-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    invoke-virtual {v1, p1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p1

    iget p0, p0, Lof/x;->i:F

    mul-float/2addr p1, p0

    add-float/2addr p1, v2

    iput p1, v0, Lof/y;->j:F

    iget-object p0, v0, Lof/y;->c:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method
