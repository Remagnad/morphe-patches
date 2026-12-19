.class public abstract Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
    }
.end annotation


# instance fields
.field private final allProperties:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->allProperties:Ljava/util/ArrayList;

    return-void
.end method

.method public static final synthetic access$getAllProperties$p(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->allProperties:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static synthetic onCancel$default(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;JZILjava/lang/Object;)V
    .locals 0

    if-nez p5, :cond_1

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->onCancel(JZ)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: onCancel"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getAppTargets()[Landroid/view/RemoteAnimationTarget;
    .locals 0

    const/4 p0, 0x0

    new-array p0, p0, [Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public getCornerRadius()F
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getCurrentRect()Landroid/graphics/RectF;
    .locals 0

    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    return-object p0
.end method

.method public getFloatingIconView()Lcom/honeyspace/transition/floating/FloatingIconView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getWallpaperTargets()[Landroid/view/RemoteAnimationTarget;
    .locals 0

    const/4 p0, 0x0

    new-array p0, p0, [Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 7

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v1

    long-to-float p1, v1

    mul-float/2addr p1, v0

    iget-object v1, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->allProperties:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_1

    :goto_0
    add-int/lit8 v2, v1, -0x1

    iget-object v3, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->allProperties:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "allProperties[i]"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getDelay$transition_release()J

    move-result-wide v3

    long-to-float v3, v3

    sub-float v3, p1, v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getDuration$transition_release()J

    move-result-wide v4

    long-to-float v4, v4

    div-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getInterpolator$transition_release()Landroid/view/animation/Interpolator;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v3

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getEnd$transition_release()F

    move-result v4

    mul-float/2addr v4, v3

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->getStartValue()F

    move-result v5

    const/4 v6, 0x1

    int-to-float v6, v6

    sub-float/2addr v6, v3

    mul-float/2addr v6, v5

    add-float/2addr v6, v4

    invoke-virtual {v1, v6}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->setValue(F)V

    if-gez v2, :cond_0

    goto :goto_1

    :cond_0
    move v1, v2

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->onUpdate(FZ)V

    return-void
.end method

.method public onCancel(JZ)V
    .locals 0

    return-void
.end method

.method public abstract onUpdate(FZ)V
.end method
