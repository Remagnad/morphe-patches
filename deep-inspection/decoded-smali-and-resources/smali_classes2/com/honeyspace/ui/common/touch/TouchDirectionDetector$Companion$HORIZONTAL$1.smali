.class public final Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion$HORIZONTAL$1;
.super Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;-><init>()V

    return-void
.end method


# virtual methods
.method public extractDirection(Landroid/graphics/PointF;)F
    .locals 0

    const-string p0, "point"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p0, p1, Landroid/graphics/PointF;->x:F

    return p0
.end method

.method public extractOrthogonalDirection(Landroid/graphics/PointF;)F
    .locals 0

    const-string p0, "point"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p0, p1, Landroid/graphics/PointF;->y:F

    return p0
.end method

.method public isNegative(F)Z
    .locals 0

    const/4 p0, 0x0

    cmpg-float p0, p1, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isPositive(F)Z
    .locals 0

    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
