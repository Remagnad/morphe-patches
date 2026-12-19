.class public final Lcom/honeyspace/ui/common/iconview/IconView$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/IconView;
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
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$getAdjustedTextSize(Lcom/honeyspace/ui/common/iconview/IconView$Companion;Landroid/content/Context;ILcom/honeyspace/sdk/source/entity/IconStyle;)F
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getAdjustedTextSize(Landroid/content/Context;ILcom/honeyspace/sdk/source/entity/IconStyle;)F

    move-result p0

    return p0
.end method

.method public static final synthetic access$getTextMetricsHeight(Lcom/honeyspace/ui/common/iconview/IconView$Companion;F)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getTextMetricsHeight(F)F

    move-result p0

    return p0
.end method

.method private final getAdjustedTextSize(Landroid/content/Context;ILcom/honeyspace/sdk/source/entity/IconStyle;)F
    .locals 5

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getHideLabel()Z

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextSize()F

    move-result p0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v1, p0, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    sget-object v2, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconTextSizeRatio()F

    move-result v2

    mul-float/2addr v2, p0

    :goto_0
    sget-object p0, Lcom/honeyspace/ui/common/iconview/IconView;->Companion:Lcom/honeyspace/ui/common/iconview/IconView$Companion;

    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getTextMetricsHeight(F)F

    move-result v3

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getOrientation()I

    move-result v4

    if-ne v4, v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1, p2, p3, v2}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getPaddingForIcon(Landroid/content/Context;ILcom/honeyspace/sdk/source/entity/IconStyle;F)Landroid/graphics/Rect;

    move-result-object p0

    iget v1, p0, Landroid/graphics/Rect;->top:I

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, p0

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p0

    add-int/2addr p0, v1

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getDrawablePadding()I

    move-result v1

    add-int/2addr v1, p0

    int-to-float p0, v1

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getMaxLine()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v3

    add-float/2addr v1, p0

    :goto_1
    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getHideLabel()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/honeyspace/ui/common/R$dimen;->min_icon_text_size:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    int-to-float v0, p0

    :goto_2
    int-to-float p0, p2

    cmpl-float p1, v1, p0

    if-lez p1, :cond_3

    sub-float/2addr v1, p0

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getMaxLine()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v1, p0

    sub-float p0, v3, v1

    div-float/2addr p0, v3

    mul-float/2addr v2, p0

    :cond_3
    cmpg-float p0, v0, v2

    if-gez p0, :cond_4

    move v0, v2

    :cond_4
    return v0
.end method

.method private final getTextMetricsHeight(F)F
    .locals 1

    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->bottom:F

    invoke-virtual {p0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr p1, v0

    invoke-virtual {p0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Paint$FontMetrics;->leading:F

    add-float/2addr p1, p0

    float-to-double p0, p1

    invoke-static {p0, p1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method


# virtual methods
.method public final getIconCenterPosition(Landroid/content/Context;IILcom/honeyspace/sdk/source/entity/IconStyle;)Landroid/graphics/Point;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconStyle"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p3, p4}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getAdjustedTextSize(Landroid/content/Context;ILcom/honeyspace/sdk/source/entity/IconStyle;)F

    move-result v0

    invoke-virtual {p0, p1, p3, p4, v0}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getPaddingForIcon(Landroid/content/Context;ILcom/honeyspace/sdk/source/entity/IconStyle;F)Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {p4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getOrientation()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    new-instance p1, Landroid/graphics/Point;

    iget p0, p0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    add-int/2addr p2, p0

    div-int/lit8 p3, p3, 0x2

    invoke-direct {p1, p2, p3}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/graphics/Point;

    div-int/lit8 p2, p2, 0x2

    iget p0, p0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    add-int/2addr p3, p0

    invoke-direct {p1, p2, p3}, Landroid/graphics/Point;-><init>(II)V

    :goto_0
    return-object p1
.end method

.method public final getPaddingForIcon(Landroid/content/Context;ILcom/honeyspace/sdk/source/entity/IconStyle;F)Landroid/graphics/Rect;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "iconStyle"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getHideLabel()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3d4ccccd    # 0.05f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    :goto_0
    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getHideLabel()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p0

    goto :goto_1

    :cond_1
    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v0

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getDrawablePadding()I

    move-result v1

    add-int/2addr v1, v0

    invoke-direct {p0, p4}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getTextMetricsHeight(F)F

    move-result p0

    float-to-int p0, p0

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getMaxLine()I

    move-result p4

    mul-int/2addr p4, p0

    add-int p0, p4, v1

    :goto_1
    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconPadding()Landroid/graphics/Point;

    move-result-object p4

    new-instance v0, Landroid/graphics/Rect;

    iget v1, p4, Landroid/graphics/Point;->x:I

    iget p4, p4, Landroid/graphics/Point;->y:I

    invoke-direct {v0, v1, p4, v1, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getOrientation()I

    move-result p3

    const/4 p4, 0x1

    if-ne p3, p4, :cond_2

    new-instance p0, Landroid/graphics/Rect;

    iget p2, v0, Landroid/graphics/Rect;->left:I

    add-int/2addr p2, p1

    iget p1, v0, Landroid/graphics/Rect;->top:I

    iget p3, v0, Landroid/graphics/Rect;->right:I

    iget p4, v0, Landroid/graphics/Rect;->bottom:I

    invoke-direct {p0, p2, p1, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_2

    :cond_2
    new-instance p1, Landroid/graphics/Rect;

    iget p3, v0, Landroid/graphics/Rect;->left:I

    iget p4, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, p0

    int-to-float p0, p2

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p0, p2

    float-to-int p0, p0

    if-ge p4, p0, :cond_3

    move p4, p0

    :cond_3
    iget p0, v0, Landroid/graphics/Rect;->right:I

    iget p2, v0, Landroid/graphics/Rect;->bottom:I

    invoke-direct {p1, p3, p4, p0, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object p0, p1

    :goto_2
    return-object p0
.end method
