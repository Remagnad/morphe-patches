.class public final Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/drag/DragOutlinePresenter$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter$Companion;

.field private static final DRAG_OUTLINE_FADE_IN_OUT_DURATION_MS:J = 0xc8L

.field private static final HIDE_ALPHA:F = 0.0f

.field private static final MAX_OPAQUE:I = 0xff

.field private static final SHOW_ALPHA:F = 1.0f


# instance fields
.field private animator:Landroid/animation/ValueAnimator;

.field private bgAlpha:F

.field private outlineBitmap:Landroid/graphics/Bitmap;

.field private outlineCenter:Landroid/graphics/Point;

.field private outlinePaint:Landroid/graphics/Paint;

.field private outlineRect:Landroid/graphics/Rect;

.field private final updateCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->Companion:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter$Companion;

    return-void
.end method

.method public constructor <init>(Lum/a;Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            "Landroid/graphics/Bitmap;",
            ")V"
        }
    .end annotation

    const-string v0, "updateCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->updateCallback:Lum/a;

    iput-object p2, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineBitmap:Landroid/graphics/Bitmap;

    new-instance p1, Landroid/graphics/Point;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineCenter:Landroid/graphics/Point;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1, p2, p2, p2, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineRect:Landroid/graphics/Rect;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlinePaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/animation/ValueAnimator;

    invoke-direct {p1}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->animator:Landroid/animation/ValueAnimator;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;FFLandroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->animate$lambda$1$lambda$0(Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;FFLandroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final animate(FFZ)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    if-nez p3, :cond_1

    iput p2, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->bgAlpha:F

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->updateCallback:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void

    :cond_1
    const/4 p3, 0x2

    new-array p3, p3, [F

    fill-array-data p3, :array_0

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p3

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->getFadeInOutRemainedPlayTime(FF)J

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/honeyspace/ui/common/drag/a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, p1, v1}, Lcom/honeyspace/ui/common/drag/a;-><init>(Ljava/lang/Object;FFI)V

    invoke-virtual {p3, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->start()V

    iput-object p3, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->animator:Landroid/animation/ValueAnimator;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static final animate$lambda$1$lambda$0(Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;FFLandroid/animation/ValueAnimator;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    mul-float/2addr v0, p1

    sget-object p1, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p3

    invoke-virtual {p1, p3}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p1

    mul-float/2addr p1, p2

    add-float/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->bgAlpha:F

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->updateCallback:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final getFadeInOutRemainedPlayTime(FF)J
    .locals 2

    const/high16 p0, 0x3f800000    # 1.0f

    cmpg-float p0, p2, p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    sget-object p0, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p1

    :cond_1
    const-wide/16 v0, 0xc8

    long-to-float p0, v0

    mul-float/2addr p0, p1

    float-to-long p0, p0

    return-wide p0
.end method

.method public static synthetic hide$default(Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->hide(Z)V

    return-void
.end method

.method public static synthetic show$default(Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;Landroid/graphics/Bitmap;Landroid/graphics/Point;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x1

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->show(Landroid/graphics/Bitmap;Landroid/graphics/Point;Z)V

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final clone()Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->updateCallback:Lum/a;

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;-><init>(Lum/a;Landroid/graphics/Bitmap;)V

    iget v1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->bgAlpha:F

    iput v1, v0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->bgAlpha:F

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineCenter:Landroid/graphics/Point;

    iput-object v1, v0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineCenter:Landroid/graphics/Point;

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineRect:Landroid/graphics/Rect;

    iput-object p0, v0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public final hide(Z)V
    .locals 2

    iget v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->bgAlpha:F

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->animate(FFZ)V

    return-void
.end method

.method public final isShown()Z
    .locals 1

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->bgAlpha:F

    const/4 v0, 0x0

    cmpg-float p0, p0, v0

    const/4 v0, 0x1

    if-nez p0, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    xor-int/2addr p0, v0

    return p0
.end method

.method public final show(Landroid/graphics/Bitmap;Landroid/graphics/Point;Z)V
    .locals 5

    const-string v0, "center"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineBitmap:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineCenter:Landroid/graphics/Point;

    new-instance p1, Landroid/graphics/Rect;

    iget-object p2, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineCenter:Landroid/graphics/Point;

    iget p2, p2, Landroid/graphics/Point;->x:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p2, v0

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineCenter:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineCenter:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    iget-object v3, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineBitmap:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    goto :goto_2

    :cond_2
    move v3, v1

    :goto_2
    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v2

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineCenter:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget-object v4, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineBitmap:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    :cond_3
    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v2

    invoke-direct {p1, p2, v0, v3, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineRect:Landroid/graphics/Rect;

    iget p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->bgAlpha:F

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->animate(FFZ)V

    return-void
.end method

.method public final update(Landroid/graphics/Canvas;)V
    .locals 4

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlinePaint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    int-to-float v2, v2

    iget v3, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->bgAlpha:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlineRect:Landroid/graphics/Rect;

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->outlinePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_1
    return-void
.end method
