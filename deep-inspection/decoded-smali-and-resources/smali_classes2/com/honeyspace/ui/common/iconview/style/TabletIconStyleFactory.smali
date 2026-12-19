.class public final Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;
.super Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$Companion;,
        Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$Companion;

.field private static final defaultGrid:Landroid/graphics/Point;

.field private static final gridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

.field private level:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->Companion:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$Companion;

    new-instance v0, Landroid/graphics/Point;

    const/16 v1, 0x8

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->defaultGrid:Landroid/graphics/Point;

    const/4 v0, 0x3

    new-array v0, v0, [Landroid/graphics/Point;

    new-instance v3, Landroid/graphics/Point;

    const/4 v4, 0x6

    invoke-direct {v3, v4, v2}, Landroid/graphics/Point;-><init>(II)V

    const/4 v4, 0x0

    aput-object v3, v0, v4

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v1, Landroid/graphics/Point;

    const/16 v3, 0xa

    invoke-direct {v1, v3, v2}, Landroid/graphics/Point;-><init>(II)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->gridList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;-><init>(Landroid/content/Context;)V

    const-string p1, "TabletIconStyleFactory"

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->tag:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getDensityDpi()I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->largeSizePx()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->level:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;

    if-eqz v1, :cond_0

    const-string v2, "init densityDpi="

    const-string v3, ", LargeSizePx = "

    const-string v4, ", ZoomLevel="

    invoke-static {v2, p1, v3, v0, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p0, "level"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final createIconDisplayOptionByLevel(Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;
    .locals 7

    const/4 v0, 0x5

    invoke-static {v0, v0, p1}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x6

    invoke-static {v1, v0, p1}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v1

    :goto_0
    if-eqz v1, :cond_6

    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL1;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL1;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const p0, 0x3d54fdf4    # 0.052f

    :goto_1
    move v1, p0

    goto :goto_2

    :cond_1
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const p0, 0x3d5d2f1b    # 0.054f

    goto :goto_1

    :cond_2
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL3;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL3;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const p0, 0x3d6147ae    # 0.055f

    goto :goto_1

    :cond_3
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL4;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL4;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const p0, 0x3d656042    # 0.056f

    goto :goto_1

    :cond_4
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL5;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL5;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    const p0, 0x3d6d9168    # 0.058f

    goto :goto_1

    :goto_2
    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v2, 0x3d408312    # 0.047f

    const v3, 0x3b83126f    # 0.004f

    const v4, 0x3b83126f    # 0.004f

    const v5, 0x415ccccd    # 13.8f

    const v6, 0x415ccccd    # 13.8f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    goto/16 :goto_7

    :cond_5
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_6
    const/16 v1, 0x8

    invoke-static {v1, v0, p1}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v1

    if-eqz v1, :cond_c

    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL1;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL1;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const p0, 0x3d3851ec    # 0.045f

    :goto_3
    move v1, p0

    goto :goto_4

    :cond_7
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    const p0, 0x3d408312    # 0.047f

    goto :goto_3

    :cond_8
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL3;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL3;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    const p0, 0x3d48b439    # 0.049f

    goto :goto_3

    :cond_9
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL4;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL4;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const p0, 0x3d50e560    # 0.051f

    goto :goto_3

    :cond_a
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL5;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL5;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const p0, 0x3d591687    # 0.053f

    goto :goto_3

    :goto_4
    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v2, 0x3d343958    # 0.044f

    const v3, 0x3b83126f    # 0.004f

    const v4, 0x3b83126f    # 0.004f

    const v5, 0x415ccccd    # 13.8f

    const v6, 0x415ccccd    # 13.8f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    goto/16 :goto_7

    :cond_b
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_c
    const/16 v1, 0xa

    invoke-static {v1, v0, p1}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result p1

    if-eqz p1, :cond_12

    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL1;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL1;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    const p0, 0x3d23d70a    # 0.04f

    :goto_5
    move v1, p0

    goto :goto_6

    :cond_d
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const p0, 0x3d2c0831    # 0.042f

    goto :goto_5

    :cond_e
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL3;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL3;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    const p0, 0x3d343958    # 0.044f

    goto :goto_5

    :cond_f
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL4;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL4;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const p0, 0x3d3c6a7f    # 0.046f

    goto :goto_5

    :cond_10
    sget-object p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL5;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL5;

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    const p0, 0x3d449ba6    # 0.048f

    goto :goto_5

    :goto_6
    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v2, 0x3d1fbe77    # 0.039f

    const v3, 0x3c1374bc    # 0.009f

    const v4, 0x3c1374bc    # 0.009f

    const v5, 0x414ccccd    # 12.8f

    const v6, 0x414ccccd    # 12.8f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    goto :goto_7

    :cond_11
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_12
    sget-object p1, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->defaultGrid:Landroid/graphics/Point;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->createIconDisplayOptionByLevel(Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    move-result-object p0

    :goto_7
    return-object p0
.end method

.method private final setIconDisplayOption(Ljava/util/HashMap;Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Landroid/graphics/Point;",
            "Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;",
            ">;",
            "Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;",
            ")V"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->gridList:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    invoke-direct {p0, v1, p2}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->createIconDisplayOptionByLevel(Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getDefaultDisplayOption()Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "defaultOption"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getExcludeNavigationArea()Z
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isLargeTablet()Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->largeSizePx()I

    move-result p0

    const/16 v0, 0xb90

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public setDisplayOptionList(Ljava/util/HashMap;I)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Landroid/graphics/Point;",
            "Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;",
            ">;I)V"
        }
    .end annotation

    const-string v0, "map"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->isLargeTablet()Z

    move-result v0

    const/16 v1, 0x17c

    const/16 v2, 0x168

    const/16 v3, 0x140

    const/16 v4, 0x12c

    const/16 v5, 0x118

    const/16 v6, 0xf0

    if-eqz v0, :cond_5

    if-eq p2, v6, :cond_4

    const/16 v0, 0x104

    if-eq p2, v0, :cond_3

    if-eq p2, v5, :cond_3

    if-eq p2, v4, :cond_2

    if-eq p2, v3, :cond_2

    if-eq p2, v2, :cond_4

    if-eq p2, v1, :cond_1

    const/16 v0, 0x190

    if-eq p2, v0, :cond_1

    const/16 v0, 0x1b8

    if-eq p2, v0, :cond_0

    const/16 v0, 0x1cc

    if-eq p2, v0, :cond_0

    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL5;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL5;

    goto :goto_0

    :cond_1
    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL4;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL4;

    goto :goto_0

    :cond_2
    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;

    goto :goto_0

    :cond_3
    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL1;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL1;

    goto :goto_0

    :cond_4
    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL3;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL3;

    :goto_0
    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->level:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;

    goto :goto_2

    :cond_5
    const/16 v0, 0xd5

    if-eq p2, v0, :cond_a

    if-eq p2, v6, :cond_9

    if-eq p2, v5, :cond_8

    if-eq p2, v4, :cond_a

    if-eq p2, v3, :cond_7

    const/16 v0, 0x154

    if-eq p2, v0, :cond_9

    if-eq p2, v2, :cond_6

    if-eq p2, v1, :cond_8

    const/16 v0, 0x1a4

    if-eq p2, v0, :cond_7

    const/16 v0, 0x1e0

    if-eq p2, v0, :cond_6

    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;

    goto :goto_1

    :cond_6
    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL5;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL5;

    goto :goto_1

    :cond_7
    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL4;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL4;

    goto :goto_1

    :cond_8
    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL3;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL3;

    goto :goto_1

    :cond_9
    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL2;

    goto :goto_1

    :cond_a
    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL1;->INSTANCE:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel$LEVEL1;

    :goto_1
    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->level:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;

    :goto_2
    iget-object p2, p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->level:Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;

    if-eqz p2, :cond_b

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->setIconDisplayOption(Ljava/util/HashMap;Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory$ZoomLevel;)V

    sget-object p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->defaultGrid:Landroid/graphics/Point;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    return-void

    :cond_b
    const-string p0, "level"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
