.class public final Lcom/honeyspace/ui/common/parser/DataParser;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/DefaultLayoutDataSource;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/parser/DataParser$Companion;,
        Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;,
        Lcom/honeyspace/ui/common/parser/DataParser$ModeType;,
        Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/parser/DataParser$Companion;

.field private static final XML_EXT_NAME:Ljava/lang/String; = ".xml"


# instance fields
.field private final applistPostPositionOperator:Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;

.field private appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

.field private final autoInstallsLayout:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

.field private final commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field private final context:Landroid/content/Context;

.field private final dataSanitizer:Lcom/honeyspace/sdk/database/DataSanitizer;

.field private final dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field private final dbDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

.field private final defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field private final externalFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private fileName:Ljava/lang/String;

.field private final foldableHomeOnlyItemsForPair:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;",
            ">;"
        }
    .end annotation
.end field

.field private final frontMode:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

.field private frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private final honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

.field private final installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;

.field private installingPackages:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/honeyspace/sdk/source/entity/PackageKey;",
            "Landroid/content/pm/PackageInstaller$SessionInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final isFoldableModel:Z

.field private final isKnoxMode$delegate:Lmm/d;

.field private loadPostPositionOnly:Z

.field private final mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

.field private final needInsertMultiDisplayPositionForHomeOnly:Z

.field private final omcConfigOperator:Lcom/honeyspace/common/omc/OMCConfigOperator;

.field private final omcLayout:Lcom/honeyspace/common/omc/OMCLayout;

.field private final omcOperator:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

.field private final paiLayout:Lcom/honeyspace/ui/common/pai/PAILayout;

.field private parsingJob:Lkotlinx/coroutines/Job;

.field private final postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

.field private final preference:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field private reader:Ljava/io/Reader;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final sharedPrefs$delegate:Lmm/d;

.field private final spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field private spaceLayoutXmlParser:Lorg/xmlpull/v1/XmlPullParser;

.field private syncFoldableHomeOnlyItemsForPair:Z

.field private final tag:Ljava/lang/String;

.field private final tssOperator:Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

.field private final workspacePostPositionOperator:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

