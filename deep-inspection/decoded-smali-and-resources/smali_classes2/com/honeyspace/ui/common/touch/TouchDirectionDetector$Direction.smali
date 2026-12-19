.class public abstract Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Direction"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract extractDirection(Landroid/graphics/PointF;)F
.end method

.method public abstract extractOrthogonalDirection(Landroid/graphics/PointF;)F
.end method

.method public abstract isNegative(F)Z
.end method

.method public abstract isPositive(F)Z
.end method
