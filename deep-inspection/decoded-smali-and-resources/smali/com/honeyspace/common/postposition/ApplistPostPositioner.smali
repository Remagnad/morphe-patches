.class public final Lcom/honeyspace/common/postposition/ApplistPostPositioner;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field private final honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field private final postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

.field private final sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/postposition/PostPositionSharedPref;Lcom/honeyspace/common/utils/CoverSyncHelper;)V
    .locals 1

    const-string v0, "honeyDataSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "postPositionDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sharedPref"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p2, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iput-object p3, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    iput-object p4, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const-string p1, "ApplistPostPositioner"

    iput-object p1, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->tag:Ljava/lang/String;

    return-void
.end method

.method private final addItemToFolderByPostPosition(Lcom/honeyspace/sdk/source/entity/ComponentKey;I)I
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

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

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addItemToFolderByPostPosition() - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    iget-object v2, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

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

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v5

    if-ne v5, v0, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    if-eqz v5, :cond_0

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-interface {v0, v2, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v4, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "componentKey.componentName.flattenToShortString()"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4, v3, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(ILjava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_2

    :cond_3
    if-nez v3, :cond_4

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

    :cond_4
    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object p1

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne p1, v2, :cond_5

    const-string p1, "addItemToFolderByPostPosition() newItem is already in Folder"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_5
    invoke-virtual {v3, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {v3, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v3, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p1, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p1, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "addItemToFolderByPostPosition() "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    if-nez p1, :cond_6

    invoke-direct {p0, v3}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->makeNewMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object v1, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_6
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p1, v2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setRank(I)V

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_7
    return p2

    :cond_8
    const-string p1, "addItemToFolderByPostPosition()  folderInfo is null"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1
.end method

.method private final checkFolderExist(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 7

    invoke-direct {p0, p2}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->checkIsAppsPreloadFolder(Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "checkFolderExist() folderId : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const v1, 0x1869f

    const/4 v2, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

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

    invoke-direct {p0, p1, v2}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0

    :cond_0
    if-lez v0, :cond_2

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->addItemToFolderByPostPosition(Lcom/honeyspace/sdk/source/entity/ComponentKey;I)I

    move-result p2

    if-ne p2, v2, :cond_1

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

    invoke-direct {p0, p1, v2}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "folder exist. folderId is "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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
    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v4

    const/4 v5, 0x1

    invoke-virtual {v0, v1, v5, v4}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getFolderId(Ljava/lang/String;ZI)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "folder is not created so need to make a folder by folderId : "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-lez v0, :cond_4

    if-eqz v1, :cond_4

    invoke-direct {p0, v1, p2, p1}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->createFolderAndAddItem(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lcom/honeyspace/sdk/source/entity/ComponentKey;)I

    move-result p1

    if-ne p1, v2, :cond_3

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, v2}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    goto :goto_1

    :cond_3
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

    :goto_1
    return-object p0

    :cond_4
    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "add item and save ready id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result p2

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p3

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, v5, p3}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writeFolderId(Ljava/lang/String;IZI)V

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-direct {p0, p1, v2}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0
.end method

.method private final checkIsAppsPreloadFolder(Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;)I
    .locals 5

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->isPreloadedFolder()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v4

    invoke-virtual {v0, v2, v4}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getPreloadedFolderId(Ljava/lang/String;I)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "folder is preloaded folder. folderId is "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getFolderId(Ljava/lang/String;ZI)I

    move-result v0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "request preloaded folder. but not created by xml so find other folder type : "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getFolderId(Ljava/lang/String;ZI)I

    move-result v0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "folder is not preloaded folder. folderId is "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return v0
.end method

.method private final createFolderAndAddItem(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lcom/honeyspace/sdk/source/entity/ComponentKey;)I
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

    invoke-direct {p0, v0, p3}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->isSameWithReadyItem(Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    const-string p1, "already write as folder ready id"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, p3}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->createFolderAndAddItemByPostPosition(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)I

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
    iget-object p3, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {p3, v0, v3, v2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->removeFolderId(Ljava/lang/String;ZI)V

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p3

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result p3

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0, p3}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writeFolderId(Ljava/lang/String;IZI)V

    :goto_0
    return p1
.end method

.method private final createFolderAndAddItemByPostPosition(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)I
    .locals 34

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, -0x1

    if-nez v1, :cond_0

    const-string v1, "createFolderAndAddItemByPostPosition() - appItem is null!"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_0
    iget-object v3, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v5

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v26

    sget-object v25, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v21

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

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const v32, 0x7cefff8

    const/16 v33, 0x0

    move-object/from16 v7, p2

    invoke-direct/range {v4 .. v33}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v4, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v5, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v7

    invoke-interface {v4, v5, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    iget-object v5, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v7, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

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

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v7, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v10

    if-ne v10, v4, :cond_2

    goto :goto_1

    :cond_2
    move v8, v9

    :goto_1
    if-eqz v8, :cond_1

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    new-instance v4, Lkotlin/jvm/internal/z;

    invoke-direct {v4}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v7, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v6

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "componentKey.componentName.flattenToShortString()"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v7, v6, v10}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(ILjava/lang/String;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v10

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v11

    invoke-virtual {v11}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v11

    if-ne v10, v11, :cond_5

    move v10, v8

    goto :goto_3

    :cond_5
    move v10, v9

    :goto_3
    if-eqz v10, :cond_4

    goto :goto_4

    :cond_6
    const/4 v7, 0x0

    :goto_4
    iput-object v7, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    goto :goto_2

    :cond_7
    iget-object v5, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "createFolderAndAddItemByPostPosition() newItem : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", appItem : "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", folder : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    const-string v6, "createFolderAndAddItemByPostPosition failed"

    if-nez v4, :cond_8

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "createFolderAndAddItemByPostPosition() newItem is null, "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v3, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return v2

    :cond_8
    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v10

    if-ne v7, v10, :cond_9

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Ldn/n;->l0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v10

    if-ne v7, v10, :cond_9

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "createFolderAndAddItemByPostPosition() newItem is same with appItem : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v3, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return v2

    :cond_9
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v7

    sget-object v10, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-ne v7, v10, :cond_11

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v7

    if-eq v7, v10, :cond_a

    goto/16 :goto_5

    :cond_a
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    invoke-virtual {v4, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v4, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v1, v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-virtual {v4, v8}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v6, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v6, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    iget-object v6, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v6, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    iget-object v6, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v6, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "createFolderAndAddItemByPostPosition() folder : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", newItem : "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v5, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-direct {v0, v3}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->makeNewMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v5

    if-eqz v5, :cond_b

    iget-object v6, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v6, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_b
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v5

    if-eqz v5, :cond_c

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v6

    if-eqz v6, :cond_c

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerId()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getRank()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setRank(I)V

    iget-object v5, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v5, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_c
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v5

    if-nez v5, :cond_d

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->makeNewMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v5

    if-eqz v5, :cond_d

    iget-object v6, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v6, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_d
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v1

    if-eqz v1, :cond_e

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v1, v9}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setRank(I)V

    iget-object v5, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v5, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_e
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v1

    if-nez v1, :cond_f

    invoke-direct {v0, v4}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->makeNewMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v1

    if-eqz v1, :cond_f

    iget-object v5, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v5, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_f
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v1

    if-eqz v1, :cond_10

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v1, v8}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setRank(I)V

    iget-object v0, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_10
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v0

    return v0

    :cond_11
    :goto_5
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "createFolderAndAddItemByPostPosition() one is hidden, newItem.hidden : "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " appItem.hidden : "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v3, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return v2
.end method

.method private final getAcrossGroupItem()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemGroupData;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Lnm/o;->e:Lnm/o;

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v1, v3, v2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->useCoverData$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    :goto_0
    iget-object v1, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v3

    if-eqz v2, :cond_2

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    invoke-interface {p0, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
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

.method private final makeNewMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/ItemData;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->getAcrossGroupItem()Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "makeNewMultiDisplayPosition : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static {v3, v4, v5, v6}, Lcom/honeyspace/common/utils/CoverSyncHelper;->useCoverData$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    new-instance v2, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget-object v0, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewMultiDisplayPositionId()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v9

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0xf0

    const/16 v17, 0x0

    move-object v7, v2

    invoke-direct/range {v7 .. v17}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->setMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    goto :goto_2

    :cond_1
    iget-object v0, v0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewMultiDisplayPositionId()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v9

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v11

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    :cond_3
    move-object v2, v6

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v4

    if-ge v2, v4, :cond_5

    move-object v6, v3

    move v2, v4

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4

    :goto_0
    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    goto :goto_1

    :cond_6
    const/4 v0, -0x1

    :goto_1
    move v12, v0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const v15, 0x7fffffff

    const/16 v16, 0x60

    const/16 v17, 0x0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-object v7, v0

    invoke-direct/range {v7 .. v17}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {v1, v0}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->setMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :goto_2
    return-void
.end method


# virtual methods
.method public final addAppItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 1

    const-string v0, "componentKey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appsData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "addedItem"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getResultState()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p0, Lcom/honeyspace/common/postposition/PostPositionActionResult;

    sget-object p1, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    const/4 p2, -0x1

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/postposition/PostPositionActionResult;-><init>(Lcom/honeyspace/common/postposition/PostPositionActionType;I)V

    return-object p0

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->checkFolderExist(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getResultState()Z

    move-result p3

    if-nez p3, :cond_1

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->setResultState(Z)V

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    invoke-interface {p0, p2}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->update(Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;)V

    :cond_1
    return-object p1
.end method

.method public final getSharedPref()Lcom/honeyspace/common/postposition/PostPositionSharedPref;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setUp()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->setContainer(Ljava/lang/String;)V

    return-void
.end method
