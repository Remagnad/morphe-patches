.class public final Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public A0:Ljc/a;

.field public final B:Lcom/honeyspace/ui/common/model/StkOperator;

.field public final C:Lcom/honeyspace/ui/common/model/AppItemCreator;

.field public final D:Lcom/honeyspace/common/log/SALogging;

.field public final E:Lcom/honeyspace/sdk/HoneySystemController;

.field public final F:Lcc/c;

.field public final G:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final H:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

.field public final I:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final J:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

.field public final K:Lcom/honeyspace/sdk/source/AppTimerDataSource;

.field public L:I

.field public final M:Ljava/lang/String;

.field public final N:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final O:Lkotlinx/coroutines/flow/SharedFlow;

.field public final P:Ljava/util/ArrayList;

.field public final Q:Landroidx/lifecycle/MutableLiveData;

.field public final R:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final S:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final T:Lkotlinx/coroutines/flow/SharedFlow;

.field public final U:Landroidx/lifecycle/MutableLiveData;

.field public final V:Landroidx/lifecycle/MutableLiveData;

.field public final W:Lmm/j;

.field public X:Z

.field public final Y:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final Z:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final a0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final b0:Lkotlinx/coroutines/flow/StateFlow;

.field public final c0:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public d0:Lmm/f;

.field public displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Landroid/content/Context;

.field public e0:Lcom/honeyspace/sdk/source/entity/PendingItem;

.field public final f0:Lmm/j;

.field public folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final g0:Lmm/j;

.field public final h:Lcom/honeyspace/sdk/HoneySystemSource;

.field public h0:Lfc/m;

.field public final i:Lcom/honeyspace/ui/common/model/ChangeMessage;

.field public i0:Z

.field public final j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

.field public final j0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final k:Lgc/a;

.field public final k0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final l:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final l0:Lf/h0;

.field public final m:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

.field public m0:Z

.field public final n:Lcom/honeyspace/sdk/HoneyActionController;

.field public n0:Lcom/honeyspace/sdk/HoneyState;

.field public final o:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public o0:Z

.field public final p:Lgc/b;

.field public p0:Z

.field public final q:Lcom/honeyspace/ui/common/model/ChangeDialer;

.field public q0:Lum/c;

.field public final r:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public r0:Lum/e;

.field public final s:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field public s0:Lum/c;

.field public final t:Lcom/honeyspace/common/utils/BroadcastDispatcher;

.field public t0:Lum/a;

.field public final u:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public u0:Lum/a;

.field public final v:Lcom/honeyspace/sdk/HoneySharedData;

.field public final v0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final w:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final w0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public whiteBgColorUpdater:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final x:Lcc/f;

.field public final x0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field public final y0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final z:Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

.field public z0:Ljava/util/Map;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/model/ChangeMessage;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lgc/a;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/common/di/HoneySpaceInfo;Lgc/b;Lcom/honeyspace/ui/common/model/ChangeDialer;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcc/f;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/ExternalMethodEventSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/sdk/HoneySystemController;Lcc/c;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/sdk/source/AppTimerDataSource;)V
    .locals 16
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            "Lcom/honeyspace/ui/common/model/ChangeMessage;",
            "Lcom/honeyspace/ui/common/model/PackageEventOperator<",
            "Lfc/i;",
            ">;",
            "Lgc/a;",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            "Lcom/honeyspace/ui/common/model/IconItemDataCreator;",
            "Lcom/honeyspace/sdk/HoneyActionController;",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            "Lgc/b;",
            "Lcom/honeyspace/ui/common/model/ChangeDialer;",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher;",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            "Lcc/f;",
            "Lcom/honeyspace/ui/common/dex/CombinedDexInfo;",
            "Lcom/honeyspace/sdk/source/ExternalMethodEventSource;",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            "Lcom/honeyspace/ui/common/model/StkOperator;",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            "Lcom/honeyspace/common/log/SALogging;",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            "Lcc/c;",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            "Lcom/honeyspace/sdk/source/HoneySpacePackageSource;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lcom/honeyspace/common/ui/taskbar/TaskbarController;",
            "Lcom/honeyspace/sdk/source/AppTimerDataSource;",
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

    const-string v0, "systemSource"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "changeMessage"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageEventOperator"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hotseatRepository"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconItemDataCreator"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyActionController"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "runningTaskRepository"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "changeDialer"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    move-object/from16 v15, p16

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    move-object/from16 v15, p17

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskUtil"

    move-object/from16 v15, p18

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dexInfo"

    move-object/from16 v15, p19

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "externalMethodEventSource"

    move-object/from16 v15, p20

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    move-object/from16 v15, p21

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stkOperator"

    move-object/from16 v15, p22

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItemCreator"

    move-object/from16 v15, p23

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    move-object/from16 v15, p24

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemController"

    move-object/from16 v15, p25

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "previewPresenter"

    move-object/from16 v15, p26

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    move-object/from16 v15, p27

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpacePackageSource"

    move-object/from16 v15, p28

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    move-object/from16 v15, p29

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarController"

    move-object/from16 v15, p30

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appTimerDataSource"

    move-object/from16 v15, p31

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    move-object/from16 v0, p0

    move-object/from16 v15, p16

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->i:Lcom/honeyspace/ui/common/model/ChangeMessage;

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iput-object v5, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->m:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->n:Lcom/honeyspace/sdk/HoneyActionController;

    iput-object v9, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->p:Lgc/b;

    iput-object v11, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q:Lcom/honeyspace/ui/common/model/ChangeDialer;

    iput-object v12, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->r:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v13, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->s:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object v14, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v15, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v:Lcom/honeyspace/sdk/HoneySharedData;

    move-object/from16 v2, p17

    move-object/from16 v3, p18

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->w:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->x:Lcc/f;

    move-object/from16 v2, p19

    move-object/from16 v3, p20

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->z:Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    move-object/from16 v2, p21

    move-object/from16 v3, p22

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->B:Lcom/honeyspace/ui/common/model/StkOperator;

    move-object/from16 v2, p23

    move-object/from16 v3, p24

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->C:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D:Lcom/honeyspace/common/log/SALogging;

    move-object/from16 v2, p25

    move-object/from16 v3, p26

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E:Lcom/honeyspace/sdk/HoneySystemController;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->F:Lcc/c;

    move-object/from16 v2, p27

    move-object/from16 v3, p28

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->H:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    move-object/from16 v2, p29

    move-object/from16 v3, p30

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->I:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->J:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-object/from16 v2, p31

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    const/4 v2, -0x1

    iput v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    const-string v3, "HotseatViewModel@"

    invoke-static {v3, v2}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->M:Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    invoke-static {v2, v3, v4, v5, v4}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->N:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v6}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->O:Lkotlinx/coroutines/flow/SharedFlow;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    new-instance v6, Landroidx/lifecycle/MutableLiveData;

    new-instance v7, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    invoke-direct {v7, v3, v3}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;-><init>(ZZ)V

    invoke-direct {v6, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q:Landroidx/lifecycle/MutableLiveData;

    const/4 v6, 0x7

    invoke-static {v3, v3, v4, v6, v4}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->R:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v2, v3, v4, v5, v4}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->S:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->T:Lkotlinx/coroutines/flow/SharedFlow;

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-direct {v2, v5}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->U:Landroidx/lifecycle/MutableLiveData;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->V:Landroidx/lifecycle/MutableLiveData;

    new-instance v2, Ljc/c;

    const/4 v7, 0x2

    invoke-direct {v2, v0, v7}, Ljc/c;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->W:Lmm/j;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Y:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Z:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v5}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->a0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->b0:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v3, v3, v4, v6, v4}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->c0:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v2, Ljc/c;

    invoke-direct {v2, v0, v3}, Ljc/c;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->f0:Lmm/j;

    new-instance v2, Ljc/c;

    const/4 v3, 0x4

    invoke-direct {v2, v0, v3}, Ljc/c;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->g0:Lmm/j;

    invoke-interface/range {p15 .. p15}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getAppsButton()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->i0:Z

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lf/h0;

    const/4 v2, 0x5

    invoke-direct {v1, v2, v0}, Lf/h0;-><init>(ILjava/lang/Object;)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l0:Lf/h0;

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->n0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v1, Lfa/d;->I:Lfa/d;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->s0:Lum/c;

    sget-object v1, Lf9/y1;->B:Lf9/y1;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t0:Lum/a;

    invoke-static {v5}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->w0:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->x0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->z0:Ljava/util/Map;

    new-instance v1, Lqh/a;

    invoke-direct {v1}, Lqh/a;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A0:Ljc/a;

    return-void
.end method

.method public static O(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/lang/String;ILjava/lang/String;I)V
    .locals 8

    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_0

    const/4 p2, -0x1

    :cond_0
    move v3, p2

    and-int/lit8 p2, p4, 0x4

    if-eqz p2, :cond_1

    const-string p3, ""

    :cond_1
    move-object v4, p3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D:Lcom/honeyspace/common/log/SALogging;

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    const/4 v5, 0x0

    const/16 v6, 0x10

    const/4 v7, 0x0

    move-object v2, p1

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    return-void
.end method

