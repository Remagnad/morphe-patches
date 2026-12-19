.class public final Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field public context:Landroid/content/Context;
    .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private frontWorkspacePositioner:Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;

.field public honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private isNoFDRState:Z

.field private final omcConfigOperator:Lcom/honeyspace/common/omc/OMCConfigOperator;

.field public postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

.field private sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

.field private spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field private final tag:Ljava/lang/String;

.field private workspacePositioner:Lcom/honeyspace/common/postposition/WorkspacePostPositioner;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/omc/OMCConfigOperator;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "omcConfigOperator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->omcConfigOperator:Lcom/honeyspace/common/omc/OMCConfigOperator;

    const-string p1, "WorkspacePostPositionOperator"

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->tag:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$addFrontHomeItem(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->addFrontHomeItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$addHomeItem(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->addHomeItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p0

    return-object p0
.end method

.method private final addFrontHomeItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->frontWorkspacePositioner:Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;->addHomeItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "frontWorkspacePositioner"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final addHomeItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->workspacePositioner:Lcom/honeyspace/common/postposition/WorkspacePostPositioner;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/postposition/WorkspacePostPositioner;->addHomeItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/os/UserHandle;Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;Lcom/honeyspace/sdk/source/entity/AppItem;)Lcom/honeyspace/common/postposition/PostPositionActionResult;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "workspacePositioner"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final clearPostPositionDB(Lcom/honeyspace/common/postposition/PostPositionSharedPref;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->isNoFDRState:Z

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->deleteAllOnHome()V

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->deleteAllOnApps()V

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->deleteAllOnFrontHome()V

    invoke-virtual {p1}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->clearAll()V

    invoke-direct {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getOmcPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->putOMCPath(Ljava/lang/String;)V

    return-void
.end method

.method private final getOmcPath()Ljava/lang/String;
    .locals 5

    const-string v0, "persist.sys.omc_support"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "get(ParserConstants.PERSIST_SYS_OMS_SUPPORT)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "persist.sys.omc_path"

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "get(ParserConstants.PERSIST_SYS_OMC_PATH)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "true"

    invoke-static {v2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const-string v2, "get(ParserConstants.PERSIST_SYS_OMC_ETC_PATH)"

    const-string v3, "persist.sys.omc_etcpath"

    if-eqz v0, :cond_2

    const-string v0, "path is null new omc path"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_2
    new-instance v0, Ljava/io/File;

    const-string v4, "/default_application_order.xml"

    invoke-static {v1, v4}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "xml exist"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v1

    :cond_3
    const-string v0, "xml don\'t exist :  new omc path"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final isOmcConfigChanged(Z)Z
    .locals 2

    sget-object v0, Lcom/honeyspace/common/constants/ParserConstants;->Companion:Lcom/honeyspace/common/constants/ParserConstants$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/constants/ParserConstants$Companion;->isSupportLayoutForOMC()Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->omcConfigOperator:Lcom/honeyspace/common/omc/OMCConfigOperator;

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/common/omc/OMCConfigOperator;->isOMCConfigChanged(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isOmcConfigChanged: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return p1
.end method

.method private final isSalesCodeChanged(Lcom/honeyspace/common/postposition/PostPositionSharedPref;)Z
    .locals 6

    invoke-direct {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getOmcPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const/4 v2, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-nez v3, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getOMCPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getOMCPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Ldn/n;->l0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getOMCPath()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-static {}, Landroid/os/SemSystemProperties;->getSalesCode()Ljava/lang/String;

    move-result-object v3

    const-string v5, "getSalesCode()"

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v3}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-ne v1, v4, :cond_2

    move v1, v4

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    if-eqz v1, :cond_3

    const-string v1, "omcPath is changed but salesCode is not changed."

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->putOMCPath(Ljava/lang/String;)V

    return v2

    :cond_3
    const-string p1, "isSalesCodeChanged() - true"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v4

    :cond_4
    :goto_2
    const-string v3, "isSalesCodeChanged() - false"

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getOMCPath()Ljava/lang/String;

    move-result-object v1

    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ppPref : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " /systemOmcPath : "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " /ppPref.getOMCPath() : "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2
.end method


# virtual methods
.method public final addItem(Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/sdk/database/field/DisplayType;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            "Lcom/honeyspace/sdk/database/field/DisplayType;",
            "Lum/e;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    sget-object v1, Lmm/n;->a:Lmm/n;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getIoDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    new-instance v9, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;

    const/4 v8, 0x0

    move-object v2, v9

    move-object v3, p3

    move-object v4, p1

    move-object v5, p0

    move-object v6, p2

    move-object v7, p4

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator$addItem$3;-><init>(Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/source/entity/AppItem;Lum/e;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v9, p5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return-object p0

    :cond_1
    return-object v1
.end method

.method public final addWidgetItem(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V
    .locals 5

    const-string v0, "homeData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getResultState()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 15
    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getComponentName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addWidgetItem(front) : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 16
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 17
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getComponentName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    const-string v2, "component"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "page"

    .line 18
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getPageIndex()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 19
    new-instance v1, Landroid/graphics/Point;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getCellX()I

    move-result v2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getCellY()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    const-string v2, "coordination_position"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 20
    new-instance v1, Landroid/graphics/Point;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getSpanX()I

    move-result v2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getSpanY()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    const-string v2, "coordination_size"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 21
    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v1

    const-string v2, "screenType"

    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "content://com.sec.android.app.launcher.settings"

    .line 22
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "parse(\"content://com.sec\u2026d.app.launcher.settings\")"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "add_widget"

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const-string v3, "invocation_result"

    .line 24
    invoke-virtual {v0, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    move v2, v1

    :cond_1
    if-eqz v2, :cond_2

    .line 25
    invoke-virtual {p1, v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setResultState(Z)V

    .line 26
    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->update(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    :cond_2
    return-void
.end method

.method public final addWidgetItem(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V
    .locals 6

    const-string v0, "homeData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getResultState()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getComponentName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addWidgetItem : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 4
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getComponentName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    const-string v2, "component"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "page"

    .line 5
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getPageIndex()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 6
    new-instance v1, Landroid/graphics/Point;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getCellX()I

    move-result v2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getCellY()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    const-string v2, "coordination_position"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 7
    new-instance v1, Landroid/graphics/Point;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getSpanX()I

    move-result v2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getSpanY()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    const-string v2, "coordination_size"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "add_by_postposition"

    const/4 v2, 0x1

    .line 8
    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "content://com.sec.android.app.launcher.settings"

    .line 9
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v3, "parse(\"content://com.sec\u2026d.app.launcher.settings\")"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "add_widget"

    const/4 v5, 0x0

    invoke-virtual {v3, v1, v4, v5, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v3, "invocation_result"

    .line 11
    invoke-virtual {v0, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    move v1, v2

    :cond_1
    if-eqz v1, :cond_2

    .line 12
    invoke-virtual {p1, v2}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->setResultState(Z)V

    .line 13
    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->update(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V

    :cond_2
    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->context:Landroid/content/Context;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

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

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "ioDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "postPositionDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final init(Lcom/honeyspace/common/postposition/PostPositionSharedPref;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;)V
    .locals 13

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    const-string v5, "_sharedPref"

    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "_honeyDataSource"

    invoke-static {p2, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "_postPositionDataSource"

    invoke-static {v3, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "preferenceDataSource"

    move-object/from16 v12, p4

    invoke-static {v12, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "_spaceInfo"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->setHoneyDataSource(Lcom/honeyspace/sdk/database/HoneyDataSource;)V

    invoke-virtual {p0, v3}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->setPostPositionDataSource(Lcom/honeyspace/sdk/database/PostPositionDataSource;)V

    iput-object v1, v0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->setContainer(Ljava/lang/String;)V

    iput-object v4, v0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    new-instance v1, Lcom/honeyspace/common/postposition/WorkspacePostPositioner;

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v7

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object v8

    iget-object v9, v0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    const/4 v2, 0x0

    const-string v3, "sharedPref"

    if-eqz v9, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v10

    move-object v6, v1

    move-object/from16 v11, p4

    invoke-direct/range {v6 .. v11}, Lcom/honeyspace/common/postposition/WorkspacePostPositioner;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/postposition/PostPositionSharedPref;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V

    iput-object v1, v0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->workspacePositioner:Lcom/honeyspace/common/postposition/WorkspacePostPositioner;

    new-instance v1, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v7

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getPostPositionDataSource()Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-result-object v8

    iget-object v9, v0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    if-eqz v9, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v10

    move-object v6, v1

    move-object/from16 v11, p4

    invoke-direct/range {v6 .. v11}, Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/postposition/PostPositionSharedPref;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V

    iput-object v1, v0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->frontWorkspacePositioner:Lcom/honeyspace/common/postposition/FrontWorkspacePostPositioner;

    const-string v1, "init"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final isReloadNeeded(Z)Z
    .locals 3

    invoke-direct {p0, p1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->isOmcConfigChanged(Z)Z

    move-result p1

    const/4 v0, 0x0

    const-string v1, "sharedPref"

    const/4 v2, 0x0

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    if-eqz p1, :cond_1

    invoke-direct {p0, p1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->isSalesCodeChanged(Lcom/honeyspace/common/postposition/PostPositionSharedPref;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "isReloadNeeded() - false"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p1, Lcom/honeyspace/common/constants/ParserConstants;->Companion:Lcom/honeyspace/common/constants/ParserConstants$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/constants/ParserConstants$Companion;->isSupportLayoutForOMC()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->omcConfigOperator:Lcom/honeyspace/common/omc/OMCConfigOperator;

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1, p0, v2}, Lcom/honeyspace/common/omc/OMCConfigOperator;->saveOMCConfigChanged(Landroid/content/Context;Z)V

    :cond_0
    return v2

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    const-string p1, "isReloadNeeded() - true"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    if-eqz p1, :cond_4

    invoke-direct {p0, p1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->clearPostPositionDB(Lcom/honeyspace/common/postposition/PostPositionSharedPref;)V

    sget-object p1, Lcom/honeyspace/common/constants/ParserConstants;->Companion:Lcom/honeyspace/common/constants/ParserConstants$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/constants/ParserConstants$Companion;->isSupportLayoutForOMC()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->omcConfigOperator:Lcom/honeyspace/common/omc/OMCConfigOperator;

    invoke-virtual {p0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1, p0, v2}, Lcom/honeyspace/common/omc/OMCConfigOperator;->saveOMCConfigChanged(Landroid/content/Context;Z)V

    :cond_3
    const/4 p0, 0x1

    return p0

    :cond_4
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final setContext(Landroid/content/Context;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->context:Landroid/content/Context;

    return-void
.end method

.method public final setHoneyDataSource(Lcom/honeyspace/sdk/database/HoneyDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    return-void
.end method

.method public final setHoneySystemSource(Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    return-void
.end method

.method public final setIoDispatcher(Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-void
.end method

.method public final setPostPositionDataSource(Lcom/honeyspace/sdk/database/PostPositionDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    return-void
.end method

.method public final writeFolderIdToPreference(Ljava/lang/String;II)V
    .locals 2

    const-string v0, "title"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isOneUiSpace()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writeFolderId(Ljava/lang/String;IZI)V

    return-void

    :cond_1
    const-string p0, "sharedPref"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final writePreloadedFolderIdToPreference(Ljava/lang/String;II)V
    .locals 2

    const-string v0, "title"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isOneUiSpace()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writePreloadedFolderId(Ljava/lang/String;II)V

    return-void

    :cond_1
    const-string p0, "sharedPref"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final writeRemoveFolderIdToPostPositionPref(Lcom/honeyspace/sdk/source/entity/FolderItem;I)V
    .locals 7

    const-string v0, "folderItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isOneUiSpace()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    const-string v2, "sharedPref"

    if-eqz v0, :cond_c

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v3

    invoke-virtual {v0, v3, p2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getPreloadedFolderName(II)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    move v5, v4

    goto :goto_1

    :cond_2
    :goto_0
    move v5, v3

    :goto_1
    const v6, 0x1869f

    if-nez v5, :cond_4

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    if-eqz p0, :cond_3

    invoke-virtual {p0, v0, v6, p2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writePreloadedFolderId(Ljava/lang/String;II)V

    return-void

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v5

    invoke-virtual {v0, v5, p2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getFolderName(II)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result p1

    invoke-virtual {v0, p1, p2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->getFolderNameById(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_2
    if-eqz v0, :cond_8

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_7

    goto :goto_3

    :cond_7
    move v3, v4

    :cond_8
    :goto_3
    if-nez v3, :cond_a

    iget-object p0, p0, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->sharedPref:Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    if-eqz p0, :cond_9

    invoke-virtual {p0, v0, v6, v4, p2}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;->writeFolderId(Ljava/lang/String;IZI)V

    goto :goto_4

    :cond_9
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_a
    :goto_4
    return-void

    :cond_b
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_c
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_d
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