.field private workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser;->Companion:Lcom/honeyspace/ui/common/parser/DataParser$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;Lcom/honeyspace/ui/common/InstallSessionHelper;Lcom/honeyspace/common/omc/OMCLayout;Lcom/honeyspace/ui/common/pai/PAILayout;Lcom/honeyspace/common/omc/OMCConfigOperator;Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/database/DataSanitizer;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 16
    .param p1    # Landroid/content/Context;
        .annotation runtime Lcom/honeyspace/common/di/qualifier/HomeAppContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    move-object/from16 v0, p16

    const-string v0, "context"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dataSource"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preference"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "postPositionDataSource"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "omcOperator"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "autoInstallsLayout"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "installSessionHelper"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "omcLayout"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "paiLayout"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "omcConfigOperator"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tssOperator"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "workspacePostPositionOperator"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applistPostPositionOperator"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    move-object/from16 v15, p16

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    move-object/from16 v15, p17

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    move-object/from16 v15, p18

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dbDispatcher"

    move-object/from16 v15, p19

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    move-object/from16 v15, p20

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    move-object/from16 v15, p21

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dataSanitizer"

    move-object/from16 v15, p22

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    move-object/from16 v15, p23

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    move-object/from16 v15, p24

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    move-object/from16 v15, p25

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v0, p0

    move-object/from16 v15, p16

    iput-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    iput-object v2, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v3, v0, Lcom/honeyspace/ui/common/parser/DataParser;->preference:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v4, v0, Lcom/honeyspace/ui/common/parser/DataParser;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object v5, v0, Lcom/honeyspace/ui/common/parser/DataParser;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iput-object v6, v0, Lcom/honeyspace/ui/common/parser/DataParser;->omcOperator:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    iput-object v7, v0, Lcom/honeyspace/ui/common/parser/DataParser;->autoInstallsLayout:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    iput-object v8, v0, Lcom/honeyspace/ui/common/parser/DataParser;->installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;

    iput-object v9, v0, Lcom/honeyspace/ui/common/parser/DataParser;->omcLayout:Lcom/honeyspace/common/omc/OMCLayout;

    iput-object v10, v0, Lcom/honeyspace/ui/common/parser/DataParser;->paiLayout:Lcom/honeyspace/ui/common/pai/PAILayout;

    iput-object v11, v0, Lcom/honeyspace/ui/common/parser/DataParser;->omcConfigOperator:Lcom/honeyspace/common/omc/OMCConfigOperator;

    iput-object v12, v0, Lcom/honeyspace/ui/common/parser/DataParser;->tssOperator:Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    iput-object v13, v0, Lcom/honeyspace/ui/common/parser/DataParser;->workspacePostPositionOperator:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iput-object v14, v0, Lcom/honeyspace/ui/common/parser/DataParser;->applistPostPositionOperator:Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;

    move-object/from16 v4, p15

    iput-object v4, v0, Lcom/honeyspace/ui/common/parser/DataParser;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v15, v0, Lcom/honeyspace/ui/common/parser/DataParser;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-object/from16 v4, p17

    move-object/from16 v7, p18

    iput-object v4, v0, Lcom/honeyspace/ui/common/parser/DataParser;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v7, v0, Lcom/honeyspace/ui/common/parser/DataParser;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    move-object/from16 v4, p19

    move-object/from16 v7, p20

    iput-object v4, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dbDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-object/from16 v4, p21

    move-object/from16 v8, p22

    iput-object v4, v0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object v8, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSanitizer:Lcom/honeyspace/sdk/database/DataSanitizer;

    move-object/from16 v8, p23

    iput-object v8, v0, Lcom/honeyspace/ui/common/parser/DataParser;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-object/from16 v9, p25

    move-object v8, v15

    iput-object v9, v0, Lcom/honeyspace/ui/common/parser/DataParser;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v9, "DataParser"

    iput-object v9, v0, Lcom/honeyspace/ui/common/parser/DataParser;->tag:Ljava/lang/String;

    sget-object v9, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v9}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v10

    iput-boolean v10, v0, Lcom/honeyspace/ui/common/parser/DataParser;->isFoldableModel:Z

    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    iput-object v11, v0, Lcom/honeyspace/ui/common/parser/DataParser;->foldableHomeOnlyItemsForPair:Ljava/util/HashMap;

    sget-object v11, Lcom/honeyspace/ui/common/parser/DataParser$isKnoxMode$2;->INSTANCE:Lcom/honeyspace/ui/common/parser/DataParser$isKnoxMode$2;

    invoke-static {v11}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v11

    iput-object v11, v0, Lcom/honeyspace/ui/common/parser/DataParser;->isKnoxMode$delegate:Lmm/d;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    iput-object v11, v0, Lcom/honeyspace/ui/common/parser/DataParser;->externalFiles:Ljava/util/List;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/parser/DataParser;->isKnoxMode()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-virtual {v9}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v11

    if-eqz v11, :cond_0

    sget-object v11, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->HOME_ONLY_KNOX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    goto :goto_0

    :cond_0
    sget-object v11, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->KNOX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    goto :goto_0

    :cond_1
    invoke-virtual/range {p16 .. p16}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v11

    if-eqz v11, :cond_2

    sget-object v11, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->HOME_ONLY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    goto :goto_0

    :cond_2
    invoke-virtual/range {p16 .. p16}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v11

    if-eqz v11, :cond_3

    sget-object v11, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    goto :goto_0

    :cond_3
    invoke-virtual/range {p16 .. p16}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v11

    if-eqz v11, :cond_4

    sget-object v11, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->DEX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    goto :goto_0

    :cond_4
    sget-object v11, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->ONE_UI:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    :goto_0
    iput-object v11, v0, Lcom/honeyspace/ui/common/parser/DataParser;->mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    if-eqz v10, :cond_8

    invoke-virtual/range {p16 .. p16}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-virtual {v9}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v9

    if-eqz v9, :cond_5

    sget-object v9, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->HOME_ONLY_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    goto :goto_1

    :cond_5
    sget-object v9, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->ONE_UI_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    goto :goto_1

    :cond_6
    invoke-virtual/range {p16 .. p16}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/parser/DataParser;->isKnoxMode()Z

    move-result v9

    if-nez v9, :cond_7

    sget-object v9, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->EASY_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    goto :goto_1

    :cond_7
    sget-object v9, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->ONE_UI_FRONT:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    goto :goto_1

    :cond_8
    sget-object v9, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->NONE:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    :goto_1
    iput-object v9, v0, Lcom/honeyspace/ui/common/parser/DataParser;->frontMode:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    invoke-virtual {v8, v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->setDataParser(Lcom/honeyspace/sdk/source/DefaultLayoutDataSource;)V

    sget-object v9, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->DEX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    if-ne v11, v9, :cond_9

    const-string v9, "dex_space_layout"

    goto :goto_2

    :cond_9
    const-string v9, "space_layout"

    :goto_2
    invoke-direct {v0, v9}, Lcom/honeyspace/ui/common/parser/DataParser;->getXmlIdentifier(Ljava/lang/String;)I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v9}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v9

    const-string v11, "context.resources.getXml(spaceLayoutId)"

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v9, v0, Lcom/honeyspace/ui/common/parser/DataParser;->spaceLayoutXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    new-instance v9, Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-direct {v9, v1}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;-><init>(Landroid/content/Context;)V

    move-object/from16 p7, p13

    move-object/from16 p8, v9

    move-object/from16 p9, p2

    move-object/from16 p10, p5

    move-object/from16 p11, p3

    move-object/from16 p12, p16

    invoke-virtual/range {p7 .. p12}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->init(Lcom/honeyspace/common/postposition/PostPositionSharedPref;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    new-instance v3, Lcom/honeyspace/common/postposition/PostPositionSharedPref;

    invoke-direct {v3, v1}, Lcom/honeyspace/common/postposition/PostPositionSharedPref;-><init>(Landroid/content/Context;)V

    move-object/from16 p7, p14

    move-object/from16 p8, v3

    move-object/from16 p11, p24

    invoke-virtual/range {p7 .. p12}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->init(Lcom/honeyspace/common/postposition/PostPositionSharedPref;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    invoke-virtual {v6, v1, v2}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->setsOpenMarketCustomization(Landroid/content/Context;Lcom/honeyspace/sdk/database/HoneyDataSource;)V

    sget-object v1, Lcom/honeyspace/common/constants/ParserConstants;->Companion:Lcom/honeyspace/common/constants/ParserConstants$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/constants/ParserConstants$Companion;->isSupportLayoutForOMC()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    const-string v1, "com.samsung.android.sdm.config.action.OMC_CONFIG_CHANGED"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    new-instance v3, Lcom/honeyspace/ui/common/parser/DataParser$1;

    invoke-direct {v3, v0, v2}, Lcom/honeyspace/ui/common/parser/DataParser$1;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_a
    const/4 v1, 0x0

    const/4 v3, 0x0

    new-instance v5, Lcom/honeyspace/ui/common/parser/DataParser$2;

    invoke-direct {v5, v0, v2}, Lcom/honeyspace/ui/common/parser/DataParser$2;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;Lkotlin/coroutines/Continuation;)V

    const/4 v2, 0x3

    const/4 v6, 0x0

    move-object/from16 p1, p21

    move-object/from16 p2, v1

    move-object/from16 p3, v3

    move-object/from16 p4, v5

    move/from16 p5, v2

    move-object/from16 p6, v6

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->parsingJob:Lkotlinx/coroutines/Job;

    if-eqz v10, :cond_b

    iget-boolean v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->syncFoldableHomeOnlyItemsForPair:Z

    if-nez v1, :cond_b

    invoke-virtual/range {p16 .. p16}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v1, 0x1

    goto :goto_3

    :cond_b
    const/4 v1, 0x0

    :goto_3
    iput-boolean v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->needInsertMultiDisplayPositionForHomeOnly:Z

    new-instance v1, Lcom/honeyspace/ui/common/parser/DataParser$sharedPrefs$2;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/parser/DataParser$sharedPrefs$2;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->sharedPrefs$delegate:Lmm/d;

    return-void
.end method

.method public static synthetic a(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/parser/DataParser;->updateInstallPackage$lambda$5(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/parser/DataParser;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getDataSource$p(Lcom/honeyspace/ui/common/parser/DataParser;)Lcom/honeyspace/sdk/database/HoneyDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    return-object p0
.end method

.method public static final synthetic access$getLoadPostPositionOnly$p(Lcom/honeyspace/ui/common/parser/DataParser;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    return p0
.end method

.method public static final synthetic access$getOmcConfigOperator$p(Lcom/honeyspace/ui/common/parser/DataParser;)Lcom/honeyspace/common/omc/OMCConfigOperator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->omcConfigOperator:Lcom/honeyspace/common/omc/OMCConfigOperator;

    return-object p0
.end method

.method public static final synthetic access$getParsingJob$p(Lcom/honeyspace/ui/common/parser/DataParser;)Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->parsingJob:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public static final synthetic access$getPreference$p(Lcom/honeyspace/ui/common/parser/DataParser;)Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->preference:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-object p0
.end method

.method public static final synthetic access$getSpaceInfo$p(Lcom/honeyspace/ui/common/parser/DataParser;)Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    return-object p0
.end method

.method public static final synthetic access$getTssOperator$p(Lcom/honeyspace/ui/common/parser/DataParser;)Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->tssOperator:Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    return-object p0
.end method

.method public static final synthetic access$parseDefaultData(Lcom/honeyspace/ui/common/parser/DataParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->parseDefaultData(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$reloadPostPosition(Lcom/honeyspace/ui/common/parser/DataParser;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->reloadPostPosition(Z)V

    return-void
.end method

.method private final addHiddenApp(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/HiddenType;)V
    .locals 32

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    new-instance v15, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v1, v15

    iget-object v2, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v2

    sget-object v3, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object/from16 v31, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    sget-object v22, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/16 v23, -0x1

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const v29, 0x7cfffec

    const/16 v30, 0x0

    invoke-direct/range {v1 .. v30}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    move-object/from16 v1, p2

    move-object/from16 v2, v31

    invoke-virtual {v2, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setHidden(Lcom/honeyspace/sdk/database/field/HiddenType;)V

    const/4 v1, -0x1

    invoke-virtual {v2, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "[addHiddenApp] "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final bindAppWidget(Landroid/appwidget/AppWidgetHost;ILandroid/content/ComponentName;)Z
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    const-string p3, "bindAppWidget - not allowId : "

    invoke-static {p3, p2}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final checkActivityInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ActivityInfo;
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Landroid/content/ComponentName;

    invoke-direct {v2, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :try_start_1
    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    aput-object p1, v3, v1

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->currentToCanonicalPackageNames([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const-string v3, "context.packageManager.c\u2026mes(arrayOf(packageName))"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Landroid/content/ComponentName;

    aget-object v2, v2, v1

    invoke-direct {v3, v2, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object p0
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    :goto_0
    return-object p0

    :catch_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Application not found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-object v0
.end method

.method private final createInputStreamReader(Ljava/util/zip/ZipInputStream;)Ljava/io/InputStreamReader;
    .locals 0

    new-instance p0, Ljava/io/InputStreamReader;

    invoke-direct {p0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    return-object p0
.end method

.method private final deleteAndAddHiddenApps()V
    .locals 8

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/parser/DataParser;->getHiddenApps()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[deleteAndAddHiddenApps] size : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/field/HiddenType;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[deleteAndAddHiddenApps] : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllHoneyData()Ljava/util/List;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v6, v7, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    if-eqz v6, :cond_1

    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v5, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string v6, "delete hiddenApp for restore"

    invoke-interface {v5, v4, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    const-string v3, "componentName"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v2, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->addHiddenApp(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/HiddenType;)V

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method private final getAcrossWorkspacePageId(Lcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 3

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v0}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    invoke-interface {p0, v0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    :cond_1
    return v1

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Failed requirement."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final getActivatedId()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->tssOperator:Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isTSS2Activated()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "tss2.0 is not activated"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->tssOperator:Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getActivatedId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "tssOperator.getActivatedId()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "getActivatedId, tss2.0, AID: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0
.end method

.method private final getAppLayoutId()I
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/parser/DataParser;->isKnoxMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "default_application_order_knox"

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getXmlIdentifier(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_0
    const-string v0, "default_application_order"

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getXmlIdentifier(Ljava/lang/String;)I

    move-result p0

    :goto_0
    return p0
.end method

.method private final getFilePath()Ljava/lang/String;
    .locals 7

    .line 1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    const-string v4, "fileName"

    if-eqz v3, :cond_8

    const-string v5, ".xml"

    invoke-virtual {v3, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3
    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->externalFiles:Ljava/util/List;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "externalFile.path"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v0, "persist.sys.omc_support"

    .line 5
    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "get(ParserConstants.PERSIST_SYS_OMS_SUPPORT)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "true"

    .line 6
    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 7
    invoke-direct {p0}, Lcom/honeyspace/ui/common/parser/DataParser;->getActivatedId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getFilePath - omcPath : "

    if-eqz v0, :cond_5

    const-string v3, "_"

    .line 8
    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 9
    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 10
    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 11
    iput-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    const/4 v3, 0x1

    .line 12
    invoke-direct {p0, v3}, Lcom/honeyspace/ui/common/parser/DataParser;->getOMCPath(Z)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 13
    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3

    .line 14
    :cond_2
    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz v3, :cond_3

    const-string v6, ""

    invoke-static {v3, v0, v6}, Ldn/n;->y0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    goto :goto_1

    :cond_3
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    .line 15
    :cond_4
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    :goto_1
    const/4 v0, 0x0

    .line 16
    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getOMCPath(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 17
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0

    .line 18
    :cond_6
    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz v0, :cond_7

    const-string v1, "/system/csc/"

    .line 19
    invoke-static {v1, v0, v5}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 20
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getFilePath - cscPath : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0

    .line 21
    :cond_7
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    .line 22
    :cond_8
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method private final getFilePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 33
    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".xml"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "fileName"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getFloatValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;F)F
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/parser/DataParser;->getValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return p3
.end method

.method public static synthetic getFloatValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;FILjava/lang/Object;)F
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/parser/DataParser;->getFloatValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;F)F

    move-result p0

    return p0
.end method

.method private final getFrontWorkspaceLayoutId()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->frontMode:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->fullFileName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getXmlIdentifier(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private final getHiddenValue(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/HiddenType;
    .locals 2

    sget-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "TSShidden"

    invoke-static {v1, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->tssOperator:Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isHiddenFlagEnabled()Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lcom/honeyspace/sdk/database/field/HiddenType;->TSS:Lcom/honeyspace/sdk/database/field/HiddenType;

    move-object v0, p0

    goto :goto_1

    :cond_2
    const-string p0, "true"

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->XML:Lcom/honeyspace/sdk/database/field/HiddenType;

    goto :goto_1

    :cond_3
    invoke-static {p1}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    sget-object p0, Lcom/honeyspace/sdk/database/field/HiddenType;->Companion:Lcom/honeyspace/sdk/database/field/HiddenType$Companion;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/database/field/HiddenType$Companion;->getType(I)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v0

    :cond_4
    :goto_1
    return-object v0
.end method

.method private final getIntValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/parser/DataParser;->getValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return p3
.end method

.method public static synthetic getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const/4 p3, -0x1

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private final getMultiDisplayPairItem(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/ContainerType;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    .locals 32

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v15, p2

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->foldableHomeOnlyItemsForPair:Ljava/util/HashMap;

    invoke-virtual {v1, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    if-eqz v1, :cond_1

    iget-object v0, v0, Lcom/honeyspace/ui/common/parser/DataParser;->foldableHomeOnlyItemsForPair:Ljava/util/HashMap;

    invoke-virtual {v0, v6}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    :cond_1
    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v15, v1, :cond_2

    const-string v1, "not loading folder content item. it depend on main display content"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v2

    :cond_2
    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-eq v15, v1, :cond_3

    const-string v1, "unsupported type for folder sync"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v2

    :cond_3
    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v2

    sget-object v3, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->getAcrossWorkspacePageId(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v23

    new-instance v14, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v1, v14

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-object/from16 v31, v14

    move/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const v29, 0x7cfffec

    const/16 v30, 0x0

    move-object/from16 v6, p1

    move-object/from16 v22, p2

    invoke-direct/range {v1 .. v30}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-object/from16 v2, v31

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v12, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewMultiDisplayPositionId()I

    move-result v3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v4

    sget-object v5, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0xf0

    const/4 v11, 0x0

    move-object v1, v12

    move v2, v3

    move v3, v4

    move-object v4, v5

    move-object/from16 v5, p2

    invoke-direct/range {v1 .. v11}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    iget-object v0, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v12}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    return-object v12
.end method

.method private final getOMCPath(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_1

    .line 13
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    return-object v1

    :cond_2
    if-eqz p2, :cond_3

    const-string p2, "/launcher"

    goto :goto_2

    :cond_3
    const-string p2, ""

    .line 14
    :goto_2
    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 15
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->isXmlFileExist(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 16
    iget-object p2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz p2, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getFilePath from : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", file: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->getFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    const-string p0, "fileName"

    .line 18
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    return-object v1
.end method

.method private final getOMCPath(Z)Ljava/lang/String;
    .locals 7

    const-string v0, "persist.sys.omc_path"

    .line 1
    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "get(ParserConstants.PERSIST_SYS_OMC_PATH)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->getOMCPath(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    const-string v1, "persist.sys.omc_etcpath"

    .line 3
    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "get(ParserConstants.PERSIST_SYS_OMC_ETC_PATH)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-direct {p0, v1, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->getOMCPath(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    return-object v2

    :cond_1
    const-string v2, "_homeOnly"

    .line 5
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "fileName"

    if-eqz v3, :cond_7

    invoke-static {v3, v2}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 7
    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz v3, :cond_5

    const-string v6, ""

    invoke-static {v3, v2, v6}, Ldn/n;->y0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    .line 8
    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->getOMCPath(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    .line 9
    :cond_2
    invoke-direct {p0, v1, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->getOMCPath(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    return-object p1

    .line 10
    :cond_3
    iget-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz p1, :cond_4

    invoke-virtual {p1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    goto :goto_0

    :cond_4
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    .line 11
    :cond_5
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_6
    :goto_0
    return-object v4

    .line 12
    :cond_7
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method private final getPageId(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;)I
    .locals 5

    sget-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq p4, v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    iget-object p4, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p4, v0, p3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_1
    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v4

    if-ne v4, p1, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v3

    if-ne v3, p2, :cond_2

    const/4 v2, 0x1

    :cond_2
    if-eqz v2, :cond_1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_4

    sget-object p4, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p4, p1, p2, p3}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p0

    goto :goto_1

    :cond_4
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p0

    :goto_1
    return p0
.end method

.method public static synthetic getPageId$default(Lcom/honeyspace/ui/common/parser/DataParser;IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;ILjava/lang/Object;)I
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    sget-object p3, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    sget-object p4, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;)I

    move-result p0

    return p0
.end method

.method private final getParser(Landroid/content/Context;I)Lorg/xmlpull/v1/XmlPullParser;
    .locals 6

    sget-object v0, Lcom/honeyspace/common/constants/ParserConstants;->Companion:Lcom/honeyspace/common/constants/ParserConstants$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/constants/ParserConstants$Companion;->isSupportLayoutForPAI()Z

    move-result v1

    const-string v2, "fileName"

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v4, "context.packageManager"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz v4, :cond_0

    invoke-direct {p0, v1, v4}, Lcom/honeyspace/ui/common/parser/DataParser;->getParserFromPAI(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object v1

    if-eqz v1, :cond_2

    return-object v1

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1
    move-object v1, v3

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/common/constants/ParserConstants$Companion;->isSupportLayoutForOMC()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->getParserFromOMC(Landroid/content/Context;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    if-eqz v1, :cond_3

    return-object v1

    :cond_3
    new-instance v0, Ljava/io/File;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/parser/DataParser;->getFilePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_5

    :try_start_0
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    iput-object v4, p0, Lcom/honeyspace/ui/common/parser/DataParser;->reader:Ljava/io/Reader;

    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->reader:Ljava/io/Reader;

    if-eqz v0, :cond_4

    invoke-interface {v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    goto :goto_0

    :cond_4
    const-string v0, "reader"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Got exception parsing favorites, "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_5
    :goto_0
    if-nez v1, :cond_7

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz v0, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getParser from internal xml, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1

    goto :goto_1

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    :goto_1
    if-eqz v1, :cond_8

    return-object v1

    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "parser is null"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final getParserFromOMC(Landroid/content/Context;)Lorg/xmlpull/v1/XmlPullParser;
    .locals 5

    const-string v0, "getParser from OMC, "

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->omcLayout:Lcom/honeyspace/common/omc/OMCLayout;

    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "fileName"

    if-eqz v3, :cond_2

    :try_start_1
    invoke-virtual {v2, p1, v3}, Lcom/honeyspace/common/omc/OMCLayout;->getInputStreamFromOMCProvider(Landroid/content/Context;Ljava/lang/String;)Ljava/util/zip/ZipInputStream;

    move-result-object p1

    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz v2, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_3

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->createInputStreamReader(Ljava/util/zip/ZipInputStream;)Ljava/io/InputStreamReader;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->reader:Ljava/io/Reader;

    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V

    invoke-virtual {p1}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->reader:Ljava/io/Reader;

    if-eqz v0, :cond_0

    invoke-interface {p1, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    return-object p1

    :cond_0
    const-string p1, "reader"

    invoke-static {p1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Got exception parsing favorites from OMC. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    return-object v1
.end method

.method private final getParserFromPAI(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/XmlResourceParser;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->paiLayout:Lcom/honeyspace/ui/common/pai/PAILayout;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/pai/PAILayout;->get(Landroid/content/pm/PackageManager;)Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getParser from PAI, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->paiLayout:Lcom/honeyspace/ui/common/pai/PAILayout;

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/pai/PAILayout;->getPAIParser(Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final getPromisedItemInfo(Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;

    invoke-direct {v0, p2}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->omcOperator:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-virtual {v1, p1}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->hasPackage(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->omcOperator:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-virtual {p2, p1}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->getIconInfo(Ljava/lang/String;)Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;

    move-result-object p2

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setClassName(Ljava/lang/String;)V

    return-object v0

    :cond_1
    sget-object p0, Lcom/honeyspace/sdk/source/entity/IconState;->OMC_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setState(Lcom/honeyspace/sdk/source/entity/IconState;)V

    if-eqz p2, :cond_a

    invoke-virtual {p2}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->getIcon()Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setIcon(Landroid/graphics/Bitmap;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->getTitle()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setTitle(Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->autoInstallsLayout:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    invoke-virtual {v1, p1, p2}, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;->isAutoInstallApp(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_6

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/parser/DataParser;->checkActivityInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ActivityInfo;

    move-result-object p2

    if-eqz p2, :cond_3

    return-object v0

    :cond_3
    if-eqz p1, :cond_4

    iget-object p2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    const-string v4, "myUserHandle()"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p1, v1}, Lcom/honeyspace/ui/common/InstallSessionHelper;->isConnectedSession(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p2

    if-ne p2, v2, :cond_4

    goto :goto_0

    :cond_4
    move v2, v3

    :goto_0
    if-nez v2, :cond_5

    const-string p1, "Auto install session is not connected"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setValid(Z)V

    return-object v0

    :cond_5
    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->updatePromisedItemAsPAI(Ljava/lang/String;Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;)V

    goto :goto_2

    :cond_6
    if-eqz p1, :cond_7

    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->autoInstallsLayout:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;->isNeedToReplaceByPAI(Ljava/lang/String;)Z

    move-result v1

    if-ne v1, v2, :cond_7

    goto :goto_1

    :cond_7
    move v2, v3

    :goto_1
    if-eqz v2, :cond_a

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/parser/DataParser;->checkActivityInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ActivityInfo;

    move-result-object v1

    if-eqz v1, :cond_8

    return-object v0

    :cond_8
    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->autoInstallsLayout:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;->getAutoInstallAppsMap()Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "change class name from "

    const-string v3, " to "

    const-string v4, " by PAI - "

    invoke-static {v2, p2, v3, v1, v4}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->checkActivityInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ActivityInfo;

    move-result-object p2

    if-eqz p2, :cond_9

    return-object v0

    :cond_9
    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->updatePromisedItemAsPAI(Ljava/lang/String;Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;)V

    :cond_a
    :goto_2
    return-object v0
.end method

.method private final getSharedPrefs()Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->sharedPrefs$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method

.method private final getStringValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/parser/DataParser;->getValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    return-object p3
.end method

.method public static synthetic getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const-string p3, ""

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final getValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const-string p0, "http://schemas.android.com/apk/res-auto/com.android.launcher3"

    invoke-interface {p1, p0, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    invoke-interface {p1, p0, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private final getWorkspaceLayoutId()I
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->isFoldableModel:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->FOLDABLE_EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->fullFileName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getXmlIdentifier(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->fullFileName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getXmlIdentifier(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private final getXmlIdentifier(Ljava/lang/String;)I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "xml"

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private final initAppsFileName()V
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/parser/DataParser;->isKnoxMode()Z

    move-result v0

    const-string v1, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    if-eqz v0, :cond_0

    const-string v0, "default_application_order_knox"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, "default_application_order"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    iput-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initAppsFileName : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final initFrontWorkspaceFileName()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->frontMode:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;->fullFileName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initFrontWorkspaceFileName : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p0, "fileName"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final initWorkspaceFileName()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->fullFileName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->fileName:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initWorkspaceFileName : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p0, "fileName"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final insertItemGroupWithNewId(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 21

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v1, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyGroupId()I

    move-result v1

    move v3, v1

    const-string v2, "insertItemGroupWithNewId : "

    const-string v4, ", "

    move-object/from16 v5, p1

    move/from16 v9, p2

    invoke-static {v2, v5, v4, v9, v4}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v10, p3

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    new-instance v15, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v2, v15

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object/from16 v20, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x7f38

    const/16 v19, 0x0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move/from16 v9, p3

    move-object/from16 v10, p4

    invoke-direct/range {v2 .. v19}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    move-object/from16 v2, v20

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    return v1
.end method

.method public static synthetic insertItemGroupWithNewId$default(Lcom/honeyspace/ui/common/parser/DataParser;Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)I
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    const/4 p3, 0x0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    sget-object p4, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p0

    return p0
.end method

.method private final insertMultiDisplayPosition(ILcom/honeyspace/sdk/database/field/ContainerType;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    .locals 12

    new-instance v11, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewMultiDisplayPositionId()I

    move-result v1

    sget-object v3, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0xf0

    const/4 v10, 0x0

    move-object v0, v11

    move v2, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v10}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, v11}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    return-object v11
.end method

.method private final isKnoxMode()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->isKnoxMode$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final isLoading(Lorg/xmlpull/v1/XmlPullParser;I)Z
    .locals 1

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result p1

    if-le p1, p2, :cond_1

    :cond_0
    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private final isTabletDevice()Z
    .locals 1

    const-string p0, "ro.build.characteristics"

    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "get(\"ro.build.characteristics\")"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tablet"

    invoke-static {p0, v0}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private final isXmlFileExist(Ljava/lang/String;)Z
    .locals 1

    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->getFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method private final makeStringForIntent(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, ";"

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p2, 0x3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :cond_1
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ":"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result p2

    invoke-static {p2}, Landroid/os/UserHandle;->semGetUserId(I)I

    move-result p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "stringBuilder.toString()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final nextUntilTagStartOrEnd(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 1

    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    :cond_1
    return-void
.end method

.method private final parseAppWidget(Lorg/xmlpull/v1/XmlPullParser;ILcom/honeyspace/sdk/database/field/DisplayType;Landroid/appwidget/AppWidgetHost;)V
    .locals 58

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const-string v2, "screen"

    const/4 v3, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v8

    move-object v5, v9

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v27

    const-string v2, "packageName"

    const/4 v10, 0x0

    move-object v3, v10

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    const-string v2, "className"

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    new-instance v0, Landroid/content/ComponentName;

    const-string v1, ""

    if-nez v11, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    move-object v2, v11

    :goto_0
    if-nez v8, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v8

    :goto_1
    invoke-direct {v0, v2, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v9

    const-string v0, "spanX"

    const/4 v15, 0x1

    invoke-direct {v6, v7, v0, v15}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)I

    move-result v14

    const-string v0, "spanY"

    invoke-direct {v6, v7, v0, v15}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)I

    move-result v13

    const-string v2, "x"

    const/4 v10, 0x0

    const/4 v12, 0x2

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v10

    move v4, v12

    move-object/from16 v5, v16

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v5

    const-string v2, "y"

    move v10, v5

    move-object/from16 v5, v16

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v5

    const-string v0, "parseAppWidget : "

    const-string v1, ", "

    invoke-static {v0, v9, v1, v10, v1}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v0, v5, v1, v14, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v2, "postPosition"

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v48, v5

    move-object/from16 v5, v16

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    const-string v1, "componentName"

    move-object/from16 v3, p3

    if-ne v3, v0, :cond_2

    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    new-instance v2, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;

    move/from16 v47, v10

    move-object v10, v2

    invoke-static {v9, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v12, 0x1

    const/4 v1, 0x0

    move/from16 v44, v13

    move v13, v1

    const/4 v1, 0x0

    move/from16 v43, v14

    move-object v14, v1

    const/16 v16, 0x0

    move v4, v15

    move/from16 v15, v16

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x383c

    const/16 v26, 0x0

    move-object v5, v11

    move-object v11, v9

    move/from16 v17, v27

    move/from16 v18, v47

    move/from16 v19, v48

    move/from16 v20, v43

    move/from16 v21, v44

    invoke-direct/range {v10 .. v26}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->insert(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V

    goto :goto_2

    :cond_2
    move/from16 v47, v10

    move-object v5, v11

    move/from16 v44, v13

    move/from16 v43, v14

    move v4, v15

    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    new-instance v2, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    move-object v10, v2

    invoke-static {v9, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x383c

    const/16 v26, 0x0

    move-object v11, v9

    move/from16 v17, v27

    move/from16 v18, v47

    move/from16 v19, v48

    move/from16 v20, v43

    move/from16 v21, v44

    invoke-direct/range {v10 .. v26}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->insert(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    goto :goto_2

    :cond_3
    move-object/from16 v3, p3

    move/from16 v47, v10

    move-object v5, v11

    move/from16 v44, v13

    move/from16 v43, v14

    move v4, v15

    :goto_2
    invoke-virtual/range {p4 .. p4}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v10

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v15, 0x0

    if-lez v0, :cond_4

    move v0, v4

    goto :goto_3

    :cond_4
    move v0, v15

    :goto_3
    if-eqz v0, :cond_6

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_5

    move v15, v4

    :cond_5
    if-eqz v15, :cond_6

    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, v5, v8}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v1, p4

    invoke-direct {v6, v1, v10, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->bindAppWidget(Landroid/appwidget/AppWidgetHost;ILandroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tag "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " Unable to bind app widget id : "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_6
    iget-boolean v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v0, :cond_7

    iget-object v7, v6, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    new-instance v8, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v28, v8

    invoke-interface {v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v29

    sget-object v30, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    sget-object v49, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v11, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, v27

    move-object/from16 v3, p3

    move-object v6, v11

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId$default(Lcom/honeyspace/ui/common/parser/DataParser;IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;ILjava/lang/Object;)I

    move-result v50

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const v56, 0x7c33fcc

    const/16 v57, 0x0

    move-object/from16 v33, v9

    move/from16 v34, v10

    invoke-direct/range {v28 .. v57}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-interface {v7, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_7
    return-void
.end method

.method private final parseApps()V
    .locals 51

    move-object/from16 v9, p0

    iget-object v0, v9, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v10, 0x0

    const-string v11, "appsXmlParser"

    if-eqz v0, :cond_1a

    invoke-direct {v9, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->nextUntilTagStartOrEnd(Lorg/xmlpull/v1/XmlPullParser;)V

    iget-object v0, v9, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_19

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v12

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->APP_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0xa

    const/4 v0, 0x0

    const/4 v8, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId$default(Lcom/honeyspace/ui/common/parser/DataParser;Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)I

    move-result v15

    sget-object v16, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    move v3, v15

    move v4, v0

    move-object v5, v8

    move v6, v13

    move-object v7, v14

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId$default(Lcom/honeyspace/ui/common/parser/DataParser;Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)I

    move-result v13

    iget-boolean v0, v9, Lcom/honeyspace/ui/common/parser/DataParser;->isFoldableModel:Z

    if-eqz v0, :cond_0

    iget-boolean v0, v9, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v0, :cond_0

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    sget-object v5, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v6, 0x4

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move v3, v15

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId$default(Lcom/honeyspace/ui/common/parser/DataParser;Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)I

    move-result v0

    move v15, v0

    goto :goto_0

    :cond_0
    const/4 v15, -0x1

    :goto_0
    const/4 v7, 0x0

    :goto_1
    iget-object v0, v9, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_18

    invoke-direct {v9, v0, v12}, Lcom/honeyspace/ui/common/parser/DataParser;->isLoading(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, v9, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-object v0, v9, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_14

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x5ff8125a

    if-eq v1, v2, :cond_c

    const v2, -0x4ba2e392

    if-eq v1, v2, :cond_4

    const v2, 0x3ea1c99c

    if-eq v1, v2, :cond_2

    :cond_1
    :goto_2
    move/from16 v50, v7

    const/4 v14, 0x0

    goto/16 :goto_7

    :cond_2
    const-string v1, "favorite"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v7, 0x1

    invoke-direct {v9, v13, v15, v7}, Lcom/honeyspace/ui/common/parser/DataParser;->parseAppsChild(III)V

    move v7, v0

    goto :goto_1

    :cond_4
    const-string v1, "folder"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    iget-object v2, v9, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v2, :cond_b

    const-string v3, "screen"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v0

    iget-object v2, v9, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v2, :cond_a

    const-string v3, "title"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v46

    iget-boolean v1, v9, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v1, :cond_6

    iget-object v1, v9, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v47

    move/from16 v17, v47

    add-int/lit8 v48, v7, 0x1

    iget-object v6, v9, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    new-instance v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v16, v5

    sget-object v18, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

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

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    sget-object v49, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    move-object/from16 v37, v49

    const/4 v4, 0x0

    const/16 v19, 0x0

    const/16 v33, 0xc

    const/16 v38, 0x0

    move-object/from16 v1, p0

    move v2, v13

    move v3, v0

    move-object v8, v5

    move-object/from16 v5, v19

    move-object v14, v6

    move/from16 v6, v33

    move/from16 v50, v7

    move-object/from16 v7, v38

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId$default(Lcom/honeyspace/ui/common/parser/DataParser;IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;ILjava/lang/Object;)I

    move-result v38

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const v44, 0x7cefff8

    const/16 v45, 0x0

    move-object/from16 v19, v46

    move/from16 v33, v50

    invoke-direct/range {v16 .. v45}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-interface {v14, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    iget-boolean v1, v9, Lcom/honeyspace/ui/common/parser/DataParser;->isFoldableModel:Z

    if-eqz v1, :cond_7

    iget-object v8, v9, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    new-instance v14, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-interface {v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewMultiDisplayPositionId()I

    move-result v17

    const/16 v19, 0x0

    sget-object v4, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move v2, v15

    move v3, v0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId$default(Lcom/honeyspace/ui/common/parser/DataParser;IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;ILjava/lang/Object;)I

    move-result v21

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x64

    const/16 v26, 0x0

    move-object/from16 v16, v14

    move/from16 v18, v47

    move-object/from16 v20, v49

    move/from16 v24, v50

    invoke-direct/range {v16 .. v26}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-interface {v8, v14}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    goto :goto_3

    :cond_6
    move/from16 v50, v7

    move/from16 v48, v50

    const/16 v47, -0x1

    :cond_7
    :goto_3
    iget-object v2, v9, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v2, :cond_9

    const-string v3, "postPosition"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    iget-object v2, v9, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v2, :cond_8

    const/4 v6, -0x1

    const/4 v7, -0x1

    move-object/from16 v1, p0

    move/from16 v3, v47

    move-object/from16 v4, v46

    move v5, v0

    const/4 v14, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/common/parser/DataParser;->parseFolder(Lorg/xmlpull/v1/XmlPullParser;ILjava/lang/String;IIILjava/lang/String;)V

    move/from16 v7, v48

    goto/16 :goto_1

    :cond_8
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_9
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_a
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_b
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_c
    move/from16 v50, v7

    const/4 v14, 0x0

    const-string v1, "appsGridInfo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_7

    :cond_d
    iget-object v0, v9, Lcom/honeyspace/ui/common/parser/DataParser;->mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    sget-object v1, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    if-eq v0, v1, :cond_15

    iget-boolean v0, v9, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v0, :cond_e

    goto/16 :goto_7

    :cond_e
    iget-object v2, v9, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v2, :cond_13

    const-string v3, "default"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v8, 0x1

    if-lez v1, :cond_f

    move v1, v8

    goto :goto_4

    :cond_f
    move v1, v14

    :goto_4
    if-eqz v1, :cond_15

    :try_start_0
    new-instance v1, Ldn/f;

    const-string v2, "x"

    invoke-direct {v1, v2}, Ldn/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ldn/f;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v1

    :cond_10
    invoke-interface {v1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-interface {v1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_11

    move v2, v8

    goto :goto_5

    :cond_11
    move v2, v14

    :goto_5
    if-nez v2, :cond_10

    invoke-interface {v1}, Ljava/util/ListIterator;->nextIndex()I

    move-result v1

    add-int/2addr v1, v8

    invoke-static {v0, v1}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    goto :goto_6

    :cond_12
    sget-object v0, Lnm/o;->e:Lnm/o;

    :goto_6
    new-array v1, v14, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v1, v0, v14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    aget-object v0, v0, v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "cols"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "rows"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v9, v1, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->setAppsGridInfo(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_7

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "write default appsGrid exception : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_7

    :cond_13
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_14
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_15
    :goto_7
    move/from16 v7, v50

    goto/16 :goto_1

    :cond_16
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_17
    return-void

    :cond_18
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_19
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_1a
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10
.end method

.method private final parseAppsChild(III)V
    .locals 44

    move-object/from16 v7, p0

    iget-boolean v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v1, v7, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v6, 0x0

    const-string v8, "appsXmlParser"

    if-eqz v1, :cond_6

    const-string v2, "screen"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v9

    iget-object v1, v7, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v1, :cond_5

    const-string v2, "packageName"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    iget-object v1, v7, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v1, :cond_4

    const-string v2, "className"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v10, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getPromisedItemInfo(Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->isValid()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v11, v10}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->flattenToShortString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    iget-object v1, v7, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v1, :cond_3

    const-string v2, "hidden"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getHiddenValue(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v8

    move-object/from16 v26, v8

    iget-object v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v10

    move v13, v10

    iget-object v6, v7, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    new-instance v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v12, v5

    sget-object v14, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getTitle()Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v18, 0x0

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v19

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getState()Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v25

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    sget-object v11, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    move-object/from16 v33, v11

    const/16 v29, 0x4

    const/16 v34, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move v2, v9

    move-object v4, v8

    move-object/from16 v42, v5

    move/from16 v5, v29

    move-object/from16 v43, v11

    move-object v11, v6

    move-object/from16 v6, v34

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId$default(Lcom/honeyspace/ui/common/parser/DataParser;IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;ILjava/lang/Object;)I

    move-result v34

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const v40, 0x7cecfa8

    const/16 v41, 0x0

    move/from16 v29, p3

    invoke-direct/range {v12 .. v41}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    move-object/from16 v0, v42

    invoke-interface {v11, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    iget-boolean v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->isFoldableModel:Z

    if-eqz v0, :cond_2

    iget-object v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    new-instance v1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewMultiDisplayPositionId()I

    move-result v28

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    move/from16 v3, p2

    invoke-direct {v7, v3, v9, v2, v8}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;)I

    move-result v32

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v36, 0x60

    const/16 v37, 0x0

    move-object/from16 v27, v1

    move/from16 v29, v10

    move-object/from16 v30, v2

    move-object/from16 v31, v43

    move/from16 v35, p3

    invoke-direct/range {v27 .. v37}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_2
    return-void

    :cond_3
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_4
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_5
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_6
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6
.end method

.method private final parseDefaultData(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;

    iget v3, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->label:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;

    invoke-direct {v2, v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->label:I

    const/4 v5, 0x2

    sget-object v7, Lmm/n;->a:Lmm/n;

    const/4 v8, 0x1

    if-eqz v4, :cond_3

    if-eq v4, v8, :cond_2

    if-ne v4, v5, :cond_1

    iget v0, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->I$1:I

    iget v3, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->I$0:I

    iget-object v2, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/ui/common/parser/DataParser;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/ui/common/parser/DataParser;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance v4, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$2;

    const/4 v9, 0x0

    invoke-direct {v4, v0, v9}, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$2;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;Lkotlin/coroutines/Continuation;)V

    iput-object v0, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->L$0:Ljava/lang/Object;

    iput v8, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->label:I

    invoke-static {v1, v4, v2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_4

    return-object v3

    :cond_4
    :goto_1
    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllHoneyGroupData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->reloadPostPosition(Z)V

    iget-object v10, v0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    iget-object v11, v0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    iget-object v4, v0, Lcom/honeyspace/ui/common/parser/DataParser;->frontMode:Lcom/honeyspace/ui/common/parser/DataParser$FrontModeType;

    iget-boolean v9, v0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "fillDefaultData - mode:"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", frontMode:"

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", postPositionOnly: "

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x0

    move-object v9, v0

    invoke-static/range {v9 .. v15}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    iget-object v4, v0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Lcom/honeyspace/common/utils/BnrUtils;->needToRestoreHidden(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->deleteAndAddHiddenApps()V

    :cond_5
    iget-boolean v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSanitizer:Lcom/honeyspace/sdk/database/DataSanitizer;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/DataSanitizer;->sanitize()V

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllScreens()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v8

    if-eqz v1, :cond_6

    return-object v7

    :cond_6
    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    sget-object v4, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->HOME_ONLY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    if-ne v1, v4, :cond_7

    move v4, v8

    goto :goto_2

    :cond_7
    const/4 v4, 0x0

    :goto_2
    sget-object v9, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    if-ne v1, v9, :cond_8

    move v14, v8

    goto :goto_3

    :cond_8
    const/4 v14, 0x0

    :goto_3
    sget-object v9, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->DEX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    if-eq v1, v9, :cond_c

    iget-boolean v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v1, :cond_c

    new-instance v1, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;

    iget-object v10, v0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    iget-object v11, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v12, v0, Lcom/honeyspace/ui/common/parser/DataParser;->preference:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v13, v0, Lcom/honeyspace/ui/common/parser/DataParser;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v15, v0, Lcom/honeyspace/ui/common/parser/DataParser;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v9, v0, Lcom/honeyspace/ui/common/parser/DataParser;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v6, v0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v8, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dbDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-object/from16 v17, v9

    move-object v9, v1

    move/from16 p0, v14

    move v14, v4

    move-object/from16 v16, v15

    move/from16 v15, p0

    move-object/from16 v18, v6

    move-object/from16 v19, v8

    invoke-direct/range {v9 .. v19}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;ZZLkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iput-object v0, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->L$0:Ljava/lang/Object;

    iput v4, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->I$0:I

    move/from16 v6, p0

    iput v6, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->I$1:I

    iput v5, v2, Lcom/honeyspace/ui/common/parser/DataParser$parseDefaultData$1;->label:I

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;->migrate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_9

    return-object v3

    :cond_9
    move-object v2, v0

    move v3, v4

    move v0, v6

    :goto_4
    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v0, v2, Lcom/honeyspace/ui/common/parser/DataParser;->spaceLayoutXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-direct {v2, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->parseSpaceLayout(Lorg/xmlpull/v1/XmlPullParser;)V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, v2, Lcom/honeyspace/ui/common/parser/DataParser;->dataSanitizer:Lcom/honeyspace/sdk/database/DataSanitizer;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/DataSanitizer;->updateWrongContainerItemsForFold(Z)V

    :cond_a
    return-object v7

    :cond_b
    iget-object v1, v2, Lcom/honeyspace/ui/common/parser/DataParser;->omcOperator:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    iget-object v4, v2, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-virtual {v1, v4}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->loadOmcIfNecessary(Landroid/content/Context;)V

    iget-object v1, v2, Lcom/honeyspace/ui/common/parser/DataParser;->autoInstallsLayout:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;->loadAutoInstall()V

    invoke-direct {v2}, Lcom/honeyspace/ui/common/parser/DataParser;->updateInstallPackage()Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, v2, Lcom/honeyspace/ui/common/parser/DataParser;->installingPackages:Ljava/util/HashMap;

    move v14, v0

    move-object v0, v2

    move v4, v3

    goto :goto_5

    :cond_c
    move v6, v14

    move v14, v6

    :goto_5
    iget-boolean v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v1, :cond_d

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllScreens()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    if-eqz v1, :cond_d

    return-object v7

    :cond_d
    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->initWorkspaceFileName()V

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getWorkspaceLayoutId()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/parser/DataParser;->getParser(Landroid/content/Context;I)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    iget-boolean v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->isFoldableModel:Z

    if-eqz v1, :cond_e

    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->initFrontWorkspaceFileName()V

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getFrontWorkspaceLayoutId()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/parser/DataParser;->getParser(Landroid/content/Context;I)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    :cond_e
    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->initAppsFileName()V

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getAppLayoutId()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/parser/DataParser;->getParser(Landroid/content/Context;I)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    iget-boolean v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v1, :cond_f

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllScreens()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    if-eqz v1, :cond_10

    return-object v7

    :cond_f
    const/4 v2, 0x1

    :cond_10
    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->parseHome()I

    move-result v1

    iget-boolean v3, v0, Lcom/honeyspace/ui/common/parser/DataParser;->isFoldableModel:Z

    if-eqz v3, :cond_13

    if-eqz v4, :cond_11

    iput-boolean v2, v0, Lcom/honeyspace/ui/common/parser/DataParser;->syncFoldableHomeOnlyItemsForPair:Z

    :cond_11
    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->parseFrontHome(I)V

    if-eqz v4, :cond_13

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->getAcrossWorkspacePageId(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v1

    iget-object v2, v0, Lcom/honeyspace/ui/common/parser/DataParser;->foldableHomeOnlyItemsForPair:Ljava/util/HashMap;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "remained foldableHomeOnlyItemsForPair - "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v5, v6, :cond_12

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v3, v1}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    goto :goto_6

    :cond_13
    if-nez v4, :cond_14

    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->parseApps()V

    :cond_14
    iget-boolean v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v1, :cond_15

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    return-object v7

    :cond_15
    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    sget-object v2, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->DEX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    if-eq v1, v2, :cond_16

    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->parseSearch()V

    :cond_16
    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->spaceLayoutXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->parseSpaceLayout(Lorg/xmlpull/v1/XmlPullParser;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/parser/DataParser;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->setFirstLoading(Z)V

    if-nez v14, :cond_17

    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getSharedPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "change_already_completed_pref"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_17
    iget-object v0, v0, Lcom/honeyspace/ui/common/parser/DataParser;->externalFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_7

    :cond_18
    return-object v7
.end method

.method private final parseFolder(Lorg/xmlpull/v1/XmlPullParser;ILjava/lang/String;IIILjava/lang/String;)V
    .locals 12

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v9

    move-object v10, p0

    move-object v11, p1

    :cond_0
    :goto_0
    invoke-direct {p0, p1, v9}, Lcom/honeyspace/ui/common/parser/DataParser;->isLoading(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "favorite"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v0, p0

    move-object v1, p1

    move v2, v9

    move v3, p2

    move-object v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/ui/common/parser/DataParser;->parseFolderFavorite(Lorg/xmlpull/v1/XmlPullParser;IILjava/lang/String;IIILjava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v1, "pairapps"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v2, "screen"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v5

    sget-object v3, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    move v2, v9

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->parsePairAppsShortcut(Lorg/xmlpull/v1/XmlPullParser;ILcom/honeyspace/sdk/database/field/ContainerType;II)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private final parseFolderFavorite(Lorg/xmlpull/v1/XmlPullParser;IILjava/lang/String;IIILjava/lang/String;)V
    .locals 39

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v13, p3

    move-object/from16 v15, p4

    const-string v2, "screen"

    const/4 v3, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v8

    move-object v5, v9

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v14

    const-string v2, "packageName"

    const/4 v10, 0x0

    move-object v3, v10

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const-string v2, "className"

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v12, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getPromisedItemInfo(Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->isValid()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getClassName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, ""

    :cond_1
    invoke-virtual {v0, v12}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->flattenToShortString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    const-string v5, "tag "

    const-string v8, " depth = "

    const-string v9, " "

    move/from16 v10, p2

    invoke-static {v5, v3, v8, v10, v9}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v3, v6, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    const-string v4, "appsXmlParser"

    if-nez v3, :cond_6

    iget-boolean v3, v6, Lcom/honeyspace/ui/common/parser/DataParser;->syncFoldableHomeOnlyItemsForPair:Z

    if-eqz v3, :cond_3

    sget-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-direct {v6, v2, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getMultiDisplayPairItem(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/ContainerType;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0, v13}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    invoke-virtual {v0, v14}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setRank(I)V

    iget-object v1, v6, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_2
    return-void

    :cond_3
    new-instance v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v8, v3

    iget-object v5, v6, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v9

    sget-object v10, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getTitle()Ljava/lang/String;

    move-result-object v11

    const/4 v5, 0x0

    move-object/from16 v38, v12

    move-object v12, v5

    const/4 v5, 0x0

    move/from16 v25, v14

    move v14, v5

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v5

    move-object v15, v5

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getState()Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v21

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    sget-object v5, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    move-object/from16 v29, v5

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const v36, 0x7ceefa8

    const/16 v37, 0x0

    move-object v13, v2

    move/from16 v30, p3

    invoke-direct/range {v8 .. v37}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v8, v6, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v8, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    iget-boolean v8, v6, Lcom/honeyspace/ui/common/parser/DataParser;->needInsertMultiDisplayPositionForHomeOnly:Z

    if-eqz v8, :cond_4

    iget-object v8, v6, Lcom/honeyspace/ui/common/parser/DataParser;->foldableHomeOnlyItemsForPair:Ljava/util/HashMap;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v3

    invoke-direct {v6, v3, v5}, Lcom/honeyspace/ui/common/parser/DataParser;->insertMultiDisplayPosition(ILcom/honeyspace/sdk/database/field/ContainerType;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v3

    invoke-interface {v8, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    iget-object v8, v6, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v8, :cond_5

    invoke-static {v7, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    iget-boolean v8, v6, Lcom/honeyspace/ui/common/parser/DataParser;->isFoldableModel:Z

    if-eqz v8, :cond_7

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v3

    invoke-direct {v6, v3, v5}, Lcom/honeyspace/ui/common/parser/DataParser;->insertMultiDisplayPosition(ILcom/honeyspace/sdk/database/field/ContainerType;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    goto :goto_0

    :cond_5
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_6
    move-object/from16 v38, v12

    :cond_7
    :goto_0
    iget-object v3, v6, Lcom/honeyspace/ui/common/parser/DataParser;->mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    sget-object v5, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->DEX:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    if-eq v3, v5, :cond_e

    const-string v3, "true"

    move-object/from16 v5, p8

    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getState()Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v0

    sget-object v3, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    if-ne v0, v3, :cond_e

    iget-boolean v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v0, :cond_8

    move-object/from16 v0, v38

    invoke-direct {v6, v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->checkActivityInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    if-eqz v0, :cond_8

    return-void

    :cond_8
    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->appsXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_d

    invoke-static {v7, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    new-instance v1, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;

    const/4 v9, 0x1

    const/4 v12, 0x0

    const/16 v13, 0x10

    const/4 v14, 0x0

    move-object v7, v1

    move-object v8, v2

    move-object/from16 v10, p4

    move/from16 v11, p5

    invoke-direct/range {v7 .. v14}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;-><init>(Ljava/lang/String;ZLjava/lang/String;IZILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->insert(Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;)V

    iget-boolean v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v0, :cond_e

    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->applistPostPositionOperator:Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;

    move/from16 v1, p3

    move-object/from16 v3, p4

    invoke-virtual {v0, v3, v1}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->writeFolderIdToPreference(Ljava/lang/String;I)V

    goto/16 :goto_1

    :cond_9
    move/from16 v1, p3

    move-object/from16 v3, p4

    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_c

    invoke-static {v7, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    new-instance v4, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;

    move-object v7, v4

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x3e30

    const/16 v23, 0x0

    move-object v8, v2

    move-object/from16 v11, p4

    move/from16 v14, p5

    move/from16 v15, p6

    move/from16 v16, p7

    invoke-direct/range {v7 .. v23}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v4}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->insert(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V

    iget-boolean v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v0, :cond_e

    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->workspacePostPositionOperator:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v2

    invoke-virtual {v0, v3, v1, v2}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->writeFolderIdToPreference(Ljava/lang/String;II)V

    goto :goto_1

    :cond_a
    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_b

    invoke-static {v7, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    new-instance v4, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    move-object v7, v4

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x3e30

    const/16 v23, 0x0

    move-object v8, v2

    move-object/from16 v11, p4

    move/from16 v14, p5

    move/from16 v15, p6

    move/from16 v16, p7

    invoke-direct/range {v7 .. v23}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v4}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->insert(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    iget-boolean v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v0, :cond_e

    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->workspacePostPositionOperator:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v2

    invoke-virtual {v0, v3, v1, v2}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->writeFolderIdToPreference(Ljava/lang/String;II)V

    goto :goto_1

    :cond_b
    const-string v0, "frontWorkspaceXmlParser"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_c
    const/4 v0, 0x0

    const-string v1, "workspaceXmlParser"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_d
    const/4 v0, 0x0

    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_e
    :goto_1
    return-void
.end method

.method private final parseFrontHome(I)V
    .locals 12

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v1, 0x0

    const-string v2, "frontWorkspaceXmlParser"

    if-eqz v0, :cond_14

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->nextUntilTagStartOrEnd(Lorg/xmlpull/v1/XmlPullParser;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_13

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    :cond_0
    :goto_0
    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v3, :cond_12

    invoke-direct {p0, v3, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->isLoading(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v3

    if-eqz v3, :cond_11

    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v3, :cond_10

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v3, :cond_f

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v5, 0x30f4df

    if-eq v4, v5, :cond_c

    const v5, 0x418a73d2

    if-eq v4, v5, :cond_9

    const v5, 0x48645b13

    if-eq v4, v5, :cond_1

    goto :goto_0

    :cond_1
    const-string v4, "homeGridInfo"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    sget-object v4, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    if-eq v3, v4, :cond_0

    iget-boolean v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    iget-object v5, p0, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v5, :cond_8

    const-string v6, "default"

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    move-object v4, p0

    invoke-static/range {v4 .. v9}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-lez v4, :cond_4

    move v4, v5

    goto :goto_1

    :cond_4
    move v4, v6

    :goto_1
    if-eqz v4, :cond_0

    :try_start_0
    new-instance v4, Ldn/f;

    const-string v7, "x"

    invoke-direct {v4, v7}, Ldn/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ldn/f;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v3, v4}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v4

    :cond_5
    invoke-interface {v4}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v4}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_6

    move v7, v5

    goto :goto_2

    :cond_6
    move v7, v6

    :goto_2
    if-nez v7, :cond_5

    invoke-interface {v4}, Ljava/util/ListIterator;->nextIndex()I

    move-result v4

    add-int/2addr v4, v5

    invoke-static {v3, v4}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v3

    goto :goto_3

    :cond_7
    sget-object v3, Lnm/o;->e:Lnm/o;

    :goto_3
    new-array v4, v6, [Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v4, v3, v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    aget-object v3, v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    const-string v5, "cols"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const-string v5, "rows"

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {p0, v4, v3}, Lcom/honeyspace/ui/common/parser/DataParser;->setFrontHomeGridInfo(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "write default frontHomeGrid exception : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_8
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    const-string v4, "hotseat"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    goto/16 :goto_0

    :cond_a
    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v3, :cond_b

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    sget-object v9, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v10, 0x4

    const/4 v11, 0x0

    move-object v5, p0

    move v7, p1

    invoke-static/range {v5 .. v11}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId$default(Lcom/honeyspace/ui/common/parser/DataParser;Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)I

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/honeyspace/ui/common/parser/DataParser;->parseHotseatChild(Lorg/xmlpull/v1/XmlPullParser;I)V

    goto/16 :goto_0

    :cond_b
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_c
    const-string v4, "home"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    goto/16 :goto_0

    :cond_d
    iget-object v3, p0, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v3, :cond_e

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    sget-object v9, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v10, 0x4

    const/4 v11, 0x0

    move-object v5, p0

    move v7, p1

    invoke-static/range {v5 .. v11}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId$default(Lcom/honeyspace/ui/common/parser/DataParser;Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)I

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/honeyspace/ui/common/parser/DataParser;->parseWorkspaceChild(Lorg/xmlpull/v1/XmlPullParser;I)V

    goto/16 :goto_0

    :cond_e
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_f
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_10
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_11
    return-void

    :cond_12
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_13
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_14
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final parseHome()I
    .locals 12

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v8, 0x0

    const-string v9, "workspaceXmlParser"

    if-eqz v0, :cond_14

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->nextUntilTagStartOrEnd(Lorg/xmlpull/v1/XmlPullParser;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_13

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v10

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->HOME_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0xa

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId$default(Lcom/honeyspace/ui/common/parser/DataParser;Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)I

    move-result v11

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_12

    invoke-direct {p0, v0, v10}, Lcom/honeyspace/ui/common/parser/DataParser;->isLoading(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_10

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_f

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x30f4df

    if-eq v1, v2, :cond_c

    const v2, 0x418a73d2

    if-eq v1, v2, :cond_9

    const v2, 0x48645b13

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "homeGridInfo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->mode:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    sget-object v1, Lcom/honeyspace/ui/common/parser/DataParser$ModeType;->EASY:Lcom/honeyspace/ui/common/parser/DataParser$ModeType;

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v2, :cond_8

    const-string v3, "default"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_4

    move v1, v2

    goto :goto_1

    :cond_4
    move v1, v3

    :goto_1
    if-eqz v1, :cond_0

    :try_start_0
    new-instance v1, Ldn/f;

    const-string v4, "x"

    invoke-direct {v1, v4}, Ldn/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ldn/f;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v1

    :cond_5
    invoke-interface {v1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_6

    move v4, v2

    goto :goto_2

    :cond_6
    move v4, v3

    :goto_2
    if-nez v4, :cond_5

    invoke-interface {v1}, Ljava/util/ListIterator;->nextIndex()I

    move-result v1

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    goto :goto_3

    :cond_7
    sget-object v0, Lnm/o;->e:Lnm/o;

    :goto_3
    new-array v1, v3, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v1, v0, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "cols"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "rows"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v1, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->setHomeGridInfo(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "write default homeGrid exception : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_8
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_9
    const-string v1, "hotseat"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_0

    :cond_a
    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_b

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object v1, p0

    move v3, v11

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId$default(Lcom/honeyspace/ui/common/parser/DataParser;Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->parseHotseatChild(Lorg/xmlpull/v1/XmlPullParser;I)V

    goto/16 :goto_0

    :cond_b
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_c
    const-string v1, "home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_0

    :cond_d
    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_e

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object v1, p0

    move v3, v11

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId$default(Lcom/honeyspace/ui/common/parser/DataParser;Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->parseWorkspaceChild(Lorg/xmlpull/v1/XmlPullParser;I)V

    goto/16 :goto_0

    :cond_e
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_f
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_10
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_11
    return v11

    :cond_12
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_13
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_14
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8
.end method

.method private final parseHotseatChild(Lorg/xmlpull/v1/XmlPullParser;I)V
    .locals 39

    move-object/from16 v8, p0

    iget-boolean v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "parseHotseatChild, container = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v7, p2

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v6

    move-object/from16 v15, p1

    :goto_0
    invoke-direct {v8, v15, v6}, Lcom/honeyspace/ui/common/parser/DataParser;->isLoading(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x4ba2e392

    if-eq v1, v2, :cond_5

    const v2, 0x3761304c

    if-eq v1, v2, :cond_3

    const v2, 0x3ea1c99c

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "favorite"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-direct/range {p0 .. p2}, Lcom/honeyspace/ui/common/parser/DataParser;->parseHotseatFavorite(Lorg/xmlpull/v1/XmlPullParser;I)V

    goto :goto_0

    :cond_3
    const-string v1, "pairapps"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const-string v2, "screen"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v5

    sget-object v3, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    move v2, v6

    move/from16 v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->parsePairAppsShortcut(Lorg/xmlpull/v1/XmlPullParser;ILcom/honeyspace/sdk/database/field/ContainerType;II)V

    goto :goto_0

    :cond_5
    const-string v1, "folder"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    const-string v2, "screen"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v26

    const-string v2, "title"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object v12, v3

    iget-object v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v2

    move v10, v2

    iget-object v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    new-instance v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v9, v1

    sget-object v11, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v4, 0x0

    move v15, v4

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

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    sget-object v30, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const v37, 0x7c2fff8

    const/16 v38, 0x0

    move/from16 v31, p2

    invoke-direct/range {v9 .. v38}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v9, -0x1

    const-string v10, "false"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v11, v6

    move v6, v9

    move-object v7, v10

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->parseFolder(Lorg/xmlpull/v1/XmlPullParser;ILjava/lang/String;IIILjava/lang/String;)V

    move-object/from16 v15, p1

    move/from16 v7, p2

    move v6, v11

    goto/16 :goto_0

    :cond_7
    move-object/from16 v15, p1

    move/from16 v7, p2

    goto/16 :goto_0

    :cond_8
    return-void
.end method

.method private final parseHotseatFavorite(Lorg/xmlpull/v1/XmlPullParser;I)V
    .locals 37

    move-object/from16 v6, p0

    move/from16 v12, p2

    const-string v2, "screen"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v15

    const-string v2, "packageName"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v2, "className"

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v7, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getPromisedItemInfo(Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->isValid()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, v7}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->flattenToShortString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "hotseat app "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v2, v6, Lcom/honeyspace/ui/common/parser/DataParser;->syncFoldableHomeOnlyItemsForPair:Z

    if-eqz v2, :cond_2

    sget-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-direct {v6, v1, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getMultiDisplayPairItem(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/ContainerType;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v12}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    invoke-virtual {v0, v15}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setRank(I)V

    iget-object v1, v6, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_1
    return-void

    :cond_2
    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v7, v2

    iget-object v3, v6, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v8

    sget-object v9, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getTitle()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v13, 0x0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v14

    const/4 v3, 0x0

    move v4, v15

    move-object v15, v3

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getState()Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v20

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    sget-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    move-object/from16 v28, v0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const v35, 0x7ceefa8

    const/16 v36, 0x0

    move-object v12, v1

    move/from16 v24, v4

    move/from16 v29, p2

    invoke-direct/range {v7 .. v36}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v3, v6, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    iget-boolean v3, v6, Lcom/honeyspace/ui/common/parser/DataParser;->needInsertMultiDisplayPositionForHomeOnly:Z

    if-eqz v3, :cond_3

    iget-object v3, v6, Lcom/honeyspace/ui/common/parser/DataParser;->foldableHomeOnlyItemsForPair:Ljava/util/HashMap;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    invoke-direct {v6, v2, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->insertMultiDisplayPosition(ILcom/honeyspace/sdk/database/field/ContainerType;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v0

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-void
.end method

.method private final parseItemGroupLayout(Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 20

    new-instance v15, Lcom/honeyspace/sdk/HoneyPositionData;

    move-object v0, v15

    const-string v3, "positionX"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getFloatValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;FILjava/lang/Object;)F

    move-result v1

    const-string v4, "positionY"

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    move-object/from16 v2, p0

    move-object/from16 v3, p2

    invoke-static/range {v2 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->getFloatValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;FILjava/lang/Object;)F

    move-result v2

    const-string v5, "width"

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p2

    invoke-static/range {v3 .. v8}, Lcom/honeyspace/ui/common/parser/DataParser;->getFloatValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;FILjava/lang/Object;)F

    move-result v3

    const-string v6, "height"

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    move-object/from16 v4, p0

    move-object/from16 v5, p2

    invoke-static/range {v4 .. v9}, Lcom/honeyspace/ui/common/parser/DataParser;->getFloatValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;FILjava/lang/Object;)F

    move-result v4

    const-string v7, "marginLeft"

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    move-object/from16 v5, p0

    move-object/from16 v6, p2

    invoke-static/range {v5 .. v10}, Lcom/honeyspace/ui/common/parser/DataParser;->getFloatValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;FILjava/lang/Object;)F

    move-result v5

    const-string v8, "marginTop"

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    invoke-static/range {v6 .. v11}, Lcom/honeyspace/ui/common/parser/DataParser;->getFloatValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;FILjava/lang/Object;)F

    move-result v6

    const-string v9, "marginRight"

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object/from16 v7, p0

    move-object/from16 v8, p2

    invoke-static/range {v7 .. v12}, Lcom/honeyspace/ui/common/parser/DataParser;->getFloatValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;FILjava/lang/Object;)F

    move-result v7

    const-string v10, "marginBottom"

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x0

    move-object/from16 v8, p0

    move-object/from16 v9, p2

    invoke-static/range {v8 .. v13}, Lcom/honeyspace/ui/common/parser/DataParser;->getFloatValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;FILjava/lang/Object;)F

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object/from16 v19, v15

    move/from16 v15, v16

    const v17, 0xff00

    const/16 v18, 0x0

    invoke-direct/range {v0 .. v18}, Lcom/honeyspace/sdk/HoneyPositionData;-><init>(FFFFFFFFFFFFFFFFILkotlin/jvm/internal/f;)V

    move-object/from16 v0, p1

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->setPositionData(Lcom/honeyspace/sdk/HoneyPositionData;)V

    return-void
.end method

.method private final parsePairAppsShortcut(Lorg/xmlpull/v1/XmlPullParser;ILcom/honeyspace/sdk/database/field/ContainerType;II)V
    .locals 43

    move-object/from16 v6, p0

    iget-boolean v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v2, "components"

    const/4 v3, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v9

    move-object v5, v10

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ";"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v11

    const-string v2, "x"

    const/4 v12, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v32

    const-string v2, "y"

    move v3, v12

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v33

    const-string v2, "orientation"

    const/4 v3, 0x0

    move v4, v7

    move-object v5, v8

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v6, v11, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->makeStringForIntent(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v2

    const-string v3, "tag "

    const-string v4, " depth = "

    const-string v5, " "

    move/from16 v7, p2

    invoke-static {v3, v0, v4, v7, v5}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v6, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v13, v2

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v14

    sget-object v15, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    const/16 v16, 0x0

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v17

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v18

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

    const/16 v31, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const v41, 0x7c2ffe4

    const/16 v42, 0x0

    move/from16 v30, p5

    move-object/from16 v34, p3

    move/from16 v35, p4

    invoke-direct/range {v13 .. v42}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void
.end method

.method private final parseSearch()V
    .locals 8

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->FINDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    const/16 v3, -0xa

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->insertItemGroupWithNewId$default(Lcom/honeyspace/ui/common/parser/DataParser;Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)I

    return-void
.end method

.method private final parseSkip(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    :goto_0
    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->isLoading(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final parseSpaceLayout(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 7

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->nextUntilTagStartOrEnd(Lorg/xmlpull/v1/XmlPullParser;)V

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    :cond_0
    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->isLoading(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v1}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    iget-boolean v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->isFoldableModel:Z

    if-eqz v2, :cond_1

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v4, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "parser.name"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4, v5, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-direct {p0, v4, p1}, Lcom/honeyspace/ui/common/parser/DataParser;->parseItemGroupLayout(Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lorg/xmlpull/v1/XmlPullParser;)V

    iget-object v4, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-interface {v4, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private final parseWorkspaceChild(Lorg/xmlpull/v1/XmlPullParser;I)V
    .locals 49

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "parseWorkspaceChild, workspace = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_c

    invoke-static {v9, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    :goto_0
    move-object v11, v0

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v11, v0, :cond_1

    const/16 v0, 0x401

    goto :goto_1

    :cond_1
    const/16 v0, 0x400

    :goto_1
    new-instance v12, Landroid/appwidget/AppWidgetHost;

    iget-object v1, v8, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-direct {v12, v1, v0}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v13

    :cond_2
    :goto_2
    invoke-direct {v8, v9, v13}, Lcom/honeyspace/ui/common/parser/DataParser;->isLoading(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :goto_3
    move-object v0, v9

    move/from16 v44, v13

    goto/16 :goto_7

    :sswitch_0
    const-string v1, "favorite"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-direct {v8, v9, v10, v11}, Lcom/honeyspace/ui/common/parser/DataParser;->parseWorkspaceFavorite(Lorg/xmlpull/v1/XmlPullParser;ILcom/honeyspace/sdk/database/field/DisplayType;)V

    goto :goto_2

    :sswitch_1
    const-string v1, "pairapps"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    const-string v2, "screen"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v2

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move/from16 v1, p2

    move-object v3, v11

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId$default(Lcom/honeyspace/ui/common/parser/DataParser;IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;ILjava/lang/Object;)I

    move-result v4

    sget-object v3, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move v2, v13

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->parsePairAppsShortcut(Lorg/xmlpull/v1/XmlPullParser;ILcom/honeyspace/sdk/database/field/ContainerType;II)V

    goto :goto_3

    :sswitch_2
    const-string v1, "folder"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    const-string v2, "screen"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v7

    const-string v2, "title"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    const-string v2, "x"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v15

    const-string v2, "y"

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v6

    iget-boolean v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v0, :cond_9

    iget-boolean v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->syncFoldableHomeOnlyItemsForPair:Z

    if-eqz v0, :cond_7

    iget-object v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->foldableHomeOnlyItemsForPair:Ljava/util/HashMap;

    invoke-virtual {v0, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    if-eqz v5, :cond_6

    const/4 v4, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p2

    move v2, v7

    move-object v3, v11

    move-object v7, v5

    move/from16 v5, v16

    move/from16 v44, v13

    move v13, v6

    move-object/from16 v6, v17

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId$default(Lcom/honeyspace/ui/common/parser/DataParser;IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;ILjava/lang/Object;)I

    move-result v0

    invoke-virtual {v7, v0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    invoke-virtual {v7, v15, v13}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setPosition(II)V

    iget-object v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    iget-object v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->foldableHomeOnlyItemsForPair:Ljava/util/HashMap;

    invoke-virtual {v0, v14}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    goto :goto_4

    :cond_6
    move/from16 v44, v13

    :goto_4
    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/parser/DataParser;->parseSkip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto/16 :goto_8

    :cond_7
    move/from16 v44, v13

    move v13, v6

    iget-object v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v45

    move/from16 v46, v15

    move/from16 v15, v45

    new-instance v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v5, v14

    move-object v14, v6

    sget-object v16, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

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

    const/16 v31, 0x0

    const/16 v32, 0x0

    sget-object v4, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    move-object/from16 v35, v4

    const/16 v17, 0x0

    const/16 v33, 0x8

    const/16 v34, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p2

    move v2, v7

    move-object v3, v11

    move-object/from16 v47, v4

    move-object/from16 v4, v17

    move-object/from16 v48, v5

    move/from16 v5, v33

    move-object v9, v6

    move-object/from16 v6, v34

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId$default(Lcom/honeyspace/ui/common/parser/DataParser;IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;ILjava/lang/Object;)I

    move-result v36

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const v42, 0x7c3fff8

    const/16 v43, 0x0

    move-object/from16 v17, v48

    move/from16 v33, v46

    move/from16 v34, v13

    invoke-direct/range {v14 .. v43}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v9}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    iget-boolean v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->needInsertMultiDisplayPositionForHomeOnly:Z

    if-eqz v0, :cond_8

    iget-object v0, v8, Lcom/honeyspace/ui/common/parser/DataParser;->foldableHomeOnlyItemsForPair:Ljava/util/HashMap;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v1

    move-object/from16 v2, v47

    invoke-direct {v8, v1, v2}, Lcom/honeyspace/ui/common/parser/DataParser;->insertMultiDisplayPosition(ILcom/honeyspace/sdk/database/field/ContainerType;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v1

    move-object/from16 v6, v48

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_8
    move-object/from16 v6, v48

    goto :goto_5

    :cond_9
    move/from16 v44, v13

    move/from16 v46, v15

    move v13, v6

    move-object v6, v14

    const/4 v0, -0x1

    move/from16 v45, v0

    :goto_5
    const-string v2, "postPosition"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    move/from16 v2, v45

    move-object v3, v6

    move v4, v7

    move/from16 v5, v46

    move v6, v13

    move-object v7, v9

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->parseFolder(Lorg/xmlpull/v1/XmlPullParser;ILjava/lang/String;IIILjava/lang/String;)V

    goto :goto_6

    :sswitch_3
    move/from16 v44, v13

    const-string v1, "appwidget"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    :goto_6
    move-object/from16 v9, p1

    goto :goto_8

    :cond_a
    move-object/from16 v0, p1

    invoke-direct {v8, v0, v10, v11, v12}, Lcom/honeyspace/ui/common/parser/DataParser;->parseAppWidget(Lorg/xmlpull/v1/XmlPullParser;ILcom/honeyspace/sdk/database/field/DisplayType;Landroid/appwidget/AppWidgetHost;)V

    :goto_7
    move-object v9, v0

    :goto_8
    move/from16 v13, v44

    goto/16 :goto_2

    :cond_b
    return-void

    :cond_c
    const-string v0, "workspaceXmlParser"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :sswitch_data_0
    .sparse-switch
        -0x69cd085b -> :sswitch_3
        -0x4ba2e392 -> :sswitch_2
        0x3761304c -> :sswitch_1
        0x3ea1c99c -> :sswitch_0
    .end sparse-switch
.end method

.method private final parseWorkspaceFavorite(Lorg/xmlpull/v1/XmlPullParser;ILcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 45

    move-object/from16 v7, p0

    move-object/from16 v6, p1

    const-string v2, "screen"

    const/4 v3, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v8

    move-object v5, v9

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v11

    const-string v2, "packageName"

    const/4 v10, 0x0

    move-object v3, v10

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const-string v2, "className"

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-string v2, "x"

    const/4 v13, 0x0

    move v3, v13

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v15

    const-string v2, "y"

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getIntValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v8

    invoke-direct {v7, v12, v10}, Lcom/honeyspace/ui/common/parser/DataParser;->getPromisedItemInfo(Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v9}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getClassName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, ""

    :cond_1
    move-object v10, v0

    invoke-virtual {v9, v12}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->flattenToShortString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v2, "hidden"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getHiddenValue(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v0

    const-string v1, "parseWorkspaceFavorite : "

    const-string v2, ", "

    invoke-static {v1, v13, v2, v15, v2}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v1, v7, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v1, :cond_4

    iget-boolean v1, v7, Lcom/honeyspace/ui/common/parser/DataParser;->syncFoldableHomeOnlyItemsForPair:Z

    if-eqz v1, :cond_3

    sget-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-direct {v7, v13, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getMultiDisplayPairItem(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/ContainerType;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v9

    if-eqz v9, :cond_2

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p2

    move v2, v11

    move-object/from16 v3, p3

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId$default(Lcom/honeyspace/ui/common/parser/DataParser;IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;ILjava/lang/Object;)I

    move-result v0

    invoke-virtual {v9, v0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    invoke-virtual {v9, v15, v8}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setPosition(II)V

    iget-object v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v9}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_2
    return-void

    :cond_3
    new-instance v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v14, v1

    iget-object v2, v7, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v2

    move/from16 v44, v15

    move v15, v2

    sget-object v16, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getTitle()Ljava/lang/String;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v20, 0x0

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v21

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getState()Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v27

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    move-object/from16 v35, v2

    move/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct {v7, v3, v11, v4, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->getPageId(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/HiddenType;)I

    move-result v36

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const v42, 0x7c3cfa8

    const/16 v43, 0x0

    move-object/from16 v19, v13

    move-object/from16 v28, v0

    move/from16 v33, v44

    move/from16 v34, v8

    invoke-direct/range {v14 .. v43}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    iget-boolean v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->needInsertMultiDisplayPositionForHomeOnly:Z

    if-eqz v0, :cond_5

    iget-object v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->foldableHomeOnlyItemsForPair:Ljava/util/HashMap;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v1

    invoke-direct {v7, v1, v2}, Lcom/honeyspace/ui/common/parser/DataParser;->insertMultiDisplayPosition(ILcom/honeyspace/sdk/database/field/ContainerType;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v1

    invoke-interface {v0, v13, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    move/from16 v44, v15

    :cond_5
    :goto_0
    const-string v2, "postPosition"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "true"

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getState()Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    if-ne v0, v1, :cond_a

    iget-boolean v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    if-nez v0, :cond_6

    invoke-direct {v7, v12, v10}, Lcom/honeyspace/ui/common/parser/DataParser;->checkActivityInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    if-eqz v0, :cond_6

    return-void

    :cond_6
    iget-object v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->workspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    invoke-static {v6, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    new-instance v1, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;

    move-object v10, v1

    const/4 v12, 0x0

    const/4 v2, 0x1

    move-object v3, v13

    move v13, v2

    const/4 v14, 0x0

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x3e38

    const/16 v26, 0x0

    move v2, v11

    move-object v11, v3

    move/from16 v17, v2

    move/from16 v18, v44

    move/from16 v19, v8

    invoke-direct/range {v10 .. v26}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->insert(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V

    goto :goto_1

    :cond_7
    move v2, v11

    move-object v3, v13

    iget-object v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->frontWorkspaceXmlParser:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_8

    invoke-static {v6, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, v7, Lcom/honeyspace/ui/common/parser/DataParser;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    new-instance v1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    move-object v10, v1

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x3e38

    const/16 v26, 0x0

    move-object v11, v3

    move/from16 v17, v2

    move/from16 v18, v44

    move/from16 v19, v8

    invoke-direct/range {v10 .. v26}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->insert(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    goto :goto_1

    :cond_8
    const-string v0, "frontWorkspaceXmlParser"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    const-string v0, "workspaceXmlParser"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_a
    :goto_1
    return-void
.end method

.method private final reloadPostPosition(Z)V
    .locals 7

    sget-object v0, Lcom/honeyspace/common/constants/ParserConstants;->Companion:Lcom/honeyspace/common/constants/ParserConstants$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/constants/ParserConstants$Companion;->isSupportLayoutForOMC()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->omcLayout:Lcom/honeyspace/common/omc/OMCLayout;

    invoke-virtual {v0}, Lcom/honeyspace/common/omc/OMCLayout;->reset()V

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->workspacePostPositionOperator:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    invoke-virtual {v0, p1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->isReloadNeeded(Z)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    const-string v3, "reloadPostPosition"

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->loadPostPositionOnly:Z

    invoke-direct {p0}, Lcom/honeyspace/ui/common/parser/DataParser;->removeOmcItem()V

    :cond_1
    return-void
.end method

.method private final removeOmcItem()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllHoneyData()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v3

    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->OMC_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v4

    if-ne v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_0

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->dataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string v3, "remove omc item by noFDR"

    invoke-interface {v2, v1, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    return-void
.end method

.method private final setAppsGridInfo(II)V
    .locals 12

    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    const-string v0, "setAppsGridInfo cols : "

    const-string v3, " rows : "

    invoke-static {v0, p1, v3, p2}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v11, 0x0

    move-object v0, p0

    move-object v6, v11

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->preference:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0, p1, p2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->setDefaultAppsGrid(II)V

    iget-object v6, p0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lcom/honeyspace/ui/common/parser/DataParser$setAppsGridInfo$1;

    const/4 v0, 0x0

    invoke-direct {v9, p0, p1, p2, v0}, Lcom/honeyspace/ui/common/parser/DataParser$setAppsGridInfo$1;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;IILkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final setFrontHomeGridInfo(II)V
    .locals 12

    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    const-string v0, "setFrontHomeGridInfo cols : "

    const-string v3, " rows : "

    invoke-static {v0, p1, v3, p2}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v11, 0x0

    move-object v0, p0

    move-object v6, v11

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->preference:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0, p1, p2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->setDefaultFrontHomeGrid(II)V

    iget-object v6, p0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;

    const/4 v0, 0x0

    invoke-direct {v9, p0, p1, p2, v0}, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;IILkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final setHomeGridInfo(II)V
    .locals 12

    iget-object v1, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    const-string v0, "setHomeGridInfo cols : "

    const-string v3, " rows : "

    invoke-static {v0, p1, v3, p2}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v11, 0x0

    move-object v0, p0

    move-object v6, v11

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->preference:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0, p1, p2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->setDefaultHomeGrid(II)V

    iget-object v6, p0, Lcom/honeyspace/ui/common/parser/DataParser;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lcom/honeyspace/ui/common/parser/DataParser$setHomeGridInfo$1;

    const/4 v0, 0x0

    invoke-direct {v9, p0, p1, p2, v0}, Lcom/honeyspace/ui/common/parser/DataParser$setHomeGridInfo$1;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;IILkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final updateInstallPackage()Ljava/util/HashMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Lcom/honeyspace/sdk/source/entity/PackageKey;",
            "Landroid/content/pm/PackageInstaller$SessionInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/InstallSessionHelper;->getActiveSessions()Ljava/util/HashMap;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/parser/DataParser$updateInstallPackage$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/parser/DataParser$updateInstallPackage$1;-><init>(Ljava/lang/Object;)V

    new-instance p0, Lcom/honeyspace/ui/common/f;

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Lcom/honeyspace/ui/common/f;-><init>(Lum/e;I)V

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->forEach(Ljava/util/function/BiConsumer;)V

    return-object v0
.end method

.method private static final updateInstallPackage$lambda$5(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1, p2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final updatePromisedItemAsPAI(Ljava/lang/String;Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->installingPackages:Ljava/util/HashMap;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    if-eqz p1, :cond_0

    new-instance v1, Lcom/honeyspace/sdk/source/entity/PackageKey;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    const-string v3, "myUserHandle()"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, p1, v2}, Lcom/honeyspace/sdk/source/entity/PackageKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    :cond_0
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/PackageInstaller$SessionInfo;

    const-string v0, ""

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppIcon()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setIcon(Landroid/graphics/Bitmap;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/IconSource;->getDefaultIcon()Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setIcon(Landroid/graphics/Bitmap;)V

    :cond_1
    iget-object p0, p1, Landroid/content/pm/PackageInstaller$SessionInfo;->appLabel:Ljava/lang/CharSequence;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    move-object v0, p0

    :cond_3
    :goto_0
    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setTitle(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/IconSource;->getDefaultIcon()Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setIcon(Landroid/graphics/Bitmap;)V

    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setTitle(Ljava/lang/String;)V

    :goto_1
    sget-object p0, Lcom/honeyspace/sdk/source/entity/IconState;->AUTOINSTALL:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p2, p0}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->setState(Lcom/honeyspace/sdk/source/entity/IconState;)V

    return-void

    :cond_5
    const-string p0, "installingPackages"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final waitLoading()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->parsingJob:Lkotlinx/coroutines/Job;

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$waitLoading$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/DataParser$waitLoading$1;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x1

    invoke-static {v1, v0, p0, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method


# virtual methods
.method public final fillDefaultData()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/parser/DataParser;->waitLoading()V

    return-void
.end method

.method public getHiddenApps()Ljava/util/HashMap;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Landroid/content/ComponentName;",
            "Lcom/honeyspace/sdk/database/field/HiddenType;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/honeyspace/ui/common/parser/DataParser;->initAppsFileName()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/parser/DataParser;->getAppLayoutId()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/parser/DataParser;->getParser(Landroid/content/Context;I)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/parser/DataParser;->nextUntilTagStartOrEnd(Lorg/xmlpull/v1/XmlPullParser;)V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v8

    :cond_0
    :goto_0
    invoke-direct {p0, v0, v8}, Lcom/honeyspace/ui/common/parser/DataParser;->isLoading(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "favorite"

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v4, "packageName"

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, v0

    invoke-static/range {v2 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const-string v4, "className"

    invoke-static/range {v2 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-string v4, "hidden"

    invoke-static/range {v2 .. v7}, Lcom/honeyspace/ui/common/parser/DataParser;->getStringValue$default(Lcom/honeyspace/ui/common/parser/DataParser;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/parser/DataParser;->getHiddenValue(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/database/field/HiddenType;->XML:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v2, v3, :cond_1

    sget-object v3, Lcom/honeyspace/sdk/database/field/HiddenType;->TSS:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-ne v2, v3, :cond_0

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Hidden app for restore : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v3, Landroid/content/ComponentName;

    invoke-direct {v3, v9, v10}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/honeyspace/common/utils/BnrUtils;->resetRestoreHidden(Landroid/content/Context;)V

    return-object v1
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser;->tag:Ljava/lang/String;

    return-object p0
.end method