.method public static U(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    const-string v2, "load hotseat enter ("

    const-string v3, ", containerId="

    const-string v4, ", isTaskbarChild="

    invoke-static {v2, v0, v3, p1, v4}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    iget-boolean v3, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->p0:Z

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    move-object v4, v0

    check-cast v4, Ldc/m;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ldc/b;

    const/4 v6, 0x0

    move-object v1, v0

    move v5, p1

    invoke-direct/range {v1 .. v6}, Ldc/b;-><init>(ZZLdc/m;ILkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v0, Ldc/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldc/c;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->catch(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v0, Ljc/p0;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2, v1}, Ljc/p0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZLkotlin/coroutines/Continuation;)V

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static Z(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V
    .locals 14

    move-object v0, p0

    move v1, p1

    and-int/lit8 v2, p4, 0x2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    move-object/from16 v2, p2

    :goto_0
    and-int/lit8 v4, p4, 0x4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    move v4, v5

    goto :goto_1

    :cond_1
    move/from16 v4, p3

    :goto_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "removeFolder folderId="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " remainItem="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lfc/i;

    invoke-virtual {v8}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    if-ne v8, v1, :cond_3

    const/4 v8, 0x1

    goto :goto_2

    :cond_3
    move v8, v5

    :goto_2
    if-eqz v8, :cond_2

    goto :goto_3

    :cond_4
    move-object v7, v3

    :goto_3
    check-cast v7, Lfc/i;

    if-nez v7, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "removeFolder target folder is not exist - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_5
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v11, Ljc/w0;

    invoke-direct {v11, p0, p1, v2, v3}, Ljc/w0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    if-eqz v1, :cond_6

    if-eqz v4, :cond_6

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    new-instance v11, Ljc/x0;

    invoke-direct {v11, p0, v7, v3}, Ljc/x0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lfc/i;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x36

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    :cond_6
    :goto_4
    return-void
.end method

.method public static final synthetic a(ILfc/i;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V
    .locals 0

    invoke-virtual {p2, p0, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t(ILfc/i;)V

    return-void
.end method

.method public static final b(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILandroid/content/ComponentName;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 14

    move-object v0, p0

    move-object/from16 v1, p4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Ljc/g;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ljc/g;

    iget v3, v2, Ljc/g;->k:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ljc/g;->k:I

    goto :goto_0

    :cond_0
    new-instance v2, Ljc/g;

    invoke-direct {v2, p0, v1}, Ljc/g;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Ljc/g;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Ljc/g;->k:I

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v5, :cond_1

    iget v0, v2, Ljc/g;->h:I

    iget-object v2, v2, Ljc/g;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v6, v2

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object v0, v2, Ljc/g;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    move v1, p1

    iput v1, v2, Ljc/g;->h:I

    iput v5, v2, Ljc/g;->k:I

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    check-cast v4, Ldc/m;

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    invoke-virtual {v4, v6, v7, v2}, Ldc/m;->e(Landroid/content/ComponentName;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_3

    goto/16 :goto_4

    :cond_3
    move-object v6, v0

    move v0, v1

    move-object v1, v2

    :goto_1
    check-cast v1, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfc/i;

    invoke-virtual {v2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v4, v6, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v4, :cond_4

    iget-object v8, v6, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfc/i;

    iput-boolean v5, v2, Lfc/i;->h:Z

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem.App"

    invoke-static {v2, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lfc/c;

    iget-object v2, v2, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2, v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->setRunningTaskId(I)V

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lfc/c;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    iget-object v9, v6, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->x:Lcc/f;

    invoke-virtual {v9, v3}, Lcc/f;->c(Landroid/content/ComponentName;)Z

    move-result v3

    iget-object v2, v2, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2, v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->setMultiInstance(Z)V

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lfc/c;

    iget-object v2, v2, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2, v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->addTaskId(I)Z

    goto :goto_2

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_6
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x37

    invoke-static/range {v6 .. v13}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    sget-object v3, Lmm/n;->a:Lmm/n;

    :goto_4
    return-object v3
.end method

.method public static final c(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Ljc/i;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Ljc/i;

    iget v1, v0, Ljc/i;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ljc/i;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Ljc/i;

    invoke-direct {v0, p0, p3}, Ljc/i;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Ljc/i;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljc/i;->l:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v6, :cond_2

    if-ne v2, v5, :cond_1

    iget-object p0, v0, Ljc/i;->h:Ljava/lang/Object;

    check-cast p0, Lfc/i;

    iget-object p1, v0, Ljc/i;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Ljc/i;->i:Lfc/i;

    iget-object p1, v0, Ljc/i;->h:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p2, v0, Ljc/i;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_3
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p3, "ChangeDialer.COMPONENT_NAME_OEM"

    const-string v2, "ChangeDialer.COMPONENT_NAME_TDIALER"

    if-eqz p1, :cond_5

    if-eq p1, v6, :cond_4

    const-string p1, "wrong value with T Dialer settings"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_4
    sget-object v7, Lcom/honeyspace/ui/common/model/ChangeDialer;->Companion:Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_OEM()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_TDIALER()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    sget-object v7, Lcom/honeyspace/ui/common/model/ChangeDialer;->Companion:Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_TDIALER()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_OEM()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p3, v2

    :goto_1
    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfc/i;

    instance-of v9, v7, Lfc/c;

    if-eqz v9, :cond_6

    move-object v9, v7

    check-cast v9, Lfc/c;

    iget-object v9, v9, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    const-string v2, "changeDialer, "

    const-string v9, " -> "

    const-string v10, " in "

    invoke-static {v2, v8, v9, p3, v10}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " hotseat"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q:Lcom/honeyspace/ui/common/model/ChangeDialer;

    invoke-virtual {v2, p1, p2}, Lcom/honeyspace/ui/common/model/ChangeDialer;->saveNeedToChangeWorkspacePref(ILcom/honeyspace/sdk/database/field/DisplayType;)V

    :cond_7
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHiddenAppList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_2

    :cond_9
    move-object p2, v4

    :goto_2
    check-cast p2, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz p2, :cond_b

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    new-instance v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result p2

    invoke-direct {v2, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    invoke-static {v2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    sget-object p2, Lcom/honeyspace/sdk/database/field/HiddenType;->USER:Lcom/honeyspace/sdk/database/field/HiddenType;

    iput-object p0, v0, Ljc/i;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object p3, v0, Ljc/i;->h:Ljava/lang/Object;

    iput-object v7, v0, Ljc/i;->i:Lfc/i;

    iput v6, v0, Ljc/i;->l:I

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    check-cast v2, Ldc/m;

    invoke-virtual {v2, p2, p1, v0}, Ldc/m;->o(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_a

    goto :goto_6

    :cond_a
    move-object p2, p0

    move-object p1, p3

    move-object p0, v7

    :goto_3
    move-object v7, p0

    move-object p3, p1

    move-object p0, p2

    :cond_b
    move-object p1, v7

    check-cast p1, Lfc/c;

    iget-object p2, p1, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p2

    new-instance v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-direct {v2, p3, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    iget-object p1, p1, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1, v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->setComponent(Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    iget p2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    const/4 p3, 0x0

    const/16 v2, 0xc

    invoke-static {p1, v7, p2, p3, v2}, Luh/a;->o0(Lgc/a;Lfc/i;III)V

    move-object p1, v7

    check-cast p1, Lfc/c;

    iput-object p0, v0, Ljc/i;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v7, v0, Ljc/i;->h:Ljava/lang/Object;

    iput-object v4, v0, Ljc/i;->i:Lfc/i;

    iput v5, v0, Ljc/i;->l:I

    iget-object p1, p1, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->i0(Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_c

    goto :goto_6

    :cond_c
    move-object p1, p0

    move-object p0, v7

    :goto_4
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x37

    move-object v4, p1

    invoke-static/range {v4 .. v11}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->updateBadgeDirectly(Ljava/lang/Object;)V

    :cond_d
    :goto_5
    move-object v1, v3

    :goto_6
    return-object v1
.end method

.method public static final d(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Ljc/j;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljc/j;

    iget v1, v0, Ljc/j;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ljc/j;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Ljc/j;

    invoke-direct {v0, p0, p1}, Ljc/j;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Ljc/j;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljc/j;->j:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Ljc/j;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p1, "changeMessage(), received change to SM"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lfc/i;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    instance-of v6, v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v6, :cond_3

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lfc/i;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-static {v6, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/ui/common/model/ChangeMessage;->Companion:Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;->getCOMPONENT_NAME_AM()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_2

    :cond_6
    const/4 v2, 0x0

    :goto_2
    check-cast v2, Lfc/i;

    if-nez v2, :cond_7

    goto :goto_4

    :cond_7
    invoke-virtual {v2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-static {p1, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-static {v6, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-instance v7, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    sget-object v8, Lcom/honeyspace/ui/common/model/ChangeMessage;->Companion:Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;->getCOMPONENT_NAME_SM()Ljava/lang/String;

    move-result-object v8

    const-string v9, "ChangeMessage.COMPONENT_NAME_SM"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v7, v8, p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {v6, v7}, Lcom/honeyspace/sdk/source/entity/AppItem;->setComponent(Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    iget p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    const/4 v6, 0x0

    const/16 v7, 0xc

    iget-object v8, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    invoke-static {v8, v2, p1, v6, v7}, Luh/a;->o0(Lgc/a;Lfc/i;III)V

    invoke-virtual {v2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-static {p1, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    iput-object p0, v0, Ljc/j;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput v4, v0, Ljc/j;->j:I

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->i0(Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_8

    goto :goto_5

    :cond_8
    :goto_3
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->i:Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/ChangeMessage;->saveReceivedChangeToSMSharedPref()V

    :goto_4
    move-object v1, v3

    :goto_5
    return-object v1
.end method

.method public static final e(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Ljc/l;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ljc/l;

    iget v3, v2, Ljc/l;->l:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ljc/l;->l:I

    goto :goto_0

    :cond_0
    new-instance v2, Ljc/l;

    invoke-direct {v2, v0, v1}, Ljc/l;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Ljc/l;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v12

    iget v3, v2, Ljc/l;->l:I

    sget-object v13, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    const/4 v14, 0x2

    const/4 v15, 0x0

    if-eqz v3, :cond_3

    if-eq v3, v4, :cond_2

    if-ne v3, v14, :cond_1

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v2, Ljc/l;->i:I

    iget-object v3, v2, Ljc/l;->h:Ljava/lang/String;

    iget-object v4, v2, Ljc/l;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v11, v3

    move-object v3, v1

    move v1, v0

    move-object v0, v4

    goto/16 :goto_2

    :cond_3
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->B:Lcom/honeyspace/ui/common/model/StkOperator;

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/model/StkOperator;->isStk(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    goto/16 :goto_5

    :cond_4
    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/model/StkOperator;->restoreStkPosition(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v5, v3

    if-nez v5, :cond_5

    move v5, v4

    goto :goto_1

    :cond_5
    move v5, v15

    :goto_1
    if-eqz v5, :cond_6

    goto/16 :goto_5

    :cond_6
    aget-object v5, v3, v15

    aget-object v6, v3, v4

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x4

    aget-object v3, v3, v7

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    iget v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    if-eq v6, v3, :cond_7

    goto/16 :goto_5

    :cond_7
    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->C:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v10, 0x18

    const/16 v16, 0x0

    iput-object v0, v2, Ljc/l;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v1, v2, Ljc/l;->h:Ljava/lang/String;

    iput v11, v2, Ljc/l;->i:I

    iput v4, v2, Ljc/l;->l:I

    move v4, v5

    move-object v5, v6

    move-object/from16 v6, p1

    move-object v9, v2

    move/from16 v17, v11

    move-object/from16 v11, v16

    invoke-static/range {v3 .. v11}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v12, :cond_8

    goto/16 :goto_6

    :cond_8
    move-object v11, v1

    move/from16 v1, v17

    :goto_2
    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v5

    const/4 v6, 0x0

    if-eq v4, v5, :cond_c

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v4

    if-le v1, v4, :cond_9

    goto :goto_4

    :cond_9
    new-instance v2, Lfc/c;

    invoke-direct {v2, v3, v1}, Lfc/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;I)V

    iget v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    check-cast v4, Ldc/m;

    invoke-virtual {v4, v3, v2}, Ldc/m;->h(ILfc/i;)I

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t(ILfc/i;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v15, 0x1

    if-ltz v15, :cond_a

    check-cast v2, Lfc/i;

    invoke-virtual {v2, v15}, Lfc/i;->d(I)V

    move v15, v3

    goto :goto_3

    :cond_a
    invoke-static {}, Luh/a;->k0()V

    throw v6

    :cond_b
    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v1, 0x34

    move-object v4, v0

    move-object v3, v11

    move v11, v1

    invoke-static/range {v4 .. v11}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->B:Lcom/honeyspace/ui/common/model/StkOperator;

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/model/StkOperator;->clearStkPref(Ljava/lang/String;)V

    goto :goto_5

    :cond_c
    :goto_4
    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "AddToHome"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_d

    new-instance v1, Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;

    invoke-static {v3}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0xc

    const/16 v21, 0x0

    move-object v15, v1

    invoke-direct/range {v15 .. v21}, Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;-><init>(Ljava/util/List;ZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    iput-object v6, v2, Ljc/l;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v6, v2, Ljc/l;->h:Ljava/lang/String;

    iput v14, v2, Ljc/l;->l:I

    invoke-interface {v0, v1, v2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v12, :cond_d

    goto :goto_6

    :cond_d
    :goto_5
    move-object v12, v13

    :goto_6
    return-object v12
.end method

.method public static final f(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)Ljava/util/ArrayList;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfc/i;

    instance-of v2, v1, Lfc/c;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lfc/c;

    iget-object v3, v2, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v3

    if-eq v3, p1, :cond_1

    iget-object v2, v2, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_1
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static final synthetic g(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic h(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)Lcom/honeyspace/ui/common/dex/CombinedDexInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    return-object p0
.end method

.method public static final synthetic i(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)Lcom/honeyspace/sdk/database/HoneyDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    return-object p0
.end method

.method public static final synthetic j(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public static j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V
    .locals 51

    move-object/from16 v0, p0

    and-int/lit8 v1, p7, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    move/from16 v1, p1

    :goto_0
    and-int/lit8 v3, p7, 0x2

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v5, p7, 0x4

    if-eqz v5, :cond_2

    sget-object v5, Lnm/o;->e:Lnm/o;

    goto :goto_2

    :cond_2
    move-object/from16 v5, p3

    :goto_2
    and-int/lit8 v6, p7, 0x8

    if-eqz v6, :cond_3

    const/4 v6, 0x0

    goto :goto_3

    :cond_3
    move/from16 v6, p4

    :goto_3
    and-int/lit8 v7, p7, 0x10

    if-eqz v7, :cond_4

    const/4 v7, 0x0

    goto :goto_4

    :cond_4
    move-object/from16 v7, p5

    :goto_4
    and-int/lit8 v9, p7, 0x20

    if-eqz v9, :cond_5

    const/4 v9, 0x0

    goto :goto_5

    :cond_5
    move/from16 v9, p6

    :goto_5
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v10, "insertDbIds"

    invoke-static {v5, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->F()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v10

    iget-boolean v11, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "updateItem updateRank="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v13, " updateDb="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v13, ", "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ", isTaskbarChild="

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v1, :cond_1c

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->z()I

    move-result v10

    iget-boolean v11, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->i0:Z

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    if-eqz v11, :cond_8

    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    xor-int/2addr v11, v4

    if-eqz v11, :cond_8

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    instance-of v11, v11, Lfc/d;

    if-nez v11, :cond_8

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lfc/i;

    instance-of v14, v14, Lfc/d;

    if-eqz v14, :cond_6

    goto :goto_6

    :cond_7
    const/4 v13, 0x0

    :goto_6
    check-cast v13, Lfc/i;

    if-eqz v13, :cond_8

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0, v10, v13}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t(ILfc/i;)V

    :cond_8
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v13, 0x0

    :goto_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v15, v11, 0x1

    if-ltz v11, :cond_1a

    check-cast v14, Lfc/i;

    sub-int/2addr v11, v13

    invoke-virtual {v14, v11}, Lfc/i;->d(I)V

    if-eqz v3, :cond_18

    invoke-virtual {v14}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v11

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    if-eqz v11, :cond_12

    invoke-virtual {v14}, Lfc/i;->c()I

    move-result v11

    invoke-virtual {v14}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    instance-of v2, v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object/from16 p3, v10

    const-string v10, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    if-eqz v2, :cond_b

    invoke-virtual {v14}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-static {v2, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v17, v2

    check-cast v17, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object v2, v4

    check-cast v2, Ldc/m;

    iget-object v2, v2, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v18

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual/range {v17 .. v17}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/drawable/Drawable;

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v8

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v8

    goto :goto_8

    :cond_9
    const/4 v8, 0x0

    :goto_8
    invoke-direct {v2, v8}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v8, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual/range {v17 .. v17}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/source/entity/IconState;

    if-nez v10, :cond_a

    sget-object v10, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :cond_a
    invoke-direct {v8, v10}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v10, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v25, v10

    invoke-virtual/range {v17 .. v17}, Lcom/honeyspace/sdk/source/entity/AppItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v19

    move/from16 p4, v15

    invoke-virtual/range {v19 .. v19}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v15

    invoke-direct {v10, v15}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v10, Lfc/c;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const v35, 0x1fe7c

    const/16 v36, 0x0

    move-object/from16 v19, v2

    move-object/from16 v26, v8

    invoke-static/range {v17 .. v36}, Lcom/honeyspace/sdk/source/entity/AppItem;->copy$default(Lcom/honeyspace/sdk/source/entity/AppItem;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v2

    invoke-direct {v10, v2, v11}, Lfc/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;I)V

    move/from16 v30, v6

    move/from16 p7, v9

    goto/16 :goto_b

    :cond_b
    move/from16 p4, v15

    instance-of v2, v8, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v2, :cond_10

    invoke-virtual {v14}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    const-string v8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v2, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-object v8, v4

    check-cast v8, Ldc/m;

    iget-object v8, v8, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v18

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->m:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object v15

    invoke-virtual {v15}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v15

    invoke-static {v15}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v19

    const/16 v20, 0x0

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v15

    invoke-virtual {v15}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v21, v15

    check-cast v21, Ljava/lang/String;

    const/16 v22, 0x0

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getOptions()I

    move-result v23

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    new-instance v15, Ljc/q;

    move/from16 v30, v6

    const/4 v6, 0x0

    invoke-direct {v15, v0, v6}, Ljc/q;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    const/16 v28, 0x1d4

    const/16 v29, 0x0

    move-object/from16 v17, v8

    move-object/from16 v27, v15

    invoke-static/range {v17 .. v29}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v8

    new-instance v15, Lfc/f;

    invoke-direct {v15, v8, v11}, Lfc/f;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;I)V

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A0:Ljc/a;

    const/4 v11, 0x0

    invoke-interface {v8, v15, v11}, Ljc/a;->b(Lfc/f;Lfc/i;)V

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object/from16 v31, v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v40

    const/16 v32, -0x1

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface/range {v17 .. v17}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v33

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const v49, 0x1fefc

    const/16 v50, 0x0

    move-object/from16 p5, v2

    invoke-static/range {v31 .. v50}, Lcom/honeyspace/sdk/source/entity/AppItem;->copy$default(Lcom/honeyspace/sdk/source/entity/AppItem;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v2

    move-object/from16 p6, v10

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    invoke-virtual {v2, v10}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v10, :cond_c

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/IconState;->isGrayOrDimState()Z

    move-result v10

    move/from16 p7, v9

    const/4 v9, 0x1

    if-ne v10, v9, :cond_d

    const/4 v9, 0x1

    goto :goto_a

    :cond_c
    move/from16 p7, v9

    :cond_d
    const/4 v9, 0x0

    :goto_a
    if-eqz v9, :cond_e

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v9

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_e
    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->setLabel(Landroidx/lifecycle/MutableLiveData;)V

    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v8, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    const/16 v18, 0x0

    new-instance v6, Ljc/p;

    const/4 v9, 0x0

    invoke-direct {v6, v15, v2, v9}, Ljc/p;-><init>(Lfc/f;Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)V

    const/16 v21, 0x3

    const/16 v22, 0x0

    const/16 v19, 0x0

    move-object/from16 v20, v6

    invoke-static/range {v17 .. v22}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-object/from16 v2, p5

    move-object/from16 v10, p6

    move/from16 v9, p7

    const/4 v6, 0x0

    goto/16 :goto_9

    :cond_f
    move/from16 p7, v9

    move-object v10, v15

    goto :goto_b

    :cond_10
    move/from16 v30, v6

    move/from16 p7, v9

    instance-of v2, v8, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v2, :cond_11

    invoke-virtual {v14}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    const-string v6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.ShortcutItem"

    invoke-static {v2, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v0, v11, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y(ILcom/honeyspace/sdk/source/entity/ShortcutItem;)Lfc/i;

    move-result-object v10

    goto :goto_b

    :cond_11
    move-object v10, v14

    :goto_b
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    check-cast v4, Ldc/m;

    invoke-virtual {v4, v2, v10}, Ldc/m;->h(ILfc/i;)I

    goto/16 :goto_e

    :cond_12
    move/from16 v30, v6

    move/from16 p7, v9

    move-object/from16 p3, v10

    move/from16 p4, v15

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_15

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v6, v11

    check-cast v6, Lfc/i;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    invoke-virtual {v14}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    if-ne v6, v8, :cond_14

    const/4 v9, 0x1

    goto :goto_c

    :cond_14
    const/4 v9, 0x0

    :goto_c
    if-eqz v9, :cond_13

    goto :goto_d

    :cond_15
    const/4 v11, 0x0

    :goto_d
    check-cast v11, Lfc/i;

    if-eqz v11, :cond_16

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v14}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "updateItem() skip adding item. skipCount = "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", item = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_f

    :cond_16
    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    if-eqz v2, :cond_17

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v2

    if-eqz v2, :cond_17

    iget-boolean v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v2, :cond_17

    iget v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    invoke-virtual {v14}, Lfc/i;->c()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->F()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v8

    invoke-static {v4, v14, v2, v6, v8}, Luh/a;->p0(Lgc/a;Lfc/i;IILcom/honeyspace/sdk/database/field/DisplayType;)V

    goto :goto_e

    :cond_17
    iget-boolean v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->p0:Z

    if-nez v2, :cond_19

    iget v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    invoke-virtual {v14}, Lfc/i;->c()I

    move-result v6

    const/16 v8, 0x8

    invoke-static {v4, v14, v2, v6, v8}, Luh/a;->o0(Lgc/a;Lfc/i;III)V

    goto :goto_e

    :cond_18
    move/from16 v30, v6

    move/from16 p7, v9

    move-object/from16 p3, v10

    move/from16 p4, v15

    :cond_19
    :goto_e
    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->d0(Ljava/util/ArrayList;)V

    invoke-virtual {v14}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "updateItem "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", insert="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_f
    move-object/from16 v10, p3

    move/from16 v11, p4

    move/from16 v9, p7

    move/from16 v6, v30

    const/4 v4, 0x1

    goto/16 :goto_7

    :cond_1a
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_1b
    move/from16 v30, v6

    move/from16 p7, v9

    if-eqz v3, :cond_1d

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    if-eqz v2, :cond_1d

    invoke-virtual {v12}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v0, v12}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->d0(Ljava/util/ArrayList;)V

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D:Lcom/honeyspace/common/log/SALogging;

    iget-object v14, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    const-string v15, "0020"

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x18

    const/16 v20, 0x0

    invoke-static/range {v13 .. v20}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    goto :goto_10

    :cond_1c
    move/from16 v30, v6

    move/from16 p7, v9

    :cond_1d
    :goto_10
    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Ljc/i1;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 p1, v4

    move-object/from16 p2, v7

    move/from16 p3, p7

    move-object/from16 p4, p0

    move/from16 p5, v30

    move-object/from16 p6, v6

    invoke-direct/range {p1 .. p6}, Ljc/i1;-><init>(Lum/a;ZLcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZLkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    move-object/from16 p0, v1

    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move/from16 p4, v0

    move-object/from16 p5, v5

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic k(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)Lfc/i;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G(I)Lfc/i;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic l(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)Lgc/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    return-object p0
.end method

.method public static final m(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Ljc/z;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ljc/z;

    iget v4, v3, Ljc/z;->k:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Ljc/z;->k:I

    goto :goto_0

    :cond_0
    new-instance v3, Ljc/z;

    invoke-direct {v3, v0, v2}, Ljc/z;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Ljc/z;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v14

    iget v4, v3, Ljc/z;->k:I

    const/4 v5, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v11, 0x0

    if-eqz v4, :cond_4

    if-eq v4, v5, :cond_3

    if-eq v4, v7, :cond_2

    if-ne v4, v6, :cond_1

    iget-object v0, v3, Ljc/z;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object v1, v3, Ljc/z;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v21, v1

    move-object v1, v0

    move-object/from16 v0, v21

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v3, Ljc/z;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object v1, v3, Ljc/z;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v21, v1

    move-object v1, v0

    move-object/from16 v0, v21

    goto/16 :goto_3

    :cond_3
    iget-object v0, v3, Ljc/z;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object v1, v3, Ljc/z;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v21, v1

    move-object v1, v0

    move-object/from16 v0, v21

    goto :goto_1

    :cond_4
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    if-eqz v2, :cond_5

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    new-instance v2, Ljc/v;

    invoke-direct {v2, v0, v6}, Ljc/v;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-virtual {v3, v8, v1, v2}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageRemoved(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;Lum/c;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q(Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_5
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    const/4 v4, 0x0

    if-eqz v2, :cond_7

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    new-instance v9, Ljc/q;

    invoke-direct {v9, v0, v7}, Ljc/q;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    sget-object v10, Lfa/d;->K:Lfa/d;

    new-instance v11, Ljc/a0;

    invoke-direct {v11, v4}, Ljc/a0;-><init>(Lkotlin/coroutines/Continuation;)V

    iput-object v0, v3, Ljc/z;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v1, v3, Ljc/z;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iput v5, v3, Ljc/z;->k:I

    move-object v4, v2

    move-object v5, v8

    move-object v7, v9

    move-object v8, v10

    move-object v9, v11

    move-object v10, v3

    invoke-virtual/range {v4 .. v10}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageAdded(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;Lum/e;Lum/c;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v14, :cond_6

    goto/16 :goto_9

    :cond_6
    :goto_1
    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q(Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_7
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    const/4 v9, 0x1

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v5}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v5

    if-eqz v5, :cond_8

    new-instance v5, Ljc/b0;

    invoke-direct {v5, v0, v4}, Ljc/b0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    move-object v10, v5

    goto :goto_2

    :cond_8
    move-object v10, v4

    :goto_2
    new-instance v12, Ljc/v;

    const/4 v4, 0x4

    invoke-direct {v12, v0, v4}, Ljc/v;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    sget-object v13, Ljc/c0;->h:Ljc/c0;

    new-instance v15, Ljc/v;

    const/4 v4, 0x5

    invoke-direct {v15, v0, v4}, Ljc/v;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    new-instance v5, Ljc/v;

    invoke-direct {v5, v0, v11}, Ljc/v;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    iput-object v0, v3, Ljc/z;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v1, v3, Ljc/z;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iput v7, v3, Ljc/z;->k:I

    move-object v4, v2

    move-object v2, v5

    move-object v5, v8

    move v7, v9

    move-object v8, v10

    move-object v9, v12

    move-object v10, v13

    move-object v11, v15

    move-object v12, v2

    move-object v13, v3

    invoke-virtual/range {v4 .. v13}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageChanged(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;ZLum/e;Lum/c;Lum/c;Lum/c;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v14, :cond_9

    goto/16 :goto_9

    :cond_9
    :goto_3
    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q(Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_a
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    if-eqz v2, :cond_c

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    const/4 v7, 0x0

    const/4 v9, 0x4

    const/4 v10, 0x0

    iput-object v0, v3, Ljc/z;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v1, v3, Ljc/z;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iput v6, v3, Ljc/z;->k:I

    move-object v5, v8

    move-object v6, v2

    move-object v8, v3

    invoke-static/range {v4 .. v10}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageAvailable$default(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;Lum/c;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v14, :cond_b

    goto/16 :goto_9

    :cond_b
    :goto_4
    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->getPackageNames()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_f

    array-length v2, v1

    :goto_5
    if-ge v11, v2, :cond_f

    aget-object v3, v1, v11

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_c
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;

    if-eqz v2, :cond_d

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;

    const/16 v18, 0x0

    const/16 v19, 0x4

    const/16 v20, 0x0

    move-object/from16 v16, v8

    move-object/from16 v17, v1

    invoke-static/range {v15 .. v20}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageUnavailable$default(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;Lum/c;ILjava/lang/Object;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->getPackageNames()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_f

    array-length v2, v1

    :goto_6
    if-ge v11, v2, :cond_f

    aget-object v3, v1, v11

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    :cond_d
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    if-eqz v2, :cond_e

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    const/16 v18, 0x0

    const/16 v19, 0x4

    const/16 v20, 0x0

    move-object/from16 v16, v8

    move-object/from16 v17, v1

    invoke-static/range {v15 .. v20}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageSuspended$default(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;Lum/c;ILjava/lang/Object;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->getPackageNames()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    :goto_7
    if-ge v11, v2, :cond_f

    aget-object v3, v1, v11

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_e
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;

    if-eqz v2, :cond_f

    invoke-static {v8}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->I:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v7, 0x0

    new-instance v8, Ljc/y;

    invoke-direct {v8, v0, v2, v1, v4}, Ljc/y;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_f
    :goto_8
    sget-object v14, Lmm/n;->a:Lmm/n;

    :goto_9
    return-object v14
.end method

.method public static final synthetic n(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->V()Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final o(ILfc/i;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V
    .locals 9

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0, p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->removeTaskId(I)Z

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    iput-boolean p0, p1, Lfc/i;->h:Z

    const/4 p0, -0x1

    invoke-virtual {v0, p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->setRunningTaskId(I)V

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x37

    move-object v1, p2

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    return-void
.end method

.method public static final p(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v4, v3, Ljc/z0;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Ljc/z0;

    iget v5, v4, Ljc/z0;->o:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Ljc/z0;->o:I

    goto :goto_0

    :cond_0
    new-instance v4, Ljc/z0;

    invoke-direct {v4, v0, v3}, Ljc/z0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v3, v4, Ljc/z0;->m:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    iget v6, v4, Ljc/z0;->o:I

    sget-object v7, Lmm/n;->a:Lmm/n;

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v6, :cond_2

    if-ne v6, v9, :cond_1

    iget v0, v4, Ljc/z0;->l:I

    iget-object v1, v4, Ljc/z0;->k:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v2, v4, Ljc/z0;->j:Lfc/i;

    iget-object v5, v4, Ljc/z0;->i:Ljava/lang/String;

    iget-object v6, v4, Ljc/z0;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v4, v4, Ljc/z0;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v3}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v1

    move-object v10, v2

    move-object v2, v6

    move v1, v0

    move-object v0, v4

    goto/16 :goto_8

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v3}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string v3, "ChangeDialer.COMPONENT_NAME_OEM"

    const-string v6, "ChangeDialer.COMPONENT_NAME_TDIALER"

    if-eqz v1, :cond_4

    if-eq v1, v9, :cond_3

    const-string v1, "wrong value with T Dialer settings"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_9

    :cond_3
    sget-object v10, Lcom/honeyspace/ui/common/model/ChangeDialer;->Companion:Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_OEM()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_TDIALER()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    sget-object v10, Lcom/honeyspace/ui/common/model/ChangeDialer;->Companion:Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_TDIALER()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_OEM()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v6

    :goto_1
    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_15

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lfc/i;

    instance-of v12, v10, Lfc/c;

    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q:Lcom/honeyspace/ui/common/model/ChangeDialer;

    if-eqz v12, :cond_6

    invoke-virtual {v13, v1, v2}, Lcom/honeyspace/ui/common/model/ChangeDialer;->saveNeedToChangeWorkspacePref(ILcom/honeyspace/sdk/database/field/DisplayType;)V

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    new-instance v10, Ljc/a1;

    invoke-direct {v10, v0, v1, v2, v8}, Ljc/a1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V

    const/16 v18, 0x3

    const/16 v19, 0x0

    move-object/from16 v17, v10

    invoke-static/range {v14 .. v19}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    :cond_6
    instance-of v12, v10, Lfc/f;

    if-eqz v12, :cond_5

    move-object v8, v10

    check-cast v8, Lfc/f;

    iget-object v8, v8, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v8

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_7
    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    instance-of v15, v14, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v15, :cond_7

    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v15

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v15

    invoke-virtual {v15}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_9

    goto :goto_4

    :cond_a
    const/4 v14, 0x0

    :goto_4
    if-eqz v14, :cond_b

    move v8, v9

    goto :goto_5

    :cond_b
    const/4 v8, 0x0

    :goto_5
    if-nez v8, :cond_14

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v14, v12

    check-cast v14, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v14

    invoke-virtual {v14}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v11}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_c

    goto :goto_6

    :cond_d
    const/4 v12, 0x0

    :goto_6
    move-object v8, v12

    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v8, :cond_14

    const-string v6, "changeDialer, "

    const-string v12, " -> "

    const-string v14, " in "

    invoke-static {v6, v11, v12, v3, v14}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " hotseat folder"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v13, v1, v2}, Lcom/honeyspace/ui/common/model/ChangeDialer;->saveNeedToChangeWorkspacePref(ILcom/honeyspace/sdk/database/field/DisplayType;)V

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHiddenAppList()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_e

    goto :goto_7

    :cond_f
    const/4 v11, 0x0

    :goto_7
    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz v11, :cond_11

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_11

    new-instance v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v11

    invoke-direct {v12, v6, v11}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    invoke-static {v12}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    sget-object v11, Lcom/honeyspace/sdk/database/field/HiddenType;->USER:Lcom/honeyspace/sdk/database/field/HiddenType;

    iput-object v0, v4, Ljc/z0;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v2, v4, Ljc/z0;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v3, v4, Ljc/z0;->i:Ljava/lang/String;

    iput-object v10, v4, Ljc/z0;->j:Lfc/i;

    iput-object v8, v4, Ljc/z0;->k:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput v1, v4, Ljc/z0;->l:I

    iput v9, v4, Ljc/z0;->o:I

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    check-cast v9, Ldc/m;

    invoke-virtual {v9, v11, v6, v4}, Ldc/m;->o(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v5, :cond_10

    goto/16 :goto_a

    :cond_10
    move-object v5, v3

    :goto_8
    move-object v3, v5

    :cond_11
    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v5

    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v4

    if-eqz v4, :cond_13

    invoke-virtual {v4, v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setComponent(Ljava/lang/String;)V

    new-instance v5, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v4

    invoke-direct {v5, v3, v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v8, v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->setComponent(Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    iget v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    const/4 v14, 0x0

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    const/16 v6, 0xc

    const/4 v9, 0x0

    invoke-static {v5, v10, v4, v9, v6}, Luh/a;->o0(Lgc/a;Lfc/i;III)V

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x37

    move-object v11, v0

    invoke-static/range {v11 .. v18}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    move-object v4, v10

    check-cast v4, Lfc/f;

    iget-object v4, v4, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G(I)Lfc/i;

    move-result-object v4

    if-eqz v4, :cond_12

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A0:Ljc/a;

    const/4 v6, 0x0

    invoke-interface {v5, v4, v6}, Ljc/a;->l(Lfc/i;Lum/a;)V

    :cond_12
    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-virtual {v4, v10}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->updateBadgeDirectly(Ljava/lang/Object;)V

    :cond_13
    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v9, Ljc/b1;

    const/16 v18, 0x0

    move-object v11, v9

    move-object v12, v0

    move v13, v1

    move-object v14, v10

    move-object v15, v8

    move-object/from16 v16, v3

    move-object/from16 v17, v2

    invoke-direct/range {v11 .. v18}, Ljc/b1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILfc/i;Lcom/honeyspace/sdk/source/entity/AppItem;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    move-object v11, v4

    move-object v12, v5

    move-object v13, v6

    move-object v14, v9

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_9

    :cond_14
    const/4 v8, 0x0

    goto/16 :goto_2

    :cond_15
    :goto_9
    move-object v5, v7

    :goto_a
    return-object v5
.end method


# virtual methods
.method public final A()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final B()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E:Lcom/honeyspace/sdk/HoneySystemController;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemController;->getActivityData()Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->semIsResumed()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final C()Lcom/honeyspace/sdk/source/entity/PendingItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    return-object p0
.end method

.method public final D()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->s:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method public final E()I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHotseatCountForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHotseatCount()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final F()Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public final G(I)Lfc/i;
    .locals 6

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lfc/i;

    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lfc/i;

    invoke-virtual {v1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    if-ne v1, p1, :cond_4

    move v1, v2

    goto :goto_2

    :cond_4
    move v1, v3

    :goto_2
    if-eqz v1, :cond_3

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_3
    check-cast v0, Lfc/i;

    return-object v0
.end method

.method public final H(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p2, Ljc/t;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ljc/t;

    iget v1, v0, Ljc/t;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ljc/t;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Ljc/t;

    invoke-direct {v0, p0, p2}, Ljc/t;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Ljc/t;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljc/t;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Ljc/t;->e:Lkotlin/jvm/internal/z;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p2, Lkotlin/jvm/internal/z;

    invoke-direct {p2}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Ljc/u;

    const/4 v2, 0x0

    invoke-direct {v7, p2, p0, p1, v2}, Ljc/u;-><init>(Lkotlin/jvm/internal/z;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    iput-object p2, v0, Ljc/t;->e:Lkotlin/jvm/internal/z;

    iput v3, v0, Ljc/t;->j:I

    invoke-interface {p0, v0}, Lkotlinx/coroutines/Job;->join(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_3

    return-object v1

    :cond_3
    move-object p0, p2

    :goto_1
    iget-object p0, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    return-object p0
.end method

.method public final I(Lkotlin/jvm/internal/e;)I
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lfc/i;

    invoke-virtual {p1, v2}, Lkotlin/jvm/internal/e;->c(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final J()Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    return-object p0
.end method

.method public final K()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->g0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final L()I
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->F()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    sget-object v1, Ljc/b;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eq v0, v1, :cond_1

    const/4 p0, 0x2

    if-ne v0, p0, :cond_0

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHotseatCount()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->D()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHotseatCount()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final M()V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    check-cast v0, Ldc/m;

    iget-object v0, v0, Ldc/m;->z:Lkotlinx/coroutines/flow/Flow;

    new-instance v1, Ljc/l0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ljc/l0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getAppsButton()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v3, Ljc/e1;

    invoke-direct {v3, p0, v2}, Ljc/e1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :goto_0
    const-string v0, "com.samsung.android.multiwindow.ADD_PAIR_APP_SHORTCUT_LAUNCHER"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-virtual {v3, v0}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v3, Ljc/m0;

    invoke-direct {v3, p0, v2}, Ljc/m0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v3, "UpdateOMCItems"

    invoke-static {v0, v3}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    if-eqz v3, :cond_1

    new-instance v4, Ljc/k0;

    invoke-direct {v4, p0, v2}, Ljc/k0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->z:Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;->getEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    new-instance v4, Ljc/g0;

    invoke-direct {v4, p0, v2}, Ljc/g0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q:Lcom/honeyspace/ui/common/model/ChangeDialer;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/model/ChangeDialer;->isSupportChangeTDialer()Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "ChangeDialer"

    invoke-static {v0, v3}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v3, Ljc/d0;

    invoke-direct {v3, p0, v2}, Ljc/d0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_2
    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getDEFAULT_T_DIALER()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->r:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v3, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v3, Ljc/e0;

    invoke-direct {v3, p0, v2}, Ljc/e0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->i:Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/ChangeMessage;->isSupportChangeToSM()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "registerChangeMessageToSMReceiver"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l0:Lf/h0;

    new-instance v5, Landroid/content/IntentFilter;

    const-string v0, "com.samsung.android.messaging.action.REQ_HOTSEAT_CHANGE_TO_SM"

    invoke-direct {v5, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v6, "com.samsung.android.launcher.permission.MESSAGE_CHANGED"

    const/4 v7, 0x0

    const/4 v8, 0x2

    invoke-virtual/range {v3 .. v8}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    :cond_4
    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHotseatCount()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    const/4 v3, 0x1

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v3, Ljc/i0;

    invoke-direct {v3, p0, v2}, Ljc/i0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getIconView()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v1, Ljc/j0;

    invoke-direct {v1, p0, v2}, Ljc/j0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final N(II)Lfc/f;
    .locals 15

    move-object v0, p0

    new-instance v1, Lfc/f;

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->m:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Ljc/q;

    const/4 v3, 0x3

    invoke-direct {v12, p0, v3}, Ljc/q;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    const/16 v13, 0x1fe

    const/4 v14, 0x0

    move/from16 v3, p1

    invoke-static/range {v2 .. v14}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v2

    move/from16 v3, p2

    invoke-direct {v1, v2, v3}, Lfc/f;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;I)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "insertFolderItem() folder = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    check-cast v0, Ldc/m;

    invoke-virtual {v0, v2, v1}, Ldc/m;->h(ILfc/i;)I

    return-object v1
.end method

.method public final P()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->p0:Z

    invoke-interface {v0, p0}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result p0

    return p0
.end method

.method public final Q()Z
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final R()Z
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->W:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v2, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v3

    invoke-interface {v1, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_HINT()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v3, 0x0

    :goto_1
    return v3
.end method

.method public final S()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "TaskbarState"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method public final T(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->x:Lcc/f;

    const-string v1, "itemClick(minimize) - id="

    const-string v2, "itemClick(start) - id="

    const-string v3, "itemClick(start ShortcutItem) - id="

    const-string v4, "item"

    invoke-static {p2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "view"

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    instance-of v4, p2, Lcom/honeyspace/sdk/source/entity/AppItem;
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, ", component="

    if-eqz v4, :cond_0

    :try_start_1
    move-object v4, p2

    check-cast v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Lcc/f;->e(I)Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v4, p2

    check-cast v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v4

    invoke-virtual {v0, v4}, Lcc/f;->d(I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    check-cast p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result p1

    invoke-static {}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->minimizeTaskById(I)Z

    goto/16 :goto_2

    :cond_0
    instance-of v0, p2, Lcom/honeyspace/sdk/source/entity/ShortcutItem;
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v1, "view.context"

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->n:Lcom/honeyspace/sdk/HoneyActionController;

    if-eqz v0, :cond_1

    :try_start_2
    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    move-object v2, p2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyActionController;->getStartActivity()Lum/f;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, p2

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-interface {v0, p1, v1, p2}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_1
    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    instance-of v3, p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v6, 0x0

    if-eqz v3, :cond_2

    move-object v3, p2

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    goto :goto_0

    :cond_2
    move-object v3, v6

    :goto_0
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    goto :goto_1

    :cond_3
    move-object v3, v6

    :goto_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyActionController;->getStartActivity()Lum/f;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p1, v6, p2}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->J:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-interface {p1}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->taskbarPerformed()V
    :try_end_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "SecurityException when launching activity: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :catch_1
    const-string p1, "PackageUtils: Activity Not Found"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    :goto_3
    return-void
.end method

.method public final V()Lkotlinx/coroutines/Job;
    .locals 6

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Ljc/r0;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Ljc/r0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public final W(Lcom/honeyspace/sdk/ActivityResultInfo;)V
    .locals 29

    move-object/from16 v8, p0

    const-string v0, "activityResult"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getRequestCode()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getResultCode()I

    move-result v2

    iget-object v3, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    const-string v4, "Activity result received  requestCode : "

    const-string v5, ", resultCode : "

    const-string v6, ", configWaitingItem : "

    invoke-static {v4, v0, v5, v2, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getRequestCode()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_16

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getResultCode()I

    move-result v0

    const/4 v2, -0x1

    const/4 v9, 0x0

    if-eq v0, v2, :cond_1

    if-eqz v0, :cond_0

    goto/16 :goto_9

    :cond_0
    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v0, :cond_15

    const-string v0, "clearPendingItem()"

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x36

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    iput-object v9, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    goto/16 :goto_9

    :cond_1
    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v0, :cond_15

    sget-object v2, Lcom/honeyspace/sdk/source/entity/PendingItem;->Companion:Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;

    invoke-virtual {v2, v0}, Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;->copy(Lcom/honeyspace/sdk/source/entity/PendingItem;)Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getData()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v2, "android.content.pm.extra.PIN_ITEM_REQUEST"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    instance-of v3, v2, Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v3, :cond_2

    move-object v9, v2

    check-cast v9, Landroid/content/pm/LauncherApps$PinItemRequest;

    :cond_2
    const-string v3, "intent.toUri(0)"

    iget-object v4, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    if-eqz v9, :cond_4

    invoke-virtual {v9}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v5

    if-nez v5, :cond_3

    goto/16 :goto_0

    :cond_3
    invoke-virtual {v5}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    invoke-virtual {v7, v5}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getIntent(Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;

    move-result-object v7

    invoke-virtual {v5}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v15

    move-object/from16 v25, v15

    new-instance v13, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v11

    const-class v12, Landroid/content/pm/LauncherApps;

    invoke-virtual {v4, v12}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/pm/LauncherApps;

    sget-object v14, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {v14}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result v2

    invoke-virtual {v12, v5, v2}, Landroid/content/pm/LauncherApps;->getShortcutIconDrawable(Landroid/content/pm/ShortcutInfo;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/16 v12, 0x10

    invoke-virtual {v11, v2, v12}, Landroid/content/pm/PackageManager;->semGetDrawableForIconTray(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const-string v11, "context.packageManager.s\u2026QUIRCLE\n                )"

    invoke-static {v2, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v14}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v11

    invoke-virtual {v14}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v12

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/4 v14, 0x4

    invoke-static {v2, v11, v12, v14}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v13, v10, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iget-object v2, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-interface {v2, v5}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->addShortcutInfo(Landroid/content/pm/ShortcutInfo;)V

    invoke-virtual {v9}, Landroid/content/pm/LauncherApps$PinItemRequest;->accept()Z

    new-instance v2, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-object v10, v2

    const/4 v11, -0x1

    new-instance v9, Landroidx/lifecycle/MutableLiveData;

    move-object v12, v9

    invoke-direct {v9, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v9, Landroidx/lifecycle/MutableLiveData;

    move-object v13, v9

    invoke-direct {v9, v6}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v14, 0x0

    const/4 v6, 0x0

    move-object v9, v15

    move-object v15, v6

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/4 v6, 0x0

    invoke-virtual {v7, v6}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v24, v6

    invoke-static {v6, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "userHandle"

    invoke-static {v9, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/content/pm/ShortcutInfo;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v26

    const/16 v27, 0x1ff8

    const/16 v28, 0x0

    invoke-direct/range {v10 .. v28}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILkotlin/jvm/internal/f;)V

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v2, 0x0

    :goto_1
    const/4 v5, 0x1

    if-nez v2, :cond_12

    const-string v2, "android.intent.extra.shortcut.INTENT"

    const-class v6, Landroid/content/Intent;

    invoke-virtual {v1, v2, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Intent;

    const-string v6, "android.intent.extra.shortcut.NAME"

    invoke-virtual {v1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v2, :cond_11

    if-eqz v6, :cond_11

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    const/4 v9, 0x0

    invoke-virtual {v7, v2, v9}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v7

    if-nez v7, :cond_5

    goto/16 :goto_4

    :cond_5
    iget-object v9, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v9, Landroid/content/pm/ActivityInfo;->permission:Ljava/lang/String;

    iget-object v9, v9, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v11, "android.intent.action.CHOOSER"

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    const-string v7, "Can\'t add legacy shortcut: chooser shortcut is not valid"

    invoke-static {v8, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_6
    iget-object v11, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean v11, v11, Landroid/content/pm/ActivityInfo;->exported:Z

    if-nez v11, :cond_7

    const-string v7, "Can\'t add legacy shortcut: exported is false"

    invoke-static {v8, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_7
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_8

    const-string v7, "Can\'t add legacy shortcut: packageName is empty"

    invoke-static {v8, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_8
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_9

    goto :goto_2

    :cond_9
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v11

    invoke-virtual {v11, v10, v9}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    if-eqz v9, :cond_a

    const-string v7, "Can\'t add legacy shortcut: permission is not granted"

    invoke-static {v8, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_a
    invoke-static {v10}, Landroid/app/AppOpsManager;->permissionToOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_b

    :goto_2
    move v7, v5

    goto :goto_5

    :cond_b
    :try_start_0
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    iget-object v7, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const/4 v10, 0x0

    invoke-virtual {v9, v7, v10}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v7

    iget v7, v7, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v9, 0x17

    if-lt v7, v9, :cond_c

    move v7, v5

    goto :goto_3

    :cond_c
    const/4 v7, 0x0

    :goto_3
    if-nez v7, :cond_d

    const-string v9, "Can\'t add legacy shortcut: targetSdkVersion is low"

    invoke-static {v8, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    const-string v7, "Can\'t add legacy shortcut: name not found"

    invoke-static {v8, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_4
    const/4 v7, 0x0

    :cond_d
    :goto_5
    if-nez v7, :cond_e

    goto/16 :goto_7

    :cond_e
    const-string v7, "android.intent.extra.shortcut.ICON"

    const-class v9, Landroid/graphics/Bitmap;

    invoke-virtual {v1, v7, v9}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-nez v1, :cond_10

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getActivityInfo()Landroid/content/pm/LauncherActivityInfo;

    move-result-object v1

    if-eqz v1, :cond_f

    sget-object v7, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {v7}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result v9

    invoke-virtual {v1, v9}, Landroid/content/pm/LauncherActivityInfo;->semGetBadgedIconForIconTray(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-virtual {v7}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v9

    invoke-virtual {v7}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v7

    const/4 v10, 0x4

    invoke-static {v1, v9, v7, v10}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_6

    :cond_f
    const/4 v1, 0x0

    :cond_10
    :goto_6
    new-instance v7, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {v7, v4, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    new-instance v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-object v9, v1

    const/4 v10, -0x1

    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    move-object v11, v4

    invoke-direct {v4, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    move-object v12, v4

    invoke-direct {v4, v6}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v23, v2

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getUser()Landroid/os/UserHandle;

    move-result-object v24

    const/16 v25, 0x0

    const v26, 0x9ff8

    const/16 v27, 0x0

    invoke-direct/range {v9 .. v27}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILkotlin/jvm/internal/f;)V

    move-object v11, v1

    goto :goto_8

    :cond_11
    :goto_7
    const/4 v2, 0x0

    :cond_12
    move-object v11, v2

    :goto_8
    if-eqz v11, :cond_15

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getFolderTargetView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_14

    iget-object v1, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->r0:Lum/e;

    if-eqz v1, :cond_13

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getFolderTargetView()Landroid/view/View;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getFolderTargetView()Landroid/view/View;

    move-result-object v10

    invoke-static {v10}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x1c

    const/16 v16, 0x0

    move-object v9, v4

    invoke-direct/range {v9 .. v16}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v1, v2, v3}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :cond_13
    const-string v0, "shortcutFolderDropRunnable"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_14
    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellX()I

    move-result v0

    invoke-virtual {v8, v0, v11}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y(ILcom/honeyspace/sdk/source/entity/ShortcutItem;)Lfc/i;

    move-result-object v0

    invoke-virtual {v0}, Lfc/i;->c()I

    move-result v1

    invoke-virtual {v8, v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t(ILfc/i;)V

    new-instance v0, Ljc/c;

    invoke-direct {v0, v8, v5}, Ljc/c;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Ljc/y0;

    const/4 v1, 0x0

    invoke-direct {v12, v8, v0, v1}, Ljc/y0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lum/a;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_15
    :goto_9
    const/4 v0, 0x0

    iput-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    :cond_16
    return-void
.end method

.method public final X()V
    .locals 8

    new-instance v0, Ljc/c;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Ljc/c;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Ljc/y0;

    const/4 v1, 0x0

    invoke-direct {v5, p0, v0, v1}, Ljc/y0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lum/a;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final Y()V
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lfc/i;

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    if-nez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    :goto_1
    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfc/i;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    return-void
.end method

.method public final a0(Ljava/util/List;)V
    .locals 34

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "baseItems"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "removeFromHome it = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lfc/i;

    invoke-virtual {v8}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    if-ne v8, v9, :cond_2

    move v8, v4

    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    :goto_1
    if-eqz v8, :cond_1

    goto :goto_2

    :cond_3
    const/4 v7, 0x0

    :goto_2
    check-cast v7, Lfc/i;

    if-eqz v7, :cond_0

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->w:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result v6

    if-eqz v6, :cond_5

    instance-of v6, v3, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v6, :cond_5

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v4

    sget-object v6, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v4, v6, :cond_4

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->w:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v9, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1fe

    const/16 v20, 0x0

    invoke-static/range {v8 .. v20}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    goto :goto_3

    :cond_4
    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->w:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v22, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x1fe

    const/16 v33, 0x0

    move-object/from16 v21, v4

    invoke-static/range {v21 .. v33}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    :cond_5
    :goto_3
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    check-cast v4, Ldc/m;

    const-string v5, "removeFromHome"

    invoke-virtual {v4, v7, v5}, Ldc/m;->a(Lfc/i;Ljava/lang/String;)V

    instance-of v4, v7, Lfc/c;

    if-eqz v4, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->V()Lkotlinx/coroutines/Job;

    :cond_6
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->c0(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    goto/16 :goto_0

    :cond_7
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v4

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A0:Ljc/a;

    new-instance v3, Ljc/c;

    const/4 v4, 0x6

    invoke-direct {v3, v0, v4}, Ljc/c;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    invoke-interface {v1, v2, v3}, Ljc/a;->f(Ljava/util/ArrayList;Ljc/c;)V

    :cond_8
    return-void
.end method

.method public final b0()V
    .locals 6

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Ljc/c1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Ljc/c1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final c0(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 7

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Ljc/d1;

    const/4 v0, 0x0

    invoke-direct {v4, p1, p0, v0}, Ljc/d1;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final d0(Ljava/util/ArrayList;)V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lfc/i;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lfc/i;->e:Z

    iput-boolean v0, p1, Lfc/i;->i:Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final e0(Lfc/m;)V
    .locals 6

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h0:Lfc/m;

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v0, :cond_4

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-boolean v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->p0:Z

    invoke-interface {v0, v4}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isMainState(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    :cond_0
    iget-object v0, p1, Lfc/m;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    if-ne v0, v2, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    iget-object v4, p1, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    xor-int/lit8 v5, v0, 0x1

    invoke-virtual {v4, v5}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setHideLabel(Z)V

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getIconView()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    iget-object v4, p1, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->getHideLabel()Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->getShowHomeLabel()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    move v0, v3

    goto :goto_2

    :cond_3
    :goto_1
    move v0, v1

    :goto_2
    invoke-virtual {v4, v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setHideLabel(Z)V

    goto :goto_4

    :cond_4
    :goto_3
    iget-object v0, p1, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setHideLabel(Z)V

    :cond_5
    :goto_4
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->whiteBgColorUpdater:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    if-eqz v0, :cond_6

    iget-object v4, p1, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v0, v4, v1}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;->changeWhiteBgTextColor(Lcom/honeyspace/sdk/source/entity/IconStyle;I)V

    new-array v0, v1, [Lmm/f;

    new-instance v1, Lmm/f;

    sget-object v4, Lcom/honeyspace/sdk/HomeScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Select;

    iget-object p1, p1, Lfc/m;->h:Lfc/l;

    invoke-virtual {p1}, Lfc/l;->h()I

    move-result p1

    int-to-float p1, p1

    const v5, 0x3d8f5c28    # 0.06999999f

    mul-float/2addr p1, v5

    int-to-float v2, v2

    div-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {v1, v4, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v3

    invoke-static {v0}, Lnm/u;->t0([Lmm/f;)Ljava/util/HashMap;

    move-result-object p1

    sget-object v0, Ljc/c0;->i:Ljc/c0;

    invoke-static {p1, v0}, Lzn/a;->q0(Ljava/util/Map;Lum/c;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->z0:Ljava/util/Map;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->n0:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {p1, v0}, Lnm/u;->s0(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->x0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_5

    :cond_6
    const-string p0, "whiteBgColorUpdater"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_7
    :goto_5
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->f0:Lmm/j;

    invoke-virtual {p1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h0:Lfc/m;

    invoke-interface {p1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final f0(Lcom/honeyspace/sdk/source/entity/PendingItem;)V
    .locals 2

    const-string v0, "pendingItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_SHORTCUT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setIntent(Landroid/content/Intent;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q0:Lum/c;

    if-eqz p0, :cond_0

    invoke-interface {p0, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_0
    const-string p0, "shortcutConfigurationRunnable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final g0(ZZ)V
    .locals 27

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v3

    const/4 v4, -0x1

    if-ne v2, v3, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v2, v4

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lfc/i;

    invoke-virtual {v1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Ljc/f1;

    const/4 v2, 0x0

    invoke-direct {v8, v0, v1, v2}, Ljc/f1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lcom/honeyspace/sdk/source/entity/IconItem;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    new-instance v1, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x1fff

    const/16 v26, 0x0

    move-object v11, v1

    invoke-direct/range {v11 .. v26}, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f13005c

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    new-instance v2, Lfc/d;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->z()I

    move-result v3

    invoke-direct {v2, v1, v3}, Lfc/d;-><init>(Lcom/honeyspace/sdk/source/entity/AppsButtonItem;I)V

    invoke-virtual {v0, v4, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t(ILfc/i;)V

    goto :goto_0

    :cond_1
    sget-object v2, Ljc/c0;->j:Ljc/c0;

    new-instance v3, Lcom/honeyspace/ui/common/widget/d;

    const/16 v4, 0xc

    invoke-direct {v3, v4, v2}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    :goto_0
    if-nez p2, :cond_2

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x34

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    :cond_2
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->M:Ljava/lang/String;

    return-object p0
.end method

.method public final h0(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)V
    .locals 15

    move-object v1, p0

    move/from16 v3, p1

    iget-object v0, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lfc/i;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    if-nez v6, :cond_1

    const/4 v6, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    :goto_1
    if-eqz v6, :cond_0

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfc/i;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    const/4 v0, -0x1

    if-ne v3, v0, :cond_4

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x3e

    move-object v0, p0

    move v1, v2

    move v2, v3

    move-object v3, v4

    move v4, v5

    move-object v5, v6

    move v6, v7

    move v7, v8

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    return-void

    :cond_4
    if-eqz p2, :cond_6

    invoke-interface/range {p2 .. p2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G(I)Lfc/i;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p0, v3, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t(ILfc/i;)V

    invoke-virtual {v0}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x3e

    move-object v0, p0

    move v1, v2

    move v2, v3

    move-object v3, v4

    move v4, v5

    move-object v5, v6

    move v6, v7

    move v7, v8

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    goto :goto_3

    :cond_5
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Ljc/g1;

    const/4 v6, 0x0

    move-object v0, v12

    move-object v1, p0

    move-object/from16 v2, p2

    move/from16 v3, p1

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-direct/range {v0 .. v6}, Ljc/g1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lcom/honeyspace/sdk/source/entity/BaseItem;IZZLkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_6
    :goto_3
    return-void
.end method

.method public final i0(Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p2, Ljc/h1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ljc/h1;

    iget v1, v0, Ljc/h1;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ljc/h1;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Ljc/h1;

    invoke-direct {v0, p0, p2}, Ljc/h1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Ljc/h1;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljc/h1;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Ljc/h1;->h:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object p0, v0, Ljc/h1;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    iput-object p0, v0, Ljc/h1;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object p1, v0, Ljc/h1;->h:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput v3, v0, Ljc/h1;->k:I

    invoke-interface {p2, v2, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz p2, :cond_4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    invoke-virtual {p1, p0, p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->updateIconAndLabel(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/IconAndLabel;)V

    :cond_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final k0(FZ)V
    .locals 1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    int-to-float p2, p2

    sub-float p1, p2, p1

    :goto_0
    const p2, 0x3d8f5c28    # 0.06999999f

    mul-float/2addr p2, p1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->z0:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Select;

    invoke-static {p2, v0}, Lnm/u;->s0(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->x0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final onCleared()V
    .locals 3

    invoke-super {p0}, Landroidx/lifecycle/ViewModel;->onCleared()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->i:Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/ChangeMessage;->isSupportChangeToSM()Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    const-string v0, "unRegisterChangeMessageToSMReceiver"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l0:Lf/h0;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The receiver is not registered "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public final q(Ljava/lang/String;)V
    .locals 4

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lfc/f;

    if-eqz v3, :cond_1

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_3

    return-void

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->s0:Lum/c;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final r(Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Ljc/d;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ljc/d;

    iget v3, v2, Ljc/d;->l:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ljc/d;->l:I

    goto :goto_0

    :cond_0
    new-instance v2, Ljc/d;

    invoke-direct {v2, v0, v1}, Ljc/d;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Ljc/d;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Ljc/d;->l:I

    sget-object v5, Lmm/n;->a:Lmm/n;

    const/4 v6, 0x1

    const/4 v7, 0x2

    const/4 v8, 0x3

    const-string v9, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    if-eqz v4, :cond_4

    if-eq v4, v6, :cond_3

    if-eq v4, v7, :cond_2

    if-ne v4, v8, :cond_1

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Ljc/d;->i:Ljava/util/Iterator;

    iget-object v4, v2, Ljc/d;->h:Lfc/i;

    iget-object v10, v2, Ljc/d;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_3
    iget-object v0, v2, Ljc/d;->i:Ljava/util/Iterator;

    iget-object v4, v2, Ljc/d;->h:Lfc/i;

    iget-object v10, v2, Ljc/d;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_4
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getFolderId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G(I)Lfc/i;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getItems()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v15, v9

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result v9

    if-eqz v9, :cond_5

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    check-cast v9, Ldc/m;

    iget-object v9, v9, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v9}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v9

    goto :goto_2

    :cond_5
    const/4 v9, -0x1

    :goto_2
    move v10, v9

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->m:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0xc

    const/16 v17, 0x0

    iput-object v0, v2, Ljc/d;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v1, v2, Ljc/d;->h:Lfc/i;

    iput-object v4, v2, Ljc/d;->i:Ljava/util/Iterator;

    iput v6, v2, Ljc/d;->l:I

    move-object v14, v2

    move-object v6, v15

    move/from16 v15, v16

    move-object/from16 v16, v17

    invoke-static/range {v9 .. v16}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_6

    return-object v3

    :cond_6
    move-object v10, v0

    move-object v0, v4

    move-object v4, v1

    move-object v1, v9

    move-object v9, v6

    :goto_3
    move-object v12, v1

    check-cast v12, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-static {v1, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getAddItemToLastRank()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    new-instance v6, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x8

    const/16 v18, 0x0

    move-object v11, v6

    invoke-direct/range {v11 .. v18}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZILkotlin/jvm/internal/f;)V

    iput-object v10, v2, Ljc/d;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v4, v2, Ljc/d;->h:Lfc/i;

    iput-object v0, v2, Ljc/d;->i:Ljava/util/Iterator;

    iput v7, v2, Ljc/d;->l:I

    invoke-interface {v1, v6, v2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_7

    return-object v3

    :cond_7
    :goto_4
    move-object v1, v4

    move-object v15, v9

    move-object v4, v0

    move-object v0, v10

    const/4 v6, 0x1

    goto :goto_1

    :cond_8
    move-object v6, v15

    invoke-virtual {v1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getNotifyItemChanged()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, v2, Ljc/d;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v1, v2, Ljc/d;->h:Lfc/i;

    iput-object v1, v2, Ljc/d;->i:Ljava/util/Iterator;

    iput v8, v2, Ljc/d;->l:I

    invoke-interface {v0, v5, v2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_9

    return-object v3

    :cond_9
    :goto_5
    return-object v5
.end method

.method public final s(Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p2

    instance-of v1, v0, Ljc/e;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljc/e;

    iget v2, v1, Ljc/e;->p:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Ljc/e;->p:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Ljc/e;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Ljc/e;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v1, Ljc/e;->n:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v1, Ljc/e;->p:I

    sget-object v5, Lmm/n;->a:Lmm/n;

    const/4 v7, 0x3

    const/4 v8, 0x5

    const/4 v9, 0x2

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v4, :cond_6

    if-eq v4, v12, :cond_5

    if-eq v4, v9, :cond_4

    if-eq v4, v7, :cond_3

    if-eq v4, v10, :cond_2

    if-ne v4, v8, :cond_1

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_13

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v2, v1, Ljc/e;->i:Lkotlin/jvm/internal/v;

    iget-object v4, v1, Ljc/e;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_11

    :cond_3
    iget-object v2, v1, Ljc/e;->l:Ljava/util/Iterator;

    iget-object v4, v1, Ljc/e;->k:Lfc/i;

    iget-object v13, v1, Ljc/e;->j:Ljava/util/Iterator;

    iget-object v14, v1, Ljc/e;->i:Lkotlin/jvm/internal/v;

    iget-object v15, v1, Ljc/e;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iget-object v8, v1, Ljc/e;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v6, v2

    move v10, v7

    move-object v2, v8

    move-object v0, v15

    move-object v7, v5

    move-object v5, v3

    move-object v3, v14

    move-object v14, v4

    move-object v4, v13

    move v13, v9

    const/4 v9, 0x0

    goto/16 :goto_f

    :cond_4
    iget-object v2, v1, Ljc/e;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v4, v1, Ljc/e;->l:Ljava/util/Iterator;

    iget-object v8, v1, Ljc/e;->k:Lfc/i;

    iget-object v13, v1, Ljc/e;->j:Ljava/util/Iterator;

    iget-object v14, v1, Ljc/e;->i:Lkotlin/jvm/internal/v;

    iget-object v15, v1, Ljc/e;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iget-object v7, v1, Ljc/e;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v17, v2

    move-object v2, v4

    move-object v4, v8

    move-object v0, v13

    move-object v8, v7

    move v13, v9

    const/4 v9, 0x0

    goto/16 :goto_e

    :cond_5
    iget-object v2, v1, Ljc/e;->j:Ljava/util/Iterator;

    iget-object v4, v1, Ljc/e;->i:Lkotlin/jvm/internal/v;

    iget-object v7, v1, Ljc/e;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iget-object v8, v1, Ljc/e;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_6
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v0, Lkotlin/jvm/internal/v;

    invoke-direct {v0}, Lkotlin/jvm/internal/v;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getItems()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v7, v5

    move-object v5, v3

    move-object v3, v0

    move-object/from16 v0, p1

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v13, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_c

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lfc/i;

    instance-of v6, v15, Lfc/c;

    if-eqz v6, :cond_7

    check-cast v15, Lfc/c;

    iget-object v6, v15, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v6

    invoke-virtual {v6, v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equals(Ljava/lang/Object;)Z

    move-result v6

    goto :goto_4

    :cond_7
    instance-of v6, v15, Lfc/f;

    if-eqz v6, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getFolderItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v6

    check-cast v15, Lfc/f;

    iget-object v10, v15, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v10

    if-ne v6, v10, :cond_8

    goto :goto_3

    :cond_8
    iget-object v6, v15, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    instance-of v15, v15, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v15, :cond_9

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    const-string v15, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v10, v15}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v10

    invoke-virtual {v10, v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9

    move v6, v12

    goto :goto_4

    :cond_a
    :goto_3
    const/4 v6, 0x0

    :goto_4
    if-eqz v6, :cond_b

    goto :goto_5

    :cond_b
    const/4 v10, 0x4

    goto :goto_2

    :cond_c
    move-object v14, v11

    :goto_5
    check-cast v14, Lfc/i;

    if-eqz v14, :cond_19

    instance-of v6, v14, Lfc/c;

    if-eqz v6, :cond_e

    iget-object v6, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getFolderItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getAddItemToLastRank()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v6

    new-instance v8, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    check-cast v14, Lfc/c;

    iget-object v10, v14, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/16 v22, 0xc

    const/16 v23, 0x0

    move-object/from16 v16, v8

    move-object/from16 v17, v10

    invoke-direct/range {v16 .. v23}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZILkotlin/jvm/internal/f;)V

    iput-object v2, v1, Ljc/e;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v0, v1, Ljc/e;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iput-object v3, v1, Ljc/e;->i:Lkotlin/jvm/internal/v;

    iput-object v4, v1, Ljc/e;->j:Ljava/util/Iterator;

    iput-object v11, v1, Ljc/e;->k:Lfc/i;

    iput-object v11, v1, Ljc/e;->l:Ljava/util/Iterator;

    iput v12, v1, Ljc/e;->p:I

    invoke-interface {v6, v8, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v5, :cond_d

    return-object v5

    :cond_d
    move-object v8, v2

    move-object v2, v4

    move-object v4, v3

    move-object v3, v5

    move-object v5, v7

    move-object v7, v0

    :goto_6
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x37

    move-object/from16 v16, v8

    invoke-static/range {v16 .. v23}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    move-object v0, v7

    move v13, v9

    const/4 v9, 0x0

    const/4 v10, 0x3

    move-object v7, v5

    move-object v5, v3

    move-object v3, v4

    move-object v4, v2

    move-object v2, v8

    goto/16 :goto_10

    :cond_e
    instance-of v6, v14, Lfc/f;

    if-eqz v6, :cond_19

    move-object v6, v14

    check-cast v6, Lfc/f;

    iget-object v6, v6, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v6

    new-instance v10, Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v13

    invoke-direct {v10, v13}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map$Entry;

    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_f
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_10
    :goto_8
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_11

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    instance-of v15, v13, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v15, :cond_10

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_11
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_12
    :goto_9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_13

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v15, v13

    check-cast v15, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v15

    invoke-virtual {v15, v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_12

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_13
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_19

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object v10, v14

    check-cast v10, Lfc/f;

    iget-object v13, v10, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->size()I

    move-result v13

    if-gt v13, v9, :cond_16

    iget-object v10, v10, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v13

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_15

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object v9, v15

    check-cast v9, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-static {v9, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    xor-int/2addr v9, v12

    if-eqz v9, :cond_14

    goto :goto_c

    :cond_14
    const/4 v9, 0x2

    goto :goto_b

    :cond_15
    move-object v15, v11

    :goto_c
    check-cast v15, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v9, 0x0

    const/4 v10, 0x4

    invoke-static {v2, v13, v15, v9, v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Z(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    goto :goto_d

    :cond_16
    const/4 v9, 0x0

    :goto_d
    invoke-static {v2}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    new-instance v10, Ljc/f;

    invoke-direct {v10, v14, v8, v11}, Ljc/f;-><init>(Lfc/i;Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)V

    const/16 v21, 0x3

    const/16 v22, 0x0

    move-object/from16 v20, v10

    invoke-static/range {v17 .. v22}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v10

    iput-object v2, v1, Ljc/e;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v0, v1, Ljc/e;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iput-object v3, v1, Ljc/e;->i:Lkotlin/jvm/internal/v;

    iput-object v4, v1, Ljc/e;->j:Ljava/util/Iterator;

    iput-object v14, v1, Ljc/e;->k:Lfc/i;

    iput-object v6, v1, Ljc/e;->l:Ljava/util/Iterator;

    iput-object v8, v1, Ljc/e;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v13, 0x2

    iput v13, v1, Ljc/e;->p:I

    invoke-interface {v10, v1}, Lkotlinx/coroutines/Job;->join(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v5, :cond_17

    return-object v5

    :cond_17
    move-object v15, v0

    move-object v0, v4

    move-object/from16 v17, v8

    move-object v4, v14

    move-object v8, v2

    move-object v14, v3

    move-object v3, v5

    move-object v2, v6

    move-object v5, v7

    :goto_e
    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getFolderItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getAddItemToLastRank()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v6

    new-instance v7, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/16 v22, 0xc

    const/16 v23, 0x0

    move-object/from16 v16, v7

    invoke-direct/range {v16 .. v23}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZILkotlin/jvm/internal/f;)V

    iput-object v8, v1, Ljc/e;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v15, v1, Ljc/e;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iput-object v14, v1, Ljc/e;->i:Lkotlin/jvm/internal/v;

    iput-object v0, v1, Ljc/e;->j:Ljava/util/Iterator;

    iput-object v4, v1, Ljc/e;->k:Lfc/i;

    iput-object v2, v1, Ljc/e;->l:Ljava/util/Iterator;

    iput-object v11, v1, Ljc/e;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v10, 0x3

    iput v10, v1, Ljc/e;->p:I

    invoke-interface {v6, v7, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_18

    return-object v3

    :cond_18
    move-object v6, v2

    move-object v7, v5

    move-object v2, v8

    move-object v5, v3

    move-object v3, v14

    move-object v14, v4

    move-object v4, v0

    move-object v0, v15

    :goto_f
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x37

    move-object/from16 v16, v2

    invoke-static/range {v16 .. v23}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    iput-boolean v12, v3, Lkotlin/jvm/internal/v;->e:Z

    move v9, v13

    goto/16 :goto_a

    :cond_19
    move v13, v9

    const/4 v9, 0x0

    const/4 v10, 0x3

    :goto_10
    move v9, v13

    const/4 v10, 0x4

    goto/16 :goto_1

    :cond_1a
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getFolderId()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G(I)Lfc/i;

    move-result-object v4

    if-eqz v4, :cond_1c

    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    const-string v6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v4, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getNotifyItemChanged()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    iput-object v2, v1, Ljc/e;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v0, v1, Ljc/e;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iput-object v3, v1, Ljc/e;->i:Lkotlin/jvm/internal/v;

    iput-object v11, v1, Ljc/e;->j:Ljava/util/Iterator;

    iput-object v11, v1, Ljc/e;->k:Lfc/i;

    iput-object v11, v1, Ljc/e;->l:Ljava/util/Iterator;

    const/4 v2, 0x4

    iput v2, v1, Ljc/e;->p:I

    invoke-interface {v4, v7, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v5, :cond_1b

    return-object v5

    :cond_1b
    move-object v4, v0

    move-object v2, v3

    move-object v3, v5

    move-object v5, v7

    :goto_11
    move-object v0, v4

    move-object v7, v5

    move-object/from16 v24, v3

    move-object v3, v2

    move-object/from16 v2, v24

    goto :goto_12

    :cond_1c
    move-object v2, v5

    move-object v5, v11

    :goto_12
    if-nez v5, :cond_1d

    iget-boolean v3, v3, Lkotlin/jvm/internal/v;->e:Z

    if-eqz v3, :cond_1d

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getFolderItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getNotifyItemChanged()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    iput-object v11, v1, Ljc/e;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v11, v1, Ljc/e;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iput-object v11, v1, Ljc/e;->i:Lkotlin/jvm/internal/v;

    iput-object v11, v1, Ljc/e;->j:Ljava/util/Iterator;

    iput-object v11, v1, Ljc/e;->k:Lfc/i;

    iput-object v11, v1, Ljc/e;->l:Ljava/util/Iterator;

    const/4 v3, 0x5

    iput v3, v1, Ljc/e;->p:I

    invoke-interface {v0, v7, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_1d

    return-object v2

    :cond_1d
    move-object v5, v7

    :goto_13
    return-object v5
.end method

.method public final t(ILfc/i;)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p2, Lfc/i;->e:Z

    iput-boolean v0, p2, Lfc/i;->i:Z

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1, p2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public final u(ILjava/util/List;ZZ)I
    .locals 17

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G(I)Lfc/i;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-interface/range {p2 .. p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/sdk/source/entity/BaseItem;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addToExistFolder source:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "  targetId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v10, p1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Ljc/h;

    const/4 v6, 0x0

    move-object v1, v14

    move-object v2, v7

    move-object v3, v9

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-direct/range {v1 .. v6}, Ljc/h;-><init>(Lfc/i;Lcom/honeyspace/sdk/source/entity/BaseItem;ZZLkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    new-instance v2, Lma/k;

    const/4 v3, 0x4

    invoke-direct {v2, v9, v3}, Lma/k;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;I)V

    new-instance v3, Lcom/honeyspace/ui/common/widget/d;

    const/16 v4, 0xb

    invoke-direct {v3, v4, v2}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_0

    :cond_0
    invoke-virtual {v7}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, -0x1

    :goto_1
    return v0
.end method

.method public final v()V
    .locals 6

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Ljc/m;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Ljc/m;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final w(Landroid/view/View;)V
    .locals 7

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Ljc/n;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Ljc/n;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final x(Ljava/util/List;)V
    .locals 7

    const-string v0, "selectItemList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Ljc/o;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Ljc/o;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final y(ILcom/honeyspace/sdk/source/entity/ShortcutItem;)Lfc/i;
    .locals 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    check-cast v2, Ldc/m;

    iget-object v2, v2, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v4

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    move-object/from16 v15, p2

    invoke-virtual {v15, v3, v0, v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->updateIconState(Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;)V

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isDeepShortcut()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lfc/e;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v2, 0x0

    move-object v15, v2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const v20, 0xfffe

    const/16 v21, 0x0

    move-object/from16 v3, p2

    invoke-static/range {v3 .. v21}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->copy$default(Lcom/honeyspace/sdk/source/entity/ShortcutItem;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Lfc/e;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V

    goto :goto_0

    :cond_0
    new-instance v0, Lfc/h;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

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

    const v20, 0xfffe

    const/16 v21, 0x0

    move-object/from16 v3, p2

    invoke-static/range {v3 .. v21}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->copy$default(Lcom/honeyspace/sdk/source/entity/ShortcutItem;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Lfc/h;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V

    :goto_0
    return-object v0
.end method

.method public final z()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-boolean v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->p0:Z

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result v0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->min(II)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->E()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    if-le v0, p0, :cond_1

    :goto_0
    move v0, p0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->min(II)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    if-le v0, p0, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    if-gez v0, :cond_2

    const/4 v0, 0x0

    :cond_2
    return v0
.end method
