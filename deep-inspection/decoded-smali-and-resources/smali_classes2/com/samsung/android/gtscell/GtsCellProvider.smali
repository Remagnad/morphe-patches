.class public abstract Lcom/samsung/android/gtscell/GtsCellProvider;
.super Landroid/content/ContentProvider;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/gtscell/GtsCellItemProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender;,
        Lcom/samsung/android/gtscell/GtsCellProvider$Companion;
    }
.end annotation


# static fields
.field public static final ACTION_GTS_CELL:Ljava/lang/String; = "com.samsung.android.gts.action.GTS_CELL"

.field public static final ACTION_GTS_SETTINGS:Ljava/lang/String; = "com.samsung.android.gts.action.GTS_SETTINGS"

.field public static final CATEGORY_AOD:Ljava/lang/String; = "com.samsung.android.gts.category.AOD"

.field public static final CATEGORY_COVER_SCREEN:Ljava/lang/String; = "com.samsung.android.gts.category.COVER_SCREEN"

.field public static final CATEGORY_DEFAULT:Ljava/lang/String; = "com.samsung.android.gts.category.DEFAULT"

.field public static final CATEGORY_HOME_SCREEN:Ljava/lang/String; = "com.samsung.android.gts.category.HOME_SCREEN"

.field public static final CATEGORY_LOCK_SCREEN:Ljava/lang/String; = "com.samsung.android.gts.category.LOCK_SCREEN"

.field public static final CATEGORY_SETTINGS:Ljava/lang/String; = "com.samsung.android.gts.category.SETTINGS"

.field public static final Companion:Lcom/samsung/android/gtscell/GtsCellProvider$Companion;

.field public static final EXTRA_ENLARGEABLE_THUMBNAIL_SIZE:Ljava/lang/String; = "enlargeable_thumbnail_size"

.field public static final EXTRA_FINISH_CALLBACK:Ljava/lang/String; = "finish_callback"

.field public static final EXTRA_GTS_ACTION:Ljava/lang/String; = "gts_action"

.field public static final EXTRA_GTS_CELL_CONFIG:Ljava/lang/String; = "gts_cell_config"

.field public static final EXTRA_GTS_CELL_RESULT:Ljava/lang/String; = "gts_cell_result"

.field public static final EXTRA_GTS_CELL_URIS:Ljava/lang/String; = "gts_cell_uris"

.field public static final EXTRA_GTS_CELL_VERSION:Ljava/lang/String; = "gts_cell_version"

.field public static final EXTRA_GTS_EXPRESSION_CELL:Ljava/lang/String; = "gts_expression_cell"

.field public static final EXTRA_GTS_ITEM_CELL:Ljava/lang/String; = "gts_item_cell"

.field public static final EXTRA_GTS_ITEM_KEYS:Ljava/lang/String; = "gts_item_keys"

.field public static final EXTRA_TARGET_CATEGORY:Ljava/lang/String; = "target_category"

.field public static final EXTRA_THUMBNAIL_SIZE:Ljava/lang/String; = "thumbnail_size"

.field public static final EXTRA_TIMEOUT:Ljava/lang/String; = "timeout"

.field private static final GTS_CLIENT_PACKAGE:Ljava/lang/String; = "com.samsung.android.gts"

.field public static final METADATA_GTS_CELL_VERSION:Ljava/lang/String; = "com.samsung.android.gtscell.VERSION"

.field public static final METADATA_GTS_ITEM_MAX_VERSION:Ljava/lang/String; = "com.samsung.android.gts.ITEM_MAX_VERSION"

.field public static final METHOD_GET_DONE:Ljava/lang/String; = "get_done"

.field public static final METHOD_GET_EXPRESSION:Ljava/lang/String; = "get_expression"

.field public static final METHOD_GET_ITEM:Ljava/lang/String; = "get_item"

.field public static final METHOD_SET_ITEM:Ljava/lang/String; = "set_item"

.field public static final VAL_ACTION_BACKUP:I = 0x2

.field public static final VAL_ACTION_SHARE:I = 0x1

.field private static final VAL_TIMEOUT:J = 0x2710L


# instance fields
.field private final config$delegate:Lmm/d;

.field private final gtsCellVersion$delegate:Lmm/d;

