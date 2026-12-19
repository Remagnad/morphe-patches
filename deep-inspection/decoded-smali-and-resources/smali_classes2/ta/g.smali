.class public abstract Lta/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# direct methods
.method public static a()Lcom/honeyspace/core/repository/k0;
    .locals 1

    new-instance v0, Lcom/honeyspace/core/repository/k0;

    invoke-direct {v0}, Lcom/honeyspace/core/repository/k0;-><init>()V

    return-object v0
.end method

.method public static b()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    invoke-direct {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;-><init>()V

    return-object v0
.end method

.method public static c(Landroid/content/Context;Lia/a;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/model/StatusLoggingHelper;Lcom/honeyspace/sdk/source/GamePackageSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySystemSource;)Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;
    .locals 20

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

    new-instance v19, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-object/from16 v0, v19

    invoke-direct/range {v0 .. v18}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;-><init>(Landroid/content/Context;Lia/a;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/model/StatusLoggingHelper;Lcom/honeyspace/sdk/source/GamePackageSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v19
.end method

.method public static d(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneySharedData;)Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneySharedData;)V

    return-object v0
.end method

.method public static e(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lmb/a;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/sdk/source/RecentTaskDataSource;)Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;
    .locals 13

    new-instance v12, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lmb/a;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/sdk/source/RecentTaskDataSource;)V

    return-object v12
.end method

.method public static f(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/common/utils/SupportedGridStyle;Lcom/honeyspace/common/log/SALogging;)Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;
    .locals 8

    new-instance v7, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/common/utils/SupportedGridStyle;Lcom/honeyspace/common/log/SALogging;)V

    return-object v7
.end method

.method public static g(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/model/ChangeMessage;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lgc/a;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/common/di/HoneySpaceInfo;Lgc/b;Lcom/honeyspace/ui/common/model/ChangeDialer;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcc/f;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/ExternalMethodEventSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/sdk/HoneySystemController;Lcc/c;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/sdk/source/AppTimerDataSource;)Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;
    .locals 33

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

    move-object/from16 v26, p25

    move-object/from16 v27, p26

    move-object/from16 v28, p27

    move-object/from16 v29, p28

    move-object/from16 v30, p29

    move-object/from16 v31, p30

    new-instance v32, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    move-object/from16 v0, v32

    invoke-direct/range {v0 .. v31}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/model/ChangeMessage;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lgc/a;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/common/di/HoneySpaceInfo;Lgc/b;Lcom/honeyspace/ui/common/model/ChangeDialer;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcc/f;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/ExternalMethodEventSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/sdk/HoneySystemController;Lcc/c;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/sdk/source/AppTimerDataSource;)V

    return-object v32
.end method

.method public static h(Landroid/content/Context;Lgc/b;Lgc/a;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/BadgeDataSource;Lcc/f;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/common/log/SALogging;Lcc/c;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/common/reflection/UserManagerReflection;)Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;
    .locals 16

    new-instance v15, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    move-object v0, v15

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

    invoke-direct/range {v0 .. v14}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;-><init>(Landroid/content/Context;Lgc/b;Lgc/a;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/BadgeDataSource;Lcc/f;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/common/log/SALogging;Lcc/c;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/common/reflection/UserManagerReflection;)V

    return-object v15
.end method

.method public static i(Landroid/content/Context;Ldj/y;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lwi/a;Lgi/m;Lgi/b;Lgi/a;Lcom/honeyspace/sdk/HoneySharedData;Lli/a;Lpi/k;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/utils/BroadcastDispatcher;)Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;
    .locals 17

    new-instance v16, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    move-object/from16 v0, v16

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

    invoke-direct/range {v0 .. v15}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;-><init>(Landroid/content/Context;Lfj/a;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lwi/a;Lgi/m;Lgi/b;Lgi/a;Lcom/honeyspace/sdk/HoneySharedData;Lli/a;Lpi/k;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/utils/BroadcastDispatcher;)V

    return-object v16
.end method

.method public static j(Landroid/content/Context;Llj/a;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;)Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;
    .locals 7

    new-instance v6, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;-><init>(Landroid/content/Context;Llj/a;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;)V

    return-object v6
.end method

.method public static k(Landroid/content/Context;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/reflection/UserManagerReflection;)Ldc/r;
    .locals 1

    new-instance v0, Ldc/r;

    invoke-direct {v0, p0, p1, p2, p3}, Ldc/r;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/reflection/UserManagerReflection;)V

    return-object v0
.end method

.method public static l(Lcom/honeyspace/ui/common/parser/DataParser;Lcom/honeyspace/ui/common/model/SpaceDataInjector;Lcom/honeyspace/sdk/database/SpaceDataExtractor;Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;)Lvf/f;
    .locals 7

    new-instance v6, Lvf/f;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lvf/f;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;Lcom/honeyspace/ui/common/model/SpaceDataInjector;Lcom/honeyspace/sdk/database/SpaceDataExtractor;Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;)V

    return-object v6
.end method

.method public static m(Lcom/honeyspace/ui/common/parser/DataParser;Lcom/honeyspace/ui/common/model/SpaceDataInjector;Lcom/honeyspace/sdk/database/SpaceDataExtractor;Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;)Lwf/f;
    .locals 7

    new-instance v6, Lwf/f;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lwf/f;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;Lcom/honeyspace/ui/common/model/SpaceDataInjector;Lcom/honeyspace/sdk/database/SpaceDataExtractor;Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;)V

    return-object v6
.end method

.method public static n(Lcom/honeyspace/ui/common/parser/DataParser;Lcom/honeyspace/ui/common/model/SpaceDataInjector;Lcom/honeyspace/sdk/database/SpaceDataExtractor;Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;)Lxf/p;
    .locals 7

    new-instance v6, Lxf/p;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lxf/p;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;Lcom/honeyspace/ui/common/model/SpaceDataInjector;Lcom/honeyspace/sdk/database/SpaceDataExtractor;Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;)V

    return-object v6
.end method

.method public static o(Loc/a;Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;)Lcom/honeyspace/data/db/SpaceDB;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "spaceInfo"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".db"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-class p2, Lcom/honeyspace/data/db/SpaceDB;

    invoke-static {p1, p2, p0}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object p0

    invoke-virtual {p0}, Lf3/b0;->b()V

    invoke-virtual {p0}, Lf3/b0;->a()Lf3/d0;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/data/db/SpaceDB;

    invoke-static {p0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/data/db/SpaceDB;

    return-object p0
.end method
