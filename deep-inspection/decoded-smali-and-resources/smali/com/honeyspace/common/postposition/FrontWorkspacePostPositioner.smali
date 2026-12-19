.class public final Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field private final honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

.field private final postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

.field private final preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field private final sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/postposition/PostPositionSharedPref;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V
    .locals 1

    const-string v0, "honeyDataSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "postPositionDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sharedPref"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p2, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iput-object p3, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    iput-object p4, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p5, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const-string p1, "FrontWorkspacePostPositioner"

    iput-object p1, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->tag:Ljava/lang/String;

    return-void
.end method

.method private final addItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 1

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->isAlreadyExistOnHomescreen(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    const/4 p2, -0x1

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0

    :cond_0
    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getFolderName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1, p3, p2, p4}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->addToFolder(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1, p3, p4}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->addToWorkspace(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final addItemToFolderByPostPosition(Lcom/honeyspace/sdk/source/entity/ComponentKey;I)I
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addItemToFolderByPostPosition(start) - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, -0x1

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addItemToFolderByPostPosition() - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    iget-object v2, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v6

    if-ne v6, v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    if-eqz v5, :cond_0

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-interface {v0, v2, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_3
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v6, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v7

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "componentKey.componentName.flattenToShortString()"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v6, v7, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(ILjava/lang/String;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    xor-int/2addr v6, v5

    if-eqz v6, :cond_3

    iget-object v3, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v4, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(ILjava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_2

    :cond_4
    if-nez v3, :cond_5

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "addItemToFolderByPostPosition() newItem is null, "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_5
    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object p1, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v3, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v3, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p1, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p1, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "addItemToFolderByPostPosition() "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return p2

    :cond_6
    const-string p1, "addItemToFolderByPostPosition() folderInfo is null"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1
.end method

.method private final addShortcut(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 8

    const-string v0, "addToHomeShortcut()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->performHomeNewPage(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Z)I

    iget-object v1, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v7

    if-ne v7, v1, :cond_1

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v6

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getPageIndex()I

    move-result v7

    if-ne v6, v7, :cond_1

    move v6, v4

    goto :goto_0

    :cond_1
    move v6, v0

    :goto_0
    if-eqz v6, :cond_0

    goto :goto_1

    :cond_2
    move-object v3, v5

    :goto_1
    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    :cond_3
    move-object v0, v5

    :goto_2
    if-nez v0, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getPageIndex()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "not exist page : "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v5

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result p2

    invoke-interface {v1, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p2

    if-nez p2, :cond_5

    const-string p1, "ItemData is not created!"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v5

    :cond_5
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getShortcutTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setTitle(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setSpanX(I)V

    invoke-virtual {p2, v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setSpanY(I)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getCellX()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getCellY()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    iget-object p1, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p1, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "updateItem "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object p2
.end method

.method private final addToFolder(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 5

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isPreloadedFolder()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    sget-object v2, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v3

    invoke-virtual {v0, p3, v3}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getPreloadedFolderId(Ljava/lang/String;I)I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "folder is preloaded folder. folderId is "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v2

    invoke-virtual {v0, p3, v1, v2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getFolderId(Ljava/lang/String;ZI)I

    move-result v0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "request preloaded folder. but not created by xml so find other folder type : "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    sget-object v2, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v2

    invoke-virtual {v0, p3, v1, v2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getFolderId(Ljava/lang/String;ZI)I

    move-result v0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "folder is not preloaded folder. folderId is "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_0
    invoke-direct {p0, p1, p2, v0, p4}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->checkFolderExist(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;ILcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p0

    return-object p0
.end method

.method private final addToWorkspace(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 1

    invoke-direct {p0, p2, p3}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->addShortcut(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p2

    const/4 p3, -0x1

    if-nez p2, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Child item isn\'t exist : "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0

    :cond_0
    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->ADD_APP_ITEM:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0
.end method

.method private final addToWorkspaceAndUpdateReadyId(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 2

    invoke-direct {p0, p2, p3}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->addShortcut(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p3

    const/4 v0, -0x1

    if-nez p3, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "addShortcut return item is null : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "add item and save ready id, shortcutItem: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getFolderName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result p2

    sget-object p3, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p3

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result p3

    const/4 v1, 0x1

    invoke-virtual {p0, p1, p2, v1, p3}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writeFolderId(Ljava/lang/String;IZI)V

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->ADD_APP_ITEM:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0
.end method

.method private final checkAndUpdatePositionInfo(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V
    .locals 13

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getPageIndex()I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getCellX()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getCellY()I

    move-result v2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getSpanX()I

    move-result v7

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getSpanY()I

    move-result v8

    const/4 v10, 0x0

    if-gez v1, :cond_0

    move v1, v10

    :cond_0
    if-gez v2, :cond_1

    move v2, v10

    :cond_1
    const/4 v11, 0x2

    new-array v9, v11, [I

    iget-object v3, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    aput v3, v9, v10

    iget-object v3, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    const/4 v12, 0x1

    aput v3, v9, v12

    aget v4, v9, v10

    add-int/lit8 v5, v4, -0x1

    if-le v1, v5, :cond_2

    add-int/lit8 v1, v4, -0x1

    :cond_2
    add-int/lit8 v4, v3, -0x1

    if-le v2, v4, :cond_3

    add-int/lit8 v2, v3, -0x1

    :cond_3
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getItemType()I

    move-result v3

    if-ne v3, v12, :cond_4

    move-object v3, p0

    move-object v4, p1

    move v5, v1

    move v6, v2

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->setWidgetSpanXY(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;IIII[I)V

    :cond_4
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getItemType()I

    move-result v3

    if-ne v3, v11, :cond_8

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getShortcutTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getShortcutIcon()[B

    move-result-object v4

    if-eqz v3, :cond_5

    if-nez v4, :cond_7

    :cond_5
    iget-object v3, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/IconSource;->getDefaultIcon()Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-virtual {p0, v3}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->toByteArray(Landroid/graphics/Bitmap;)[B

    move-result-object v3

    goto :goto_0

    :cond_6
    const/4 v3, 0x0

    :goto_0
    move-object v4, v3

    const-string v3, "Untitled"

    :cond_7
    invoke-direct {p0, p1, v3, v4}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->setShortcutInfo(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Ljava/lang/String;[B)V

    :cond_8
    iget-object v3, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v6

    invoke-interface {v3, v4, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    iget-object v4, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_a
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_b

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "checkAndUpdatePositionInfo, newPage index: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move p0, v12

    goto :goto_2

    :cond_b
    move p0, v10

    if-gez v0, :cond_c

    move v0, p0

    :cond_c
    :goto_2
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded()Z

    move-result v3

    if-nez v3, :cond_d

    if-eqz p0, :cond_e

    :cond_d
    move v10, v12

    :cond_e
    invoke-virtual {p1, v10}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setNewPageNeeded(Z)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setPageIndex(I)V

    invoke-virtual {p1, v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setCellX(I)V

    invoke-virtual {p1, v2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setCellY(I)V

    return-void
.end method

.method private final checkFolderExist(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;ILcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 11

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "checkFolderExist() folderId : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const v0, 0x1869f

    const/4 v1, -0x1

    if-ne p3, v0, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getFolderName()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " folder already removed by user."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0

    :cond_0
    if-lez p3, :cond_2

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->addItemToFolderByPostPosition(Lcom/honeyspace/sdk/source/entity/ComponentKey;I)I

    move-result p2

    if-ne p2, v1, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "fail to add item to folder  : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p4, "folder exist. folderId is "

    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " add to folder"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->ADDED_INTO_FOLDER:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    :goto_0
    return-object p0

    :cond_2
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getFolderName()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_f

    iget-object p3, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getFolderName()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v3

    const/4 v4, 0x1

    invoke-virtual {p3, v0, v4, v3}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getFolderId(Ljava/lang/String;ZI)I

    move-result p3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "folder is not created so need to make a folder by folderId : "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", screenType: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, p3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "can\'t find item with folder ready id : "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v3

    sget-object v5, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    const-string v6, ", "

    if-eq v3, v5, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v3

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "wrong type for home post position : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v3

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v7

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v8

    const-string v9, "find item with folder ready id("

    const-string v10, ") : "

    invoke-static {v9, p3, v10, v3, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    iget-object v3, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v5, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v6

    invoke-interface {v3, v5, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    iget-object v5, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    invoke-interface {v5, v6, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v2

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v8

    if-ne v8, v3, :cond_6

    move v7, v4

    :cond_6
    if-eqz v7, :cond_5

    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    if-lez p3, :cond_e

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object p3

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne p3, v2, :cond_e

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_8

    goto :goto_4

    :cond_8
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_9
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v3

    if-ne v2, v3, :cond_a

    move v2, v4

    goto :goto_3

    :cond_a
    move v2, v7

    :goto_3
    if-eqz v2, :cond_9

    goto :goto_5

    :cond_b
    :goto_4
    move v4, v7

    :goto_5
    if-eqz v4, :cond_e

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3, p1}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->isSameWithReadyItem(Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result p3

    if-eqz p3, :cond_c

    const-string p1, "already write as folder ready id"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0

    :cond_c
    invoke-direct {p0, v0, p2, p1}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->createFolderAndAddItem(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/ComponentKey;)I

    move-result p1

    if-ne p1, v1, :cond_d

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    goto :goto_6

    :cond_d
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "create folder. folderId is "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p2, Lcom/honeyspace/common/postposition/PostPositionActionType;->FOLDER_CREATED:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p2, p1}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    :goto_6
    return-object p0

    :cond_e
    invoke-direct {p0, p1, p2, p4}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->addToWorkspaceAndUpdateReadyId(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p0

    return-object p0

    :cond_f
    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0
.end method

.method private final createFolderAndAddItem(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/ComponentKey;)I
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createFolderAndAddItem() create folder from ready id, appItem : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", itemInfo : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p3}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->isSameWithReadyItem(Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    const-string p1, "already write as folder ready id"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->createFolderAndAddItemByPostPosition(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/ComponentKey;)I

    move-result p1

    if-ne p1, v1, :cond_1

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "createFolder Child item isn\'t exist : "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object p3, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getFolderName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {p3, v0, v3, v2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->removeFolderId(Ljava/lang/String;ZI)V

    iget-object p0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getFolderName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p3

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result p3

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0, p3}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writeFolderId(Ljava/lang/String;IZI)V

    :goto_0
    return p1
.end method

.method private final createFolderAndAddItemByPostPosition(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/ComponentKey;)I
    .locals 34

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, -0x1

    if-nez v1, :cond_0

    const-string v1, "createFolderAndAddItemByPostPosition() - appItem is null!"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_0
    iget-object v3, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v5

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getFolderName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v26

    sget-object v25, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v21

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v23

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v24

    new-instance v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v4, v3

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const v32, 0x7c2fff8

    const/16 v33, 0x0

    invoke-direct/range {v4 .. v33}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v4, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v5, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v7

    invoke-interface {v4, v5, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    iget-object v5, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v7, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v6

    invoke-interface {v5, v7, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v7, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v10

    if-ne v10, v4, :cond_2

    move v8, v9

    :cond_2
    if-eqz v8, :cond_1

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :cond_4
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v7, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v10

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "componentKey.componentName.flattenToShortString()"

    invoke-static {v11, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v7, v10, v11}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(ILjava/lang/String;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    xor-int/2addr v7, v9

    if-eqz v7, :cond_4

    iget-object v5, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v6

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5, v6, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(ILjava/lang/String;)Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    goto :goto_1

    :cond_5
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "createFolderAndAddItemByPostPosition() newItem : "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", appItem : "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", folder : "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v4, "createFolderAndAddItemByPostPosition failed"

    if-nez v5, :cond_6

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "createFolderAndAddItemByPostPosition() newItem is null, "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v3, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return v2

    :cond_6
    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v10

    if-ne v7, v10, :cond_7

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10, v8}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v10

    if-ne v7, v10, :cond_7

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "createFolderAndAddItemByPostPosition() newItem is same with appItem : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v3, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return v2

    :cond_7
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v7

    sget-object v10, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-ne v7, v10, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v7

    if-eq v7, v10, :cond_8

    goto :goto_2

    :cond_8
    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    invoke-virtual {v5, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v5, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v1, v8}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-virtual {v5, v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "createFolderAndAddItemByPostPosition() folder : "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", newItem : "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    iget-object v2, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    iget-object v0, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v0

    return v0

    :cond_9
    :goto_2
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v1

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "createFolderAndAddItemByPostPosition() one is hidden, newItem.hidden : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " appItem.hidden : "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v3, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return v2
.end method

.method private final getItemType(I)Lcom/honeyspace/sdk/database/field/ItemType;
    .locals 0

    if-eqz p1, :cond_2

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1

    const/4 p0, 0x2

    if-eq p1, p0, :cond_0

    sget-object p0, Lcom/honeyspace/sdk/database/field/ItemType;->UNDEFINED:Lcom/honeyspace/sdk/database/field/ItemType;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    :goto_0
    return-object p0
.end method

.method private final isAlreadyExistOnHomescreen(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Z
    .locals 9

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    :cond_0
    iget-object p2, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    invoke-interface {p2, v1, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p2

    iget-object v1, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v5

    if-ne v5, p2, :cond_2

    goto :goto_1

    :cond_2
    move v4, v0

    :goto_1
    if-eqz v4, :cond_1

    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget-object p2, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllHoneyData()Ljava/util/List;

    move-result-object p2

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v0}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    goto :goto_3

    :cond_5
    move v6, v0

    :goto_3
    if-eqz v6, :cond_7

    :cond_6
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v6

    invoke-virtual {p4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v7

    if-eq v6, v7, :cond_7

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getItemType()I

    move-result v6

    invoke-direct {p0, v6}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->getItemType(I)Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v6

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v5

    if-ne v6, v5, :cond_7

    move v5, v4

    goto :goto_4

    :cond_7
    move v5, v0

    :goto_4
    if-eqz v5, :cond_4

    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_8
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_14

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result p4

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v1, v3, :cond_e

    iget-object v1, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result p3

    invoke-interface {v1, p3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p3

    if-eqz p3, :cond_e

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v1, v3, :cond_e

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    :cond_a
    move v1, v0

    goto :goto_6

    :cond_b
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v5

    if-ne v3, v5, :cond_d

    move v3, v4

    goto :goto_5

    :cond_d
    move v3, v0

    :goto_5
    if-eqz v3, :cond_c

    move v1, v4

    :goto_6
    if-eqz v1, :cond_e

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " already exist on folder : "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v4

    :cond_e
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_10

    :cond_f
    move p3, v0

    goto :goto_8

    :cond_10
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_11
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    if-ne v1, p4, :cond_12

    move v1, v4

    goto :goto_7

    :cond_12
    move v1, v0

    :goto_7
    if-eqz v1, :cond_11

    move p3, v4

    :goto_8
    if-eqz p3, :cond_13

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " already exist on homescreen page"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v4

    :cond_13
    iget-object p3, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    invoke-interface {p3, v1, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p3

    invoke-static {p3}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p3

    if-ne p4, p3, :cond_9

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " already exist on hotseat"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v4

    :cond_14
    return v0
.end method

.method private final isSameWithReadyItem(Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final performHomeNewPage(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Z)I
    .locals 22

    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded()Z

    move-result v1

    if-nez v1, :cond_0

    if-nez p2, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    const-string v1, "performHomeNewPage()"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    move v7, v1

    iget-object v2, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v11

    iget-object v1, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyGroupId()I

    move-result v1

    move v5, v1

    iget-object v0, v0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v4, v2

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x7fb8

    const/16 v21, 0x0

    invoke-direct/range {v4 .. v21}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    return v1
.end method

.method private final setShortcutInfo(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Ljava/lang/String;[B)V
    .locals 0

    invoke-virtual {p1, p3}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setShortcutIcon([B)V

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setShortcutTitle(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->update(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    return-void
.end method

.method private final setWidgetSpanXY(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;IIII[I)V
    .locals 2

    const/4 v0, 0x1

    if-ge p4, v0, :cond_0

    move p4, v0

    :cond_0
    if-ge p5, v0, :cond_1

    move p5, v0

    :cond_1
    const/4 v1, 0x0

    aget v1, p6, v1

    if-le p4, v1, :cond_2

    move p4, v1

    :cond_2
    aget p6, p6, v0

    if-le p5, p6, :cond_3

    move p5, p6

    :cond_3
    add-int v0, p2, p4

    if-le v0, v1, :cond_4

    sub-int p4, v1, p2

    :cond_4
    add-int p2, p3, p5

    if-le p2, p6, :cond_5

    sub-int p5, p6, p3

    :cond_5
    invoke-virtual {p1, p4}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setSpanX(I)V

    invoke-virtual {p1, p5}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setSpanY(I)V

    iget-object p0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->update(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    return-void
.end method


# virtual methods
.method public final addHomeItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 1

    const-string v0, "componentKey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "homeData"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "addedItem"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getResultState()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    const/4 p2, -0x1

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0

    :cond_0
    invoke-direct {p0, p3}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->checkAndUpdatePositionInfo(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->addItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p1

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getResultState()Z

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, 0x1

    invoke-virtual {p3, p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setResultState(Z)V

    iget-object p0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    invoke-interface {p0, p3}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->update(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    :cond_1
    return-object p1
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final toByteArray(Landroid/graphics/Bitmap;)[B
    .locals 2

    const-string p0, "bitmap"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p1, v0, v1, p0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string p1, "outputStream.toByteArray()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
