.class public final Lcom/honeyspace/transition/floating/IconNormalizer;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/floating/IconNormalizer$Companion;
    }
.end annotation


# static fields
.field private static final CIRCLE_AREA_BY_RECT:F = 0.7853982f

.field public static final Companion:Lcom/honeyspace/transition/floating/IconNormalizer$Companion;

.field private static final LINEAR_SCALE_SLOPE:F = 0.040449437f

.field private static final MAX_CIRCLE_AREA_FACTOR:F = 0.6597222f

.field private static final MAX_SQUARE_AREA_FACTOR:F = 0.6510417f

.field private static final SCALE_NOT_INITIALIZED:F


# instance fields
.field private final adaptiveIconBounds:Landroid/graphics/RectF;

.field private adaptiveIconScale:F

.field private final bitmap:Landroid/graphics/Bitmap;

.field private final bounds:Landroid/graphics/Rect;

.field private final canvas:Landroid/graphics/Canvas;

.field private final enableShapeDetection:Z

.field private final leftBorder:[F

.field private final matrix:Landroid/graphics/Matrix;

.field private final maxSize:I

.field private final paintMaskShape:Landroid/graphics/Paint;

.field private final paintMaskShapeOutline:Landroid/graphics/Paint;

.field private final pixels:[B

.field private final rightBorder:[F

.field private final shapePath:Landroid/graphics/Path;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/transition/floating/IconNormalizer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/floating/IconNormalizer$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/floating/IconNormalizer;->Companion:Lcom/honeyspace/transition/floating/IconNormalizer$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IZ)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    mul-int/2addr p2, v0

    iput p2, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->maxSize:I

    sget-object v1, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v2, "createBitmap(maxSize, ma\u2026e, Bitmap.Config.ALPHA_8)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->bitmap:Landroid/graphics/Bitmap;

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v2, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->canvas:Landroid/graphics/Canvas;

    mul-int v1, p2, p2

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->pixels:[B

    new-array v1, p2, [F

    iput-object v1, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->leftBorder:[F

    new-array p2, p2, [F

    iput-object p2, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->rightBorder:[F

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->bounds:Landroid/graphics/Rect;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->adaptiveIconBounds:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->paintMaskShape:Landroid/graphics/Paint;

    const/high16 v1, -0x10000

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->XOR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->paintMaskShapeOutline:Landroid/graphics/Paint;

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p1, -0x1000000

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, v0}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->shapePath:Landroid/graphics/Path;

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->matrix:Landroid/graphics/Matrix;

    const/4 p1, 0x0

    iput p1, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->adaptiveIconScale:F

    iput-boolean p3, p0, Lcom/honeyspace/transition/floating/IconNormalizer;->enableShapeDetection:Z

    return-void
.end method
