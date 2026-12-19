.class public final Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final APP_WIDGET_OUTLINE_PADDING_WEIGHT:F = 4.0f

.field private static final BLUR_MASK_RADIUS:I = 0x2

.field private static final BRIGHT_OUTLINE_DRAW_COUNT_APP_ICON:I = 0x7

.field private static final BRIGHT_OUTLINE_DRAW_COUNT_WIDGET:I = 0x3

.field private static final DRAG_BITMAP_PADDING:I = 0x6

.field public static final INSTANCE:Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final calculateBlur(Landroid/graphics/Bitmap;Landroid/graphics/Paint;[ILandroid/graphics/BlurMaskFilter;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Bitmap;->extractAlpha(Landroid/graphics/Paint;[I)Landroid/graphics/Bitmap;

    move-result-object p0

    const-string p1, "srcDst.extractAlpha(blurPaint, innerBlurOffset)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final createIconDragOutline(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;I)V
    .locals 9

    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 7
    new-instance v3, Landroid/graphics/BlurMaskFilter;

    .line 8
    sget-object v4, Landroid/graphics/BlurMaskFilter$Blur;->OUTER:Landroid/graphics/BlurMaskFilter$Blur;

    const/high16 v5, 0x40000000    # 2.0f

    .line 9
    invoke-direct {v3, v5, v4}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    const/4 v4, 0x0

    .line 10
    invoke-direct {p0, p3, v4}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createPaint(IZ)Landroid/graphics/Paint;

    move-result-object v6

    .line 11
    invoke-direct {p0, p1, v6, v2, v3}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->calculateBlur(Landroid/graphics/Bitmap;Landroid/graphics/Paint;[ILandroid/graphics/BlurMaskFilter;)Landroid/graphics/Bitmap;

    move-result-object v6

    new-array v7, v1, [I

    .line 12
    new-instance v1, Landroid/graphics/BlurMaskFilter;

    .line 13
    sget-object v3, Landroid/graphics/BlurMaskFilter$Blur;->SOLID:Landroid/graphics/BlurMaskFilter$Blur;

    .line 14
    invoke-direct {v1, v5, v3}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    .line 15
    invoke-direct {p0, p3, v4}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createPaint(IZ)Landroid/graphics/Paint;

    move-result-object v3

    .line 16
    invoke-direct {p0, p1, v3, v7, v1}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->calculateBlur(Landroid/graphics/Bitmap;Landroid/graphics/Paint;[ILandroid/graphics/BlurMaskFilter;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 17
    invoke-virtual {p2, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 18
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, v4, v0}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 19
    invoke-direct {p0, p3, v4}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createPaint(IZ)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v5, 0x7

    move-object v0, p0

    move-object v1, p2

    move-object v3, v6

    .line 20
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->drawBlur(Landroid/graphics/Canvas;[ILandroid/graphics/Bitmap;Landroid/graphics/Paint;I)V

    const/4 v0, 0x1

    .line 21
    invoke-direct {p0, p3, v0}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createPaint(IZ)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v5, 0x1

    move-object v0, p0

    move-object v2, v7

    move-object v3, v8

    .line 22
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->drawBlur(Landroid/graphics/Canvas;[ILandroid/graphics/Bitmap;Landroid/graphics/Paint;I)V

    const/4 v0, 0x0

    .line 23
    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 24
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 25
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method

.method private final createPaint(IZ)Landroid/graphics/Paint;
    .locals 1

    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    if-eqz p2, :cond_0

    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :goto_0
    return-object p0
.end method

.method private final createScaledBitmap(Landroid/graphics/Bitmap;Landroid/util/DisplayMetrics;)Landroid/graphics/Bitmap;
    .locals 2

    invoke-virtual {p1, p2}, Landroid/graphics/Bitmap;->getScaledWidth(Landroid/util/DisplayMetrics;)I

    move-result p0

    add-int/lit8 p0, p0, 0x6

    invoke-virtual {p1, p2}, Landroid/graphics/Bitmap;->getScaledHeight(Landroid/util/DisplayMetrics;)I

    move-result p2

    add-int/lit8 p2, p2, 0x6

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v0, 0x40400000    # 3.0f

    const/4 v1, 0x0

    invoke-virtual {p2, p1, v0, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {p2, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    const-string p1, "createBitmap(\n          \u2026)\n            }\n        }"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final drawBlur(Landroid/graphics/Canvas;[ILandroid/graphics/Bitmap;Landroid/graphics/Paint;I)V
    .locals 3

    const/4 p0, 0x0

    move v0, p0

    :goto_0
    if-ge v0, p5, :cond_0

    aget v1, p2, p0

    int-to-float v1, v1

    const/4 v2, 0x1

    aget v2, p2, v2

    int-to-float v2, v2

    invoke-virtual {p1, p3, v1, v2, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final drawWidgetDragOutline(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;IF)V
    .locals 14

    move-object v6, p0

    move-object/from16 v7, p2

    move/from16 v8, p3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v9

    const/4 v0, 0x2

    new-array v2, v0, [I

    new-instance v1, Landroid/graphics/BlurMaskFilter;

    const/high16 v3, 0x40000000    # 2.0f

    sget-object v4, Landroid/graphics/BlurMaskFilter$Blur;->OUTER:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v1, v3, v4}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    const-string v3, "glowShape"

    invoke-static {v9, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v10, 0x0

    invoke-direct {p0, v8, v10}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createPaint(IZ)Landroid/graphics/Paint;

    move-result-object v3

    invoke-direct {p0, v9, v3, v2, v1}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->calculateBlur(Landroid/graphics/Bitmap;Landroid/graphics/Paint;[ILandroid/graphics/BlurMaskFilter;)Landroid/graphics/Bitmap;

    move-result-object v11

    new-array v12, v0, [I

    new-instance v0, Landroid/graphics/BlurMaskFilter;

    sget-object v1, Landroid/graphics/BlurMaskFilter$Blur;->OUTER:Landroid/graphics/BlurMaskFilter$Blur;

    move/from16 v3, p4

    invoke-direct {v0, v3, v1}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-direct {p0, v8, v10}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createPaint(IZ)Landroid/graphics/Paint;

    move-result-object v1

    invoke-direct {p0, v9, v1, v12, v0}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->calculateBlur(Landroid/graphics/Bitmap;Landroid/graphics/Paint;[ILandroid/graphics/BlurMaskFilter;)Landroid/graphics/Bitmap;

    move-result-object v13

    move-object v0, p1

    invoke-virtual {v7, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v7, v10, v0}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-direct {p0, v8, v10}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createPaint(IZ)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v5, 0x1

    move-object v0, p0

    move-object/from16 v1, p2

    move-object v3, v11

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->drawBlur(Landroid/graphics/Canvas;[ILandroid/graphics/Bitmap;Landroid/graphics/Paint;I)V

    invoke-direct {p0, v8, v10}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createPaint(IZ)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v5, 0x3

    move-object v2, v12

    move-object v3, v13

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->drawBlur(Landroid/graphics/Canvas;[ILandroid/graphics/Bitmap;Landroid/graphics/Paint;I)V

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method


# virtual methods
.method public final createIconDragOutline(Landroid/graphics/Bitmap;ILandroid/util/DisplayMetrics;)Landroid/graphics/Bitmap;
    .locals 2

    const-string v0, "icon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayMetrics"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    const-string v0, "bitmap"

    .line 2
    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createScaledBitmap(Landroid/graphics/Bitmap;Landroid/util/DisplayMetrics;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 3
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3}, Landroid/graphics/Canvas;-><init>()V

    .line 4
    invoke-virtual {p3, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 5
    invoke-direct {p0, p1, p3, p2}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createIconDragOutline(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;I)V

    const/4 p0, 0x0

    .line 6
    invoke-virtual {p3, p0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-object p1
.end method

.method public final createWidgetDragOutline(IIFLandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 6

    const-string v0, "bmp"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p4

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, p4, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, p3

    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4}, Landroid/graphics/Canvas;-><init>()V

    invoke-virtual {v4, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    new-instance v5, Landroid/graphics/RectF;

    int-to-float v0, v0

    sub-float/2addr v0, v3

    int-to-float p4, p4

    sub-float/2addr p4, v3

    invoke-direct {v5, v3, v3, v0, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    int-to-float p2, p2

    invoke-virtual {v4, v5, p2, p2, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const-string p2, "outline"

    invoke-static {v1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1, v4, p1, p3}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->drawWidgetDragOutline(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;IF)V

    const/4 p0, 0x0

    invoke-virtual {v4, p0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-object v1
.end method
