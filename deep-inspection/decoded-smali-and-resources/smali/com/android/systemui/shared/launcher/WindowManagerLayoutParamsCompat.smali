.class public Lcom/android/systemui/shared/launcher/WindowManagerLayoutParamsCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final FLAG_SLIPPERY:I = 0x20000000

.field public static final PRIVATE_FLAG_EXCLUDE_FROM_SCREEN_MAGNIFICATION:I = 0x200000

.field public static final PRIVATE_FLAG_NO_MOVE_ANIMATION:I = 0x40

.field public static final TYPE_DOCK_DIVIDER:I = 0x7f2

.field public static final TYPE_EDGE_OVERLAY:I = 0x8b2

.field public static final TYPE_NAVIGATION_BAR:I = 0x7e3

.field public static final TYPE_NAVIGATION_BAR_PANEL:I = 0x7e8


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addPrivateFlags(Landroid/view/WindowManager$LayoutParams;I)V
    .locals 1

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    or-int/2addr p1, v0

    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    return-void
.end method

.method public static getInsetsRoundedCornerFrame(Landroid/view/WindowManager$LayoutParams;)Z
    .locals 0

    iget-boolean p0, p0, Landroid/view/WindowManager$LayoutParams;->insetsRoundedCornerFrame:Z

    return p0
.end method

.method public static getProvidedInsets(Landroid/view/WindowManager$LayoutParams;)[Landroid/view/InsetsFrameProvider;
    .locals 0

    iget-object p0, p0, Landroid/view/WindowManager$LayoutParams;->providedInsets:[Landroid/view/InsetsFrameProvider;

    return-object p0
.end method

.method public static getProvidedInternalImeInsets(Landroid/view/WindowManager$LayoutParams;I)Landroid/graphics/Insets;
    .locals 0

    .line 2
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    invoke-static {p0}, Landroid/graphics/Insets;->of(Landroid/graphics/Rect;)Landroid/graphics/Insets;

    move-result-object p0

    return-object p0
.end method

.method public static getProvidedInternalImeInsets(Landroid/view/WindowManager$LayoutParams;)[Landroid/graphics/Insets;
    .locals 2

    const/4 p0, 0x1

    new-array p0, p0, [Landroid/graphics/Insets;

    .line 1
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-static {v0}, Landroid/graphics/Insets;->of(Landroid/graphics/Rect;)Landroid/graphics/Insets;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p0, v1

    return-object p0
.end method

.method public static getProvidedInternalInsets(Landroid/view/WindowManager$LayoutParams;I)Landroid/graphics/Insets;
    .locals 0

    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    invoke-static {p0}, Landroid/graphics/Insets;->of(Landroid/graphics/Rect;)Landroid/graphics/Insets;

    move-result-object p0

    return-object p0
.end method

.method public static initProvidedInternalImeInsets(Landroid/view/WindowManager$LayoutParams;[Landroid/graphics/Insets;)V
    .locals 0

    return-void
.end method

.method public static removePrivateFlags(Landroid/view/WindowManager$LayoutParams;I)V
    .locals 1

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    and-int/2addr p1, v0

    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    return-void
.end method

.method public static setInsetsRoundedCornerFrame(Landroid/view/WindowManager$LayoutParams;Z)V
    .locals 0

    iput-boolean p1, p0, Landroid/view/WindowManager$LayoutParams;->insetsRoundedCornerFrame:Z

    return-void
.end method

.method public static setProvidedInsets(Landroid/view/WindowManager$LayoutParams;[Landroid/view/InsetsFrameProvider;)V
    .locals 0

    iput-object p1, p0, Landroid/view/WindowManager$LayoutParams;->providedInsets:[Landroid/view/InsetsFrameProvider;

    return-void
.end method

.method public static setProvidedInternalImeInsets(Landroid/view/WindowManager$LayoutParams;ILandroid/graphics/Insets;)V
    .locals 0

    .line 1
    return-void
.end method

.method public static setProvidedInternalImeInsets(Landroid/view/WindowManager$LayoutParams;[Landroid/graphics/Insets;)V
    .locals 0

    .line 2
    return-void
.end method

.method public static setProvidedInternalInsets(Landroid/view/WindowManager$LayoutParams;ILandroid/graphics/Insets;)V
    .locals 0

    .line 1
    return-void
.end method

.method public static setProvidedInternalInsets(Landroid/view/WindowManager$LayoutParams;[Landroid/graphics/Insets;)V
    .locals 0

    .line 2
    return-void
.end method

.method public static setReceiveInsetsIgnoringZOrder(Landroid/view/WindowManager$LayoutParams;Z)V
    .locals 0

    iput-boolean p1, p0, Landroid/view/WindowManager$LayoutParams;->receiveInsetsIgnoringZOrder:Z

    return-void
.end method
