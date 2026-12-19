.class public final Lcom/honeyspace/common/utils/SupportedGridStyle;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;

.field public static final LARGE_TABLET_MIN_INCH:F = 14.0f

.field public static final MID_TABLET_MIN_INCH:F = 10.0f


# instance fields
.field private _appsSupportedGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private _homeSupportedGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field private final deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field private final isLargeTablet:Z

.field private final isMediumTablet:Z

.field private final isSmallTablet:Z

.field private final screenSize:D

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/utils/SupportedGridStyle;->Companion:Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object p3, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    const-string p2, "SupportedGridStyle"

    iput-object p2, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->tag:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/SupportedGridStyle;->getScreenInches(Landroid/content/Context;)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->screenSize:D

    sget-object p3, Lcom/honeyspace/common/utils/SupportedGridStyle;->Companion:Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;

    invoke-virtual {p3, p1, p2}, Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;->isSmallTablet(D)Z

    move-result v0

    iput-boolean v0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->isSmallTablet:Z

    invoke-virtual {p3, p1, p2}, Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;->isMediumTablet(D)Z

    move-result v1

    iput-boolean v1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->isMediumTablet:Z

    invoke-virtual {p3, p1, p2}, Lcom/honeyspace/common/utils/SupportedGridStyle$Companion;->isLargeTablet(D)Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->isLargeTablet:Z

    sget-object p2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p3

    if-eqz p3, :cond_0

    sget-object p1, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableMainHomeGridList()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_homeSupportedGridList:Ljava/util/List;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableMainAppsGridList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_appsSupportedGridList:Ljava/util/List;

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result p2

    if-eqz p2, :cond_3

    if-eqz v0, :cond_1

    sget-object p1, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GridList;->getSmallTabletGridList()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_homeSupportedGridList:Ljava/util/List;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GridList;->getSmallTabletGridList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_appsSupportedGridList:Ljava/util/List;

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    sget-object p1, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GridList;->getMediumTabletGridList()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_homeSupportedGridList:Ljava/util/List;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GridList;->getMediumTabletGridList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_appsSupportedGridList:Ljava/util/List;

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_4

    sget-object p1, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GridList;->getLargeTabletGridList()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_homeSupportedGridList:Ljava/util/List;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GridList;->getLargeTabletGridList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_appsSupportedGridList:Ljava/util/List;

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GridList;->getPhoneGridList()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_homeSupportedGridList:Ljava/util/List;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/GridList;->getPhoneGridList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_appsSupportedGridList:Ljava/util/List;

    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getCoverSupportedGridList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableCoverGridList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    return-object p0
.end method

.method public final getCurrentAppsSupportedGridList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/SupportedGridStyle;->isCoverGridState()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableCoverGridList()Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_appsSupportedGridList:Ljava/util/List;

    if-eqz p0, :cond_1

    :goto_0
    return-object p0

    :cond_1
    const-string p0, "_appsSupportedGridList"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getCurrentHomeSupportedGridList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/SupportedGridStyle;->isCoverGridState()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/GridList;->getFoldableCoverGridList()Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_homeSupportedGridList:Ljava/util/List;

    if-eqz p0, :cond_1

    :goto_0
    return-object p0

    :cond_1
    const-string p0, "_homeSupportedGridList"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    return-object p0
.end method

.method public final getMainAppsSupportedGridList()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_appsSupportedGridList:Ljava/util/List;

    const/4 v1, 0x0

    const-string v2, "_appsSupportedGridList"

    if-eqz v0, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Get apps supported grid :  "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_appsSupportedGridList:Ljava/util/List;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getMainHomeSupportedGridList()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_homeSupportedGridList:Ljava/util/List;

    const/4 v1, 0x0

    const-string v2, "_homeSupportedGridList"

    if-eqz v0, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Get home supported grid : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->_homeSupportedGridList:Ljava/util/List;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getScreenInches(Landroid/content/Context;)D
    .locals 6

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "window"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/WindowManager;

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {p0, p1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    :try_start_0
    invoke-virtual {p0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, p1, Landroid/util/DisplayMetrics;->xdpi:F

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    invoke-virtual {p0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result p0

    int-to-float p0, p0

    iget v4, p1, Landroid/util/DisplayMetrics;->ydpi:F

    div-float/2addr p0, v4

    float-to-double v4, p0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iget p0, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    iget v2, p1, Landroid/util/DisplayMetrics;->xdpi:F

    div-float/2addr p0, v2

    float-to-double v2, p0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    iget p0, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p0, p0

    iget p1, p1, Landroid/util/DisplayMetrics;->ydpi:F

    div-float/2addr p0, p1

    float-to-double p0, p0

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    :goto_0
    add-double/2addr v2, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    return-wide p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isCoverGridState()Z
    .locals 4

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v1, v3, v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    move v1, v3

    :cond_1
    return v1
.end method

.method public final isNeedArabicDigits(Ljava/util/Locale;)Z
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string p1, "ar"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "fa"

    invoke-static {p0, p1, v0}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public final toLocaleDigits(ILjava/util/Locale;)Ljava/lang/String;
    .locals 0

    invoke-static {p2}, Landroid/icu/number/NumberFormatter;->withLocale(Ljava/util/Locale;)Landroid/icu/number/LocalizedNumberFormatter;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/icu/number/LocalizedNumberFormatter;->format(Ljava/lang/Number;)Landroid/icu/number/FormattedNumber;

    move-result-object p0

    invoke-virtual {p0}, Landroid/icu/number/FormattedNumber;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "withLocale(locale).format(number).toString()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
