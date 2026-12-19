.class public Lcom/android/systemui/shared/launcher/MotionEventCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyTransform(Landroid/view/MotionEvent;Landroid/graphics/Matrix;)V
    .locals 0

    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->applyTransform(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public static getSurfaceRotation(Landroid/view/MotionEvent;)I
    .locals 0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getSurfaceRotation()I

    move-result p0

    return p0
.end method