.field private providerInfo:Landroid/content/pm/ProviderInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/samsung/android/gtscell/GtsCellProvider$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/samsung/android/gtscell/GtsCellProvider$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/samsung/android/gtscell/GtsCellProvider;->Companion:Lcom/samsung/android/gtscell/GtsCellProvider$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    new-instance v0, Lcom/samsung/android/gtscell/GtsCellProvider$config$2;

    invoke-direct {v0, p0}, Lcom/samsung/android/gtscell/GtsCellProvider$config$2;-><init>(Lcom/samsung/android/gtscell/GtsCellProvider;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/gtscell/GtsCellProvider;->config$delegate:Lmm/d;

    new-instance v0, Lcom/samsung/android/gtscell/GtsCellProvider$gtsCellVersion$2;

    invoke-direct {v0, p0}, Lcom/samsung/android/gtscell/GtsCellProvider$gtsCellVersion$2;-><init>(Lcom/samsung/android/gtscell/GtsCellProvider;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/gtscell/GtsCellProvider;->gtsCellVersion$delegate:Lmm/d;

    return-void
.end method

.method private final checkAction(Lcom/samsung/android/gtscell/data/GtsItemSupplier;I)Z
    .locals 0

    const/4 p0, 0x2

    if-ne p2, p0, :cond_0

    invoke-virtual {p1}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getCanBackup()Z

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getCanShare()Z

    move-result p0

    :goto_0
    return p0
.end method

.method private final getConfig()Lcom/samsung/android/gtscell/data/GtsConfiguration;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/GtsCellProvider;->config$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/gtscell/data/GtsConfiguration;

    return-object p0
.end method

.method private final getGtsCellProviderInfo()Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;
    .locals 7

    new-instance v0, Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    iget-object v1, p0, Lcom/samsung/android/gtscell/GtsCellProvider;->providerInfo:Landroid/content/pm/ProviderInfo;

    const-string v2, "providerInfo"

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/content/pm/ComponentInfo;->getIconResource()I

    move-result v1

    iget-object v4, p0, Lcom/samsung/android/gtscell/GtsCellProvider;->providerInfo:Landroid/content/pm/ProviderInfo;

    if-eqz v4, :cond_3

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v5

    if-eqz v5, :cond_2

    const-string v6, "context!!"

    invoke-static {v5, v6}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/samsung/android/gtscell/GtsCellProvider;->providerInfo:Landroid/content/pm/ProviderInfo;

    if-eqz v5, :cond_1

    iget-object v5, v5, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    const-string v6, "providerInfo.packageName"

    invoke-static {v5, v6}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/android/gtscell/GtsCellProvider;->providerInfo:Landroid/content/pm/ProviderInfo;

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    invoke-direct {v0, v1, v4, v5, p0}, Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_2
    invoke-static {}, Lgi/k;->X()V

    throw v3

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method private final getGtsCellVersion()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/GtsCellProvider;->gtsCellVersion$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final grantUriPermissions(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/android/gtscell/data/GtsItem;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/samsung/android/gtscell/GtsCellProvider$grantUriPermissions$1;

    invoke-direct {v0, p0}, Lcom/samsung/android/gtscell/GtsCellProvider$grantUriPermissions$1;-><init>(Lcom/samsung/android/gtscell/GtsCellProvider;)V

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getCallingPackage()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "com.samsung.android.gts"

    :goto_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/gtscell/data/GtsItem;

    invoke-virtual {v0, v1, p0}, Lcom/samsung/android/gtscell/GtsCellProvider$grantUriPermissions$1;->invoke(Lcom/samsung/android/gtscell/data/GtsItem;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/samsung/android/gtscell/data/GtsItem;->getEmbeddedItems()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/gtscell/data/GtsItem;

    invoke-virtual {v0, v2, p0}, Lcom/samsung/android/gtscell/GtsCellProvider$grantUriPermissions$1;->invoke(Lcom/samsung/android/gtscell/data/GtsItem;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method private final revokeUriPermissions(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getCallingPackage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "com.samsung.android.gts"

    :goto_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    sget-object v2, Lcom/samsung/android/gtscell/log/GLogger;->Companion:Lcom/samsung/android/gtscell/log/GLogger$Companion;

    invoke-virtual {v2}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const-string v5, "revokeUriPermissions called. uri="

    invoke-interface {v2, v5, v4}, Lcom/samsung/android/gtscell/log/GLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2, v0, v1, v3}, Landroid/content/Context;->revokeUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    goto :goto_1

    :cond_1
    invoke-static {}, Lgi/k;->X()V

    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method


# virtual methods
.method public attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V
    .locals 2

    const-string v0, "info"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p2, Landroid/content/pm/ProviderInfo;->readPermission:Ljava/lang/String;

    const-string v1, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    iput-object p2, p0, Lcom/samsung/android/gtscell/GtsCellProvider;->providerInfo:Landroid/content/pm/ProviderInfo;

    invoke-super {p0, p1, p2}, Landroid/content/ContentProvider;->attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Provider must have android.permission.WRITE_SECURE_SETTINGS permission"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 26

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p3

    const-string v3, "method"

    invoke-static {v0, v3}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lcom/samsung/android/gtscell/log/GLogger;->Companion:Lcom/samsung/android/gtscell/log/GLogger$Companion;

    invoke-virtual {v3}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v4

    const-string v5, "call: "

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Object;

    invoke-interface {v4, v5, v7}, Lcom/samsung/android/gtscell/log/GLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->hashCode()I

    move-result v4

    const-string v5, "context!!"

    const-string v7, "gts_item_cell"

    const-string v8, ", action="

    const-string v9, "gts_action"

    const-string v10, "ex.getString(EXTRA_TARGE\u2026TEGORY, CATEGORY_DEFAULT)"

    const-string v11, "com.samsung.android.gts.category.DEFAULT"

    const-string v12, "target_category"

    const-string v13, "gts_cell_version"

    const/4 v15, 0x1

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_d

    :sswitch_0
    const-string v4, "get_item"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    if-eqz v2, :cond_17

    sget-object v0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->INSTANCE:Lcom/samsung/android/gtscell/utils/GtsProcessController;

    invoke-virtual/range {p0 .. p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-static {v4, v5}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v4, v15}, Lcom/samsung/android/gtscell/utils/GtsProcessController;->setProcessImportant(Landroid/content/Context;Z)V

    invoke-virtual {v2, v12, v11}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v9, v15}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "gts_item_keys"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    sget-object v2, Lnm/o;->e:Lnm/o;

    :goto_0
    invoke-virtual {v3}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v5

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "getItem: category="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v9, v6, [Ljava/lang/Object;

    invoke-interface {v5, v8, v9}, Lcom/samsung/android/gtscell/log/GLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v3}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v3

    new-array v5, v15, [Ljava/lang/Object;

    aput-object v2, v5, v6

    const-string v8, "getItem: itemKeys="

    invoke-interface {v3, v8, v5}, Lcom/samsung/android/gtscell/log/GLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v1, v0, v2}, Lcom/samsung/android/gtscell/GtsCellProvider;->onGetGtsItemStarted(Ljava/lang/String;Ljava/util/List;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    xor-int/2addr v8, v15

    if-eqz v8, :cond_9

    invoke-interface {v1, v0}, Lcom/samsung/android/gtscell/GtsCellItemProvider;->getGtsItemGroups(Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;

    invoke-virtual {v9}, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;->getSuppliers()Ljava/util/List;

    move-result-object v10

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/samsung/android/gtscell/data/GtsItemSupplier;

    invoke-virtual {v12}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getItemKey()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v2, v14}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    invoke-direct {v1, v12, v4}, Lcom/samsung/android/gtscell/GtsCellProvider;->checkAction(Lcom/samsung/android/gtscell/data/GtsItemSupplier;I)Z

    move-result v14

    if-eqz v14, :cond_1

    move v14, v15

    goto :goto_3

    :cond_1
    move v14, v6

    :goto_3
    if-eqz v14, :cond_2

    invoke-virtual {v12}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getItem()Lcom/samsung/android/gtscell/data/GtsSupplier;

    move-result-object v14

    new-instance v6, Lcom/samsung/android/gtscell/data/GtsItemBuilder;

    invoke-virtual {v12}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getItemKey()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v6, v15}, Lcom/samsung/android/gtscell/data/GtsItemBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Lcom/samsung/android/gtscell/data/GtsItemBuilder;->setActionType(I)Lcom/samsung/android/gtscell/data/GtsItemBuilder;

    move-result-object v6

    invoke-interface {v14, v6}, Lcom/samsung/android/gtscell/data/GtsSupplier;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/android/gtscell/data/GtsItem;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/samsung/android/gtscell/data/GtsItem;->getKey()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v12, v14}, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;->verify(Lcom/samsung/android/gtscell/data/GtsItemSupplier;Ljava/lang/String;)V

    goto :goto_4

    :cond_2
    const/4 v6, 0x0

    :goto_4
    if-eqz v6, :cond_3

    invoke-interface {v11, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_3
    const/4 v6, 0x0

    const/4 v15, 0x1

    goto :goto_2

    :cond_4
    invoke-interface {v3, v11}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v9}, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;->getSuppliers()Ljava/util/List;

    move-result-object v6

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5
    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/samsung/android/gtscell/data/GtsItemSupplier;

    invoke-virtual {v11}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getOverrideExpression()Lcom/samsung/android/gtscell/data/GtsSupplier;

    move-result-object v12

    if-eqz v12, :cond_7

    invoke-virtual {v11}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getItemKey()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v2, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-direct {v1, v11, v4}, Lcom/samsung/android/gtscell/GtsCellProvider;->checkAction(Lcom/samsung/android/gtscell/data/GtsItemSupplier;I)Z

    move-result v12

    if-eqz v12, :cond_6

    const/4 v12, 0x1

    goto :goto_6

    :cond_6
    const/4 v12, 0x0

    :goto_6
    if-eqz v12, :cond_7

    invoke-virtual {v11}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getOverrideExpression()Lcom/samsung/android/gtscell/data/GtsSupplier;

    move-result-object v12

    new-instance v14, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder;

    invoke-virtual {v11}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getItemKey()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v4}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder;->setActionType(I)Lcom/samsung/android/gtscell/data/GtsExpressionBuilder;

    move-result-object v14

    invoke-interface {v12, v14}, Lcom/samsung/android/gtscell/data/GtsSupplier;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/samsung/android/gtscell/data/GtsExpressionRaw;

    if-eqz v12, :cond_7

    invoke-virtual {v12}, Lcom/samsung/android/gtscell/data/GtsExpressionRaw;->getItemKey()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v11, v14}, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;->verify(Lcom/samsung/android/gtscell/data/GtsItemSupplier;Ljava/lang/String;)V

    goto :goto_7

    :cond_7
    const/4 v12, 0x0

    :goto_7
    if-eqz v12, :cond_5

    invoke-interface {v10, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_8
    invoke-interface {v5, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v6, 0x0

    const/4 v15, 0x1

    goto/16 :goto_1

    :cond_9
    invoke-virtual {v1, v0}, Lcom/samsung/android/gtscell/GtsCellProvider;->onGetGtsItemFinished(Ljava/lang/String;)V

    invoke-direct {v1, v3}, Lcom/samsung/android/gtscell/GtsCellProvider;->grantUriPermissions(Ljava/util/List;)V

    new-instance v2, Lcom/samsung/android/gtscell/data/cell/GtsItemCell;

    invoke-direct/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getConfig()Lcom/samsung/android/gtscell/data/GtsConfiguration;

    move-result-object v18

    invoke-direct/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getGtsCellProviderInfo()Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    move-result-object v19

    invoke-virtual {v1, v0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getPrivateCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const/16 v23, 0x0

    const/16 v24, 0x40

    const/16 v25, 0x0

    move-object/from16 v16, v2

    move-object/from16 v17, v0

    move-object/from16 v20, v3

    move-object/from16 v21, v5

    invoke-direct/range {v16 .. v25}, Lcom/samsung/android/gtscell/data/cell/GtsItemCell;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;Ljava/util/List;Ljava/util/List;Ljava/lang/String;IILkotlin/jvm/internal/f;)V

    sget-object v0, Lcom/samsung/android/gtscell/utils/GtsJsonHelper;->INSTANCE:Lcom/samsung/android/gtscell/utils/GtsJsonHelper;

    invoke-virtual {v0, v2}, Lcom/samsung/android/gtscell/utils/GtsJsonHelper;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/samsung/android/gtscell/log/GLogger;->Companion:Lcom/samsung/android/gtscell/log/GLogger$Companion;

    invoke-virtual {v2}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const-string v4, "getItem(json):"

    invoke-interface {v2, v4, v3}, Lcom/samsung/android/gtscell/log/GLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v2, v7, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getGtsCellVersion()I

    move-result v0

    invoke-virtual {v2, v13, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v2

    :cond_a
    invoke-static {}, Lgi/k;->X()V

    const/4 v0, 0x0

    throw v0

    :sswitch_1
    const-string v3, "get_done"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    if-eqz v2, :cond_b

    const-string v3, "gts_cell_uris"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    if-eqz v3, :cond_b

    invoke-direct {v1, v3}, Lcom/samsung/android/gtscell/GtsCellProvider;->revokeUriPermissions(Ljava/util/List;)V

    :cond_b
    sget-object v3, Lcom/samsung/android/gtscell/utils/GtsProcessController;->INSTANCE:Lcom/samsung/android/gtscell/utils/GtsProcessController;

    invoke-virtual/range {p0 .. p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_c

    invoke-static {v4, v5}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/samsung/android/gtscell/utils/GtsProcessController;->setProcessImportant(Landroid/content/Context;Z)V

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->onReleaseProvider()V

    goto/16 :goto_d

    :cond_c
    invoke-static {}, Lgi/k;->X()V

    const/4 v4, 0x0

    throw v4

    :sswitch_2
    const-string v4, "set_item"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    new-instance v4, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;

    invoke-direct {v4}, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;-><init>()V

    if-eqz v2, :cond_11

    const-class v0, Lcom/samsung/android/gtscell/RemoteCallback;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v0, "finish_callback"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lcom/samsung/android/gtscell/RemoteCallback;

    invoke-virtual {v2, v7}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    if-eqz v17, :cond_10

    invoke-virtual {v3}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v3

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v6, v5

    const-string v5, "setItem(json):"

    invoke-interface {v3, v5, v6}, Lcom/samsung/android/gtscell/log/GLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v3, Lcom/samsung/android/gtscell/utils/GtsJsonHelper;->INSTANCE:Lcom/samsung/android/gtscell/utils/GtsJsonHelper;

    const-class v5, Lcom/samsung/android/gtscell/data/cell/GtsItemCell;

    invoke-virtual {v3, v0, v5}, Lcom/samsung/android/gtscell/utils/GtsJsonHelper;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/samsung/android/gtscell/data/cell/GtsItemCell;

    if-eqz v3, :cond_f

    invoke-virtual {v3}, Lcom/samsung/android/gtscell/data/cell/GtsItemCell;->getCategory()Ljava/lang/String;

    move-result-object v5

    const-string v0, "timeout"

    const-wide/16 v6, 0x2710

    invoke-virtual {v2, v0, v6, v7}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v19

    new-instance v2, Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender;

    invoke-direct/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getConfig()Lcom/samsung/android/gtscell/data/GtsConfiguration;

    move-result-object v16

    invoke-direct/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getGtsCellVersion()I

    move-result v18

    move-object v14, v2

    move-object v15, v3

    invoke-direct/range {v14 .. v20}, Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender;-><init>(Lcom/samsung/android/gtscell/data/cell/GtsItemCell;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/RemoteCallback;IJ)V

    invoke-virtual {v3}, Lcom/samsung/android/gtscell/data/cell/GtsItemCell;->getItemCount()I

    move-result v0

    invoke-virtual {v1, v5, v0}, Lcom/samsung/android/gtscell/GtsCellProvider;->onSetGtsItemStarted(Ljava/lang/String;I)V

    invoke-static {v2}, Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender;->access$getTimer$p(Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender;)Lcom/samsung/android/gtscell/utils/GtsTimer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/gtscell/utils/GtsTimer;->start()V

    invoke-static {v2}, Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender;->access$getCell$p(Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender;)Lcom/samsung/android/gtscell/data/cell/GtsItemCell;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/gtscell/data/cell/GtsItemCell;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/samsung/android/gtscell/data/GtsItem;

    invoke-static {v2}, Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender;->access$getResultCallback$p(Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender;)Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender$resultCallback$1;

    move-result-object v8

    invoke-virtual {v7}, Lcom/samsung/android/gtscell/data/GtsItem;->getFormat()Lcom/samsung/android/gtscell/data/GtsItemFormat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/gtscell/data/GtsItemFormat;->getFromGts()Z

    move-result v0

    if-eqz v0, :cond_d

    new-instance v0, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Error;

    invoke-virtual {v7}, Lcom/samsung/android/gtscell/data/GtsItem;->getKey()Ljava/lang/String;

    move-result-object v15

    sget-object v16, Lcom/samsung/android/gtscell/data/result/GtsItemResult$ErrorReason;->ITEM_MADE_BY_GTS:Lcom/samsung/android/gtscell/data/result/GtsItemResult$ErrorReason;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Lcom/samsung/android/gtscell/data/GtsItem;->getFormat()Lcom/samsung/android/gtscell/data/GtsItemFormat;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " was made by gts"

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x8

    const/16 v20, 0x0

    move-object v14, v0

    invoke-direct/range {v14 .. v20}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Error;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$ErrorReason;Ljava/lang/String;Landroid/app/PendingIntent;ILkotlin/jvm/internal/f;)V

    invoke-interface {v8, v0}, Lcom/samsung/android/gtscell/ResultCallback;->onResult(Lcom/samsung/android/gtscell/data/result/GtsItemResult;)V

    goto :goto_8

    :cond_d
    :try_start_0
    invoke-virtual {v3}, Lcom/samsung/android/gtscell/data/cell/GtsItemCell;->getConfiguration()Lcom/samsung/android/gtscell/data/GtsConfiguration;

    move-result-object v0

    invoke-interface {v1, v5, v7, v0, v8}, Lcom/samsung/android/gtscell/GtsCellItemProvider;->setGtsItem(Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsItem;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/ResultCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_8

    :catch_0
    move-exception v0

    sget-object v9, Lcom/samsung/android/gtscell/log/GLogger;->Companion:Lcom/samsung/android/gtscell/log/GLogger$Companion;

    invoke-virtual {v9}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v9

    const-string v10, "setGtsItem"

    const/4 v11, 0x0

    new-array v12, v11, [Ljava/lang/Object;

    invoke-interface {v9, v0, v10, v12}, Lcom/samsung/android/gtscell/log/GLogger;->error(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v9, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Error;

    invoke-virtual {v7}, Lcom/samsung/android/gtscell/data/GtsItem;->getKey()Ljava/lang/String;

    move-result-object v15

    sget-object v16, Lcom/samsung/android/gtscell/data/result/GtsItemResult$ErrorReason;->FATAL:Lcom/samsung/android/gtscell/data/result/GtsItemResult$ErrorReason;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x8

    const/16 v20, 0x0

    move-object v14, v9

    invoke-direct/range {v14 .. v20}, Lcom/samsung/android/gtscell/data/result/GtsItemResult$Error;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/result/GtsItemResult$ErrorReason;Ljava/lang/String;Landroid/app/PendingIntent;ILkotlin/jvm/internal/f;)V

    invoke-interface {v8, v9}, Lcom/samsung/android/gtscell/ResultCallback;->onResult(Lcom/samsung/android/gtscell/data/result/GtsItemResult;)V

    goto :goto_8

    :cond_e
    invoke-virtual {v1, v5}, Lcom/samsung/android/gtscell/GtsCellProvider;->onSetGtsItemFinished(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/samsung/android/gtscell/GtsCellProvider$GtsItemSender;->isRespond()Z

    move-result v0

    if-eqz v0, :cond_12

    sget-object v0, Lcom/samsung/android/gtscell/data/result/GtsResult$State;->COMPLETE:Lcom/samsung/android/gtscell/data/result/GtsResult$State;

    invoke-virtual {v4, v0}, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->setState(Lcom/samsung/android/gtscell/data/result/GtsResult$State;)V

    goto :goto_9

    :cond_f
    sget-object v0, Lcom/samsung/android/gtscell/data/result/GtsResult$State;->JSON_ERROR:Lcom/samsung/android/gtscell/data/result/GtsResult$State;

    invoke-virtual {v4, v0}, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->setState(Lcom/samsung/android/gtscell/data/result/GtsResult$State;)V

    goto :goto_9

    :cond_10
    sget-object v0, Lcom/samsung/android/gtscell/data/result/GtsResult$State;->URI_ERROR:Lcom/samsung/android/gtscell/data/result/GtsResult$State;

    invoke-virtual {v4, v0}, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->setState(Lcom/samsung/android/gtscell/data/result/GtsResult$State;)V

    goto :goto_9

    :cond_11
    sget-object v0, Lcom/samsung/android/gtscell/data/result/GtsResult$State;->EXTRA_ERROR:Lcom/samsung/android/gtscell/data/result/GtsResult$State;

    invoke-virtual {v4, v0}, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->setState(Lcom/samsung/android/gtscell/data/result/GtsResult$State;)V

    :cond_12
    :goto_9
    sget-object v0, Lcom/samsung/android/gtscell/log/GLogger;->Companion:Lcom/samsung/android/gtscell/log/GLogger$Companion;

    invoke-virtual {v0}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v4}, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->getState()Lcom/samsung/android/gtscell/data/result/GtsResult$State;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v2, v5

    const-string v3, "setData(GtsResult):"

    invoke-interface {v0, v3, v2}, Lcom/samsung/android/gtscell/log/GLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "gts_cell_config"

    invoke-direct/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getConfig()Lcom/samsung/android/gtscell/data/GtsConfiguration;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v2, "gts_cell_result"

    invoke-virtual {v4}, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->build()Lcom/samsung/android/gtscell/data/result/GtsResult;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    invoke-direct/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getGtsCellVersion()I

    move-result v1

    invoke-virtual {v0, v13, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v0

    :sswitch_3
    const/4 v4, 0x0

    const-string v5, "get_expression"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    if-eqz v2, :cond_17

    invoke-virtual {v2, v12, v11}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v10}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x1

    invoke-virtual {v2, v9, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    sget-object v5, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder;->Companion:Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$Companion;

    const-string v6, "thumbnail_size"

    invoke-virtual {v2, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$Companion;->setThumbnailSize(I)V

    const-string v6, "enlargeable_thumbnail_size"

    invoke-virtual {v2, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v5, v2}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$Companion;->setEnlargeableThumbnailSize(I)V

    invoke-virtual {v3}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "getExpression: category="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Object;

    invoke-interface {v2, v3, v6}, Lcom/samsung/android/gtscell/log/GLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v1, v15}, Lcom/samsung/android/gtscell/GtsCellProvider;->onGetGtsExpressionStarted(Ljava/lang/String;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v15}, Lcom/samsung/android/gtscell/GtsCellItemProvider;->getGtsItemGroups(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;

    invoke-virtual {v5}, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;->getSuppliers()Ljava/util/List;

    move-result-object v7

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_13
    :goto_b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_15

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/samsung/android/gtscell/data/GtsItemSupplier;

    invoke-direct {v1, v9, v0}, Lcom/samsung/android/gtscell/GtsCellProvider;->checkAction(Lcom/samsung/android/gtscell/data/GtsItemSupplier;I)Z

    move-result v10

    if-eqz v10, :cond_14

    invoke-virtual {v9}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getExpression()Lcom/samsung/android/gtscell/data/GtsSupplier;

    move-result-object v10

    new-instance v11, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder;

    invoke-virtual {v9}, Lcom/samsung/android/gtscell/data/GtsItemSupplier;->getItemKey()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder;->setActionType(I)Lcom/samsung/android/gtscell/data/GtsExpressionBuilder;

    move-result-object v11

    invoke-interface {v10, v11}, Lcom/samsung/android/gtscell/data/GtsSupplier;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/samsung/android/gtscell/data/GtsExpressionRaw;

    if-eqz v10, :cond_14

    invoke-virtual {v10}, Lcom/samsung/android/gtscell/data/GtsExpressionRaw;->getItemKey()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v9, v11}, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;->verify(Lcom/samsung/android/gtscell/data/GtsItemSupplier;Ljava/lang/String;)V

    goto :goto_c

    :cond_14
    move-object v10, v4

    :goto_c
    if-eqz v10, :cond_13

    invoke-interface {v8, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_15
    invoke-static {v6, v8}, Lcom/samsung/android/gtscell/data/GtsExpressionGroupKt;->of(Ljava/lang/String;Ljava/util/List;)Lcom/samsung/android/gtscell/data/GtsExpressionGroup;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_16
    invoke-virtual {v1, v15}, Lcom/samsung/android/gtscell/GtsCellProvider;->onGetGtsExpressionFinished(Ljava/lang/String;)V

    new-instance v0, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;

    invoke-direct/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getConfig()Lcom/samsung/android/gtscell/data/GtsConfiguration;

    move-result-object v16

    invoke-direct/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getGtsCellProviderInfo()Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;

    move-result-object v17

    invoke-virtual {v1, v15}, Lcom/samsung/android/gtscell/GtsCellProvider;->getPrivateCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const/16 v20, 0x0

    const/16 v21, 0x20

    const/16 v22, 0x0

    move-object v14, v0

    move-object/from16 v18, v2

    invoke-direct/range {v14 .. v22}, Lcom/samsung/android/gtscell/data/cell/GtsExpressionCell;-><init>(Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/data/GtsCellProviderInfo;Ljava/util/List;Ljava/lang/String;IILkotlin/jvm/internal/f;)V

    sget-object v2, Lcom/samsung/android/gtscell/utils/GtsJsonHelper;->INSTANCE:Lcom/samsung/android/gtscell/utils/GtsJsonHelper;

    invoke-virtual {v2, v0}, Lcom/samsung/android/gtscell/utils/GtsJsonHelper;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/samsung/android/gtscell/log/GLogger;->Companion:Lcom/samsung/android/gtscell/log/GLogger$Companion;

    invoke-virtual {v2}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const-string v4, "getExpression(json):"

    invoke-interface {v2, v4, v3}, Lcom/samsung/android/gtscell/log/GLogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "gts_expression_cell"

    invoke-virtual {v2, v3, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/samsung/android/gtscell/GtsCellProvider;->getGtsCellVersion()I

    move-result v0

    invoke-virtual {v2, v13, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v2

    :cond_17
    :goto_d
    invoke-super/range {p0 .. p3}, Landroid/content/ContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4c468721 -> :sswitch_3
        0x545ae4d0 -> :sswitch_2
        0x75ca72cb -> :sswitch_1
        0x75ccca5c -> :sswitch_0
    .end sparse-switch
.end method

.method public final delete(Landroid/net/Uri;Landroid/os/Bundle;)I
    .locals 0

    .line 1
    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    .line 2
    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public getConfiguration()Lcom/samsung/android/gtscell/data/GtsConfiguration;
    .locals 2

    sget-object v0, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory;->INSTANCE:Lcom/samsung/android/gtscell/data/GtsConfigurationFactory;

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v1, "context!!"

    invoke-static {p0, v1}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/samsung/android/gtscell/data/GtsConfigurationFactory;->make(Landroid/content/Context;)Lcom/samsung/android/gtscell/data/GtsConfiguration;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lgi/k;->X()V

    const/4 p0, 0x0

    throw p0
.end method

.method public getPrivateCategory(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "category"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/samsung/android/gtscell/GtsCellItemProvider$DefaultImpls;->getPrivateCategory(Lcom/samsung/android/gtscell/GtsCellItemProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "application/octet-stream"

    return-object p0
.end method

.method public final insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    .line 1
    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final insert(Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)Landroid/net/Uri;
    .locals 0

    .line 2
    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public isActive()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public onCreate()Z
    .locals 4

    sget-object p0, Lcom/samsung/android/gtscell/log/GLogger;->Companion:Lcom/samsung/android/gtscell/log/GLogger$Companion;

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object p0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "1.2.28"

    aput-object v3, v1, v2

    const-string v2, "version"

    invoke-interface {p0, v2, v1}, Lcom/samsung/android/gtscell/log/GLogger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method public onGetGtsExpressionFinished(Ljava/lang/String;)V
    .locals 0

    const-string p0, "category"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onGetGtsExpressionStarted(Ljava/lang/String;)V
    .locals 0

    const-string p0, "category"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onGetGtsItemFinished(Ljava/lang/String;)V
    .locals 0

    const-string p0, "category"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onGetGtsItemStarted(Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string p0, "category"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "itemKeys"

    invoke-static {p2, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onReleaseProvider()V
    .locals 0

    return-void
.end method

.method public onSetGtsItemFinished(Ljava/lang/String;)V
    .locals 0

    const-string p0, "category"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onSetGtsItemStarted(Ljava/lang/String;I)V
    .locals 0

    const-string p0, "category"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    .locals 0

    .line 1
    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    .line 2
    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    .locals 0

    .line 3
    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final update(Landroid/net/Uri;Landroid/content/ContentValues;Landroid/os/Bundle;)I
    .locals 0

    .line 1
    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    .line 2
    const-string p0, "uri"

    invoke-static {p1, p0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method
