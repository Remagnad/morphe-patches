.class public final Lcom/honeyspace/sdk/source/entity/GridList;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

.field private static final LEGACY_DEFAULT_GRID_SUPPORTING_TABLET_MODEL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SUPPORT_KEEP_LEGACY_GRID_LIST:Z

.field private static final buildFlavor:Ljava/lang/String;

.field private static final foldableCoverGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private static final foldableMainAppsGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private static final foldableMainHomeGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private static final largeTabletGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private static final mediumTabletGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private static final phoneFolderGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private static final phoneGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private static final productName:Ljava/lang/String;

.field private static final smallTabletGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private static final tabletFolderGridList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/honeyspace/sdk/source/entity/GridList;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/entity/GridList;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->INSTANCE:Lcom/honeyspace/sdk/source/entity/GridList;

    const-string v0, "ro.build.flavor"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->buildFlavor:Ljava/lang/String;

    const-string v0, "ro.product.name"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->productName:Ljava/lang/String;

    const-string v1, "gta3"

    const-string v2, "gta4"

    const-string v3, "gta8xx"

    const-string v4, "gtactivexl"

    const-string v5, "gts4lv"

    const-string v6, "gts6"

    const-string v7, "gts7"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->LEGACY_DEFAULT_GRID_SUPPORTING_TABLET_MODEL:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    sget-object v5, Lcom/honeyspace/sdk/source/entity/GridList;->productName:Ljava/lang/String;

    const-string v6, "productName"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v4}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    sget-object v5, Lcom/honeyspace/sdk/source/entity/GridList;->buildFlavor:Ljava/lang/String;

    const-string v6, "buildFlavor"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v4}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    move v4, v3

    goto :goto_1

    :cond_2
    :goto_0
    move v4, v2

    :goto_1
    if-eqz v4, :cond_0

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_4

    move v0, v2

    goto :goto_3

    :cond_4
    move v0, v3

    :goto_3
    sput-boolean v0, Lcom/honeyspace/sdk/source/entity/GridList;->SUPPORT_KEEP_LEGACY_GRID_LIST:Z

    const/4 v1, 0x4

    new-array v4, v1, [Landroid/graphics/Point;

    new-instance v5, Landroid/graphics/Point;

    const/4 v6, 0x5

    invoke-direct {v5, v1, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v5, v4, v3

    new-instance v5, Landroid/graphics/Point;

    const/4 v7, 0x6

    invoke-direct {v5, v1, v7}, Landroid/graphics/Point;-><init>(II)V

    aput-object v5, v4, v2

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v6, v6}, Landroid/graphics/Point;-><init>(II)V

    const/4 v8, 0x2

    aput-object v5, v4, v8

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    const/4 v9, 0x3

    aput-object v5, v4, v9

    invoke-static {v4}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    sput-object v4, Lcom/honeyspace/sdk/source/entity/GridList;->phoneGridList:Ljava/util/List;

    const/16 v4, 0x8

    if-eqz v0, :cond_5

    new-array v5, v9, [Landroid/graphics/Point;

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v6, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v5, v3

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v7, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v5, v2

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v4, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v5, v8

    invoke-static {v5}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    goto :goto_4

    :cond_5
    new-array v5, v8, [Landroid/graphics/Point;

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v7, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v5, v3

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v4, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v5, v2

    invoke-static {v5}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    :goto_4
    sput-object v5, Lcom/honeyspace/sdk/source/entity/GridList;->smallTabletGridList:Ljava/util/List;

    const/16 v5, 0xa

    if-eqz v0, :cond_6

    new-array v0, v1, [Landroid/graphics/Point;

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v6, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v0, v3

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v7, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v0, v2

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v4, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v0, v8

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v0, v9

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_5

    :cond_6
    new-array v0, v9, [Landroid/graphics/Point;

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v7, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v0, v3

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v4, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v0, v2

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v0, v8

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :goto_5
    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->mediumTabletGridList:Ljava/util/List;

    new-array v0, v9, [Landroid/graphics/Point;

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v7, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v0, v3

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v4, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v10, v0, v2

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v8

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->largeTabletGridList:Ljava/util/List;

    new-array v0, v6, [Landroid/graphics/Point;

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v1, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v3

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v1, v7}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v2

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v6, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v8

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v9

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v7, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v1

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->foldableMainHomeGridList:Ljava/util/List;

    new-array v0, v7, [Landroid/graphics/Point;

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v1, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v3

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v1, v7}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v2

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v6, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v8

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v9

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v7, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v1

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v7, v7}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v6

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->foldableMainAppsGridList:Ljava/util/List;

    new-array v0, v6, [Landroid/graphics/Point;

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v9, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v3

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v1, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v2

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v1, v7}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v8

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v6, v6}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v9

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v1

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->foldableCoverGridList:Ljava/util/List;

    new-array v0, v8, [Landroid/graphics/Point;

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v9, v1}, Landroid/graphics/Point;-><init>(II)V

    aput-object v4, v0, v3

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    aput-object v3, v0, v2

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->phoneFolderGridList:Ljava/util/List;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v6, v9}, Landroid/graphics/Point;-><init>(II)V

    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/GridList;->tabletFolderGridList:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getFoldableCoverGridList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->foldableCoverGridList:Ljava/util/List;

    return-object p0
.end method

.method public final getFoldableMainAppsGridList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->foldableMainAppsGridList:Ljava/util/List;

    return-object p0
.end method

.method public final getFoldableMainHomeGridList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->foldableMainHomeGridList:Ljava/util/List;

    return-object p0
.end method

.method public final getLargeTabletGridList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->largeTabletGridList:Ljava/util/List;

    return-object p0
.end method

.method public final getMediumTabletGridList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->mediumTabletGridList:Ljava/util/List;

    return-object p0
.end method

.method public final getPhoneFolderGridList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->phoneFolderGridList:Ljava/util/List;

    return-object p0
.end method

.method public final getPhoneGridList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->phoneGridList:Ljava/util/List;

    return-object p0
.end method

.method public final getSmallTabletGridList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->smallTabletGridList:Ljava/util/List;

    return-object p0
.end method

.method public final getTabletFolderGridList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/source/entity/GridList;->tabletFolderGridList:Ljava/util/List;

    return-object p0
.end method
