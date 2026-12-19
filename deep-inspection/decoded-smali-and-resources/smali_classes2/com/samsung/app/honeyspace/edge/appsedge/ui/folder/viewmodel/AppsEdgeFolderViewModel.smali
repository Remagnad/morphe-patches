.class public final Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;
.super Lhb/i0;
.source "SourceFile"


# instance fields
.field public final A0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

.field public final B0:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final C0:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final D0:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final E0:Lcom/honeyspace/sdk/BackgroundUtils;

.field public final F0:Lcom/honeyspace/sdk/HoneySharedData;

.field public final G0:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final H0:Lli/a;

.field public final I0:Lcom/honeyspace/sdk/HoneySharedData;

.field public final J0:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final K0:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final L0:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final M0:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

.field public final N0:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public final O0:Lcom/honeyspace/ui/common/model/StkOperator;

.field public final P0:Lcom/honeyspace/ui/common/model/AppItemCreator;

.field public final Q0:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field public final R0:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field public final S0:Lcom/honeyspace/sdk/HoneyActionController;

.field public final T0:Lcom/honeyspace/sdk/HoneySystemController;

.field public final U0:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final V0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final W0:Lkotlinx/coroutines/flow/StateFlow;

.field public X0:Lni/a;

.field public final Y0:Lhb/x0;

.field public final Z0:Landroid/graphics/drawable/Drawable;

.field public a1:Z

.field public final b1:Lbj/b;

.field public final c1:Z

.field public d1:Z

.field public e1:Z

.field public f1:Z

.field public final g1:Lcom/honeyspace/ui/common/model/FolderType;

.field public final w0:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final x0:Laj/n;

