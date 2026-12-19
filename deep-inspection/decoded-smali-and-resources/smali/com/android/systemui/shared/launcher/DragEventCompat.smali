.class public Lcom/android/systemui/shared/launcher/DragEventCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDragSurface(Landroid/view/DragEvent;)Landroid/view/SurfaceControl;
    .locals 0

    invoke-virtual {p0}, Landroid/view/DragEvent;->getDragSurface()Landroid/view/SurfaceControl;

    move-result-object p0

    return-object p0
.end method

.method public static getOffsetX(Landroid/view/DragEvent;)F
    .locals 0

    invoke-virtual {p0}, Landroid/view/DragEvent;->getOffsetX()F

    move-result p0

    return p0
.end method

.method public static getOffsetY(Landroid/view/DragEvent;)F
    .locals 0

    invoke-virtual {p0}, Landroid/view/DragEvent;->getOffsetY()F

    move-result p0

    return p0
.end method
