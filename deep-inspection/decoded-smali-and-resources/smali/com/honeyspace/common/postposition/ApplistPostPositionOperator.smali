.class public final Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private applistPositioner:Lcom/honeyspace/common/postposition/ApplistPostPositioner;

.field public context:Landroid/content/Context;
    .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

.field private spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ApplistPostPositionOperator"

    iput-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->tag:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$addAppItem(Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->addAppItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getPostPositionDataSource$p(Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;)Lcom/honeyspace/sdk/database/PostPositionDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    return-object p0
.end method

.method private final addAppItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->applistPositioner:Lcom/honeyspace/common/postposition/ApplistPostPositioner;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->addAppItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "applistPositioner"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getSharedPref()Lcom/honeyspace/common/postposition/PostPositionSharedPref;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->applistPositioner:Lcom/honeyspace/common/postposition/ApplistPostPositioner;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->getSharedPref()Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "applistPositioner"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final addItem(Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/AppItem;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            "Lum/e;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    sget-object v1, Lmm/n;->a:Lmm/n;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->getIoDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    new-instance v8, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator$addItem$3;

    const/4 v7, 0x0

    move-object v2, v8

    move-object v3, p1

    move-object v4, p0

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator$addItem$3;-><init>(Ljava/lang/String;Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lcom/honeyspace/sdk/source/entity/AppItem;Lum/e;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v8, p4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return-object p0

    :cond_1
    return-object v1
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->context:Landroid/content/Context;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeySystemSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getIoDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "ioDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final init(Lcom/honeyspace/common/postposition/PostPositionSharedPref;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/common/di/HoneySpaceInfo;)V
    .locals 1

    const-string v0, "sharedPref"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "_honeyDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "_postPositionDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "_spaceInfo"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p3, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iput-object p5, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    new-instance p5, Lcom/honeyspace/common/postposition/ApplistPostPositioner;

    invoke-direct {p5, p2, p3, p1, p4}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/postposition/PostPositionSharedPref;Lcom/honeyspace/common/utils/CoverSyncHelper;)V

    iput-object p5, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->applistPositioner:Lcom/honeyspace/common/postposition/ApplistPostPositioner;

    invoke-virtual {p5}, Lcom/honeyspace/common/postposition/ApplistPostPositioner;->setUp()V

    const-string p1, "init"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final setContext(Landroid/content/Context;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->context:Landroid/content/Context;

    return-void
.end method

.method public final setHoneySystemSource(Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    return-void
.end method

.method public final setIoDispatcher(Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-void
.end method

.method public final writeFolderIdToPreference(Ljava/lang/String;I)V
    .locals 2

    const-string v0, "title"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isOneUiSpace()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->getSharedPref()Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, p2, v1, v0}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writeFolderId(Ljava/lang/String;IZI)V

    return-void

    :cond_1
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final writePreloadedFolderIdToPreference(Ljava/lang/String;I)V
    .locals 1

    const-string v0, "title"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isOneUiSpace()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->getSharedPref()Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writePreloadedFolderId(Ljava/lang/String;II)V

    return-void

    :cond_1
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final writeRemoveFolderIdToPostPositionPref(Lcom/honeyspace/sdk/source/entity/FolderItem;)V
    .locals 7

    const-string v0, "folderItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isOneUiSpace()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->getSharedPref()Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v1

    sget-object v2, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getPreloadedFolderName(II)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    move v4, v3

    goto :goto_1

    :cond_2
    :goto_0
    move v4, v1

    :goto_1
    const v5, 0x1869f

    if-nez v4, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->getSharedPref()Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    move-result-object p0

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result p1

    invoke-virtual {p0, v0, v5, p1}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writePreloadedFolderId(Ljava/lang/String;II)V

    return-void

    :cond_3
    invoke-direct {p0}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->getSharedPref()Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v4

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v6

    invoke-virtual {v0, v4, v6}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getFolderName(II)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->getSharedPref()Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result p1

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v4

    invoke-virtual {v0, p1, v4}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getFolderNameById(II)Ljava/lang/String;

    move-result-object v0

    :cond_4
    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_5

    goto :goto_2

    :cond_5
    move v1, v3

    :cond_6
    :goto_2
    if-nez v1, :cond_7

    invoke-direct {p0}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->getSharedPref()Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    move-result-object p0

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result p1

    invoke-virtual {p0, v0, v5, v3, p1}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writeFolderId(Ljava/lang/String;IZI)V

    :cond_7
    return-void

    :cond_8
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
