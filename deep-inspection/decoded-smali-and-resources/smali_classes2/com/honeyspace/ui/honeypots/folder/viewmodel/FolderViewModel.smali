.class public final Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;
.super Lhb/i0;
.source "SourceFile"


# instance fields
.field public final A0:Lcom/honeyspace/sdk/HoneyActionController;

.field public final B0:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final C0:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final D0:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final E0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

.field public final F0:Lcom/honeyspace/sdk/BackgroundUtils;

.field public final G0:Lcom/honeyspace/sdk/HoneySharedData;

.field public final H0:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final I0:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final J0:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final K0:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

.field public final L0:Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

.field public final M0:Lcom/honeyspace/ui/common/model/AppItemCreator;

.field public final N0:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public final O0:Lcom/honeyspace/ui/common/model/StkOperator;

.field public final P0:Lcom/honeyspace/ui/common/model/ChangeDialer;

.field public final Q0:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field public final R0:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field public final S0:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final T0:Lcom/honeyspace/sdk/HoneySystemController;

.field public final U0:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final V0:Lhb/x0;

.field public final W0:Lmm/j;

.field public final w0:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final x0:Lab/i;

.field public final y0:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final z0:Lcom/honeyspace/ui/common/model/FolderStyle;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lab/i;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/ui/common/model/FolderStyle;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/drag/ClipDataHelper;Lcom/honeyspace/sdk/source/ExternalMethodEventSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/ui/common/model/ChangeDialer;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySystemController;Lkotlinx/coroutines/CoroutineDispatcher;)V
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
            "Lab/i;",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            "Lcom/honeyspace/ui/common/model/FolderStyle;",
            "Lcom/honeyspace/sdk/HoneyActionController;",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            "Lcom/honeyspace/ui/common/model/PackageEventOperator<",
            "Lcb/n;",
            ">;",
            "Lcom/honeyspace/sdk/BackgroundUtils;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            "Lcom/honeyspace/ui/common/drag/ClipDataHelper;",
            "Lcom/honeyspace/sdk/source/ExternalMethodEventSource;",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            "Lcom/honeyspace/ui/common/model/StkOperator;",
            "Lcom/honeyspace/ui/common/model/ChangeDialer;",
            "Lcom/honeyspace/ui/common/dex/CombinedDexInfo;",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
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

    const-string v0, "honeyActionController"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageEventOperator"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundUtils"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemSource"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clipDataHelper"

    move-object/from16 v1, p16

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "externalMethodEventSource"

    move-object/from16 v1, p17

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItemCreator"

    move-object/from16 v1, p18

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    move-object/from16 v1, p19

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stkOperator"

    move-object/from16 v1, p20

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "changeDialer"

    move-object/from16 v1, p21

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dexInfo"

    move-object/from16 v1, p22

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    move-object/from16 v1, p23

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    move-object/from16 v1, p24

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemController"

    move-object/from16 v1, p25

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    move-object/from16 v1, p26

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Lhb/i0;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p16

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->w0:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->x0:Lab/i;

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->y0:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object v5, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z0:Lcom/honeyspace/ui/common/model/FolderStyle;

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->A0:Lcom/honeyspace/sdk/HoneyActionController;

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->B0:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->C0:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v9, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->D0:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v10, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->E0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iput-object v11, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->F0:Lcom/honeyspace/sdk/BackgroundUtils;

    iput-object v12, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->G0:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v13, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->H0:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v14, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->I0:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v15, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->J0:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->K0:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-object/from16 v1, p17

    move-object/from16 v2, p18

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->L0:Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->M0:Lcom/honeyspace/ui/common/model/AppItemCreator;

    move-object/from16 v2, p19

    move-object/from16 v4, p20

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->N0:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->O0:Lcom/honeyspace/ui/common/model/StkOperator;

    move-object/from16 v2, p21

    move-object/from16 v4, p22

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->P0:Lcom/honeyspace/ui/common/model/ChangeDialer;

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->Q0:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-object/from16 v2, p23

    move-object/from16 v4, p24

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->R0:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->S0:Lkotlinx/coroutines/CoroutineDispatcher;

    move-object/from16 v2, p25

    move-object/from16 v4, p26

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->T0:Lcom/honeyspace/sdk/HoneySystemController;

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->U0:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance v2, Lhb/x0;

    move-object/from16 v4, p1

    invoke-direct {v2, v4, v3, v9, v8}, Lhb/x0;-><init>(Landroid/content/Context;Ldb/a;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->V0:Lhb/x0;

    const/16 v2, 0x10

    invoke-static {v4, v2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->W0:Lmm/j;

    invoke-virtual/range {p0 .. p0}, Lhb/i0;->A0()V

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lhb/t0;

    const/4 v6, 0x0

    invoke-direct {v5, v0, v6}, Lhb/t0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x3

    const/4 v13, 0x0

    move-object/from16 p1, v2

    move-object/from16 p2, v9

    move-object/from16 p3, v10

    move-object/from16 p4, v5

    move/from16 p5, v11

    move-object/from16 p6, v13

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    new-instance v5, Lhb/r0;

    invoke-direct {v5, v0, v6}, Lhb/r0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V

    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move/from16 p5, v7

    move-object/from16 p6, v8

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const-string v2, "UpdateOMCItems"

    invoke-static {v12, v2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    if-eqz v2, :cond_0

    new-instance v3, Lhb/s0;

    invoke-direct {v3, v0, v6}, Lhb/s0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    const-string v2, "ChangeDialer"

    invoke-static {v12, v2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    if-eqz v2, :cond_1

    new-instance v3, Lhb/n0;

    invoke-direct {v3, v0, v6}, Lhb/n0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    invoke-interface/range {p17 .. p17}, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;->getEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    new-instance v2, Lhb/p0;

    invoke-direct {v2, v0, v6}, Lhb/p0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final y1(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p2, Lhb/w0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lhb/w0;

    iget v1, v0, Lhb/w0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lhb/w0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lhb/w0;

    invoke-direct {v0, p0, p2}, Lhb/w0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lhb/w0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lhb/w0;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lhb/w0;->h:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object p0, v0, Lhb/w0;->e:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->H0:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    iput-object p0, v0, Lhb/w0;->e:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    iput-object p1, v0, Lhb/w0;->h:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput v3, v0, Lhb/w0;->k:I

    invoke-interface {p2, v2, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz p2, :cond_4

    iget-object p0, p0, Lhb/i0;->e:Landroid/content/Context;

    invoke-virtual {p1, p0, p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->updateIconAndLabel(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/IconAndLabel;)V

    :cond_4
    sget-object v1, Lmm/n;->a:Lmm/n;

    :goto_2
    return-object v1
.end method


# virtual methods
.method public final A()Lcom/honeyspace/ui/common/model/AppItemCreator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->M0:Lcom/honeyspace/ui/common/model/AppItemCreator;

    return-object p0
.end method

.method public final C()Lcom/honeyspace/sdk/BackgroundUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->F0:Lcom/honeyspace/sdk/BackgroundUtils;

    return-object p0
.end method

.method public final C0(Ljava/lang/String;)V
    .locals 11

    const-string v0, "closeFolderBy"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lhb/i0;->P:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz v0, :cond_4

    if-eq v0, v1, :cond_0

    if-eq v0, v2, :cond_4

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {v1}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v0

    if-eqz v0, :cond_3

    if-eq v0, v1, :cond_2

    if-ne v0, v2, :cond_1

    const-string v0, "404"

    goto :goto_0

    :cond_1
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_2
    const-string v0, "403"

    goto :goto_0

    :cond_3
    const-string v0, "401"

    goto :goto_0

    :cond_4
    invoke-static {v1}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v0

    if-eqz v0, :cond_7

    if-eq v0, v1, :cond_6

    if-ne v0, v2, :cond_5

    const-string v0, "304"

    goto :goto_0

    :cond_5
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_6
    const-string v0, "303"

    goto :goto_0

    :cond_7
    const-string v0, "301"

    :goto_0
    move-object v3, v0

    if-eqz v3, :cond_8

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z1()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    iget-object v2, p0, Lhb/i0;->e:Landroid/content/Context;

    const-string v4, "3017"

    const-wide/16 v5, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x28

    const/4 v10, 0x0

    move-object v7, p1

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public final D0(Z)V
    .locals 11

    iget v0, p0, Lhb/i0;->P:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_0

    if-eq v0, v1, :cond_4

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {v1}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v0

    if-eqz v0, :cond_3

    if-eq v0, v2, :cond_2

    if-ne v0, v1, :cond_1

    const-string v0, "404"

    goto :goto_0

    :cond_1
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_2
    const-string v0, "403"

    goto :goto_0

    :cond_3
    const-string v0, "401"

    goto :goto_0

    :cond_4
    invoke-static {v1}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v0

    if-eqz v0, :cond_7

    if-eq v0, v2, :cond_6

    if-ne v0, v1, :cond_5

    const-string v0, "304"

    goto :goto_0

    :cond_5
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_6
    const-string v0, "303"

    goto :goto_0

    :cond_7
    const-string v0, "301"

    :goto_0
    move-object v3, v0

    if-eqz v3, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z1()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    iget-object v2, p0, Lhb/i0;->e:Landroid/content/Context;

    if-eqz p1, :cond_8

    const-string p0, "3023"

    goto :goto_1

    :cond_8
    const-string p0, "3018"

    :goto_1
    move-object v4, p0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_9
    return-void
.end method

.method public final E0(IZ)V
    .locals 11

    iget v0, p0, Lhb/i0;->P:I

    iget-boolean v1, p0, Lhb/i0;->o0:Z

    const/4 v2, 0x2

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    const/4 v3, 0x1

    if-eqz v0, :cond_5

    if-eq v0, v3, :cond_1

    if-eq v0, v2, :cond_5

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    invoke-static {v1}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v0

    if-eqz v0, :cond_4

    if-eq v0, v3, :cond_3

    if-ne v0, v2, :cond_2

    const-string v0, "404"

    goto :goto_1

    :cond_2
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_3
    const-string v0, "403"

    goto :goto_1

    :cond_4
    const-string v0, "401"

    goto :goto_1

    :cond_5
    invoke-static {v1}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v0

    if-eqz v0, :cond_8

    if-eq v0, v3, :cond_7

    if-ne v0, v2, :cond_6

    const-string v0, "304"

    goto :goto_1

    :cond_6
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_7
    const-string v0, "303"

    goto :goto_1

    :cond_8
    const-string v0, "301"

    :goto_1
    move-object v3, v0

    if-eqz v3, :cond_a

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z1()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    iget-object v2, p0, Lhb/i0;->e:Landroid/content/Context;

    if-eqz p2, :cond_9

    const-string p0, "3021"

    goto :goto_2

    :cond_9
    const-string p0, "3022"

    :goto_2
    move-object v4, p0

    int-to-long v5, p1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x30

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_a
    return-void
.end method

.method public final F0(Lhb/y0;)V
    .locals 11

    iget v0, p0, Lhb/i0;->P:I

    invoke-static {v0}, Lqh/a;->w(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z1()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    iget-object v2, p0, Lhb/i0;->e:Landroid/content/Context;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_2

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-ne p0, p1, :cond_0

    const-string p0, "3006"

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    const-string p0, "3008"

    goto :goto_0

    :cond_2
    const-string p0, "3005"

    :goto_0
    move-object v4, p0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_3
    return-void
.end method

.method public final G0(IJ)V
    .locals 11

    iget v0, p0, Lhb/i0;->P:I

    invoke-static {v0}, Lqh/a;->w(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z1()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    iget-object v2, p0, Lhb/i0;->e:Landroid/content/Context;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v4, "3007"

    const/4 v8, 0x0

    const/16 v9, 0x20

    const/4 v10, 0x0

    move-wide v5, p2

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final H0(J)V
    .locals 11

    iget v0, p0, Lhb/i0;->P:I

    invoke-static {v0}, Lqh/a;->w(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z1()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    iget-object v2, p0, Lhb/i0;->e:Landroid/content/Context;

    const-string v4, "3009"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x30

    const/4 v10, 0x0

    move-wide v5, p1

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final J()Lcom/honeyspace/ui/common/drag/ClipDataHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->K0:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    return-object p0
.end method

.method public final K()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->R0:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method public final M()Lcom/honeyspace/common/utils/CoverSyncHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->J0:Lcom/honeyspace/common/utils/CoverSyncHelper;

    return-object p0
.end method

.method public final N()Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->U0:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method public final O()Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->I0:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    return-object p0
.end method

.method public final P()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->Q0:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    return-object p0
.end method

.method public final R()Ldb/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->x0:Lab/i;

    return-object p0
.end method

.method public final S()Lcom/honeyspace/ui/common/model/FolderStyle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z0:Lcom/honeyspace/ui/common/model/FolderStyle;

    return-object p0
.end method

.method public final T()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->B0:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-object p0
.end method

.method public final U()Lcom/honeyspace/sdk/HoneyActionController;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->A0:Lcom/honeyspace/sdk/HoneyActionController;

    return-object p0
.end method

.method public final V()Lcom/honeyspace/sdk/database/HoneyDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->D0:Lcom/honeyspace/sdk/database/HoneyDataSource;

    return-object p0
.end method

.method public final W()Lcom/honeyspace/sdk/HoneyScreenManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->y0:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-object p0
.end method

.method public final X()Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->G0:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public final Y()Lcom/honeyspace/sdk/HoneySystemController;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->T0:Lcom/honeyspace/sdk/HoneySystemController;

    return-object p0
.end method

.method public final Z()Lhb/x0;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->V0:Lhb/x0;

    return-object p0
.end method

.method public final e1(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "view"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "iconItem"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v4, v0, Lhb/i0;->e:Landroid/content/Context;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "view.context"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v3, v7}, Lhb/i0;->v(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/content/Context;)V

    goto :goto_1

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lhb/i0;->Q0()Z

    move-result v3

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->A0:Lcom/honeyspace/sdk/HoneyActionController;

    if-eqz v3, :cond_1

    iget v3, v0, Lhb/i0;->P:I

    if-ne v3, v6, :cond_1

    invoke-interface {v7}, Lcom/honeyspace/sdk/HoneyActionController;->getStartActivity()Lum/f;

    move-result-object v1

    invoke-interface {v1, v4, v5, v2}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->y0:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v3, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    goto :goto_0

    :cond_1
    invoke-interface {v7}, Lcom/honeyspace/sdk/HoneyActionController;->getStartShellTransition()Lum/e;

    move-result-object v3

    invoke-interface {v3, v2, v1}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    instance-of v1, v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v1, :cond_2

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lhb/u0;

    invoke-direct {v10, v0, v2, v5}, Lhb/u0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lcom/honeyspace/sdk/source/entity/IconItem;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    :goto_1
    iget v1, v0, Lhb/i0;->P:I

    invoke-static {v1}, Lqh/a;->w(I)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_8

    iget v1, v0, Lhb/i0;->P:I

    const-string v3, "6"

    if-eqz v1, :cond_5

    if-eq v1, v6, :cond_4

    const/4 v7, 0x2

    if-eq v1, v7, :cond_3

    goto :goto_2

    :cond_3
    const-string v5, "5"

    goto :goto_2

    :cond_4
    move-object v5, v3

    goto :goto_2

    :cond_5
    const-string v5, "4"

    :goto_2
    if-nez v5, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z1()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    invoke-virtual {v1, v4, v9, v5, v2}, Lcom/honeyspace/common/log/SALogging;->loggingForLaunchingIcon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z1()Lcom/honeyspace/common/log/SALogging;

    move-result-object v7

    iget-object v8, v0, Lhb/i0;->e:Landroid/content/Context;

    invoke-static {v5, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "3010"

    goto :goto_3

    :cond_7
    const-string v1, "1045"

    :goto_3
    move-object v10, v1

    const-wide/16 v11, 0x0

    add-int/lit8 v1, p1, 0x1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    const/16 v15, 0x28

    const/16 v16, 0x0

    invoke-static/range {v7 .. v16}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_8
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "performClick: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->E0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    return-object p0
.end method

.method public final g1(Landroid/view/View;)V
    .locals 8

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lhb/i0;->o0:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->R0:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    iget-object v2, p0, Lhb/i0;->e:Landroid/content/Context;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createAndShow$default(Lcom/honeyspace/ui/common/util/EditLockPopup;Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;ILjava/lang/Object;)V

    return-void

    :cond_0
    iget-object p1, p0, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->S0:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lhb/v0;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lhb/v0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method

.method public final h0()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->w0:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-object p0
.end method

.method public final k0()Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->N0:Lcom/honeyspace/common/di/HoneySpaceInfo;

    return-object p0
.end method

.method public final l0()Lcom/honeyspace/ui/common/model/StkOperator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->O0:Lcom/honeyspace/ui/common/model/StkOperator;

    return-object p0
.end method

.method public final q(Ljava/util/ArrayList;Lum/a;)V
    .locals 1

    const-string v0, "dragOnExitArea"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lhb/i0;->z()V

    invoke-virtual {p0, p1}, Lhb/i0;->w(Ljava/util/ArrayList;)V

    if-eqz p2, :cond_0

    invoke-interface {p2}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lhb/i0;->M:Z

    return-void
.end method

.method public final w1(Ljava/lang/String;)V
    .locals 10

    const-string v0, "label"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lhb/i0;->w1(Ljava/lang/String;)V

    iget p1, p0, Lhb/i0;->P:I

    invoke-static {p1}, Lqh/a;->w(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->z1()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    iget-object v1, p0, Lhb/i0;->e:Landroid/content/Context;

    const-string v3, "3004"

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x38

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final z1()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->W0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method
