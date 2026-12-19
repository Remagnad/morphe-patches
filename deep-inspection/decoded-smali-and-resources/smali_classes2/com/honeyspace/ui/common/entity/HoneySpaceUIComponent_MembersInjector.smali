.class public final Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;",
        ">;"
    }
.end annotation


# instance fields
.field private final autoInstallsLayoutProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;",
            ">;"
        }
    .end annotation
.end field

.field private final backgroundManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/BackgroundManager;",
            ">;"
        }
    .end annotation
.end field

.field private final broadcastDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final dbDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final deviceStatusSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            ">;"
        }
    .end annotation
.end field

.field private final dvfsManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/boost/DvfsManager;",
            ">;"
        }
    .end annotation
.end field

.field private final folderStyleProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/FolderStyle;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyActionControllerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyActionController;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyFactoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyFactory;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyScreenManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySharedDataProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySpaceInfoProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySpaceScopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySpaceSingleDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySystemControllerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySystemSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;"
        }
    .end annotation
.end field

.field private final inflateDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final mainDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final omcOperatorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;",
            ">;"
        }
    .end annotation
.end field

.field private final quickOptionUtilProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;",
            ">;"
        }
    .end annotation
.end field

.field private final restoredAppLauncherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;",
            ">;"
        }
    .end annotation
.end field

.field private final shortcutDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;"
        }
    .end annotation
.end field

.field private final systemControllerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyFactory;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyActionController;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/boost/DvfsManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/FolderStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/BackgroundManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher;",
            ">;)V"
        }
    .end annotation

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;

    move-object v1, p2

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeyFactoryProvider:Ljavax/inject/Provider;

    move-object v1, p3

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeyScreenManagerProvider:Ljavax/inject/Provider;

    move-object v1, p4

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeyActionControllerProvider:Ljavax/inject/Provider;

    move-object v1, p5

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySystemControllerProvider:Ljavax/inject/Provider;

    move-object v1, p6

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->omcOperatorProvider:Ljavax/inject/Provider;

    move-object v1, p7

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->autoInstallsLayoutProvider:Ljavax/inject/Provider;

    move-object v1, p8

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->systemControllerProvider:Ljavax/inject/Provider;

    move-object v1, p9

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySpaceScopeProvider:Ljavax/inject/Provider;

    move-object v1, p10

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySpaceSingleDispatcherProvider:Ljavax/inject/Provider;

    move-object v1, p11

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->inflateDispatcherProvider:Ljavax/inject/Provider;

    move-object v1, p12

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->dbDispatcherProvider:Ljavax/inject/Provider;

    move-object v1, p13

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->mainDispatcherProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySystemSourceProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->quickOptionUtilProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->dvfsManagerProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->restoredAppLauncherProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->folderStyleProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->shortcutDataSourceProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySpaceInfoProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeyDataSourceProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySharedDataProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p23

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->backgroundManagerProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p24

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->deviceStatusSourceProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p25

    iput-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->broadcastDispatcherProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyFactory;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyActionController;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/boost/DvfsManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/FolderStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/BackgroundManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move-object/from16 v16, p15

    move-object/from16 v17, p16

    move-object/from16 v18, p17

    move-object/from16 v19, p18

    move-object/from16 v20, p19

    move-object/from16 v21, p20

    move-object/from16 v22, p21

    move-object/from16 v23, p22

    move-object/from16 v24, p23

    move-object/from16 v25, p24

    new-instance v26, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;

    move-object/from16 v0, v26

    invoke-direct/range {v0 .. v25}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v26
.end method

.method public static injectAutoInstallsLayout(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->autoInstallsLayout:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    return-void
.end method

.method public static injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/BackgroundManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    return-void
.end method

.method public static injectBroadcastDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/utils/BroadcastDispatcher;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    return-void
.end method

.method public static injectDbDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->dbDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    return-void
.end method

.method public static injectDeviceStatusSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    return-void
.end method

.method public static injectDvfsManager(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/boost/DvfsManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->dvfsManager:Lcom/honeyspace/common/boost/DvfsManager;

    return-void
.end method

.method public static injectFolderStyle(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/ui/common/model/FolderStyle;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;

    return-void
.end method

.method public static injectHoneyActionController(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneyActionController;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->honeyActionController:Lcom/honeyspace/sdk/HoneyActionController;

    return-void
.end method

.method public static injectHoneyDataSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/database/HoneyDataSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    return-void
.end method

.method public static injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneyFactory;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->honeyFactory:Lcom/honeyspace/sdk/HoneyFactory;

    return-void
.end method

.method public static injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneyScreenManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-void
.end method

.method public static injectHoneySharedData(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    return-void
.end method

.method public static injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/di/HoneySpaceInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->honeySpaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    return-void
.end method

.method public static injectHoneySpaceScope(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public static injectHoneySpaceSingleDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->honeySpaceSingleDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    return-void
.end method

.method public static injectHoneySystemController(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySystemController;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;

    return-void
.end method

.method public static injectHoneySystemSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    return-void
.end method

.method public static injectInflateDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->inflateDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    return-void
.end method

.method public static injectMainDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-void
.end method

.method public static injectOmcOperator(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->omcOperator:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    return-void
.end method

.method public static injectQuickOptionUtil(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    return-void
.end method

.method public static injectRestoredAppLauncher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->restoredAppLauncher:Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;

    return-void
.end method

.method public static injectShortcutDataSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    return-void
.end method

.method public static injectSystemController(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySystemController;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->systemController:Lcom/honeyspace/sdk/HoneySystemController;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeyFactoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneyFactory;)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeyScreenManagerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    .line 5
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeyActionControllerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyActionController;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneyActionController(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneyActionController;)V

    .line 6
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySystemControllerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySystemController(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySystemController;)V

    .line 7
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->omcOperatorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectOmcOperator(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;)V

    .line 8
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->autoInstallsLayoutProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectAutoInstallsLayout(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;)V

    .line 9
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->systemControllerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectSystemController(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySystemController;)V

    .line 10
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySpaceScopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySpaceScope(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/CoroutineScope;)V

    .line 11
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySpaceSingleDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySpaceSingleDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;)V

    .line 12
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->inflateDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectInflateDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;)V

    .line 13
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->dbDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectDbDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;)V

    .line 14
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->mainDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectMainDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/CoroutineDispatcher;)V

    .line 15
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySystemSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySystemSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySystemSource;)V

    .line 16
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->quickOptionUtilProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectQuickOptionUtil(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V

    .line 17
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->dvfsManagerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/boost/DvfsManager;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectDvfsManager(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/boost/DvfsManager;)V

    .line 18
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->restoredAppLauncherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectRestoredAppLauncher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;)V

    .line 19
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->folderStyleProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/model/FolderStyle;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectFolderStyle(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/ui/common/model/FolderStyle;)V

    .line 20
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->shortcutDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectShortcutDataSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V

    .line 21
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySpaceInfoProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    .line 22
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeyDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneyDataSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/database/HoneyDataSource;)V

    .line 23
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->honeySharedDataProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySharedData(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySharedData;)V

    .line 24
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->backgroundManagerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/BackgroundManager;)V

    .line 25
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->deviceStatusSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectDeviceStatusSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V

    .line 26
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->broadcastDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectBroadcastDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/utils/BroadcastDispatcher;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;)V

    return-void
.end method
