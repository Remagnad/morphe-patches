.class Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RotatedPosition"
.end annotation


# instance fields
.field private final degree:F

.field private final positionX:F

.field private final positionY:F


# direct methods
.method private constructor <init>(FFF)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->degree:F

    .line 4
    iput p2, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->positionX:F

    .line 5
    iput p3, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->positionY:F

    return-void
.end method

.method public synthetic constructor <init>(FFFI)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;-><init>(FFF)V

    return-void
.end method

.method public static bridge synthetic a(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->degree:F

    return p0
.end method

.method public static bridge synthetic b(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->positionX:F

    return p0
.end method

.method public static bridge synthetic c(Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/SwipePipToHomeAnimator$RotatedPosition;->positionY:F

    return p0
.end method
