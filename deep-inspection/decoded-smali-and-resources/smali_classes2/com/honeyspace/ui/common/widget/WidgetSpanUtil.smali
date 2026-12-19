.class public final Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final EASY_GRID:Landroid/graphics/Point;

.field public static final INSTANCE:Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->INSTANCE:Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;

    new-instance v0, Landroid/graphics/Point;

    const/4 v1, 0x3

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    sput-object v0, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->EASY_GRID:Landroid/graphics/Point;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final calculateSpan([ILandroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)[I
    .locals 6

    const/4 p0, 0x0

    aget v0, p1, p0

    const/4 v1, 0x1

    aget p1, p1, v1

    iget v2, p2, Landroid/appwidget/AppWidgetProviderInfo;->targetCellWidth:I

    iget p2, p2, Landroid/appwidget/AppWidgetProviderInfo;->targetCellHeight:I

    iget v3, p3, Landroid/graphics/Point;->x:I

    iget p3, p3, Landroid/graphics/Point;->y:I

    const/4 v4, 0x2

    new-array v4, v4, [I

    if-gt v0, v2, :cond_0

    if-gt v2, v3, :cond_0

    move v5, v1

    goto :goto_0

    :cond_0
    move v5, p0

    :goto_0
    if-eqz v5, :cond_4

    if-gt p1, p2, :cond_1

    if-gt p2, p3, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    move v5, p0

    :goto_1
    if-eqz v5, :cond_4

    if-le v3, v2, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    aput v2, v4, p0

    if-le p3, p2, :cond_3

    goto :goto_3

    :cond_3
    move p2, p3

    :goto_3
    aput p2, v4, v1

    goto :goto_6

    :cond_4
    if-le v3, v0, :cond_5

    goto :goto_4

    :cond_5
    move v0, v3

    :goto_4
    aput v0, v4, p0

    if-le p3, p1, :cond_6

    goto :goto_5

    :cond_6
    move p1, p3

    :goto_5
    aput p1, v4, v1

    :goto_6
    return-object v4
.end method

.method private final getSpanCount(II)I
    .locals 0

    add-int/2addr p1, p2

    const/4 p0, 0x1

    sub-int/2addr p1, p0

    div-int/2addr p1, p2

    if-ge p0, p1, :cond_0

    move p0, p1

    :cond_0
    return p0
.end method


# virtual methods
.method public final getSpan(Landroid/content/Context;IILandroid/graphics/Point;Z)[I
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetGrid"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->min_home_cell_width:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->min_home_cell_height:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-direct {p0, p2, v0}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->getSpanCount(II)I

    move-result p2

    invoke-direct {p0, p3, v1}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->getSpanCount(II)I

    move-result p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p5, :cond_0

    invoke-virtual {p0, p4}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->isEasyGrid(Landroid/graphics/Point;)Z

    move-result p0

    if-nez p0, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    if-eqz p0, :cond_1

    sget p5, Lcom/honeyspace/ui/common/R$integer;->min_home_cell_count_x:I

    invoke-virtual {p1, p5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p5

    goto :goto_1

    :cond_1
    iget p5, p4, Landroid/graphics/Point;->x:I

    :goto_1
    if-eqz p0, :cond_2

    sget p0, Lcom/honeyspace/ui/common/R$integer;->min_home_cell_count_y:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    goto :goto_2

    :cond_2
    iget p0, p4, Landroid/graphics/Point;->y:I

    :goto_2
    const/4 p1, 0x2

    new-array p1, p1, [I

    if-le p5, p2, :cond_3

    goto :goto_3

    :cond_3
    move p2, p5

    :goto_3
    aput p2, p1, v1

    if-le p0, p3, :cond_4

    goto :goto_4

    :cond_4
    move p3, p0

    :goto_4
    aput p3, p1, v0

    return-object p1
.end method

.method public final isEasyGrid(Landroid/graphics/Point;)Z
    .locals 0

    const-string p0, "homeGrid"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->EASY_GRID:Landroid/graphics/Point;

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isSupportedResizeSpan(Landroid/content/Context;[ILandroid/graphics/Point;Landroid/appwidget/AppWidgetProviderInfo;IIZ)Z
    .locals 14

    move-object/from16 v0, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    const-string v1, "context"

    move-object v9, p1

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "span"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "targetGrid"

    invoke-static {v7, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "info"

    invoke-static {v8, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v3, v8, Landroid/appwidget/AppWidgetProviderInfo;->minWidth:I

    iget v4, v8, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v5, p3

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->getSpan(Landroid/content/Context;IILandroid/graphics/Point;Z)[I

    move-result-object v1

    move-object v10, p0

    invoke-direct {p0, v1, v8, v7}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->calculateSpan([ILandroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)[I

    move-result-object v1

    const/4 v11, 0x0

    aget v2, v1, v11

    aget v3, v0, v11

    const/4 v12, 0x1

    if-ne v2, v3, :cond_0

    aget v1, v1, v12

    aget v2, v0, v12

    if-ne v1, v2, :cond_0

    return v12

    :cond_0
    iget v3, v8, Landroid/appwidget/AppWidgetProviderInfo;->minResizeWidth:I

    iget v4, v8, Landroid/appwidget/AppWidgetProviderInfo;->minResizeHeight:I

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v5, p3

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->getSpan(Landroid/content/Context;IILandroid/graphics/Point;Z)[I

    move-result-object v13

    iget v3, v8, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeWidth:I

    iget v4, v8, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeHeight:I

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->getSpan(Landroid/content/Context;IILandroid/graphics/Point;Z)[I

    move-result-object v1

    aget v2, v13, v11

    invoke-static {v12, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget v3, v13, v12

    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, v8, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    and-int/lit8 v5, v4, 0x1

    if-eqz v5, :cond_1

    move v5, v12

    goto :goto_0

    :cond_1
    move v5, v11

    :goto_0
    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_2

    move v4, v12

    goto :goto_1

    :cond_2
    move v4, v11

    :goto_1
    iget v6, v8, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeWidth:I

    if-gtz v6, :cond_5

    if-nez v5, :cond_3

    goto :goto_2

    :cond_3
    if-eqz p7, :cond_4

    iget v6, v7, Landroid/graphics/Point;->x:I

    move/from16 v9, p5

    invoke-static {v9, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_3

    :cond_4
    iget v6, v7, Landroid/graphics/Point;->x:I

    goto :goto_3

    :cond_5
    :goto_2
    aget v6, v1, v11

    :goto_3
    if-ge v6, v2, :cond_6

    move v6, v2

    :cond_6
    iget v8, v8, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeHeight:I

    if-gtz v8, :cond_9

    if-nez v4, :cond_7

    goto :goto_4

    :cond_7
    if-eqz p7, :cond_8

    iget v1, v7, Landroid/graphics/Point;->y:I

    move/from16 v7, p6

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_5

    :cond_8
    iget v1, v7, Landroid/graphics/Point;->y:I

    goto :goto_5

    :cond_9
    :goto_4
    aget v1, v1, v12

    :goto_5
    if-ge v1, v3, :cond_a

    move v1, v3

    :cond_a
    aget v7, v0, v11

    if-gt v2, v7, :cond_b

    if-gt v7, v6, :cond_b

    move v2, v12

    goto :goto_6

    :cond_b
    move v2, v11

    :goto_6
    if-eqz v2, :cond_e

    aget v0, v0, v12

    if-gt v3, v0, :cond_c

    if-gt v0, v1, :cond_c

    move v0, v12

    goto :goto_7

    :cond_c
    move v0, v11

    :goto_7
    if-eqz v0, :cond_e

    if-nez v5, :cond_d

    if-eqz v4, :cond_e

    :cond_d
    move v11, v12

    :cond_e
    return v11
.end method
