.class public final Lcom/honeyspace/ui/common/util/InterpolatorUtil$ExitTransitionInterpolator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/InterpolatorUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ExitTransitionInterpolator"
.end annotation


# instance fields
.field private final interpolator:Landroid/view/animation/Interpolator;

.field private final timeDiver:F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x3ecccccd    # 0.4f

    iput v0, p0, Lcom/honeyspace/ui/common/util/InterpolatorUtil$ExitTransitionInterpolator;->timeDiver:F

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/InterpolatorUtil$ExitTransitionInterpolator;->interpolator:Landroid/view/animation/Interpolator;

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 2

    iget v0, p0, Lcom/honeyspace/ui/common/util/InterpolatorUtil$ExitTransitionInterpolator;->timeDiver:F

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/InterpolatorUtil$ExitTransitionInterpolator;->interpolator:Landroid/view/animation/Interpolator;

    div-float/2addr p1, v0

    invoke-interface {p0, p1}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p0

    goto :goto_0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_0
    return p0
.end method
