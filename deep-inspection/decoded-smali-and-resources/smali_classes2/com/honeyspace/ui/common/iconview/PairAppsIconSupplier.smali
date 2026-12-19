.class public final Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/iconview/IconSupplier;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;,
        Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;,
        Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;,
        Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$WhenMappings;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

.field private static final OFFSET_RATIO:F = 0.01f

.field private static final QUALITY_ICON_RATIO:F = 1.25f

.field private static final UNDEFINED_LABEL:Ljava/lang/String; = "-"


# instance fields
.field private final context:Landroid/content/Context;

.field private final decoratedIcons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private icon:Landroid/graphics/drawable/Drawable;

.field private iconSource:Lcom/honeyspace/sdk/source/IconSource;

.field private iconsWithComponents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lmm/f;",
            ">;"
        }
    .end annotation
.end field

.field private final layoutType:I

.field private final liveIconInfo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final openThemeDataSource$delegate:Lmm/d;

.field private pairAppsItem:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

.field private requireIconSize:I

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILjava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "+",
            "Lmm/f;",
            ">;I)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconsWithComponents"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->context:Landroid/content/Context;

    .line 3
    iput p2, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->layoutType:I

    .line 4
    iput-object p3, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->iconsWithComponents:Ljava/util/List;

    .line 5
    iput p4, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->requireIconSize:I

    const-string p1, "PairAppsIconSupplier"

    .line 6
    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->tag:Ljava/lang/String;

    .line 7
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->decoratedIcons:Ljava/util/List;

    .line 8
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->liveIconInfo:Ljava/util/Map;

    .line 9
    new-instance p1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$openThemeDataSource$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$openThemeDataSource$2;-><init>(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->openThemeDataSource$delegate:Lmm/d;

    .line 10
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->createIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;ILandroid/view/View;)V
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    const-string v5, "context"

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "item"

    invoke-static {v2, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "iconSource"

    invoke-static {v3, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getPairAppType()I

    move-result v5

    .line 13
    sget-object v6, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    invoke-static {v6, v1, v2, v3}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$getIconsWithComponents(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;)Ljava/util/List;

    move-result-object v6

    move/from16 v7, p4

    .line 14
    invoke-direct {v0, v1, v5, v6, v7}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;-><init>(Landroid/content/Context;ILjava/util/List;I)V

    .line 15
    iput-object v2, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->pairAppsItem:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    .line 16
    iput-object v3, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->iconSource:Lcom/honeyspace/sdk/source/IconSource;

    if-nez v4, :cond_0

    return-void

    .line 17
    :cond_0
    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v1

    .line 18
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    .line 19
    sget-object v3, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->isAttachable()Lum/c;

    move-result-object v5

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v6

    invoke-interface {v5, v6}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 20
    new-instance v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object v6, v5

    const/4 v7, -0x1

    .line 21
    new-instance v9, Landroidx/lifecycle/MutableLiveData;

    move-object v8, v9

    const/4 v10, 0x0

    invoke-direct {v9, v10}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    .line 22
    new-instance v11, Landroidx/lifecycle/MutableLiveData;

    move-object v9, v11

    invoke-direct {v11, v10}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    .line 23
    new-instance v12, Landroidx/lifecycle/MutableLiveData;

    move-object v11, v12

    const/4 v13, 0x0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-direct {v12, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v12, 0x0

    .line 24
    new-instance v14, Landroidx/lifecycle/MutableLiveData;

    move-object v13, v14

    new-instance v15, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object/from16 p1, v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x7fff

    const/16 v32, 0x0

    invoke-direct/range {v15 .. v32}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    invoke-direct {v14, v15}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 25
    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v20

    const/16 v21, 0x0

    const/16 v22, 0x0

    const v24, 0x1dfa8

    const/16 v25, 0x0

    .line 26
    invoke-direct/range {v6 .. v25}, Lcom/honeyspace/sdk/source/entity/AppItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILkotlin/jvm/internal/f;)V

    .line 27
    invoke-virtual {v3, v5, v4}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V

    .line 28
    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->createKey(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 29
    iget-object v3, v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->liveIconInfo:Ljava/util/Map;

    const-string v5, ""

    invoke-interface {v3, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;ILandroid/view/View;ILkotlin/jvm/internal/f;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 11
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;ILandroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->context:Landroid/content/Context;

    return-object p0
.end method

.method private final createIcon()Landroid/graphics/drawable/Drawable;
    .locals 7

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->decoratedIcons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->iconsWithComponents:Ljava/util/List;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmm/f;

    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->decoratedIcons:Ljava/util/List;

    sget-object v4, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    iget-object v5, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->context:Landroid/content/Context;

    iget-object v6, v2, Lmm/f;->e:Ljava/lang/Object;

    check-cast v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v4, v5, v6}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    move-result-object v4

    iget-object v2, v2, Lmm/f;->h:Ljava/lang/Object;

    if-eqz v4, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result v5

    if-gtz v5, :cond_0

    goto :goto_1

    :cond_0
    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result v5

    invoke-virtual {v4, v2, v5}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_2

    :cond_1
    :goto_1
    check-cast v2, Landroid/graphics/drawable/Drawable;

    :goto_2
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->drawBackground(Landroid/graphics/Canvas;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getLayoutType()Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->getChildIconCount()I

    move-result v3

    iget-object v4, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->decoratedIcons:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-eq v3, v4, :cond_3

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->decoratedIcons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Invalid request. not match with layout type child count: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getPositionInfo()Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;

    move-result-object v3

    iget-object v4, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->decoratedIcons:Ljava/util/List;

    invoke-virtual {v2, v1, v3, v4}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->drawIcons(Landroid/graphics/Canvas;Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;Ljava/util/List;)V

    :goto_3
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v1
.end method

.method private final drawBackground(Landroid/graphics/Canvas;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getLayoutType()Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    move-result-object v1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultIconTheme()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->getBackgroundId(Z)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultIconTheme()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->semGetDrawableForIconTray(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_0
    instance-of v1, v0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3c23d70a    # 0.01f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result p0

    sub-int/2addr p0, v1

    invoke-virtual {v0, v1, v1, v3, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result v1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result p0

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :goto_0
    instance-of p0, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz p0, :cond_2

    move-object p0, v0

    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0, v2}, Landroid/graphics/drawable/BitmapDrawable;->setFilterBitmap(Z)V

    invoke-virtual {p0, v2}, Landroid/graphics/drawable/BitmapDrawable;->setAntiAlias(Z)V

    :cond_2
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private final getFractionBasedIcon(I)F
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result p0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p0, v1}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    return p0
.end method

.method private final getIconSize()I
    .locals 1

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->requireIconSize:I

    int-to-float p0, p0

    const/high16 v0, 0x3fa00000    # 1.25f

    mul-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private final getLayoutType()Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;
    .locals 6

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->values()[Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget v4, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->layoutType:I

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    if-ne v4, v5, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;->VERTICAL:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    return-object p0
.end method

.method private final getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->openThemeDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    return-object p0
.end method

.method private final getPositionInfo()Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;
    .locals 13

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getLayoutType()Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$LayoutType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_0

    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :pswitch_0
    new-instance v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result v2

    sget v1, Lcom/honeyspace/ui/common/R$fraction;->triple_app_icon_size:I

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getFractionBasedIcon(I)F

    move-result v3

    sget v1, Lcom/honeyspace/ui/common/R$fraction;->triple_app_icon_gap:I

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getFractionBasedIcon(I)F

    move-result v4

    sget v1, Lcom/honeyspace/ui/common/R$fraction;->triple_app_icon_center_margin:I

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getFractionBasedIcon(I)F

    move-result v5

    sget v1, Lcom/honeyspace/ui/common/R$fraction;->triple_app_icon_margin_start:I

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getFractionBasedIcon(I)F

    move-result v6

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;-><init>(IFFFF)V

    goto :goto_0

    :pswitch_1
    new-instance v0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getIconSize()I

    move-result v8

    sget v1, Lcom/honeyspace/ui/common/R$fraction;->pair_app_icon_size:I

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getFractionBasedIcon(I)F

    move-result v9

    sget v1, Lcom/honeyspace/ui/common/R$fraction;->pair_app_icon_center_gap:I

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getFractionBasedIcon(I)F

    move-result v10

    const/4 v11, 0x0

    sget v1, Lcom/honeyspace/ui/common/R$fraction;->pair_app_icon_margin_start:I

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->getFractionBasedIcon(I)F

    move-result v12

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;-><init>(IFFFF)V

    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public clear()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/iconview/IconSupplier$DefaultImpls;->clear(Lcom/honeyspace/ui/common/iconview/IconSupplier;)V

    return-void
.end method

.method public get()Landroid/graphics/drawable/Drawable;
    .locals 7

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->pairAppsItem:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v0, :cond_4

    .line 3
    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->liveIconInfo:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->iconSource:Lcom/honeyspace/sdk/source/IconSource;

    if-eqz v1, :cond_4

    .line 4
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v1

    .line 5
    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->liveIconInfo:Ljava/util/Map;

    .line 6
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 7
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->getType()Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->formatter()Ljava/time/format/DateTimeFormatter;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v6

    .line 8
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    move v4, v2

    goto :goto_0

    :cond_1
    if-eqz v4, :cond_4

    .line 9
    sget-object v2, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->iconSource:Lcom/honeyspace/sdk/source/IconSource;

    if-eqz v4, :cond_3

    invoke-static {v2, v3, v0, v4}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$getIconsWithComponents(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->iconsWithComponents:Ljava/util/List;

    .line 10
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->createIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    .line 11
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->liveIconInfo:Ljava/util/Map;

    .line 12
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 13
    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->liveIconInfo:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->getType()Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->formatter()Ljava/time/format/DateTimeFormatter;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "item.key.type.formatter().format(now)"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    const-string v0, "icon updated due to Live icon changed"

    .line 14
    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    const-string p0, "iconSource"

    .line 15
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 16
    :cond_4
    :goto_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public updateIcon()V
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->pairAppsItem:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v0, :cond_1

    .line 3
    sget-object v1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->iconSource:Lcom/honeyspace/sdk/source/IconSource;

    if-eqz v3, :cond_0

    invoke-static {v1, v2, v0, v3}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->access$getIconsWithComponents(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->iconsWithComponents:Ljava/util/List;

    goto :goto_0

    :cond_0
    const-string p0, "iconSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 4
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->createIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public updateIcon(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/iconview/IconSupplier$DefaultImpls;->updateIcon(Lcom/honeyspace/ui/common/iconview/IconSupplier;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    return-void
.end method

.method public updateIconSize(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->requireIconSize:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->updateIcon()V

    return-void
.end method
