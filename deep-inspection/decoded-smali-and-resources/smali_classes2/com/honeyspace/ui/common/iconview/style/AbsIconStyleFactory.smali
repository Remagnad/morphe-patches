.class public abstract Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/iconview/style/IconStyleFactory;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory$Companion;

.field private static final MAX_ICON_SIZE_RATIO:F = 0.85f

.field private static final MAX_LANDSCAPE_ICON_SIZE_RATIO:F = 0.65f


# instance fields
.field private final context:Landroid/content/Context;

.field private final densityDpi:I

.field private fixedHeight:I

.field private fixedWidth:I

.field private maxGridOption:Landroid/graphics/Point;

.field private final supportDisplayOptionList:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/graphics/Point;",
            "Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private final windowBounds$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->Companion:Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->context:Landroid/content/Context;

    const-string v0, "AbsIconStyleFactory"

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->tag:Ljava/lang/String;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory$windowBounds$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory$windowBounds$2;-><init>(Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->windowBounds$delegate:Lmm/d;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedWidth:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedHeight:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->densityDpi:I

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->supportDisplayOptionList:Ljava/util/HashMap;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->maxGridOption:Landroid/graphics/Point;

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->setDisplayOptionList$default(Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;Ljava/util/HashMap;IILjava/lang/Object;)V

    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    const-string v1, "keys"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    iget v2, v1, Landroid/graphics/Point;->x:I

    mul-int/lit8 v2, v2, 0xa

    iget v1, v1, Landroid/graphics/Point;->y:I

    add-int/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    iget v3, v2, Landroid/graphics/Point;->x:I

    mul-int/lit8 v3, v3, 0xa

    iget v2, v2, Landroid/graphics/Point;->y:I

    add-int/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result p1

    new-instance v1, Landroid/graphics/Point;

    div-int/lit8 v2, p1, 0xa

    rem-int/lit8 p1, p1, 0xa

    invoke-direct {v1, v2, p1}, Landroid/graphics/Point;-><init>(II)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->maxGridOption:Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getExcludeNavigationArea()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result p1

    if-eqz p1, :cond_2

    iget p1, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedWidth:I

    sget-object v0, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getNavbarSize(Z)I

    move-result v0

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedWidth:I

    goto :goto_1

    :cond_2
    iget p1, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedHeight:I

    sget-object v1, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getNavbarSize(Z)I

    move-result v0

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedHeight:I

    :cond_3
    :goto_1
    return-void

    :cond_4
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->context:Landroid/content/Context;

    return-object p0
.end method

.method private final getAdjustedIconSize(III)I
    .locals 0

    if-nez p3, :cond_0

    const p0, 0x3f59999a    # 0.85f

    goto :goto_0

    :cond_0
    const p0, 0x3f266666    # 0.65f

    :goto_0
    int-to-float p2, p2

    mul-float/2addr p2, p0

    float-to-int p0, p2

    if-le p1, p0, :cond_1

    return p0

    :cond_1
    return p1
.end method

.method private final getDrawablePadding(Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;)I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedWidth:I

    int-to-float p0, p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->getIconDrawablePaddingLand()F

    move-result p1

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedHeight:I

    int-to-float p0, p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->getIconDrawablePadding()F

    move-result p1

    :goto_0
    mul-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private final getHorizontalIconSize(Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;)I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p0

    :goto_0
    int-to-float p0, p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->getIconSize()F

    move-result p1

    mul-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private final getIconSize(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;Landroid/graphics/Point;)I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedWidth:I

    int-to-float v0, v0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->getIconSizeLand()F

    move-result p2

    mul-float/2addr p2, v0

    float-to-int p2, p2

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedHeight:I

    iget p3, p3, Landroid/graphics/Point;->y:I

    div-int/2addr v0, p3

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextOrientation(Landroid/content/Context;)I

    move-result p1

    invoke-direct {p0, p2, v0, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getAdjustedIconSize(III)I

    move-result p0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedHeight:I

    int-to-float v0, v0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->getIconSize()F

    move-result p2

    mul-float/2addr p2, v0

    float-to-int p2, p2

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->fixedWidth:I

    iget p3, p3, Landroid/graphics/Point;->x:I

    div-int/2addr v0, p3

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextOrientation(Landroid/content/Context;)I

    move-result p1

    invoke-direct {p0, p2, v0, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getAdjustedIconSize(III)I

    move-result p0

    :goto_0
    return p0
.end method

.method private final getNearDisplayOption(Landroid/graphics/Point;)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->supportDisplayOptionList:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->maxGridOption:Landroid/graphics/Point;

    invoke-direct {p0, v1, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getNearGridOption(Landroid/graphics/Point;Landroid/graphics/Point;)Landroid/graphics/Point;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getDefaultDisplayOption()Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    move-result-object p1

    :cond_0
    check-cast p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    return-object p1
.end method

.method private final getNearGridOption(Landroid/graphics/Point;Landroid/graphics/Point;)Landroid/graphics/Point;
    .locals 3

    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget v2, p2, Landroid/graphics/Point;->x:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget v2, p2, Landroid/graphics/Point;->y:I

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "getNearGridOption, "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " -> "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0
.end method

.method public static synthetic getTextSize$default(Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;ILjava/lang/Object;)F
    .locals 0

    if-nez p4, :cond_2

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/4 p2, 0x0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextSize(Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;)F

    move-result p0

    return p0

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: getTextSize"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final getVerticalIconSize(Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;)I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p0

    :goto_0
    int-to-float p0, p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->getIconSize()F

    move-result p1

    mul-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static synthetic setDisplayOptionList$default(Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;Ljava/util/HashMap;IILjava/lang/Object;)V
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    iget p2, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->densityDpi:I

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->setDisplayOptionList(Ljava/util/HashMap;I)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: setDisplayOptionList"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public abstract getDefaultDisplayOption()Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;
.end method

.method public final getDensityDpi()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->densityDpi:I

    return p0
.end method

.method public getExcludeNavigationArea()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public getHorizontalIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 20

    move-object/from16 v0, p0

    const-string v1, "grid"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getNearDisplayOption(Landroid/graphics/Point;)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getHorizontalIconSize(Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;)I

    move-result v3

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getDrawablePadding(Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;)I

    move-result v8

    iget-object v2, v0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextOrientation(Landroid/content/Context;)I

    move-result v5

    const/4 v2, 0x0

    const/4 v4, 0x1

    invoke-static {v0, v2, v1, v4, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextSize$default(Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;ILjava/lang/Object;)F

    move-result v9

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v2, v0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x7f9a

    const/16 v19, 0x0

    invoke-direct/range {v2 .. v19}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    return-object v0
.end method

.method public getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "grid"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getNearDisplayOption(Landroid/graphics/Point;)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    move-result-object v2

    new-instance v21, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object/from16 v3, v21

    iget-object v4, v0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->context:Landroid/content/Context;

    invoke-direct {v0, v4, v2, v1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconSize(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;Landroid/graphics/Point;)I

    move-result v4

    const/4 v5, 0x0

    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextOrientation(Landroid/content/Context;)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct {v0, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getDrawablePadding(Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;)I

    move-result v9

    const/4 v1, 0x0

    const/4 v10, 0x1

    invoke-static {v0, v1, v2, v10, v1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextSize$default(Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;ILjava/lang/Object;)F

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x7f9a

    const/16 v20, 0x0

    invoke-direct/range {v3 .. v20}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    return-object v21
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getTextOrientation(Landroid/content/Context;)I
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final getTextSize(Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;)F
    .locals 1

    const-string v0, "grid"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getNearDisplayOption(Landroid/graphics/Point;)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    move-result-object p2

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->getIconTextSizeLand()F

    move-result p0

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->getIconTextSize()F

    move-result p0

    :goto_0
    return p0
.end method

.method public getVerticalIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 20

    move-object/from16 v0, p0

    const-string v1, "grid"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getNearDisplayOption(Landroid/graphics/Point;)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getVerticalIconSize(Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;)I

    move-result v3

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getDrawablePadding(Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;)I

    move-result v8

    iget-object v2, v0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextOrientation(Landroid/content/Context;)I

    move-result v5

    const/4 v2, 0x0

    const/4 v4, 0x1

    invoke-static {v0, v2, v1, v4, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextSize$default(Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;ILjava/lang/Object;)F

    move-result v9

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v2, v0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x7f9a

    const/16 v19, 0x0

    invoke-direct/range {v2 .. v19}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    return-object v0
.end method

.method public final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->windowBounds$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method public final largeSizePx()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public abstract setDisplayOptionList(Ljava/util/HashMap;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Landroid/graphics/Point;",
            "Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;",
            ">;I)V"
        }
    .end annotation
.end method
