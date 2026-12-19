.class public final Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final maxSpan:[I

.field private final minSpan:[I

.field private final supportedSpans:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[I>;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "SamsungWidgetSupportedSpans"

    iput-object v0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->tag:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->supportedSpans:Ljava/util/ArrayList;

    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->minSpan:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->maxSpan:[I

    return-void
.end method

.method public static synthetic a(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->parseResultAndAddSupportedSpans$lambda$5(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method private final parseData(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Ljava/lang/String;Landroid/graphics/Point;)Z
    .locals 0

    iget-object p3, p3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {p3, p2, p4}, Landroid/content/pm/PackageItemInfo;->loadXmlMetaData(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-direct {p0, p1, p2, p5}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->parseSupportedSpans(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/graphics/Point;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final parseResultAndAddSupportedSpans([Ljava/lang/String;Landroid/graphics/Point;)V
    .locals 8

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_0

    move v4, v5

    goto :goto_1

    :cond_0
    move v4, v1

    :goto_1
    if-eqz v4, :cond_1

    goto :goto_2

    :cond_1
    const-string v4, "x"

    const/4 v6, 0x6

    invoke-static {v3, v4, v1, v1, v6}, Ldn/n;->q0(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v4

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const-string v7, "this as java.lang.String\u2026ing(startIndex, endIndex)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "this as java.lang.String).substring(startIndex)"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sget-object v4, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->INSTANCE:Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;

    invoke-virtual {v4, p2}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->isEasyGrid(Landroid/graphics/Point;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget v4, p2, Landroid/graphics/Point;->x:I

    if-gt v6, v4, :cond_3

    iget v4, p2, Landroid/graphics/Point;->y:I

    if-le v3, v4, :cond_2

    goto :goto_2

    :cond_2
    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->supportedSpans:Ljava/util/ArrayList;

    const/4 v7, 0x2

    new-array v7, v7, [I

    aput v6, v7, v1

    aput v3, v7, v5

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->supportedSpans:Ljava/util/ArrayList;

    sget-object p1, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans$parseResultAndAddSupportedSpans$2;->INSTANCE:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans$parseResultAndAddSupportedSpans$2;

    new-instance p2, Lcom/honeyspace/ui/common/widget/c;

    invoke-direct {p2, v1, p1}, Lcom/honeyspace/ui/common/widget/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p0, p2}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private static final parseResultAndAddSupportedSpans$lambda$5(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1, p2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final parseSupportedSpans(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/graphics/Point;)Z
    .locals 4

    :try_start_0
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    :goto_0
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    if-eq v0, v2, :cond_0

    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    goto :goto_0

    :cond_0
    const-string v0, "supportCellSizes"

    const/4 v1, -0x1

    const/4 v3, 0x0

    invoke-interface {p2, v3, v0, v1}, Landroid/util/AttributeSet;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p2

    if-le p2, v1, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    const-string p2, "it"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->parseResultAndAddSupportedSpans([Ljava/lang/String;Landroid/graphics/Point;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Exception while parsing supported span size : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private final setSupportedSpans(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)V
    .locals 8

    :try_start_0
    iget-object v0, p2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p1

    const-string v0, "context.createPackageCon\u2026_RESTRICTED\n            )"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.android.widgetapp.APPWIDGET_RESIZE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v2, p2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-wide/16 v2, 0x80

    invoke-static {v2, v3}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;

    move-result-object v1

    const-string v2, "receiverList"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/content/pm/ResolveInfo;

    iget-object v2, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iget-object v3, p2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v6, "com.sec.android.appwidget.widgetinfo"

    move-object v2, p0

    move-object v3, p1

    move-object v4, v0

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->parseData(Landroid/content/Context;Landroid/content/pm/PackageManager;Landroid/content/pm/ResolveInfo;Ljava/lang/String;Landroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_2
    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Exception while getting packageContext : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final updateMinAndMaxSpan()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->minSpan:[I

    const/4 v1, 0x0

    const v2, 0x7fffffff

    aput v2, v0, v1

    const/4 v3, 0x1

    aput v2, v0, v3

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->maxSpan:[I

    aput v3, v0, v1

    aput v3, v0, v3

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->supportedSpans:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->minSpan:[I

    aget v5, v4, v1

    aget v6, v2, v1

    invoke-static {v5, v6}, Ljava/lang/Integer;->min(II)I

    move-result v5

    aput v5, v4, v1

    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->minSpan:[I

    aget v5, v4, v3

    aget v6, v2, v3

    invoke-static {v5, v6}, Ljava/lang/Integer;->min(II)I

    move-result v5

    aput v5, v4, v3

    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->maxSpan:[I

    aget v5, v4, v1

    aget v6, v2, v1

    invoke-static {v5, v6}, Ljava/lang/Integer;->max(II)I

    move-result v5

    aput v5, v4, v1

    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->maxSpan:[I

    aget v5, v4, v3

    aget v2, v2, v3

    invoke-static {v5, v2}, Ljava/lang/Integer;->max(II)I

    move-result v2

    aput v2, v4, v3

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final getMaximumSpan()[I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->maxSpan:[I

    return-object p0
.end method

.method public final getMinimumSpan()[I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->minSpan:[I

    return-object p0
.end method

.method public final getSamsungSupportedSpans()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "[I>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->supportedSpans:Ljava/util/ArrayList;

    return-object p0
.end method

.method public final getSupportedSpans(II)[I
    .locals 6

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->supportedSpans:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_2

    :goto_0
    add-int/lit8 v2, v1, -0x1

    iget-object v3, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->supportedSpans:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "supportedSpans[index]"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, [I

    const/4 v3, 0x0

    aget v4, v1, v3

    if-gt v4, p1, :cond_0

    const/4 v5, 0x1

    aget v1, v1, v5

    if-gt v1, p2, :cond_0

    aput v4, v0, v3

    aput v1, v0, v5

    return-object v0

    :cond_0
    if-gez v2, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isAvailableSize(II)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->isSamsungSupportedSpanExist()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 2
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->isContainSpan(II)Z

    move-result p0

    return p0
.end method

.method public final isAvailableSize(IILandroid/graphics/Point;)Z
    .locals 8

    const-string v0, "homeGrid"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->isSamsungSupportedSpanExist()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->isAvailableSize(II)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->minSpan:[I

    const/4 v2, 0x0

    aget v3, v0, v2

    .line 5
    aget v0, v0, v1

    .line 6
    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->maxSpan:[I

    aget v5, v4, v2

    .line 7
    aget v4, v4, v1

    .line 8
    iget v6, p3, Landroid/graphics/Point;->x:I

    if-ge v6, v3, :cond_1

    move v3, v6

    move v5, v3

    goto :goto_0

    :cond_1
    if-ge v6, v5, :cond_2

    move v5, v6

    .line 9
    :cond_2
    :goto_0
    iget p3, p3, Landroid/graphics/Point;->y:I

    if-ge p3, v0, :cond_3

    move v0, p3

    move v4, v0

    goto :goto_1

    :cond_3
    if-ge p3, v4, :cond_4

    move v4, p3

    :cond_4
    :goto_1
    const-string p3, "resize to "

    const-string v6, "x"

    const-string v7, " calculated resize boundary - w: ("

    .line 10
    invoke-static {p3, p1, v6, p2, v7}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v6, ", "

    const-string v7, ") - h: ("

    .line 11
    invoke-static {p3, v3, v6, v5, v7}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    .line 12
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 13
    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-gt v3, p1, :cond_5

    if-gt p1, v5, :cond_5

    move p0, v1

    goto :goto_2

    :cond_5
    move p0, v2

    :goto_2
    if-eqz p0, :cond_7

    if-gt v0, p2, :cond_6

    if-gt p2, v4, :cond_6

    move p0, v1

    goto :goto_3

    :cond_6
    move p0, v2

    :goto_3
    if-eqz p0, :cond_7

    goto :goto_4

    :cond_7
    move v1, v2

    :cond_8
    :goto_4
    return v1
.end method

.method public final isContainSpan(II)Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->supportedSpans:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    aget v1, v0, v1

    if-ne v1, p1, :cond_0

    const/4 v1, 0x1

    aget v0, v0, v1

    if-ne v0, p2, :cond_0

    :cond_1
    return v1
.end method

.method public final isExpandPossible(IIZZ)Z
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->isSamsungSupportedSpanExist()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->maxSpan:[I

    aget p3, p3, v0

    if-lt p1, p3, :cond_3

    :cond_1
    if-eqz p4, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->maxSpan:[I

    aget p0, p0, v1

    if-ge p2, p0, :cond_2

    goto :goto_0

    :cond_2
    move v1, v0

    :cond_3
    :goto_0
    return v1
.end method

.method public final isSamsungSupportedSpanExist()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->supportedSpans:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final loadSupportedSpans(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appWidgetProviderInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "homeGrid"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->supportedSpans:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->setSupportedSpans(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->updateMinAndMaxSpan()V

    return-void
.end method