.field public final y0:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final z0:Lcom/honeyspace/ui/common/model/FolderStyle;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/PreferenceDataSource;Laj/n;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/ui/common/model/FolderStyle;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;Lli/a;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/drag/ClipDataHelper;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/HoneySystemController;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/model/ChangeDialer;)V
    .locals 16
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            "Laj/n;",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            "Lcom/honeyspace/ui/common/model/FolderStyle;",
            "Lcom/honeyspace/ui/common/model/PackageEventOperator<",
            "Lcb/n;",
            ">;",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            "Lcom/honeyspace/sdk/BackgroundUtils;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            "Lli/a;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher;",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            "Lcom/honeyspace/ui/common/drag/ClipDataHelper;",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            "Lcom/honeyspace/ui/common/model/StkOperator;",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            "Lcom/honeyspace/ui/common/dex/CombinedDexInfo;",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            "Lcom/honeyspace/sdk/HoneyActionController;",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lcom/honeyspace/ui/common/model/ChangeDialer;",
            ")V"
        }
    .end annotation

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

    const-string v0, "preferenceSettings"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folderRepository"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folderStyle"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageEventOperator"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundUtils"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemSource"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "multiGuideViewController"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sharedData"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    move-object/from16 v1, p16

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    move-object/from16 v1, p17

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    move-object/from16 v1, p18

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clipDataHelper"

    move-object/from16 v1, p19

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    move-object/from16 v1, p20

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stkOperator"

    move-object/from16 v1, p21

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItemCreator"

    move-object/from16 v1, p22

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dexInfo"

    move-object/from16 v1, p23

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    move-object/from16 v1, p24

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyActionController"

    move-object/from16 v1, p25

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemController"

    move-object/from16 v1, p26

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    move-object/from16 v1, p27

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "changeDialer"

    move-object/from16 v1, p28

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Lhb/i0;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p16

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->w0:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v3, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->x0:Laj/n;

    iput-object v4, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->y0:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object v5, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->z0:Lcom/honeyspace/ui/common/model/FolderStyle;

    iput-object v6, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->A0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iput-object v7, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->B0:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v8, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->C0:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v9, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->D0:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v10, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->E0:Lcom/honeyspace/sdk/BackgroundUtils;

    iput-object v11, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->F0:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v12, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->G0:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v13, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->H0:Lli/a;

    iput-object v14, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->I0:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v15, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->J0:Lkotlinx/coroutines/CoroutineDispatcher;

    move-object/from16 v2, p17

    move-object/from16 v4, p18

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->K0:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v4, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->L0:Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-object/from16 v2, p19

    move-object/from16 v4, p20

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->M0:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iput-object v4, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->N0:Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-object/from16 v2, p21

    move-object/from16 v4, p22

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->O0:Lcom/honeyspace/ui/common/model/StkOperator;

    iput-object v4, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->P0:Lcom/honeyspace/ui/common/model/AppItemCreator;

    move-object/from16 v2, p23

    move-object/from16 v4, p24

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->Q0:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object v4, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->R0:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-object/from16 v2, p25

    move-object/from16 v4, p26

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->S0:Lcom/honeyspace/sdk/HoneyActionController;

    iput-object v4, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->T0:Lcom/honeyspace/sdk/HoneySystemController;

    move-object/from16 v2, p27

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->U0:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance v2, Lbj/c;

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-direct {v2, v4, v5}, Lbj/c;-><init>(ZZ)V

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->V0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->W0:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v2, Lhb/x0;

    move-object/from16 v4, p1

    invoke-direct {v2, v4, v3, v9, v8}, Lhb/x0;-><init>(Landroid/content/Context;Ldb/a;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->Y0:Lhb/x0;

    const v2, 0x7f0800a4

    invoke-virtual {v4, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->Z0:Landroid/graphics/drawable/Drawable;

    new-instance v2, Lbj/b;

    invoke-direct {v2}, Lbj/b;-><init>()V

    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->b1:Lbj/b;

    iput-boolean v5, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->c1:Z

    iput-boolean v5, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->y1()Lcb/g;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-eqz v2, :cond_0

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    sget-object v2, Lcom/honeyspace/ui/common/model/FolderType$PopupType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/honeyspace/ui/common/model/FolderType$FullType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$FullType;

    :goto_0
    iput-object v2, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->g1:Lcom/honeyspace/ui/common/model/FolderType;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    const-string v3, "context.resources.configuration"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->B1(Landroid/content/res/Configuration;)V

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->A0()V

    const-string v2, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    const-string v3, "com.samsung.android.launcher.CLOSE_EXTERNAL_VIEW"

    const-string v4, "android.intent.action.SCREEN_OFF"

    filled-new-array {v3, v4, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    new-instance v2, Lbj/a;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lbj/a;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final A()Lcom/honeyspace/ui/common/model/AppItemCreator;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->P0:Lcom/honeyspace/ui/common/model/AppItemCreator;

    return-object p0
.end method

.method public final A1()V
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->t()V

    new-instance v0, Lbj/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lbj/c;-><init>(ZZ)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->V0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final B()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->Z0:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final B0()V
    .locals 0

    return-void
.end method

.method public final B1(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "config"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, p1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    sget-object p1, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p1

    :goto_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->b1:Lbj/b;

    invoke-virtual {p0, p1}, Lbj/b;->setCurrentDisplay(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    return-void
.end method

.method public final C()Lcom/honeyspace/sdk/BackgroundUtils;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->E0:Lcom/honeyspace/sdk/BackgroundUtils;

    return-object p0
.end method

.method public final I(Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;)Landroid/content/ClipData;
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->H0:Lli/a;

    if-eqz p2, :cond_0

    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p2, :cond_0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lli/a;->a(Lcom/honeyspace/sdk/source/entity/ComponentKey;Z)Landroid/content/ClipData;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p1, 0x0

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lli/a;->a(Lcom/honeyspace/sdk/source/entity/ComponentKey;Z)Landroid/content/ClipData;

    move-result-object p0

    return-object p0
.end method

.method public final J()Lcom/honeyspace/ui/common/drag/ClipDataHelper;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->M0:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    return-object p0
.end method

.method public final K()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->R0:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method public final M()Lcom/honeyspace/common/utils/CoverSyncHelper;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->L0:Lcom/honeyspace/common/utils/CoverSyncHelper;

    return-object p0
.end method

.method public final N()Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->U0:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method public final O()Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->K0:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    return-object p0
.end method

.method public final O0()Z
    .locals 1

    iget p0, p0, Lhb/i0;->P:I

    const/4 v0, 0x6

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final P()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->Q0:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    return-object p0
.end method

.method public final Q()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->e1:Z

    return p0
.end method

.method public final R()Ldb/a;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->x0:Laj/n;

    return-object p0
.end method

.method public final S()Lcom/honeyspace/ui/common/model/FolderStyle;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->z0:Lcom/honeyspace/ui/common/model/FolderStyle;

    return-object p0
.end method

.method public final T()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->B0:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-object p0
.end method

.method public final U()Lcom/honeyspace/sdk/HoneyActionController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->S0:Lcom/honeyspace/sdk/HoneyActionController;

    return-object p0
.end method

.method public final U0(IZZ)V
    .locals 3

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "loadItems : id="

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->x0:Laj/n;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Laj/d;

    const/4 v1, 0x0

    invoke-direct {v0, p3, p1, v1}, Laj/d;-><init>(Laj/n;ILkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v2, Laj/e;

    invoke-direct {v2, v1}, Laj/e;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->catch(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v2, Lbj/e;

    invoke-direct {v2, p0, p1, p2, v1}, Lbj/e;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;IZLkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {p2, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    new-instance p2, Laj/g;

    invoke-direct {p2, p3, p1, v1}, Laj/g;-><init>(Laj/n;ILkotlin/coroutines/Continuation;)V

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    new-instance p3, Laj/h;

    invoke-direct {p3, v1}, Laj/h;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {p2, p3}, Lkotlinx/coroutines/flow/FlowKt;->catch(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    new-instance p3, Lbj/f;

    invoke-direct {p3, p0, p1, v1}, Lbj/f;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;ILkotlin/coroutines/Continuation;)V

    invoke-static {p2, p3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final V()Lcom/honeyspace/sdk/database/HoneyDataSource;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->D0:Lcom/honeyspace/sdk/database/HoneyDataSource;

    return-object p0
.end method

.method public final W()Lcom/honeyspace/sdk/HoneyScreenManager;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->y0:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-object p0
.end method

.method public final X()Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->F0:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public final Y()Lcom/honeyspace/sdk/HoneySystemController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->T0:Lcom/honeyspace/sdk/HoneySystemController;

    return-object p0
.end method

.method public final Z()Lhb/x0;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->Y0:Lhb/x0;

    return-object p0
.end method

.method public final b0()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->c1:Z

    return p0
.end method

.method public final d1(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    if-eqz p0, :cond_0

    instance-of p0, p2, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->performHapticFeedback(I)Z

    :cond_1
    return-void
.end method

.method public final e1(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 10

    const-string p1, "view"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "iconItem"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getShowMinusButton()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_3

    iget-object p1, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcb/n;

    invoke-virtual {v4}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    invoke-interface {p3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    if-ne v4, v5, :cond_1

    move v4, v1

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    if-eqz v4, :cond_0

    goto :goto_1

    :cond_2
    move-object v3, v0

    :goto_1
    check-cast v3, Lcb/n;

    if-eqz v3, :cond_8

    invoke-virtual {p1, v3}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    const-string p1, ""

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->x0:Laj/n;

    invoke-virtual {p2, v3, p1}, Laj/n;->c(Lcb/n;Ljava/lang/String;)V

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "removeItem: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v3}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lhb/i0;->Z0(Lhb/i0;Ljava/util/List;)V

    invoke-virtual {v3}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    instance-of p1, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p1, :cond_8

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->J0:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v6, 0x0

    new-instance v7, Lbj/g;

    invoke-direct {v7, p0, v3, v0}, Lbj/g;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;Lcb/n;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto/16 :goto_3

    :cond_3
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->K0:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {p1, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result p1

    if-eqz p1, :cond_6

    instance-of p1, p3, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz p1, :cond_4

    move-object v0, p3

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_5

    goto :goto_2

    :cond_5
    move v1, v2

    :goto_2
    if-eqz v1, :cond_6

    const-string p1, "triple apps is not supported in cover display"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_6
    new-instance p1, Lbj/c;

    invoke-direct {p1, v2, v2}, Lbj/c;-><init>(ZZ)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->V0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->X0:Lni/a;

    if-eqz p0, :cond_8

    check-cast p0, Lhj/h;

    iget-object p0, p0, Lhj/h;->a:Lkotlin/jvm/internal/k;

    if-eqz p0, :cond_8

    instance-of p1, p3, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p1, :cond_7

    new-instance p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1c

    const/4 v7, 0x0

    move-object v0, p1

    move-object v1, p3

    invoke-direct/range {v0 .. v7}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, p2, p1, p3}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_7
    instance-of p1, p3, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz p1, :cond_8

    new-instance p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;

    move-object v1, p3

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;IZLcom/honeyspace/ui/common/util/SplitBounds;ILkotlin/jvm/internal/f;)V

    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, p2, p1, p3}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    :goto_3
    return-void
.end method

.method public final f0()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final f1()V
    .locals 3

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->d1:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/BaseItem;

    new-instance v1, Lgf/a;

    const/16 v2, 0xc

    invoke-direct {v1, v2, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    if-eqz p0, :cond_3

    instance-of p0, v0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_3
    :goto_1
    return-void
.end method

.method public final g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->A0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    return-object p0
.end method

.method public final g1(Landroid/view/View;)V
    .locals 0

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->d1:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->X0:Lni/a;

    if-eqz p0, :cond_1

    check-cast p0, Lhj/h;

    iget-object p0, p0, Lhj/h;->b:Lkotlin/jvm/internal/k;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 2

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    if-eqz p0, :cond_0

    const-string p0, "Panel"

    goto :goto_0

    :cond_0
    const-string p0, "Setting"

    :goto_0
    const-string v0, "AppsEdge"

    const-string v1, ".FolderViewModel"

    invoke-static {v0, p0, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final h0()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->w0:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-object p0
.end method

.method public final k0()Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->N0:Lcom/honeyspace/common/di/HoneySpaceInfo;

    return-object p0
.end method

.method public final l0()Lcom/honeyspace/ui/common/model/StkOperator;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->O0:Lcom/honeyspace/ui/common/model/StkOperator;

    return-object p0
.end method

.method public final m0()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final p0()Z
    .locals 2

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->K0:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->L0:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {p0, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public final p1(Z)V
    .locals 0

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->d1:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->e1:Z

    return-void
.end method

.method public final q(Ljava/util/ArrayList;Lum/a;)V
    .locals 1

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p2, :cond_1

    invoke-interface {p2}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->X0:Lni/a;

    if-eqz p0, :cond_2

    check-cast p0, Lhj/h;

    iget-object p0, p0, Lhj/h;->d:Lkotlin/jvm/internal/k;

    if-eqz p0, :cond_2

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method public final r0()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final r1(Ljava/util/ArrayList;)V
    .locals 1

    const-string v0, "startDrag"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lhb/i0;->r1(Ljava/util/ArrayList;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->a1:Z

    return-void
.end method

.method public final s0()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final t()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->a1:Z

    invoke-super {p0}, Lhb/i0;->t()V

    return-void
.end method

.method public final t0()Ljava/lang/String;
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    if-eqz p0, :cond_0

    const-string p0, "disableImage=true;disableSticker=true;disableGifKeyboard=true;disableSetting=true"

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final v0(Lcom/honeyspace/sdk/HoneyState;Z)V
    .locals 0

    new-instance p1, Lbj/c;

    const/4 p2, 0x1

    invoke-direct {p1, p2, p2}, Lbj/c;-><init>(ZZ)V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->V0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p2, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->a1:Z

    return-void
.end method

.method public final x0()V
    .locals 3

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->t()V

    new-instance v0, Lbj/c;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lbj/c;-><init>(ZZ)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->V0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final x1(Landroid/content/Context;Lcb/g;Lcom/honeyspace/ui/common/model/FolderType;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "folderType"

    invoke-static {p3, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->y1()Lcb/g;

    move-result-object p2

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->g1:Lcom/honeyspace/ui/common/model/FolderType;

    invoke-super {p0, p1, p2, p3}, Lhb/i0;->x1(Landroid/content/Context;Lcb/g;Lcom/honeyspace/ui/common/model/FolderType;)V

    return-void
.end method

.method public final y0(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p2, Lbj/d;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lbj/d;

    iget v1, v0, Lbj/d;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lbj/d;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lbj/d;

    invoke-direct {v0, p0, p2}, Lbj/d;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lbj/d;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lbj/d;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lbj/d;->e:Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p0, v0, Lbj/d;->e:Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    iput v3, v0, Lbj/d;->j:I

    invoke-static {p0, p1, v0}, Lhb/i0;->z0(Lhb/i0;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    invoke-virtual {p0}, Lhb/i0;->j()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final y1()Lcb/g;
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->N0:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcb/g;->n:Lcb/g;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object p0, Lcb/g;->k:Lcb/g;

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->b1:Lbj/b;

    iget-object p0, p0, Lbj/b;->a:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    if-ne p0, v0, :cond_2

    sget-object p0, Lcb/g;->l:Lcb/g;

    goto :goto_0

    :cond_2
    sget-object p0, Lcb/g;->m:Lcb/g;

    goto :goto_0

    :cond_3
    sget-object p0, Lcb/g;->j:Lcb/g;

    :goto_0
    return-object p0
.end method

.method public final z1()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->W0:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method
