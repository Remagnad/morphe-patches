.class public final Lcom/honeyspace/transition/floating/IconNormalizer$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/floating/IconNormalizer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/transition/floating/IconNormalizer$Companion;-><init>()V

    return-void
.end method

.method private final getScale(FFF)F
    .locals 2

    div-float p0, p1, p2

    const p2, 0x3f490fdb

    cmpg-float p2, p0, p2

    if-gez p2, :cond_0

    const p0, 0x3f28e38e

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    int-to-float p2, p2

    const v0, 0x3d25ae4f

    const v1, 0x3f26aaab

    invoke-static {p2, p0, v0, v1}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p0

    :goto_0
    div-float/2addr p1, p3

    cmpl-float p2, p1, p0

    if-lez p2, :cond_1

    div-float/2addr p0, p1

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    goto :goto_1

    :cond_1
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_1
    return p0
.end method


# virtual methods
.method public final normalizeAdaptiveIcon(Landroid/graphics/drawable/Drawable;ILandroid/graphics/RectF;)F
    .locals 8

    const-string v0, "d"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, p2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    move-object v2, p1

    check-cast v2, Landroid/graphics/drawable/AdaptiveIconDrawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getIconMask()Landroid/graphics/Path;

    move-result-object v2

    new-instance v3, Landroid/graphics/Region;

    invoke-direct {v3}, Landroid/graphics/Region;-><init>()V

    new-instance v4, Landroid/graphics/Region;

    invoke-direct {v4, v1, v1, p2, p2}, Landroid/graphics/Region;-><init>(IIII)V

    invoke-virtual {v3, v2, v4}, Landroid/graphics/Region;->setPath(Landroid/graphics/Path;Landroid/graphics/Region;)Z

    invoke-virtual {v3}, Landroid/graphics/Region;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/transition/utils/GraphicsUtils;->INSTANCE:Lcom/honeyspace/transition/utils/GraphicsUtils;

    invoke-virtual {v2, v3}, Lcom/honeyspace/transition/utils/GraphicsUtils;->getArea(Landroid/graphics/Region;)I

    move-result v2

    if-eqz p3, :cond_0

    int-to-float v3, p2

    iget v4, v1, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    div-float/2addr v4, v3

    iget v5, v1, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    div-float/2addr v5, v3

    const/4 v6, 0x1

    int-to-float v6, v6

    iget v7, v1, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    div-float/2addr v7, v3

    sub-float v7, v6, v7

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    div-float/2addr v1, v3

    sub-float/2addr v6, v1

    invoke-virtual {p3, v4, v5, v7, v6}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_0
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    int-to-float p1, v2

    mul-int/2addr p2, p2

    int-to-float p2, p2

    invoke-direct {p0, p1, p1, p2}, Lcom/honeyspace/transition/floating/IconNormalizer$Companion;->getScale(FFF)F

    move-result p0

    return p0
.end method
