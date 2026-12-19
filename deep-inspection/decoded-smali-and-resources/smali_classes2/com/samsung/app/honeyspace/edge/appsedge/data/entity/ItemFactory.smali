.class public final Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final getComponentItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;
    .locals 0

    new-instance p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/ComponentItem;

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/ComponentItem;-><init>(Lui/i;)V

    return-object p0
.end method

.method private final getComponentItemData(Lcom/honeyspace/sdk/source/entity/AppItem;I)Lui/i;
    .locals 11

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v5

    new-instance p0, Lui/i;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string p1, "flattenToShortString()"

    invoke-static {v4, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x3c3

    move-object v0, p0

    move v3, p2

    invoke-direct/range {v0 .. v10}, Lui/i;-><init>(IIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;I)V

    return-object p0
.end method

.method private final getDualItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;
    .locals 0

    new-instance p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/RestoreItem;

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/RestoreItem;-><init>(Lui/i;)V

    return-object p0
.end method

.method private final getFolderItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;
    .locals 0

    new-instance p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;-><init>(Lui/i;)V

    return-object p0
.end method

.method private final getPairItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;
    .locals 0

    new-instance p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/PairItem;

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/PairItem;-><init>(Lui/i;)V

    return-object p0
.end method

.method private final getPairItemData(Lcom/honeyspace/sdk/source/entity/PairAppsItem;I)Lui/i;
    .locals 11

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getData()Ljava/lang/String;

    move-result-object v9

    new-instance p0, Lui/i;

    const/4 v1, 0x0

    const/4 v2, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v10, 0x1f3

    move-object v0, p0

    move v3, p2

    invoke-direct/range {v0 .. v10}, Lui/i;-><init>(IIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;I)V

    return-object p0
.end method


# virtual methods
.method public final getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;
    .locals 2

    const-string v0, "data"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p1, Lui/i;->c:I

    if-eqz v0, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getComponentItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getPairItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getDualItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object p0

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getFolderItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object p0

    goto :goto_0

    :cond_3
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getComponentItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public final getItemData(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)Lui/i;
    .locals 2

    const-string v0, "edgeItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getPosition()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getComponentItemData(Lcom/honeyspace/sdk/source/entity/AppItem;I)Lui/i;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getPosition()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getPairItemData(Lcom/honeyspace/sdk/source/entity/PairAppsItem;I)Lui/i;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method
