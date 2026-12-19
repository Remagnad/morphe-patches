.class public final Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;
.super Landroid/appwidget/AppWidgetProviderInfo;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;


# instance fields
.field private maxSpanX:I

.field private maxSpanY:I

.field private minSpanX:I

.field private minSpanY:I

.field private spanX:I

.field private spanY:I

.field public supportedSpans:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->Companion:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    const-string v0, "parcel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroid/appwidget/AppWidgetProviderInfo;-><init>(Landroid/os/Parcel;)V

    const-string p1, "HoneyAppWidgetProviderInfo"

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->tag:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanX:I

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanY:I

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    return-void
.end method

.method public static synthetic initSpans$default(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;Landroid/content/Context;Landroid/graphics/Point;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->initSpans(Landroid/content/Context;Landroid/graphics/Point;Z)V

    return-void
.end method

.method private final setToLargestValidSpanIfNotSupported(Landroid/graphics/Point;)V
    .locals 6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getSupportedSpans()Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanX:I

    iget v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanY:I

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->isAvailableSize(II)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getSupportedSpans()Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->getSamsungSupportedSpans()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    const/4 v3, -0x1

    if-ge v3, v1, :cond_2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "spanList[index]"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, [I

    const/4 v4, 0x0

    aget v4, v3, v4

    iget v5, p1, Landroid/graphics/Point;->x:I

    if-gt v4, v5, :cond_1

    aget v3, v3, v2

    iget v5, p1, Landroid/graphics/Point;->y:I

    if-gt v3, v5, :cond_1

    iput v4, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanX:I

    iput v3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanY:I

    return-void

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private final supportsSingleSpan()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->supportedSpans:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getSupportedSpans()Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->getSamsungSupportedSpans()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final updateSpanRangeAndResizeMode()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->supportedSpans:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getSupportedSpans()Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->isSamsungSupportedSpanExist()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getSupportedSpans()Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->getMinimumSpan()[I

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getSupportedSpans()Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->getMaximumSpan()[I

    move-result-object v1

    const/4 v2, 0x0

    aget v3, v0, v2

    iput v3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    const/4 v4, 0x1

    aget v0, v0, v4

    iput v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    aget v2, v1, v2

    iput v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    aget v1, v1, v4

    iput v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    if-eq v2, v3, :cond_0

    iget v2, p0, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    or-int/2addr v2, v4

    iput v2, p0, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    :cond_0
    if-eq v1, v0, :cond_1

    iget v0, p0, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    :cond_1
    return-void
.end method


# virtual methods
.method public final canResizeWidgetHorizontally(II)Z
    .locals 4

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->supportsSingleSpan()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget v0, p0, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    and-int/lit8 v2, v0, 0x1

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    if-lt v2, p1, :cond_2

    :cond_1
    const/4 p1, -0x1

    if-eq p2, p1, :cond_3

    and-int/lit8 p1, v0, 0x1

    if-eqz p1, :cond_3

    iget p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    if-ge p2, p0, :cond_3

    :cond_2
    move v1, v3

    :cond_3
    return v1
.end method

.method public final canResizeWidgetVertically(II)Z
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->supportsSingleSpan()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget v0, p0, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I

    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    if-lt v2, p1, :cond_2

    :cond_1
    const/4 p1, -0x1

    if-eq p2, p1, :cond_3

    and-int/lit8 p1, v0, 0x2

    if-eqz p1, :cond_3

    iget p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    if-ge p2, p0, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public final getMaxSpanX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    return p0
.end method

.method public final getMaxSpanY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    return p0
.end method

.method public final getMinSpanX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    return p0
.end method

.method public final getMinSpanY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    return p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanX:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanY:I

    return p0
.end method

.method public final getSupportedSpans()Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->supportedSpans:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "supportedSpans"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final initSpans(Landroid/content/Context;Landroid/graphics/Point;Z)V
    .locals 12

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetGrid"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p2, Landroid/graphics/Point;->x:I

    iget v1, p2, Landroid/graphics/Point;->y:I

    sget-object v8, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->INSTANCE:Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;

    iget v4, p0, Landroid/appwidget/AppWidgetProviderInfo;->minResizeWidth:I

    iget v5, p0, Landroid/appwidget/AppWidgetProviderInfo;->minResizeHeight:I

    const/4 v9, 0x1

    move-object v2, v8

    move-object v3, p1

    move-object v6, p2

    move v7, v9

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->getSpan(Landroid/content/Context;IILandroid/graphics/Point;Z)[I

    move-result-object v2

    const/4 v10, 0x0

    aget v3, v2, v10

    const/4 v11, 0x1

    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    aget v2, v2, v11

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    iget v4, p0, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeWidth:I

    iget v5, p0, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeHeight:I

    move-object v2, v8

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->getSpan(Landroid/content/Context;IILandroid/graphics/Point;Z)[I

    move-result-object v2

    iget v3, p0, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeWidth:I

    if-lez v3, :cond_0

    aget v0, v2, v10

    :cond_0
    iput v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    iget v0, p0, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeHeight:I

    if-lez v0, :cond_1

    aget v1, v2, v11

    :cond_1
    iput v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    iget v4, p0, Landroid/appwidget/AppWidgetProviderInfo;->minWidth:I

    iget v5, p0, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    const/4 v7, 0x0

    move-object v2, v8

    move-object v3, p1

    move-object v6, p2

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->getSpan(Landroid/content/Context;IILandroid/graphics/Point;Z)[I

    move-result-object v0

    aget v1, v0, v10

    iput v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanX:I

    aget v0, v0, v11

    iput v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanY:I

    iget v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    iget v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    iget v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    iget v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    iget v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    iget v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    iget v3, p0, Landroid/appwidget/AppWidgetProviderInfo;->targetCellWidth:I

    if-gt v1, v3, :cond_2

    if-gt v3, v2, :cond_2

    move v1, v11

    goto :goto_0

    :cond_2
    move v1, v10

    :goto_0
    if-eqz v1, :cond_4

    iget v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    iget v2, p0, Landroid/appwidget/AppWidgetProviderInfo;->targetCellHeight:I

    if-gt v1, v2, :cond_3

    if-gt v2, v0, :cond_3

    move v10, v11

    :cond_3
    if-eqz v10, :cond_4

    iput v3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanX:I

    iput v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanY:I

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->supportedSpans:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    if-eqz v0, :cond_5

    if-eqz p3, :cond_6

    :cond_5
    new-instance p3, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    invoke-direct {p3}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;-><init>()V

    invoke-virtual {p3, p1, p0, p2}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->loadSupportedSpans(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)V

    invoke-virtual {p0, p3}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->setSupportedSpans(Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;)V

    :cond_6
    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->setToLargestValidSpanIfNotSupported(Landroid/graphics/Point;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->updateSpanRangeAndResizeMode()V

    iget-object p1, p0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget p2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    iget p3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    iget v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    iget v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    iget v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanX:I

    iget v3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanY:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "provider : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", minSpanX : "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", minSpanY : "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", maxSpanX: "

    const-string p2, ", maxSpanY : "

    invoke-static {v4, p3, p1, v0, p2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string p1, ", spanX : "

    const-string p2, ", spanY : "

    invoke-static {v4, v1, p1, v2, p2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final isSpanExpandPossible(Landroid/graphics/Point;ZZ)Z
    .locals 1

    const-string v0, "newGrid"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->supportedSpans:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getSupportedSpans()Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    move-result-object p0

    iget v0, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->isExpandPossible(IIZZ)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public final setMaxSpanX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    return-void
.end method

.method public final setMaxSpanY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    return-void
.end method

.method public final setMinSpanX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    return-void
.end method

.method public final setMinSpanY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    return-void
.end method

.method public final setSpanX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanX:I

    return-void
.end method

.method public final setSpanY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->spanY:I

    return-void
.end method

.method public final setSupportedSpans(Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->supportedSpans:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    return-void
.end method

.method public final updateMaxSpan(Landroid/content/Context;II)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->INSTANCE:Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;

    iget v3, p0, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeWidth:I

    iget v4, p0, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeHeight:I

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, p2, p3}, Landroid/graphics/Point;-><init>(II)V

    const/4 v6, 0x1

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->getSpan(Landroid/content/Context;IILandroid/graphics/Point;Z)[I

    move-result-object p1

    iget v0, p0, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeWidth:I

    if-lez v0, :cond_0

    const/4 p2, 0x0

    aget p2, p1, p2

    :cond_0
    iput p2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    iget v0, p0, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeHeight:I

    if-lez v0, :cond_1

    const/4 p3, 0x1

    aget p3, p1, p3

    :cond_1
    iput p3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    iget p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanX:I

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanX:I

    iget p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    iget p2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->minSpanY:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->maxSpanY:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->updateSpanRangeAndResizeMode()V

    return-void
.end method
