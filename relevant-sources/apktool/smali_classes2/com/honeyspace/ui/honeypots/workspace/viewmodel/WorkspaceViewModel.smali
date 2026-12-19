.class public final Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:Lcom/honeyspace/ui/common/model/AppItemCreator;

.field public final A0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final A1:Lf/h0;

.field public final B:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final B0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final B1:Lcom/honeyspace/common/di/HoneySpaceType;

.field public final C:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

.field public C0:Ljava/util/Map;

.field public final C1:Landroidx/lifecycle/MutableLiveData;

.field public final D:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

.field public final D0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final D1:Landroidx/lifecycle/MutableLiveData;

.field public final E:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final E0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public E1:Lpf/a;

.field public final F:Lcom/honeyspace/sdk/HoneySystemController;

.field public final F0:Landroidx/lifecycle/MutableLiveData;

.field public final F1:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final G:Lcom/honeyspace/sdk/source/InstallSessionSource;

.field public final G0:Landroidx/lifecycle/MutableLiveData;

.field public final G1:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final H:Lcom/honeyspace/ui/common/model/StkOperator;

.field public final H0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public H1:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

.field public final I:Lcom/honeyspace/ui/common/model/ChangeDialer;

.field public final I0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public I1:F

.field public final J:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final J0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public J1:F

.field public final K:Lcom/honeyspace/sdk/source/GamePackageSource;

.field public final K0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public K1:Landroid/graphics/Point;

.field public final L:Lcom/honeyspace/sdk/source/AppTimerDataSource;

.field public final L0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public L1:Z

.field public final M:Ljava/lang/String;

.field public final M0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public M1:Lcom/honeyspace/sdk/HoneyState;

.field public final N:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

.field public final N0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public N1:Lcom/honeyspace/sdk/HoneyState;

.field public O:I

.field public final O0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final O1:Lpf/t1;

.field public P:Z

.field public P0:Ljava/util/Map;

.field public final P1:Lpf/s1;

.field public Q:Z

.field public final Q0:Landroidx/lifecycle/MutableLiveData;

.field public Q1:Lum/a;

.field public final R:Ljava/util/ArrayList;

.field public final R0:Landroidx/lifecycle/MutableLiveData;

.field public R1:Lum/a;

.field public S:Lkotlinx/coroutines/Job;

.field public final S0:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public S1:Lum/f;

.field public T:Lum/c;

.field public final T0:Lkotlinx/coroutines/flow/SharedFlow;

.field public T1:Lpf/n;

.field public U:Lum/a;

.field public final U0:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final U1:Z

.field public final V:Lmm/j;

.field public final V0:Lkotlinx/coroutines/flow/SharedFlow;

.field public final V1:Ljava/util/HashMap;

.field public final W:Lmm/j;

.field public final W0:Ljava/util/ArrayList;

.field public final W1:Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

.field public X:Llf/s;

.field public final X0:Landroidx/databinding/ObservableArrayList;

.field public X1:Z

.field public Y:F

.field public final Y0:Landroidx/databinding/ObservableArrayList;

.field public final Y1:Ljava/util/ArrayList;

.field public Z:F

.field public final Z0:Landroidx/databinding/ObservableArrayList;

.field public Z1:Lpf/m;

.field public a0:F

.field public final a1:Landroidx/databinding/ObservableArrayList;

.field public a2:Lpf/d2;

.field public b0:F

.field public final b1:Landroidx/databinding/ObservableArrayList;

.field public c0:Ljava/util/HashMap;

.field public final c1:Landroidx/databinding/ObservableArrayList;

.field public clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final d0:Landroidx/lifecycle/MutableLiveData;

.field public final d1:Landroidx/lifecycle/MutableLiveData;

.field public final e:Landroid/content/Context;

.field public final e0:Landroidx/databinding/ObservableArrayList;

.field public final e1:Landroidx/lifecycle/MutableLiveData;

.field public final f0:Landroidx/databinding/ObservableArrayList;

.field public final f1:Landroidx/databinding/ObservableInt;

.field public folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final g0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final g1:Landroidx/databinding/ObservableInt;

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final h:Llf/a0;

.field public final h0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public h1:Z

.field public final i:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final i0:Ljava/util/ArrayList;

.field public i1:Lum/a;

.field public final j:Lmf/b;

.field public final j0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public j1:Lof/b;

.field public final k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

.field public final k0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final k1:Ljava/util/ArrayList;

.field public final l:Lcom/honeyspace/common/utils/BroadcastDispatcher;

.field public final l0:Landroidx/lifecycle/MutableLiveData;

.field public l1:I

.field public final m:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final m0:Landroidx/lifecycle/MutableLiveData;

.field public m1:Llf/i0;

.field public final n:Lcom/honeyspace/sdk/HoneySharedData;

.field public final n0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public n1:Llf/i0;

.field public final o:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public final o0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

.field public final p:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

.field public p0:I

.field public p1:Llf/i0;

.field public payHandler:Lcom/honeyspace/ui/common/SPayHandler;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final q:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public q0:I

.field public q1:Z

.field public final r:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field public final r0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public r1:Lum/e;

.field public final s:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

.field public final s0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public s1:Lum/c;

.field public saLoggingHelper:Lpf/k;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final t:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final t0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public t1:Lum/e;

.field public final u:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

.field public final u0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public u1:Lum/e;

.field public final v:Lcom/honeyspace/sdk/database/PostPositionDataSource;

.field public final v0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public v1:Lum/c;

.field public final w:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final w0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public w1:Lum/f;

.field public final x:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final x0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public x1:Lum/c;

.field public final y:Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

.field public final y0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public y1:Lum/a;

.field public final z:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

.field public z0:Ljava/util/Map;

.field public z1:Lum/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Llf/a0;Lcom/honeyspace/sdk/HoneySystemSource;Lmf/b;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/source/ExternalMethodEventSource;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/source/InstallSessionSource;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/ui/common/model/ChangeDialer;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GamePackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;)V
    .locals 16
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Llf/a0;",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            "Lmf/b;",
            "Lcom/honeyspace/ui/common/model/PackageEventOperator<",
            "Llf/i0;",
            ">;",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            "Lcom/honeyspace/ui/common/model/ContainerDataRetriever;",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            "Lcom/honeyspace/ui/common/model/IconItemDataCreator;",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            "Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;",
            "Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;",
            "Lcom/honeyspace/sdk/database/PostPositionDataSource;",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            "Lcom/honeyspace/sdk/source/ExternalMethodEventSource;",
            "Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            "Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;",
            "Lcom/honeyspace/sdk/source/HoneySpacePackageSource;",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            "Lcom/honeyspace/sdk/source/InstallSessionSource;",
            "Lcom/honeyspace/ui/common/model/StkOperator;",
            "Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;",
            "Lcom/honeyspace/common/log/SALogging;",
            "Lcom/honeyspace/ui/common/model/ChangeDialer;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lcom/honeyspace/sdk/source/GamePackageSource;",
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

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move-object/from16 v10, p11

    move-object/from16 v11, p12

    move-object/from16 v12, p13

    move-object/from16 v13, p14

    move-object/from16 v14, p15

    move-object/from16 v15, p17

    move-object/from16 v0, p18

    const-string v0, "context"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "workProfileFolder"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemSource"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "workspaceRepository"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageEventOperator"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    move-object/from16 v7, p8

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "containerDataRetriever"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconItemDataCreator"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appWidgetHostHolder"

    move-object/from16 v7, p16

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "postPositionOperator"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "postPositionDataSource"

    move-object/from16 v7, p18

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    move-object/from16 v7, p19

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    move-object/from16 v7, p20

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "externalMethodEventSource"

    move-object/from16 v7, p21

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "minusOnePageUtils"

    move-object/from16 v7, p22

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItemCreator"

    move-object/from16 v7, p23

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    move-object/from16 v7, p24

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "resizableFrameHolder"

    move-object/from16 v7, p25

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpacePackageSource"

    move-object/from16 v7, p26

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    move-object/from16 v7, p27

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemController"

    move-object/from16 v7, p28

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "installSessionSource"

    move-object/from16 v7, p29

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stkOperator"

    move-object/from16 v7, p30

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetSizeUtil"

    move-object/from16 v7, p31

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    move-object/from16 v7, p32

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "changeDialer"

    move-object/from16 v7, p33

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    move-object/from16 v7, p34

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gamePackageSource"

    move-object/from16 v7, p35

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appTimerDataSource"

    move-object/from16 v7, p36

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    move-object/from16 v0, p0

    move-object/from16 v7, p18

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h:Llf/a0;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    iput-object v5, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    move-object/from16 v2, p7

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v9, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v10, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    iput-object v11, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v12, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->r:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object v13, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iput-object v14, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v15, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-object/from16 v2, p19

    move-object/from16 v3, p20

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->x:Lcom/honeyspace/sdk/HoneyScreenManager;

    move-object/from16 v2, p21

    move-object/from16 v3, p22

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->y:Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->z:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    move-object/from16 v2, p23

    move-object/from16 v3, p24

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-object/from16 v2, p25

    move-object/from16 v3, p26

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    move-object/from16 v2, p27

    move-object/from16 v3, p28

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->F:Lcom/honeyspace/sdk/HoneySystemController;

    move-object/from16 v2, p29

    move-object/from16 v3, p30

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->G:Lcom/honeyspace/sdk/source/InstallSessionSource;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H:Lcom/honeyspace/ui/common/model/StkOperator;

    move-object/from16 v2, p33

    move-object/from16 v3, p34

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I:Lcom/honeyspace/ui/common/model/ChangeDialer;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J:Lkotlinx/coroutines/CoroutineDispatcher;

    move-object/from16 v2, p35

    move-object/from16 v3, p36

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K:Lcom/honeyspace/sdk/source/GamePackageSource;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    const-string v2, "WorkspaceViewModel"

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->M:Ljava/lang/String;

    invoke-virtual/range {p16 .. p16}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getCurrentHost()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R:Ljava/util/ArrayList;

    sget-object v2, Lof/f1;->u:Lof/f1;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T:Lum/c;

    sget-object v2, Lf9/y1;->I:Lf9/y1;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U:Lum/a;

    new-instance v2, Lof/b;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3}, Lof/b;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->V:Lmm/j;

    new-instance v2, Lof/b;

    const/4 v4, 0x2

    invoke-direct {v2, v0, v4}, Lof/b;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W:Lmm/j;

    const/high16 v2, 0x3f400000    # 0.75f

    iput v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y:F

    const v2, 0x3f27ef9e    # 0.656f

    iput v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z:F

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c0:Ljava/util/HashMap;

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    new-instance v4, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v4, v5, v5}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;-><init>(ZZ)V

    invoke-direct {v2, v4}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->d0:Landroidx/lifecycle/MutableLiveData;

    new-instance v2, Landroidx/databinding/ObservableArrayList;

    invoke-direct {v2}, Landroidx/databinding/ObservableArrayList;-><init>()V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i0:Ljava/util/ArrayList;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v7, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v7, v4}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l0:Landroidx/lifecycle/MutableLiveData;

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m0:Landroidx/lifecycle/MutableLiveData;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o0:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v8

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->r0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v8

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v6}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v8

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v8

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->x0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->y0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->z0:Ljava/util/Map;

    invoke-static {v4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v8

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C0:Ljava/util/Map;

    invoke-static {v4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v8

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v8, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v8, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->F0:Landroidx/lifecycle/MutableLiveData;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->G0:Landroidx/lifecycle/MutableLiveData;

    invoke-static {v4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I0:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/16 v7, 0x8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K0:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v7, 0x4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v8

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->M0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v6}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P0:Ljava/util/Map;

    new-instance v6, Landroidx/lifecycle/MutableLiveData;

    new-instance v8, Lmm/f;

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v8, v10, v4}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v6, v8}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q0:Landroidx/lifecycle/MutableLiveData;

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R0:Landroidx/lifecycle/MutableLiveData;

    sget-object v4, Lkotlinx/coroutines/channels/BufferOverflow;->SUSPEND:Lkotlinx/coroutines/channels/BufferOverflow;

    invoke-static {v5, v3, v4}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow(IILkotlinx/coroutines/channels/BufferOverflow;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->S0:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v6}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T0:Lkotlinx/coroutines/flow/SharedFlow;

    invoke-static {v5, v3, v4}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow(IILkotlinx/coroutines/channels/BufferOverflow;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U0:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v3}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->V0:Lkotlinx/coroutines/flow/SharedFlow;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W0:Ljava/util/ArrayList;

    new-instance v3, Landroidx/databinding/ObservableArrayList;

    invoke-direct {v3}, Landroidx/databinding/ObservableArrayList;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X0:Landroidx/databinding/ObservableArrayList;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y0:Landroidx/databinding/ObservableArrayList;

    new-instance v3, Landroidx/databinding/ObservableArrayList;

    invoke-direct {v3}, Landroidx/databinding/ObservableArrayList;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z0:Landroidx/databinding/ObservableArrayList;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a1:Landroidx/databinding/ObservableArrayList;

    new-instance v3, Landroidx/databinding/ObservableArrayList;

    invoke-direct {v3}, Landroidx/databinding/ObservableArrayList;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->b1:Landroidx/databinding/ObservableArrayList;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c1:Landroidx/databinding/ObservableArrayList;

    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v3, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->d1:Landroidx/lifecycle/MutableLiveData;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e1:Landroidx/lifecycle/MutableLiveData;

    new-instance v3, Landroidx/databinding/ObservableInt;

    invoke-direct {v3, v5}, Landroidx/databinding/ObservableInt;-><init>(I)V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f1:Landroidx/databinding/ObservableInt;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g1:Landroidx/databinding/ObservableInt;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k1:Ljava/util/ArrayList;

    iput v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l1:I

    new-instance v2, Lf/h0;

    const/4 v3, 0x7

    invoke-direct {v2, v3, v0}, Lf/h0;-><init>(ILjava/lang/Object;)V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A1:Lf/h0;

    invoke-virtual/range {p10 .. p10}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/honeyspace/common/di/HoneySpaceType;->DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    goto :goto_0

    :cond_0
    invoke-virtual/range {p10 .. p10}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/honeyspace/common/di/HoneySpaceType;->EASY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    goto :goto_0

    :cond_1
    invoke-virtual/range {p10 .. p10}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/honeyspace/common/di/HoneySpaceType;->HOME_ONLY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    goto :goto_0

    :cond_2
    sget-object v2, Lcom/honeyspace/common/di/HoneySpaceType;->ONE_UI_HOME_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    :goto_0
    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B1:Lcom/honeyspace/common/di/HoneySpaceType;

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    new-instance v4, Landroid/graphics/Point;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->b0()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c0()I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-direct {v2, v4}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C1:Landroidx/lifecycle/MutableLiveData;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    const/4 v2, 0x0

    invoke-static {v5, v5, v2, v3, v2}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->F1:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v5, v5, v2, v3, v2}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->G1:Lkotlinx/coroutines/flow/MutableSharedFlow;

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->M1:Lcom/honeyspace/sdk/HoneyState;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N1:Lcom/honeyspace/sdk/HoneyState;

    new-instance v3, Lpf/t1;

    invoke-direct {v3, v0}, Lpf/t1;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O1:Lpf/t1;

    new-instance v3, Lpf/s1;

    invoke-direct {v3, v0}, Lpf/s1;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P1:Lpf/s1;

    sget-object v3, Lpf/a1;->h:Lpf/a1;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q1:Lum/a;

    sget-object v3, Lf9/y1;->K:Lf9/y1;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R1:Lum/a;

    sget-object v3, Lq/b;->k:Lq/b;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->S1:Lum/f;

    new-instance v3, Loc/a;

    invoke-direct {v3}, Loc/a;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T1:Lpf/n;

    invoke-virtual/range {p10 .. p10}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v3

    iput-boolean v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->V1:Ljava/util/HashMap;

    new-instance v3, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    invoke-direct {v3, v1}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x43110000    # 145.0f

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->setStiffness(F)Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    move-result-object v1

    const v3, 0x3f2e147b    # 0.68f

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->setDampingRatio(F)Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->computeParams()Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W1:Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y1:Ljava/util/ArrayList;

    new-instance v1, Lpf/m;

    const/4 v3, -0x1

    sget-object v4, Lmf/a;->i:Lmf/a;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 p1, v1

    move/from16 p2, v3

    move-object/from16 p3, v4

    move/from16 p4, v5

    move-object/from16 p5, v2

    move/from16 p6, v6

    move/from16 p7, v7

    invoke-direct/range {p1 .. p7}, Lpf/m;-><init>(ILmf/a;ILcom/honeyspace/sdk/HoneyState;ZZ)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z1:Lpf/m;

    return-void
.end method

.method public static A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V
    .locals 17

    move-object/from16 v8, p0

    move/from16 v9, p1

    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_0

    const/4 v11, 0x0

    goto :goto_0

    :cond_0
    move-object/from16 v11, p2

    :goto_0
    and-int/lit8 v0, p4, 0x4

    const/4 v12, 0x0

    if-eqz v0, :cond_1

    move v0, v12

    goto :goto_1

    :cond_1
    move/from16 v0, p3

    :goto_1
    iget-object v13, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v14, 0x1

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    if-ne v3, v9, :cond_3

    move v3, v14

    goto :goto_2

    :cond_3
    move v3, v12

    :goto_2
    if-eqz v3, :cond_2

    goto :goto_3

    :cond_4
    const/4 v2, 0x0

    :goto_3
    move-object v15, v2

    check-cast v15, Llf/i0;

    if-nez v15, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeFolder target folder is not exist - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_9

    :cond_5
    iget-boolean v1, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    const-string v7, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    if-eqz v1, :cond_8

    if-eqz v0, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P()I

    move-result v2

    invoke-virtual {v15}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-static {v0, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v16, 0x68

    move-object/from16 v0, p0

    move-object v10, v7

    move/from16 v7, v16

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;IZZLum/f;Ljava/lang/String;I)Llf/i0;

    goto :goto_4

    :cond_6
    move-object v10, v7

    :goto_4
    invoke-virtual {v15}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-static {v0, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getOptions()I

    move-result v0

    iget-object v1, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h:Llf/a0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_7

    move v12, v14

    :cond_7
    if-eqz v12, :cond_9

    iget-object v0, v1, Llf/a0;->k:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_5

    :cond_8
    move-object v10, v7

    :cond_9
    :goto_5
    invoke-virtual/range {p0 .. p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v0

    iget-object v1, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    if-eqz v0, :cond_a

    invoke-virtual {v13, v0}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    const-string v2, "remove workspace item"

    move-object v3, v1

    check-cast v3, Ljf/q;

    invoke-virtual {v3, v0, v2}, Ljf/q;->i(Llf/i0;Ljava/lang/String;)V

    :cond_a
    if-eqz v11, :cond_11

    instance-of v0, v11, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_b

    new-instance v0, Llf/b0;

    move-object v2, v11

    check-cast v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v15}, Llf/i0;->c()I

    move-result v3

    invoke-virtual {v15}, Llf/i0;->d()I

    move-result v4

    invoke-virtual {v15}, Llf/i0;->e()I

    move-result v5

    invoke-direct {v0, v2, v3, v4, v5}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    goto :goto_7

    :cond_b
    instance-of v0, v11, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v0, :cond_d

    move-object v0, v11

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isDeepShortcut()Z

    move-result v2

    if-eqz v2, :cond_c

    new-instance v2, Llf/c0;

    invoke-virtual {v15}, Llf/i0;->c()I

    move-result v3

    invoke-virtual {v15}, Llf/i0;->d()I

    move-result v4

    invoke-virtual {v15}, Llf/i0;->e()I

    move-result v5

    invoke-direct {v2, v0, v3, v4, v5}, Llf/c0;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V

    goto :goto_6

    :cond_c
    new-instance v2, Llf/f0;

    invoke-virtual {v15}, Llf/i0;->c()I

    move-result v3

    invoke-virtual {v15}, Llf/i0;->d()I

    move-result v4

    invoke-virtual {v15}, Llf/i0;->e()I

    move-result v5

    invoke-direct {v2, v0, v3, v4, v5}, Llf/f0;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V

    :goto_6
    move-object v0, v2

    goto :goto_7

    :cond_d
    instance-of v0, v11, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v0, :cond_e

    new-instance v0, Llf/e0;

    move-object v2, v11

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v15}, Llf/i0;->c()I

    move-result v3

    invoke-virtual {v15}, Llf/i0;->d()I

    move-result v4

    invoke-virtual {v15}, Llf/i0;->e()I

    move-result v5

    invoke-direct {v0, v2, v3, v4, v5}, Llf/e0;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;III)V

    goto :goto_7

    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "removeFolder why this is not app? "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_7
    instance-of v2, v0, Llf/b0;

    if-eqz v2, :cond_f

    iget-object v2, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems()Ljava/util/List;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Llf/b0;

    iget-object v3, v3, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_8

    :cond_f
    if-eqz v0, :cond_11

    iget-object v2, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v0}, Llf/i0;->getId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v2

    if-nez v2, :cond_10

    invoke-virtual {v0}, Llf/i0;->getId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "removeFolder replace request but not exist - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_8

    :cond_10
    invoke-virtual {v13, v0}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    check-cast v1, Ljf/q;

    invoke-virtual {v1, v0}, Ljf/q;->D(Llf/i0;)V

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "removeFolder updated into apps - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_11
    :goto_8
    invoke-virtual {v15}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-static {v0, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v1, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v1

    iget-object v2, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    invoke-virtual {v2, v0, v1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->writeRemoveFolderIdToPostPositionPref(Lcom/honeyspace/sdk/source/entity/FolderItem;I)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "request remove folder - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_9
    return-void
.end method

.method public static synthetic E(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZI)Llf/i0;
    .locals 9

    and-int/lit8 v0, p6, 0x10

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move v7, v1

    goto :goto_0

    :cond_0
    move v7, p5

    :goto_0
    and-int/lit8 p5, p6, 0x20

    if-eqz p5, :cond_1

    const/4 v1, 0x1

    :cond_1
    move v8, v1

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-virtual/range {v2 .. v8}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D(Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZZ)Llf/i0;

    move-result-object p0

    return-object p0
.end method

.method public static L(Landroidx/databinding/ObservableArrayList;Lum/c;Lum/c;Lum/a;)V
    .locals 2

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    invoke-interface {p3}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public static final a(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/lang/String;Llf/b0;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/jvm/internal/SuspendLambda;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iget-object v2, p2, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    new-instance v4, Ls9/d0;

    const/4 v1, 0x2

    invoke-direct {v4, p0, p1, v1, p2}, Ls9/d0;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    move-object v1, p1

    move-object v3, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->addItem(Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/sdk/database/field/DisplayType;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    :goto_0
    return-object p0
.end method

.method public static final b(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Landroid/content/pm/LauncherActivityInfo;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lpf/u;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lpf/u;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Landroid/content/pm/LauncherActivityInfo;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p0, v0, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    :goto_0
    return-object p0
.end method

.method public static final c(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Landroid/content/pm/PackageInstaller$SessionInfo;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p2, Lpf/v;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lpf/v;

    iget v1, v0, Lpf/v;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lpf/v;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lpf/v;

    invoke-direct {v0, p0, p2}, Lpf/v;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v7, v0

    iget-object p2, v7, Lpf/v;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v7, Lpf/v;->k:I

    sget-object v10, Lmm/n;->a:Lmm/n;

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v12, :cond_1

    iget-object p1, v7, Lpf/v;->h:Landroid/content/pm/PackageInstaller$SessionInfo;

    iget-object p0, v7, Lpf/v;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->r:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getAddNewAppAutomatic()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    const-string v2, " "

    if-nez v1, :cond_c

    if-eqz p2, :cond_c

    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getInstallReason()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_3

    move v3, v12

    goto :goto_1

    :cond_3
    move v3, v11

    :goto_1
    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_4

    move v4, v12

    goto :goto_2

    :cond_4
    move v4, v11

    :goto_2
    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppLabel()Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_5

    goto :goto_3

    :cond_5
    move v5, v11

    goto :goto_4

    :cond_6
    :goto_3
    move v5, v12

    :goto_4
    xor-int/2addr v5, v12

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "verifySessionInfo "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v3, :cond_7

    if-eqz v4, :cond_7

    if-eqz v5, :cond_7

    move v3, v12

    goto :goto_5

    :cond_7
    move v3, v11

    :goto_5
    if-nez v3, :cond_8

    goto/16 :goto_7

    :cond_8
    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppPackageName()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_d

    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    const-string v3, "sessionInfo.user"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n0(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string p1, " already exists on Home screen so no need to add another app"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_9
    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "addPromiseItem : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "."

    invoke-direct {v1, p2, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getUser()Landroid/os/UserHandle;

    move-result-object p2

    invoke-static {p2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v4, v1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast p2, Ljf/q;

    invoke-virtual {p2}, Ljf/q;->q()I

    move-result v2

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v8, 0x18

    const/4 v9, 0x0

    iput-object p0, v7, Lpf/v;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object p1, v7, Lpf/v;->h:Landroid/content/pm/PackageInstaller$SessionInfo;

    iput v12, v7, Lpf/v;->k:I

    invoke-static/range {v1 .. v9}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_a

    goto/16 :goto_9

    :cond_a
    :goto_6
    check-cast p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-instance v0, Llf/b0;

    const/4 v1, -0x1

    invoke-direct {v0, p2, v1, v1, v1}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    invoke-virtual {v0}, Llf/b0;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object p2

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->AUTOINSTALL:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2, v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    invoke-virtual {v0}, Llf/b0;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object p2

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppLabel()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2, v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->setLabel(Landroidx/lifecycle/MutableLiveData;)V

    invoke-virtual {v0}, Llf/b0;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object p2

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {p1}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppIcon()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {v3, v4, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/16 p1, 0x10

    invoke-virtual {v2, v3, p1}, Landroid/content/pm/PackageManager;->semGetDrawableForIconTray(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {v1, p1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2, v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIcon(Landroidx/lifecycle/MutableLiveData;)V

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast p1, Ljf/q;

    invoke-virtual {p1, v0}, Ljf/q;->v(Llf/i0;)V

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A:Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/model/AppItemCreator;->updateSessionInfo()V

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u(Llf/i0;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-le p1, p2, :cond_b

    move v11, v12

    :cond_b
    const-string p1, "1070"

    invoke-virtual {v1, p1, v11}, Lpf/k;->c(Ljava/lang/String;Z)V

    invoke-virtual {v0}, Llf/b0;->c()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N0(I)V

    goto :goto_8

    :cond_c
    :goto_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "skip addPromiseItem "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_d
    :goto_8
    move-object v0, v10

    :goto_9
    return-object v0
.end method

.method public static final d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Lpf/f0;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lpf/f0;

    iget v3, v2, Lpf/f0;->n:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lpf/f0;->n:I

    goto :goto_0

    :cond_0
    new-instance v2, Lpf/f0;

    invoke-direct {v2, v0, v1}, Lpf/f0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v9, v2

    iget-object v1, v9, Lpf/f0;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v3, v9, Lpf/f0;->n:I

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v3, :cond_2

    if-ne v3, v13, :cond_1

    iget v0, v9, Lpf/f0;->k:I

    iget v2, v9, Lpf/f0;->j:I

    iget v3, v9, Lpf/f0;->i:I

    iget-object v4, v9, Lpf/f0;->h:Ljava/lang/String;

    iget-object v5, v9, Lpf/f0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v14, v3

    move-object v3, v1

    move v1, v0

    move-object v0, v5

    goto/16 :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H:Lcom/honeyspace/ui/common/model/StkOperator;

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/model/StkOperator;->isStk(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto/16 :goto_3

    :cond_3
    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/model/StkOperator;->restoreStkPosition(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    if-nez v4, :cond_4

    move v4, v13

    goto :goto_1

    :cond_4
    move v4, v12

    :goto_1
    if-eqz v4, :cond_5

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto/16 :goto_3

    :cond_5
    aget-object v4, v3, v12

    aget-object v5, v3, v13

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    const/4 v5, 0x2

    aget-object v5, v3, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    const/4 v5, 0x3

    aget-object v3, v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto/16 :goto_3

    :cond_6
    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v14}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-eqz v0, :cond_7

    move v12, v13

    :cond_7
    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto/16 :goto_3

    :cond_8
    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v3, Ljf/q;

    invoke-virtual {v3}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v4

    invoke-virtual {v4, v14}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_9

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto :goto_3

    :cond_9
    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A:Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-virtual {v3}, Ljf/q;->q()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v10, 0x18

    const/16 v16, 0x0

    iput-object v0, v9, Lpf/f0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v1, v9, Lpf/f0;->h:Ljava/lang/String;

    iput v14, v9, Lpf/f0;->i:I

    iput v15, v9, Lpf/f0;->j:I

    iput v11, v9, Lpf/f0;->k:I

    iput v13, v9, Lpf/f0;->n:I

    move-object v3, v4

    move v4, v5

    move-object v5, v6

    move-object/from16 v6, p1

    move/from16 v17, v11

    move-object/from16 v11, v16

    invoke-static/range {v3 .. v11}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_a

    goto :goto_3

    :cond_a
    move-object v4, v1

    move v2, v15

    move/from16 v1, v17

    :goto_2
    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-instance v5, Llf/b0;

    invoke-direct {v5, v3, v14, v2, v1}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q0(Llf/i0;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto :goto_3

    :cond_b
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v1, Ljf/q;

    invoke-virtual {v1, v5}, Ljf/q;->v(Llf/i0;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v1, v5}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H:Lcom/honeyspace/ui/common/model/StkOperator;

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/model/StkOperator;->clearStkPref(Ljava/lang/String;)V

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    :goto_3
    return-object v2
.end method

.method public static final synthetic e(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic f(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)Lcom/honeyspace/sdk/database/HoneyDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    return-object p0
.end method

.method public static final g(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Lpf/f1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lpf/f1;

    iget v4, v3, Lpf/f1;->k:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lpf/f1;->k:I

    goto :goto_0

    :cond_0
    new-instance v3, Lpf/f1;

    invoke-direct {v3, v1, v2}, Lpf/f1;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lpf/f1;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v14

    iget v4, v3, Lpf/f1;->k:I

    sget-object v15, Lmm/n;->a:Lmm/n;

    const/4 v13, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v11, 0x0

    if-eqz v4, :cond_4

    if-eq v4, v5, :cond_3

    if-eq v4, v7, :cond_2

    if-ne v4, v6, :cond_1

    iget-object v0, v3, Lpf/f1;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object v1, v3, Lpf/f1;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v3, Lpf/f1;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object v1, v3, Lpf/f1;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v2, v13

    goto/16 :goto_4

    :cond_3
    iget-object v0, v3, Lpf/f1;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object v1, v3, Lpf/f1;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_4
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-boolean v4, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    if-eqz v4, :cond_5

    instance-of v4, v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-eqz v4, :cond_5

    move v4, v5

    goto :goto_1

    :cond_5
    move v4, v11

    :goto_1
    iget-boolean v8, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q:Z

    if-eqz v8, :cond_7

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v2

    if-eqz v2, :cond_6

    if-eqz v4, :cond_7

    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "handlePackageEvent["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "]: animation is running! So, operation is postponed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_9

    :cond_7
    instance-of v2, v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    iget-object v8, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    if-eqz v2, :cond_8

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    new-instance v2, Lpf/v0;

    const/4 v3, 0x4

    invoke-direct {v2, v1, v3}, Lpf/v0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-virtual {v3, v8, v0, v2}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageRemoved(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;Lum/c;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v1, Ljf/q;

    iget-object v2, v1, Ljf/q;->D:Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Ljf/b;

    invoke-direct {v5, v1, v0, v13}, Ljf/b;-><init>(Ljf/q;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto/16 :goto_9

    :cond_8
    instance-of v2, v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-eqz v2, :cond_a

    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    new-instance v7, Lpf/h0;

    const/4 v2, 0x5

    invoke-direct {v7, v1, v2}, Lpf/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    new-instance v9, Lpf/v0;

    invoke-direct {v9, v1, v2}, Lpf/v0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    new-instance v2, Lpf/h1;

    invoke-direct {v2, v0, v1, v13}, Lpf/h1;-><init>(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object v1, v3, Lpf/f1;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v0, v3, Lpf/f1;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iput v5, v3, Lpf/f1;->k:I

    move-object v5, v8

    move-object v8, v9

    move-object v9, v2

    move-object v10, v3

    invoke-virtual/range {v4 .. v10}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageAdded(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;Lum/e;Lum/c;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v14, :cond_9

    goto/16 :goto_a

    :cond_9
    :goto_2
    check-cast v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p(Ljava/lang/String;)V

    goto/16 :goto_9

    :cond_a
    instance-of v2, v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    if-eqz v2, :cond_e

    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x6

    const/16 v21, 0x0

    move-object/from16 v16, v2

    invoke-static/range {v16 .. v21}, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;->getAppItems$default(Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;ZILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getUser()Landroid/os/UserHandle;

    move-result-object v10

    invoke-virtual {v9, v11, v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_c
    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    const/4 v9, 0x1

    new-instance v10, Lpf/i1;

    invoke-direct {v10, v1, v4, v0, v13}, Lpf/i1;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)V

    new-instance v11, Lpf/v0;

    const/4 v4, 0x6

    invoke-direct {v11, v1, v4}, Lpf/v0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    sget-object v12, Lof/f1;->z:Lof/f1;

    new-instance v4, Lpf/v0;

    const/4 v13, 0x7

    invoke-direct {v4, v1, v13}, Lpf/v0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    new-instance v13, Lpf/v0;

    invoke-direct {v13, v1, v5}, Lpf/v0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    iput-object v1, v3, Lpf/f1;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v0, v3, Lpf/f1;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iput v7, v3, Lpf/f1;->k:I

    move-object/from16 v16, v4

    move-object v4, v2

    move-object v5, v8

    move v7, v9

    move-object v8, v10

    move-object v9, v11

    move-object v10, v12

    move-object/from16 v11, v16

    move-object v12, v13

    const/4 v2, 0x0

    move-object v13, v3

    invoke-virtual/range {v4 .. v13}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageChanged(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;ZLum/e;Lum/c;Lum/c;Lum/c;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v14, :cond_d

    goto/16 :goto_a

    :cond_d
    :goto_4
    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v4

    check-cast v3, Ljf/q;

    iget-object v5, v3, Ljf/q;->D:Lkotlinx/coroutines/CoroutineScope;

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Ljf/b;

    invoke-direct {v8, v3, v4, v2}, Ljf/b;-><init>(Ljf/q;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p(Ljava/lang/String;)V

    goto/16 :goto_9

    :cond_e
    move-object v2, v13

    instance-of v4, v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    if-eqz v4, :cond_10

    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    const/4 v7, 0x0

    const/4 v9, 0x4

    const/4 v10, 0x0

    iput-object v1, v3, Lpf/f1;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v0, v3, Lpf/f1;->h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iput v6, v3, Lpf/f1;->k:I

    move-object v5, v8

    move-object v6, v2

    move-object v8, v3

    invoke-static/range {v4 .. v10}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageAvailable$default(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;Lum/c;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v14, :cond_f

    goto/16 :goto_a

    :cond_f
    :goto_5
    check-cast v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->getPackageNames()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    array-length v2, v0

    :goto_6
    if-ge v11, v2, :cond_13

    aget-object v3, v0, v11

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    :cond_10
    instance-of v3, v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;

    if-eqz v3, :cond_11

    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;

    const/16 v19, 0x0

    const/16 v20, 0x4

    const/16 v21, 0x0

    move-object/from16 v16, v2

    move-object/from16 v17, v8

    move-object/from16 v18, v0

    invoke-static/range {v16 .. v21}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageUnavailable$default(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;Lum/c;ILjava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->getPackageNames()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    array-length v2, v0

    :goto_7
    if-ge v11, v2, :cond_13

    aget-object v3, v0, v11

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_11
    instance-of v3, v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    if-eqz v3, :cond_12

    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    const/16 v19, 0x0

    const/16 v20, 0x4

    const/16 v21, 0x0

    move-object/from16 v16, v2

    move-object/from16 v17, v8

    move-object/from16 v18, v0

    invoke-static/range {v16 .. v21}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageSuspended$default(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;Lum/c;ILjava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->getPackageNames()[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    :goto_8
    if-ge v11, v2, :cond_13

    aget-object v3, v0, v11

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p(Ljava/lang/String;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    :cond_12
    instance-of v3, v0, Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;

    if-eqz v3, :cond_13

    invoke-static/range {p1 .. p1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    iget-object v10, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v11, 0x0

    new-instance v12, Lpf/b1;

    invoke-direct {v12, v0, v1, v2}, Lpf/b1;-><init>(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static {v8}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    invoke-static/range {p1 .. p1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    iget-object v5, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v6, 0x0

    new-instance v7, Lpf/e1;

    invoke-direct {v7, v1, v3, v0, v2}, Lpf/e1;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_13
    :goto_9
    move-object v14, v15

    :goto_a
    return-object v14
.end method

.method public static g0(Ljava/util/Map;Lcom/honeyspace/sdk/HomeScreen;F)I
    .locals 2

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    const-string v1, "<this>"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-static {p0, p1}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p2, p0

    add-float/2addr p2, v1

    float-to-int p0, p2

    return p0
.end method

.method public static final h(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/source/entity/ComponentKey;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K:Lcom/honeyspace/sdk/source/GamePackageSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/GamePackageSource;->getGameAppList()Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/sdk/source/entity/PackageKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/honeyspace/sdk/source/entity/PackageKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getGAME_HIDDEN_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    sget-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k0(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;)V

    goto :goto_0

    :cond_1
    const-string p0, "globalSettingsDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    :goto_0
    return-void
.end method

.method public static final i(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;IIII)Llf/d0;
    .locals 15

    move-object v0, p0

    new-instance v1, Llf/d0;

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lpf/h0;

    const/4 v3, 0x7

    invoke-direct {v12, p0, v3}, Lpf/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    const/16 v13, 0x1fe

    const/4 v14, 0x0

    move/from16 v3, p1

    invoke-static/range {v2 .. v14}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v2

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-direct {v1, v2, v3, v4, v5}, Llf/d0;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;III)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "insertFolderItem folder="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v0, Ljf/q;

    invoke-virtual {v0, v1}, Ljf/q;->v(Llf/i0;)V

    return-object v1
.end method

.method public static final j(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/ui/common/Outcome;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Lpf/w1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lpf/w1;

    iget v4, v3, Lpf/w1;->k:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lpf/w1;->k:I

    goto :goto_0

    :cond_0
    new-instance v3, Lpf/w1;

    invoke-direct {v3, v0, v2}, Lpf/w1;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lpf/w1;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Lpf/w1;->k:I

    sget-object v6, Lmm/n;->a:Lmm/n;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v5, :cond_3

    if-eq v5, v9, :cond_2

    if-ne v5, v7, :cond_1

    iget-object v0, v3, Lpf/w1;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v3, Lpf/w1;->h:Ljava/util/Iterator;

    iget-object v1, v3, Lpf/w1;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v18, v1

    move-object v1, v0

    move-object/from16 v0, v18

    goto/16 :goto_5

    :cond_3
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    instance-of v2, v1, Lcom/honeyspace/ui/common/Outcome$Start;

    if-eqz v2, :cond_4

    check-cast v1, Lcom/honeyspace/ui/common/Outcome$Start;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$Start;->getCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->x0(I)V

    goto/16 :goto_9

    :cond_4
    instance-of v2, v1, Lcom/honeyspace/ui/common/Outcome$Success;

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i0:Ljava/util/ArrayList;

    iget-object v11, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W0:Ljava/util/ArrayList;

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g0:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v13, -0x1

    if-eqz v2, :cond_12

    check-cast v1, Lcom/honeyspace/ui/common/Outcome$Success;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$Success;->getData()Ljava/lang/Object;

    move-result-object v2

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "loadItems[Success] items = "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X1:Z

    if-eqz v2, :cond_5

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v12, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_9

    :cond_5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_6
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v14, v12

    check-cast v14, Llf/i0;

    invoke-virtual {v14}, Llf/i0;->c()I

    move-result v14

    if-ne v14, v13, :cond_7

    move v14, v9

    goto :goto_2

    :cond_7
    move v14, v8

    :goto_2
    if-eqz v14, :cond_6

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_8
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Llf/i0;

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u(Llf/i0;)V

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "add item to another page: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Llf/i0;

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u(Llf/i0;)V

    goto :goto_4

    :cond_a
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$Success;->getData()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_e

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$Success;->getData()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.collections.List<com.honeyspace.ui.honeypots.workspace.domain.model.WorkspaceItem>"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/i0;

    iget-boolean v5, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    if-nez v5, :cond_d

    iput-object v0, v3, Lpf/w1;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v1, v3, Lpf/w1;->h:Ljava/util/Iterator;

    iput v9, v3, Lpf/w1;->k:I

    instance-of v5, v2, Llf/b0;

    if-eqz v5, :cond_c

    new-instance v5, Lpf/w;

    invoke-direct {v5, v0, v2, v10}, Lpf/w;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/i0;Lkotlin/coroutines/Continuation;)V

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v2, v5, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    if-ne v2, v5, :cond_c

    goto :goto_6

    :cond_c
    move-object v2, v6

    :goto_6
    if-ne v2, v4, :cond_b

    goto/16 :goto_a

    :cond_d
    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u(Llf/i0;)V

    goto :goto_5

    :cond_e
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I:Lcom/honeyspace/ui/common/model/ChangeDialer;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/model/ChangeDialer;->isSupportChangeTDialer()Z

    move-result v1

    if-eqz v1, :cond_f

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v1, v8, v9, v10}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I:Lcom/honeyspace/ui/common/model/ChangeDialer;

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/model/ChangeDialer;->needToChangeWorkspace(Lcom/honeyspace/sdk/database/field/DisplayType;)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/model/ChangeDialer;->getNeedToChangeWorkspace(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v1

    iput-object v0, v3, Lpf/w1;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v10, v3, Lpf/w1;->h:Ljava/util/Iterator;

    iput v7, v3, Lpf/w1;->k:I

    invoke-virtual {v0, v1, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_f

    goto/16 :goto_a

    :cond_f
    :goto_7
    iget-object v11, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    iget-object v14, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->M:Ljava/lang/String;

    const/4 v15, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->registerAppBadgeEvent$default(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;IILjava/lang/Object;)V

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v2, v3, v1}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->registerAppTimerEvent(Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;)V

    new-instance v1, Lpf/v0;

    const/16 v4, 0x8

    invoke-direct {v1, v0, v4}, Lpf/v0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    invoke-virtual {v2, v3, v1}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->checkValidationForSecureFolder(Ljava/util/List;Lum/c;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->G0()V

    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    if-eqz v1, :cond_10

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->updateGameItems()V

    :cond_10
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z1:Lpf/m;

    iget-boolean v1, v1, Lpf/m;->e:Z

    if-eqz v1, :cond_11

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U:Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_11
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a2:Lpf/d2;

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Lpf/d2;->invoke()Ljava/lang/Object;

    iput-object v10, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a2:Lpf/d2;

    goto/16 :goto_9

    :cond_12
    instance-of v2, v1, Lcom/honeyspace/ui/common/Outcome$Failure;

    if-eqz v2, :cond_13

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v12, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iput-object v10, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a2:Lpf/d2;

    check-cast v1, Lcom/honeyspace/ui/common/Outcome$Failure;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$Failure;->getE()Ljava/lang/Throwable;

    move-result-object v1

    invoke-static {v1}, Lk9/c;->S0(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "loadItems[Failure] "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_9

    :cond_13
    instance-of v2, v1, Lcom/honeyspace/ui/common/Outcome$Progress;

    if-eqz v2, :cond_18

    check-cast v1, Lcom/honeyspace/ui/common/Outcome$Progress;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$Progress;->getData()Ljava/lang/Object;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "loadItems[Progress] items "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$Progress;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    if-eqz v1, :cond_19

    instance-of v2, v1, Llf/d0;

    if-eqz v2, :cond_14

    move-object v2, v1

    check-cast v2, Llf/d0;

    iget-object v2, v2, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v2

    new-instance v3, Lpf/h0;

    const/16 v4, 0x8

    invoke-direct {v3, v0, v4}, Lpf/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    invoke-virtual {v2, v3}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->setRemoveFolder(Lum/e;)V

    :cond_14
    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v2

    if-eq v2, v13, :cond_17

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v2

    if-eq v2, v13, :cond_17

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result v2

    if-ne v2, v13, :cond_15

    goto :goto_8

    :cond_15
    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q0(Llf/i0;)Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto :goto_9

    :cond_16
    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z1:Lpf/m;

    iget-boolean v1, v1, Lpf/m;->f:Z

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q1:Z

    goto :goto_9

    :cond_17
    :goto_8
    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto :goto_9

    :cond_18
    instance-of v2, v1, Lcom/honeyspace/ui/common/Outcome$PartialComplete;

    if-eqz v2, :cond_19

    sget-object v2, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    move-object v3, v1

    check-cast v3, Lcom/honeyspace/ui/common/Outcome$PartialComplete;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/Outcome$PartialComplete;->getRank()I

    move-result v3

    const-string v4, "worksapce load page "

    invoke-static {v4, v3}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lpf/x1;

    invoke-direct {v4, v1, v0}, Lpf/x1;-><init>(Lcom/honeyspace/ui/common/Outcome;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    invoke-virtual {v2, v3, v4}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    :cond_19
    :goto_9
    move-object v4, v6

    :goto_a
    return-object v4
.end method

.method public static final k(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILmf/a;ILcom/honeyspace/sdk/HoneyState;ZZ)V
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loadItems enter orientationChanged : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lpf/m;

    move-object v1, v0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lpf/m;-><init>(ILmf/a;ILcom/honeyspace/sdk/HoneyState;ZZ)V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z1:Lpf/m;

    iget-object p5, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    move-object v2, p5

    check-cast v2, Ljf/q;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p5, Ljf/c;

    const/4 v6, 0x0

    move-object v0, p5

    move-object v1, p2

    move v3, p1

    invoke-direct/range {v0 .. v6}, Ljf/c;-><init>(Lmf/a;Ljf/q;IILcom/honeyspace/sdk/HoneyState;Lkotlin/coroutines/Continuation;)V

    invoke-static {p5}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance p2, Ljf/d;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Ljf/d;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->catch(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type kotlinx.coroutines.flow.Flow<com.honeyspace.ui.common.Outcome<com.honeyspace.ui.honeypots.workspace.domain.model.WorkspaceItem>>"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Lpf/y1;

    invoke-direct {p2, p0, p3}, Lpf/y1;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final l(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    const v0, 0x7f1301ca

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static final m(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/database/entity/ItemData;Llf/i0;)V
    .locals 22

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v0

    invoke-virtual {v7, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z(I)I

    move-result v0

    invoke-virtual {v7, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X(I)Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/GridOccupancy;->getCells()[[Z

    move-result-object v18

    const/4 v0, 0x2

    new-array v6, v0, [I

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v1

    const/16 v19, 0x0

    aput v1, v6, v19

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v1

    const/16 v20, 0x1

    aput v1, v6, v20

    new-instance v10, Ll9/d;

    iget-object v1, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    invoke-direct {v10, v1}, Ll9/d;-><init>(Lmf/b;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v12

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v14

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v15

    iget-object v2, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v3, Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v4, Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    move-object v11, v6

    move/from16 v16, v3

    move/from16 v17, v4

    invoke-virtual/range {v10 .. v18}, Ll9/d;->c([IIIIIII[[Z)Z

    move-result v3

    const-string v4, ", y : "

    const-string v5, "position found - x : "

    if-eqz v3, :cond_1

    aget v0, v6, v19

    aget v1, v6, v20

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    move-object v13, v6

    goto/16 :goto_2

    :cond_1
    new-instance v3, Landroid/util/SparseIntArray;

    invoke-direct {v3}, Landroid/util/SparseIntArray;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P()I

    move-result v15

    new-instance v10, Ll9/d;

    invoke-direct {v10, v1}, Ll9/d;-><init>(Lmf/b;)V

    iget-object v11, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual/range {p2 .. p2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v13

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v2, Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget-boolean v12, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    if-eqz v12, :cond_2

    iget-object v12, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v12}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isFirstLoading()Z

    move-result v12

    if-eqz v12, :cond_2

    move/from16 v17, v20

    goto :goto_0

    :cond_2
    move/from16 v17, v19

    :goto_0
    move-object v12, v3

    move v14, v15

    move/from16 v21, v15

    move v15, v1

    move/from16 v16, v2

    invoke-virtual/range {v10 .. v17}, Ll9/d;->e(Landroidx/databinding/ObservableArrayList;Landroid/util/SparseIntArray;Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZ)[I

    move-result-object v1

    aget v2, v1, v19

    invoke-virtual {v9, v2}, Llf/i0;->f(I)V

    invoke-virtual {v8, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    aget v10, v1, v20

    aput v10, v6, v19

    aget v0, v1, v0

    aput v0, v6, v20

    const-string v1, ", pageId : "

    invoke-static {v5, v10, v4, v0, v1}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    move-result v10

    move/from16 v11, v19

    :goto_1
    if-ge v11, v10, :cond_0

    invoke-virtual {v3, v11}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v0

    invoke-virtual {v3, v11}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    iget-object v2, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v9, v1}, Llf/i0;->f(I)V

    invoke-virtual {v8, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    iget-object v2, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const-string v5, "add new page rank="

    const-string v12, ", id="

    const-string v13, " by addPostPosition, item="

    invoke-static {v5, v0, v12, v1, v13}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", defaultPageRank="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v12, v21

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v13, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x0

    move-object/from16 v0, p0

    move-object v1, v2

    move-object v2, v4

    move-object/from16 v16, v3

    move-object v3, v5

    move-object v4, v13

    move v5, v14

    move-object v13, v6

    move-object v6, v15

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    add-int/lit8 v11, v11, 0x1

    move-object v6, v13

    move-object/from16 v3, v16

    goto :goto_1

    :goto_2
    aget v0, v13, v19

    invoke-virtual {v9, v0}, Llf/i0;->g(I)V

    aget v0, v13, v20

    invoke-virtual {v9, v0}, Llf/i0;->h(I)V

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0, v9}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    aget v0, v13, v19

    invoke-virtual {v8, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    aget v0, v13, v20

    invoke-virtual {v8, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void
.end method

.method public static final n(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/b0;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Llf/i0;->getId()I

    move-result p1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {p0, v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getPageIndex()I

    move-result p2

    invoke-interface {p0, v2, v0, p2, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object p2, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_0
    return-void
.end method

.method public static final o(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/b0;Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Llf/i0;->getId()I

    move-result p1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {p0, v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getPageIndex()I

    move-result p2

    invoke-interface {p0, v2, v0, p2, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object p2, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_0
    return-void
.end method

.method public static v(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILjava/util/List;ZZ)V
    .locals 16

    move-object/from16 v0, p0

    const/4 v8, 0x1

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "dragItemList"

    move-object/from16 v2, p2

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v9

    if-eqz v9, :cond_2

    invoke-interface/range {p2 .. p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_0
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "addToExistFolder source:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "  target:"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v2, :cond_1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    move-object v11, v1

    if-eqz v11, :cond_0

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Lpf/y;

    const/4 v7, 0x0

    move-object v1, v15

    move-object v2, v9

    move-object v3, v11

    move/from16 v4, p3

    move/from16 v5, p4

    move v6, v8

    invoke-direct/range {v1 .. v7}, Lpf/y;-><init>(Llf/i0;Lcom/honeyspace/sdk/source/entity/IconItem;ZZZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    move-object v1, v12

    move-object v2, v13

    move-object v3, v14

    move-object v4, v15

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v2, v1}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static w(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;IZZLum/f;Ljava/lang/String;I)Llf/i0;
    .locals 31

    move-object/from16 v7, p0

    move/from16 v6, p2

    and-int/lit8 v0, p7, 0x4

    const/16 v16, 0x0

    if-eqz v0, :cond_0

    move/from16 v5, v16

    goto :goto_0

    :cond_0
    move/from16 v5, p3

    :goto_0
    and-int/lit8 v0, p7, 0x8

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    move/from16 v17, v1

    goto :goto_1

    :cond_1
    move/from16 v17, p4

    :goto_1
    and-int/lit8 v0, p7, 0x10

    if-eqz v0, :cond_2

    move/from16 v18, v1

    goto :goto_2

    :cond_2
    move/from16 v18, v16

    :goto_2
    and-int/lit8 v0, p7, 0x20

    const/16 v19, 0x0

    if-eqz v0, :cond_3

    move-object/from16 v20, v19

    goto :goto_3

    :cond_3
    move-object/from16 v20, p5

    :goto_3
    and-int/lit8 v0, p7, 0x40

    if-eqz v0, :cond_4

    move-object/from16 v4, v19

    goto :goto_4

    :cond_4
    move-object/from16 v4, p6

    :goto_4
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "baseItems"

    move-object/from16 v3, p1

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lkotlin/jvm/internal/v;

    invoke-direct {v2}, Lkotlin/jvm/internal/v;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    move/from16 v0, v16

    :goto_5
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v22, v0, 0x1

    if-ltz v0, :cond_e

    move-object v15, v8

    check-cast v15, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v15}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    const-string v9, "AddToHome : "

    const-string v10, ", defaultPageRank = "

    const-string v11, ", update = "

    invoke-static {v9, v8, v10, v6, v11}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v8, Ll9/d;

    iget-object v9, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    invoke-direct {v8, v9}, Ll9/d;-><init>(Lmf/b;)V

    new-instance v14, Landroid/util/SparseIntArray;

    invoke-direct {v14}, Landroid/util/SparseIntArray;-><init>()V

    iget-object v9, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    iget-object v10, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v11, Landroid/graphics/Point;

    iget v13, v11, Landroid/graphics/Point;->x:I

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v10, Landroid/graphics/Point;

    iget v12, v10, Landroid/graphics/Point;->y:I

    iget-boolean v10, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    if-eqz v10, :cond_5

    iget-object v10, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v10}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isFirstLoading()Z

    move-result v10

    if-eqz v10, :cond_5

    move/from16 v23, v1

    goto :goto_6

    :cond_5
    move/from16 v23, v16

    :goto_6
    move-object v10, v14

    move-object v11, v15

    move/from16 v24, v12

    move/from16 v12, p2

    move-object/from16 p3, v14

    move/from16 v14, v24

    move/from16 v24, v5

    move-object v5, v15

    move/from16 v15, v23

    invoke-virtual/range {v8 .. v15}, Ll9/d;->e(Landroidx/databinding/ObservableArrayList;Landroid/util/SparseIntArray;Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZ)[I

    move-result-object v8

    aget v9, v8, v1

    const/4 v10, -0x1

    if-eq v9, v10, :cond_d

    const/4 v9, 0x2

    aget v9, v8, v9

    if-ne v9, v10, :cond_6

    goto/16 :goto_a

    :cond_6
    invoke-virtual/range {p3 .. p3}, Landroid/util/SparseIntArray;->size()I

    move-result v9

    move/from16 v10, v16

    :goto_7
    if-ge v10, v9, :cond_7

    move-object/from16 v11, p3

    invoke-virtual {v11, v10}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v12

    invoke-virtual {v11, v10}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v13

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "AddToHome newpage rank="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ", id="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v7, v14}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v14, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    move/from16 p3, v0

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v14, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iput-boolean v1, v2, Lkotlin/jvm/internal/v;->e:Z

    iget-object v1, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v14

    const-string v0, "add new page rank="

    move-object/from16 p4, v2

    const-string v2, " by addToHome, baseItem="

    invoke-static {v0, v12, v15, v13, v2}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", defaultPageRank="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    const/16 v15, 0x8

    const/16 v23, 0x0

    move/from16 v2, p3

    move-object/from16 v0, p0

    move-object/from16 v25, p4

    move/from16 v26, v2

    move-object v2, v14

    move-object v3, v12

    move-object v12, v4

    move-object v4, v13

    move-object v13, v5

    move/from16 v14, v24

    move v5, v15

    move-object/from16 v6, v23

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    add-int/lit8 v10, v10, 0x1

    const/4 v1, 0x1

    move-object/from16 v3, p1

    move/from16 v6, p2

    move-object/from16 p3, v11

    move-object v4, v12

    move-object v5, v13

    move-object/from16 v2, v25

    move/from16 v0, v26

    goto :goto_7

    :cond_7
    move/from16 v26, v0

    move-object/from16 v25, v2

    move-object v12, v4

    move-object v13, v5

    move/from16 v14, v24

    aget v2, v8, v16

    const/4 v9, 0x1

    aget v3, v8, v9

    const/4 v0, 0x2

    aget v4, v8, v0

    move-object/from16 v0, p0

    move-object v1, v13

    move v5, v14

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D(Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZZ)Llf/i0;

    move-result-object v10

    invoke-static/range {p1 .. p1}, Luh/a;->F(Ljava/util/List;)I

    move-result v0

    move/from16 v1, v26

    if-ne v0, v1, :cond_8

    if-eqz v12, :cond_8

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v0

    move-object/from16 v11, v25

    iget-boolean v1, v11, Lkotlin/jvm/internal/v;->e:Z

    invoke-virtual {v0, v12, v1}, Lpf/k;->c(Ljava/lang/String;Z)V

    goto :goto_8

    :cond_8
    move-object/from16 v11, v25

    :goto_8
    instance-of v0, v13, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v0, :cond_a

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v23

    move-object v15, v13

    check-cast v15, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v1, ""

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_9

    :cond_9
    const-string v24, "101"

    const-string v25, "1038"

    const-wide/16 v26, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x14

    move-object/from16 v28, v1

    invoke-static/range {v23 .. v30}, Lpf/k;->e(Lpf/k;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/LinkedHashMap;I)V

    :cond_a
    if-eqz v17, :cond_b

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R1:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    const/4 v15, 0x0

    const/16 v23, 0x0

    new-instance v24, Lpf/z;

    const/16 v25, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, v24

    move-object/from16 v1, v20

    move-object v2, v10

    move-object/from16 v3, p0

    move-object v4, v8

    move-object v5, v11

    invoke-direct/range {v0 .. v6}, Lpf/z;-><init>(Lum/f;Llf/i0;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;[ILkotlin/jvm/internal/v;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    move-object v1, v13

    move-object v2, v15

    move-object/from16 v3, v23

    move-object/from16 v4, v24

    move-object/from16 v6, v25

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_b
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v9, :cond_c

    move-object/from16 v19, v10

    goto :goto_c

    :cond_c
    move v1, v9

    goto :goto_b

    :cond_d
    :goto_a
    move-object v11, v2

    move-object v12, v4

    move/from16 v14, v24

    :goto_b
    move-object/from16 v3, p1

    move/from16 v6, p2

    move-object v2, v11

    move-object v4, v12

    move v5, v14

    move/from16 v0, v22

    goto/16 :goto_5

    :cond_e
    invoke-static {}, Luh/a;->k0()V

    throw v19

    :cond_f
    :goto_c
    return-object v19
.end method


# virtual methods
.method public final A(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v0, p2

    instance-of v3, v0, Lpf/c0;

    if-eqz v3, :cond_0

    move-object v3, v0

    check-cast v3, Lpf/c0;

    iget v4, v3, Lpf/c0;->k:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lpf/c0;->k:I

    goto :goto_0

    :cond_0
    new-instance v3, Lpf/c0;

    invoke-direct {v3, v1, v0}, Lpf/c0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v3, Lpf/c0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Lpf/c0;->k:I

    sget-object v7, Lmm/n;->a:Lmm/n;

    const/4 v6, 0x1

    const-string v8, "item"

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    iget-object v1, v3, Lpf/c0;->h:Llf/i0;

    iget-object v2, v3, Lpf/c0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v9, v1

    move-object v1, v2

    goto/16 :goto_3

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string v0, "ChangeDialer.COMPONENT_NAME_TDIALER"

    const-string v5, "ChangeDialer.COMPONENT_NAME_OEM"

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    const-string v0, "wrong value with T Dialer settings"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v7

    :cond_3
    sget-object v9, Lcom/honeyspace/ui/common/model/ChangeDialer;->Companion:Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_TDIALER()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_OEM()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v0

    goto :goto_1

    :cond_4
    sget-object v9, Lcom/honeyspace/ui/common/model/ChangeDialer;->Companion:Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_OEM()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/model/ChangeDialer$Companion;->getCOMPONENT_NAME_TDIALER()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1
    iget-object v0, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    iget-object v11, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I:Lcom/honeyspace/ui/common/model/ChangeDialer;

    iget-object v12, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E:Lcom/honeyspace/common/utils/CoverSyncHelper;

    if-eqz v9, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Llf/i0;

    instance-of v13, v9, Llf/b0;

    const-string v14, " -> "

    const-string v15, "changeDialer, "

    if-eqz v13, :cond_6

    move-object v11, v9

    check-cast v11, Llf/b0;

    iget-object v13, v11, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v13

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v10}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_12

    const/4 v0, 0x0

    const/4 v2, 0x0

    invoke-static {v12, v2, v6, v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    const-string v2, " in "

    invoke-static {v15, v10, v14, v5, v2}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " workspace"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v11, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    new-instance v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-direct {v10, v5, v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {v0, v10}, Lcom/honeyspace/sdk/source/entity/AppItem;->setComponent(Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    invoke-static {v9, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v0, Ljf/q;

    invoke-virtual {v0, v9}, Ljf/q;->D(Llf/i0;)V

    move-object v0, v9

    check-cast v0, Llf/b0;

    iput-object v1, v3, Lpf/c0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v9, v3, Lpf/c0;->h:Llf/i0;

    iput v6, v3, Lpf/c0;->k:I

    iget-object v0, v0, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1, v0, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U0(Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_5

    return-object v4

    :cond_5
    :goto_3
    iget-object v0, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-static {v9, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->updateBadgeDirectly(Ljava/lang/Object;)V

    iget-object v0, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v2, v6, v3}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I:Lcom/honeyspace/ui/common/model/ChangeDialer;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/model/ChangeDialer;->clearNeedToChangeWorkspacePref(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    return-object v7

    :cond_6
    instance-of v13, v9, Llf/d0;

    if-eqz v13, :cond_12

    move-object v6, v9

    check-cast v6, Llf/d0;

    iget-object v13, v6, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v13

    move-object/from16 p2, v0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v3

    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v3, :cond_7

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    move/from16 v2, p1

    move-object/from16 v3, v16

    goto :goto_4

    :cond_8
    move-object/from16 v16, v3

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_5

    :cond_9
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v0, 0x1

    goto :goto_6

    :cond_b
    :goto_5
    const/4 v0, 0x0

    :goto_6
    if-eqz v0, :cond_c

    return-object v7

    :cond_c
    iget-object v0, v6, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v6, v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v6, :cond_d

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_e
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v10}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    goto :goto_8

    :cond_10
    const/4 v2, 0x0

    :goto_8
    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v6, :cond_11

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " in workspace folder"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    new-instance v16, Lpf/d0;

    const/4 v8, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object v3, v9

    move-object v4, v6

    move-object v6, v8

    invoke-direct/range {v0 .. v6}, Lpf/d0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILlf/i0;Lcom/honeyspace/sdk/source/entity/AppItem;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/16 v17, 0x3

    const/16 v18, 0x0

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v12, v0, v2, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/honeyspace/ui/common/model/ChangeDialer;->clearNeedToChangeWorkspacePref(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    return-object v7

    :cond_11
    const/4 v0, 0x1

    move v6, v0

    goto :goto_9

    :cond_12
    move-object/from16 p2, v0

    move-object/from16 v16, v3

    :goto_9
    move/from16 v2, p1

    move-object/from16 v0, p2

    move-object/from16 v3, v16

    goto/16 :goto_2

    :cond_13
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v12, v0, v6, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/honeyspace/ui/common/model/ChangeDialer;->clearNeedToChangeWorkspacePref(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    return-object v7
.end method

.method public final B(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p2, Lpf/g0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lpf/g0;

    iget v1, v0, Lpf/g0;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lpf/g0;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lpf/g0;

    invoke-direct {v0, p0, p2}, Lpf/g0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lpf/g0;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lpf/g0;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lpf/g0;->e:Lkotlin/jvm/internal/z;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p2, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v5

    if-nez v5, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "item is not exist in DB. "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_3
    new-instance p2, Lkotlin/jvm/internal/z;

    invoke-direct {p2}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lpf/j0;

    const/4 v9, 0x0

    move-object v4, v12

    move-object v6, p2

    move-object v7, p0

    move v8, p1

    invoke-direct/range {v4 .. v9}, Lpf/j0;-><init>(Lcom/honeyspace/sdk/database/entity/ItemData;Lkotlin/jvm/internal/z;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 p1, 0x0

    move-object v6, v2

    move-object v7, v10

    move-object v8, v11

    move-object v9, v12

    move v10, p0

    move-object v11, p1

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    iput-object p2, v0, Lpf/g0;->e:Lkotlin/jvm/internal/z;

    iput v3, v0, Lpf/g0;->j:I

    invoke-interface {p0, v0}, Lkotlinx/coroutines/Job;->join(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_4

    return-object v1

    :cond_4
    move-object p0, p2

    :goto_1
    iget-object p0, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    return-object p0
.end method

.method public final B0(Ljava/lang/String;Ljava/util/List;)V
    .locals 8

    const-string v0, "baseItems"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeFromHome it = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Llf/i0;

    invoke-virtual {v6}, Llf/i0;->getId()I

    move-result v6

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    if-ne v6, v7, :cond_2

    move v6, v5

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    :goto_1
    if-eqz v6, :cond_1

    goto :goto_2

    :cond_3
    move-object v3, v4

    :goto_2
    check-cast v3, Llf/i0;

    if-eqz v3, :cond_0

    instance-of v0, v3, Llf/g0;

    if-eqz v0, :cond_5

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u1:Lum/e;

    if-eqz v2, :cond_4

    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sget-object v7, Lnm/o;->e:Lnm/o;

    invoke-interface {v2, v6, v7}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_4
    const-string p0, "stackedWidgetUpdateRunnable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_5
    :goto_3
    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L0(Llf/i0;)V

    invoke-virtual {v1, v3}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    instance-of v1, v3, Llf/h0;

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    if-eqz v1, :cond_6

    move-object v0, v3

    check-cast v0, Llf/h0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "removeFromHome("

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H(Llf/h0;Ljava/lang/String;)V

    goto :goto_6

    :cond_6
    instance-of v1, v3, Llf/d0;

    if-eqz v1, :cond_9

    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v0

    move-object v1, v2

    check-cast v1, Ljf/q;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    sget-object v5, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget-object v6, v1, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v6, v5, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    const-string v7, "delete folder\'s item"

    invoke-interface {v6, v5, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-static {v5, v4}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->getDeepShortcutProfileId(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/Set;)V

    goto :goto_4

    :cond_7
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v1, v4}, Ljf/q;->G(I)V

    goto :goto_5

    :cond_8
    move-object v0, v3

    check-cast v0, Llf/d0;

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v1

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iget-object v0, v0, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v4, v0, v1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->writeRemoveFolderIdToPostPositionPref(Lcom/honeyspace/sdk/source/entity/FolderItem;I)V

    goto :goto_6

    :cond_9
    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    invoke-static {v0, v4, v5, v4}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->clearResizeFrameIfExists$default(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Ljava/lang/String;ILjava/lang/Object;)V

    :cond_a
    :goto_6
    if-nez p1, :cond_b

    const-string v0, "removeFromHome"

    goto :goto_7

    :cond_b
    move-object v0, p1

    :goto_7
    check-cast v2, Ljf/q;

    invoke-virtual {v2, v3, v0}, Ljf/q;->i(Llf/i0;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_c
    return-void
.end method

.method public final C(Ljava/util/List;)V
    .locals 7

    const-string v0, "items"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lpf/l0;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lpf/l0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final C0(ILjava/lang/String;)V
    .locals 21

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "reason"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    invoke-static {v3, v1}, Lt5/f;->s(Lmf/b;I)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "removePageWithItems, rank = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", id = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v5, -0x1

    if-ne v1, v5, :cond_0

    return-void

    :cond_0
    check-cast v3, Ljf/q;

    invoke-virtual {v3, v4, v2}, Ljf/q;->j(ILjava/lang/String;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Llf/i0;

    invoke-virtual {v9}, Llf/i0;->c()I

    move-result v9

    if-ne v9, v1, :cond_2

    const/4 v9, 0x1

    goto :goto_1

    :cond_2
    const/4 v9, 0x0

    :goto_1
    if-eqz v9, :cond_1

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v7, 0x0

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/i0;

    instance-of v8, v2, Llf/g0;

    if-eqz v8, :cond_5

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u1:Lum/e;

    if-eqz v8, :cond_4

    move-object v7, v2

    check-cast v7, Llf/g0;

    iget v7, v7, Llf/g0;->m:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget-object v9, Lnm/o;->e:Lnm/o;

    invoke-interface {v8, v7, v9}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_4
    const-string v0, "stackedWidgetUpdateRunnable"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_5
    instance-of v7, v2, Llf/h0;

    if-eqz v7, :cond_6

    move-object v7, v2

    check-cast v7, Llf/h0;

    const-string v8, "processAndRemoveItems"

    invoke-virtual {v0, v7, v8}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H(Llf/h0;Ljava/lang/String;)V

    :cond_6
    :goto_3
    invoke-virtual {v6, v2}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lpf/g2;

    invoke-direct {v12, v0, v4, v7}, Lpf/g2;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    new-instance v1, Lpf/e2;

    invoke-direct {v1, v0, v7}, Lpf/e2;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    const/16 v19, 0x3

    const/16 v20, 0x0

    move-object/from16 v18, v1

    invoke-static/range {v15 .. v20}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v3}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    add-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->S0(Lcom/honeyspace/sdk/HoneyState;)V

    return-void
.end method

.method public final D(Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZZ)Llf/i0;
    .locals 32

    move-object/from16 v4, p0

    move-object/from16 v2, p1

    move/from16 v1, p2

    move/from16 v5, p3

    move/from16 v6, p4

    const-string v0, "baseItem"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v7, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v11, v7

    check-cast v11, Llf/i0;

    invoke-virtual {v11}, Llf/i0;->getId()I

    move-result v11

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v12

    if-ne v11, v12, :cond_1

    move v11, v9

    goto :goto_0

    :cond_1
    move v11, v8

    :goto_0
    if-eqz v11, :cond_0

    goto :goto_1

    :cond_2
    move-object v7, v10

    :goto_1
    check-cast v7, Llf/i0;

    if-eqz v7, :cond_8

    if-eqz p5, :cond_7

    iget-object v3, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k1:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Llf/i0;

    invoke-virtual {v13}, Llf/i0;->getId()I

    move-result v13

    invoke-virtual {v7}, Llf/i0;->getId()I

    move-result v14

    if-ne v13, v14, :cond_4

    move v13, v9

    goto :goto_2

    :cond_4
    move v13, v8

    :goto_2
    if-eqz v13, :cond_3

    goto :goto_3

    :cond_5
    move-object v12, v10

    :goto_3
    check-cast v12, Llf/i0;

    if-eqz v12, :cond_6

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v11, "CreateNewItem, remove item in existDroppedItems. "

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_6
    invoke-virtual {v0, v7}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_7
    return-object v7

    :cond_8
    :goto_4
    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v7, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    const/4 v11, -0x1

    if-eqz v3, :cond_f

    if-eqz p5, :cond_9

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    if-ne v3, v11, :cond_a

    :cond_9
    move v8, v9

    :cond_a
    if-eqz v8, :cond_b

    check-cast v7, Ljf/q;

    invoke-virtual {v7}, Ljf/q;->q()I

    move-result v3

    goto :goto_5

    :cond_b
    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    :goto_5
    move v12, v3

    if-eqz v8, :cond_d

    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/drawable/Drawable;

    if-eqz v7, :cond_c

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v7

    if-eqz v7, :cond_c

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    goto :goto_6

    :cond_c
    move-object v7, v10

    :goto_6
    invoke-direct {v3, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    goto :goto_7

    :cond_d
    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    :goto_7
    move-object v13, v3

    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    move-object v11, v2

    check-cast v11, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconState;

    if-nez v2, :cond_e

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :cond_e
    invoke-direct {v3, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v2, Llf/b0;

    new-instance v7, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v19, v7

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/AppItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v9

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-direct {v7, v9}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const v29, 0x1fe7c

    const/16 v30, 0x0

    move-object/from16 v20, v3

    invoke-static/range {v11 .. v30}, Lcom/honeyspace/sdk/source/entity/AppItem;->copy$default(Lcom/honeyspace/sdk/source/entity/AppItem;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v3

    invoke-direct {v2, v3, v1, v5, v6}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    move/from16 v1, p6

    iput-boolean v1, v2, Llf/i0;->h:Z

    invoke-virtual {v0, v2}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object v1, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v5, Lpf/o0;

    invoke-direct {v5, v8, v4, v2, v10}, Lpf/o0;-><init>(ZLcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/b0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v6, 0x0

    move-object/from16 p0, v0

    move-object/from16 p1, v1

    move-object/from16 p2, v3

    move-object/from16 p3, v5

    move/from16 p4, v4

    move-object/from16 p5, v6

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v2

    :cond_f
    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    if-eqz v3, :cond_10

    move-object v0, v2

    check-cast v0, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getAppWidgetId()I

    move-result v3

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getComponent()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v8

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v9

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getUser()Landroid/os/UserHandle;

    move-result-object v10

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v11

    move-object/from16 v0, p0

    move/from16 v1, p2

    move v2, v3

    move-object v3, v7

    move/from16 v4, p3

    move/from16 v5, p4

    move v6, v8

    move v7, v9

    move-object v8, v10

    move v9, v11

    move/from16 v10, p5

    invoke-virtual/range {v0 .. v10}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->G(IILjava/lang/String;IIIILandroid/os/UserHandle;IZ)Llf/h0;

    move-result-object v0

    return-object v0

    :cond_10
    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v3, :cond_11

    move-object v0, v2

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v2

    if-nez v2, :cond_20

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result v2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    const-string v7, "baseItem.componentName.flattenToShortString()"

    invoke-static {v3, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanX()I

    move-result v7

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanY()I

    move-result v8

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getUser()Landroid/os/UserHandle;

    move-result-object v9

    const/4 v10, -0x1

    const/4 v11, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move v6, v7

    move v7, v8

    move-object v8, v9

    move v9, v10

    move v10, v11

    invoke-virtual/range {v0 .. v10}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->G(IILjava/lang/String;IIIILandroid/os/UserHandle;IZ)Llf/h0;

    move-result-object v0

    return-object v0

    :cond_11
    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;

    if-nez v3, :cond_20

    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v3, :cond_17

    move-object v12, v2

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz p5, :cond_12

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getId()I

    move-result v2

    if-ne v2, v11, :cond_13

    :cond_12
    move v8, v9

    :cond_13
    if-eqz v8, :cond_14

    check-cast v7, Ljf/q;

    invoke-virtual {v7}, Ljf/q;->q()I

    move-result v2

    goto :goto_8

    :cond_14
    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getId()I

    move-result v2

    :goto_8
    move v13, v2

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isDeepShortcut()Z

    move-result v2

    if-eqz v2, :cond_15

    new-instance v2, Llf/c0;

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

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const v29, 0xfffe

    const/16 v30, 0x0

    invoke-static/range {v12 .. v30}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->copy$default(Lcom/honeyspace/sdk/source/entity/ShortcutItem;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v3

    invoke-direct {v2, v3, v1, v5, v6}, Llf/c0;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V

    goto :goto_9

    :cond_15
    new-instance v2, Llf/f0;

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

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const v29, 0xfffe

    const/16 v30, 0x0

    invoke-static/range {v12 .. v30}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->copy$default(Lcom/honeyspace/sdk/source/entity/ShortcutItem;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v3

    invoke-direct {v2, v3, v1, v5, v6}, Llf/f0;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V

    :goto_9
    invoke-virtual {v2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v1, :cond_16

    invoke-virtual {v2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.ShortcutItem"

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    iget-object v3, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v5, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i:Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v6, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    invoke-virtual {v1, v3, v5, v6}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->updateIconState(Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;)V

    :cond_16
    iput-boolean v9, v2, Llf/i0;->h:Z

    invoke-virtual {v0, v2}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object v1, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v5, Lpf/r0;

    invoke-direct {v5, v4, v2, v8, v10}, Lpf/r0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/i0;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v6, 0x0

    move-object/from16 p0, v0

    move-object/from16 p1, v1

    move-object/from16 p2, v3

    move-object/from16 p3, v5

    move/from16 p4, v4

    move-object/from16 p5, v6

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v2

    :cond_17
    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v3, :cond_1c

    if-eqz p5, :cond_18

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    if-ne v3, v11, :cond_19

    :cond_18
    move v8, v9

    :cond_19
    if-eqz v8, :cond_1a

    check-cast v7, Ljf/q;

    invoke-virtual {v7}, Ljf/q;->q()I

    move-result v3

    goto :goto_a

    :cond_1a
    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    :goto_a
    move v11, v3

    if-eqz v8, :cond_1b

    iget-object v10, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    move-object v14, v7

    check-cast v14, Ljava/lang/String;

    const/4 v15, 0x0

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getOptions()I

    move-result v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    new-instance v3, Lpf/h0;

    const/4 v7, 0x3

    invoke-direct {v3, v4, v7}, Lpf/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    const/16 v21, 0x1d4

    const/16 v22, 0x0

    move-object/from16 v20, v3

    invoke-static/range {v10 .. v22}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v3

    goto :goto_b

    :cond_1b
    move-object v10, v2

    check-cast v10, Lcom/honeyspace/sdk/source/entity/FolderItem;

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

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const v30, 0x7fffe

    const/16 v31, 0x0

    invoke-static/range {v10 .. v31}, Lcom/honeyspace/sdk/source/entity/FolderItem;->copy$default(Lcom/honeyspace/sdk/source/entity/FolderItem;ILandroidx/lifecycle/MutableLiveData;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;ILjava/util/Map;Landroidx/lifecycle/MutableLiveData;Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v7

    new-instance v10, Lpf/h0;

    const/4 v11, 0x4

    invoke-direct {v10, v4, v11}, Lpf/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    invoke-virtual {v7, v10}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->setRemoveFolder(Lum/e;)V

    :goto_b
    new-instance v7, Llf/d0;

    invoke-direct {v7, v3, v1, v5, v6}, Llf/d0;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;III)V

    iput-boolean v9, v7, Llf/i0;->h:Z

    invoke-virtual {v0, v7}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lpf/p0;

    const/4 v6, 0x0

    move-object v0, v12

    move v1, v8

    move-object/from16 v2, p1

    move-object/from16 v4, p0

    move-object v5, v7

    invoke-direct/range {v0 .. v6}, Lpf/p0;-><init>(ZLcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/d0;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    const/4 v1, 0x0

    move-object/from16 p0, v9

    move-object/from16 p1, v10

    move-object/from16 p2, v11

    move-object/from16 p3, v12

    move/from16 p4, v0

    move-object/from16 p5, v1

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v7

    :cond_1c
    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v3, :cond_20

    move-object v12, v2

    check-cast v12, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz p5, :cond_1d

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getId()I

    move-result v2

    if-ne v2, v11, :cond_1e

    :cond_1d
    move v8, v9

    :cond_1e
    if-eqz v8, :cond_1f

    check-cast v7, Ljf/q;

    invoke-virtual {v7}, Ljf/q;->q()I

    move-result v2

    goto :goto_c

    :cond_1f
    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getId()I

    move-result v2

    :goto_c
    move v13, v2

    new-instance v2, Llf/e0;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x3ffe

    const/16 v28, 0x0

    const/16 v16, 0x0

    invoke-static/range {v12 .. v28}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->copy$default(Lcom/honeyspace/sdk/source/entity/PairAppsItem;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v3

    invoke-direct {v2, v3, v1, v5, v6}, Llf/e0;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;III)V

    invoke-virtual {v0, v2}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object v1, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v5, Lpf/q0;

    invoke-direct {v5, v8, v4, v2, v10}, Lpf/q0;-><init>(ZLcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/e0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v6, 0x0

    move-object/from16 p0, v0

    move-object/from16 p1, v1

    move-object/from16 p2, v3

    move-object/from16 p3, v5

    move/from16 p4, v4

    move-object/from16 p5, v6

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v2

    :cond_20
    return-object v10
.end method

.method public final D0(Landroid/util/ArrayMap;II)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "swpSolution map = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v4}, Landroidx/databinding/ObservableArrayList;->clear()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Llf/i0;

    invoke-virtual {v11}, Llf/i0;->c()I

    move-result v11

    move/from16 v12, p2

    invoke-virtual {v0, v12}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v13

    if-ne v11, v13, :cond_1

    move v9, v10

    :cond_1
    if-eqz v9, :cond_0

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Llf/i0;

    new-instance v8, Landroid/graphics/Point;

    invoke-virtual {v7}, Llf/i0;->d()I

    move-result v11

    invoke-virtual {v7}, Llf/i0;->e()I

    move-result v12

    invoke-direct {v8, v11, v12}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/CellAndSpan;

    if-eqz v8, :cond_3

    const/4 v11, -0x1

    if-eq v2, v11, :cond_4

    invoke-virtual {v7}, Llf/i0;->getId()I

    move-result v11

    if-ne v11, v2, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v11

    invoke-virtual {v7}, Llf/i0;->d()I

    move-result v12

    if-ne v11, v12, :cond_5

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v11

    invoke-virtual {v7}, Llf/i0;->e()I

    move-result v12

    if-eq v11, v12, :cond_3

    :cond_5
    instance-of v11, v7, Llf/b0;

    if-eqz v11, :cond_6

    move-object v11, v7

    check-cast v11, Llf/b0;

    invoke-static {v11}, Llf/b0;->i(Llf/b0;)Llf/b0;

    move-result-object v11

    goto :goto_2

    :cond_6
    instance-of v11, v7, Llf/d0;

    if-eqz v11, :cond_7

    move-object v11, v7

    check-cast v11, Llf/d0;

    invoke-static {v11}, Llf/d0;->i(Llf/d0;)Llf/d0;

    move-result-object v11

    goto :goto_2

    :cond_7
    instance-of v11, v7, Llf/f0;

    if-eqz v11, :cond_8

    move-object v11, v7

    check-cast v11, Llf/f0;

    invoke-static {v11}, Llf/f0;->i(Llf/f0;)Llf/f0;

    move-result-object v11

    goto :goto_2

    :cond_8
    instance-of v11, v7, Llf/c0;

    if-eqz v11, :cond_9

    move-object v11, v7

    check-cast v11, Llf/c0;

    invoke-static {v11}, Llf/c0;->i(Llf/c0;)Llf/c0;

    move-result-object v11

    goto :goto_2

    :cond_9
    instance-of v11, v7, Llf/e0;

    if-eqz v11, :cond_a

    move-object v11, v7

    check-cast v11, Llf/e0;

    invoke-static {v11}, Llf/e0;->i(Llf/e0;)Llf/e0;

    move-result-object v11

    goto :goto_2

    :cond_a
    instance-of v11, v7, Llf/h0;

    if-eqz v11, :cond_b

    move-object v11, v7

    check-cast v11, Llf/h0;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v12

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v13

    const/16 v14, 0x3e7

    invoke-static {v11, v12, v13, v14}, Llf/h0;->i(Llf/h0;III)Llf/h0;

    move-result-object v11

    goto :goto_2

    :cond_b
    instance-of v11, v7, Llf/g0;

    if-eqz v11, :cond_c

    move-object v11, v7

    check-cast v11, Llf/g0;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v12

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v13

    const/16 v14, 0x3f9

    invoke-static {v11, v12, v13, v14}, Llf/g0;->i(Llf/g0;III)Llf/g0;

    move-result-object v11

    :goto_2
    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v12

    invoke-virtual {v11, v12}, Llf/i0;->g(I)V

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v12

    invoke-virtual {v11, v12}, Llf/i0;->h(I)V

    iput-boolean v10, v11, Llf/i0;->i:Z

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v11}, Llf/i0;->getId()I

    move-result v11

    invoke-virtual {v7}, Llf/i0;->d()I

    move-result v12

    invoke-virtual {v7}, Llf/i0;->e()I

    move-result v7

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v13

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v8

    const-string v14, "reorder, id ="

    const-string v15, "="

    const-string v10, ","

    invoke-static {v14, v11, v15, v12, v10}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "->"

    invoke-static {v11, v7, v12, v13, v10}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v10, 0x1

    goto/16 :goto_1

    :cond_c
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0

    :cond_d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/i0;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_11

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Llf/i0;

    invoke-virtual {v10}, Llf/i0;->getId()I

    move-result v10

    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v11

    if-ne v10, v11, :cond_10

    const/4 v10, 0x1

    goto :goto_4

    :cond_10
    move v10, v9

    :goto_4
    if-eqz v10, :cond_f

    goto :goto_5

    :cond_11
    move-object v7, v8

    :goto_5
    check-cast v7, Llf/i0;

    if-nez v7, :cond_e

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_12
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v11

    invoke-virtual {v10}, Llf/i0;->getId()I

    move-result v10

    if-ne v11, v10, :cond_13

    const/4 v10, 0x1

    goto :goto_6

    :cond_13
    move v10, v9

    :goto_6
    if-eqz v10, :cond_12

    move-object v8, v7

    :cond_14
    check-cast v8, Llf/i0;

    if-eqz v8, :cond_15

    invoke-virtual {v8}, Llf/i0;->d()I

    move-result v6

    invoke-virtual {v3, v6}, Llf/i0;->g(I)V

    invoke-virtual {v8}, Llf/i0;->e()I

    move-result v6

    invoke-virtual {v3, v6}, Llf/i0;->h(I)V

    invoke-virtual {v8}, Llf/i0;->getSpanX()I

    move-result v6

    invoke-virtual {v3, v6}, Llf/i0;->setSpanX(I)V

    invoke-virtual {v8}, Llf/i0;->getSpanY()I

    move-result v6

    invoke-virtual {v3, v6}, Llf/i0;->setSpanY(I)V

    iput-boolean v9, v3, Llf/i0;->i:Z

    :cond_15
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_16
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "size of items to rollback after reorder : "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v4, v5}, Landroidx/databinding/ObservableArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v1}, Lnm/m;->a1(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/AbstractCollection;->removeAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public final E0()V
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->r0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->x0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q0:Landroidx/lifecycle/MutableLiveData;

    new-instance v2, Lmm/f;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v2, v3, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c0:Ljava/util/HashMap;

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v0, v1}, Lnm/u;->s0(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final F(Llf/i0;)V
    .locals 6

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lpf/s0;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lpf/s0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final F0()V
    .locals 12

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k1:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/i0;

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Llf/i0;

    invoke-virtual {v5}, Llf/i0;->getId()I

    move-result v6

    invoke-virtual {v2}, Llf/i0;->getId()I

    move-result v7

    if-ne v6, v7, :cond_3

    invoke-virtual {v5}, Llf/i0;->d()I

    move-result v6

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v7

    if-ne v6, v7, :cond_2

    invoke-virtual {v5}, Llf/i0;->e()I

    move-result v6

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v7

    if-ne v6, v7, :cond_2

    invoke-virtual {v5}, Llf/i0;->c()I

    move-result v5

    invoke-virtual {v2}, Llf/i0;->c()I

    move-result v6

    if-eq v5, v6, :cond_3

    :cond_2
    const/4 v5, 0x1

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    :goto_1
    if-eqz v5, :cond_1

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    check-cast v4, Llf/i0;

    if-eqz v4, :cond_0

    invoke-virtual {v2}, Llf/i0;->getId()I

    move-result v3

    invoke-virtual {v4}, Llf/i0;->d()I

    move-result v5

    invoke-virtual {v4}, Llf/i0;->e()I

    move-result v6

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v7

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v8

    const-string v9, "revertDropItems  "

    const-string v10, " = ("

    const-string v11, ", "

    invoke-static {v9, v3, v10, v5, v11}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ") -> ("

    invoke-static {v3, v6, v5, v7, v11}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v3

    invoke-virtual {v4, v3}, Llf/i0;->g(I)V

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v3

    invoke-virtual {v4, v3}, Llf/i0;->h(I)V

    invoke-virtual {v2}, Llf/i0;->c()I

    move-result v2

    invoke-virtual {v4, v2}, Llf/i0;->f(I)V

    goto/16 :goto_0

    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final G(IILjava/lang/String;IIIILandroid/os/UserHandle;IZ)Llf/h0;
    .locals 13

    move-object v0, p0

    if-eqz p10, :cond_1

    const/4 v1, -0x1

    move/from16 v2, p9

    if-ne v2, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    move/from16 v2, p9

    :goto_0
    const/4 v1, 0x1

    :goto_1
    new-instance v12, Llf/h0;

    if-eqz v1, :cond_2

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v2, Ljf/q;

    invoke-virtual {v2}, Ljf/q;->q()I

    move-result v2

    :cond_2
    move v3, v2

    move-object v2, v12

    move v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p6

    move/from16 v7, p7

    move v8, p1

    move/from16 v9, p4

    move/from16 v10, p5

    move-object/from16 v11, p8

    invoke-direct/range {v2 .. v11}, Llf/h0;-><init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;)V

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v2, v12}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v4, 0x0

    new-instance v5, Lpf/t0;

    const/4 v6, 0x0

    invoke-direct {v5, v1, p0, v12, v6}, Lpf/t0;-><init>(ZLcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/h0;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    move-object p0, v2

    move-object p1, v3

    move-object p2, v4

    move-object/from16 p3, v5

    move/from16 p4, v0

    move-object/from16 p5, v1

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v12
.end method

.method public final G0()V
    .locals 3

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    new-instance v1, Lpf/h2;

    invoke-direct {v1, p0}, Lpf/h2;-><init>(Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->M:Ljava/lang/String;

    invoke-virtual {v2, p0, v0, v1}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->runPendingPackageOperation(Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;Lbn/f;)V

    return-void
.end method

.method public final H(Llf/h0;Ljava/lang/String;)V
    .locals 2

    iget p1, p1, Llf/h0;->n:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "deleteAppWidget-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-virtual {v0, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->deleteAppWidgetId(ILjava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    const/4 p1, 0x1

    const/4 p2, 0x0

    invoke-static {p0, p2, p1, p2}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->clearResizeFrameIfExists$default(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public final H0()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g1:Landroidx/databinding/ObservableInt;

    invoke-virtual {v0}, Landroidx/databinding/ObservableInt;->get()I

    move-result v0

    if-lez v0, :cond_0

    new-instance v0, Lof/b;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lof/b;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j1:Lof/b;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->y0()V

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;->getEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->S()I

    move-result p0

    invoke-direct {v2, v3, p0}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getWorkspaceGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getDisableWidgetResize()Z

    move-result p0

    invoke-direct {v1, v2, p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;-><init>(Landroid/graphics/Point;Z)V

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->updateGridData(Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;)V

    :cond_1
    return-void
.end method

.method public final I(IIILandroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;ZLcom/honeyspace/ui/common/drag/DragType;)V
    .locals 14

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v13, Lpf/u0;

    const/4 v12, 0x0

    move-object v3, v13

    move-object v4, p0

    move v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move-object/from16 v8, p5

    move-object/from16 v9, p4

    move/from16 v10, p6

    move-object/from16 v11, p7

    invoke-direct/range {v3 .. v12}, Lpf/u0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;IIILcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ZLcom/honeyspace/ui/common/drag/DragType;Lkotlin/coroutines/Continuation;)V

    const/4 v3, 0x3

    const/4 v4, 0x0

    move-object p0, v0

    move-object p1, v1

    move-object/from16 p2, v2

    move-object/from16 p3, v13

    move/from16 p4, v3

    move-object/from16 p5, v4

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final I0(Landroid/graphics/Point;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "GetWorkspaceLayoutParameter"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C1:Landroidx/lifecycle/MutableLiveData;

    if-nez p1, :cond_0

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    const-string v3, "workspaceCurrentGrid"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    if-nez p1, :cond_1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Point;

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "save Workspace Grid State "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final J(ILandroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragInfo;Lmm/f;Landroid/graphics/Point;Z)Z
    .locals 20

    move-object/from16 v11, p0

    move-object/from16 v0, p4

    const-string v1, "droppedCell"

    move-object/from16 v12, p2

    invoke-static {v12, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "naiveDroppedCell"

    move-object/from16 v13, p5

    invoke-static {v13, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v14, Lkotlin/jvm/internal/v;

    invoke-direct {v14}, Lkotlin/jvm/internal/v;-><init>()V

    move/from16 v1, p6

    iput-boolean v1, v14, Lkotlin/jvm/internal/v;->e:Z

    iget-object v1, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iput v1, v11, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I1:F

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iput v0, v11, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J1:F

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    new-instance v15, Landroid/graphics/Point;

    const/4 v2, 0x1

    invoke-direct {v15, v2, v2}, Landroid/graphics/Point;-><init>(II)V

    instance-of v2, v0, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v2, :cond_0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v2

    iput v2, v15, Landroid/graphics/Point;->x:I

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v0

    iput v0, v15, Landroid/graphics/Point;->y:I

    goto :goto_0

    :cond_0
    instance-of v2, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v2, :cond_1

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanX()I

    move-result v2

    iput v2, v15, Landroid/graphics/Point;->x:I

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanY()I

    move-result v0

    iput v0, v15, Landroid/graphics/Point;->y:I

    :cond_1
    :goto_0
    iget-object v0, v11, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Landroidx/databinding/ObservableArrayList;->clear()V

    iput-boolean v1, v11, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P:Z

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W0()V

    invoke-virtual/range {p0 .. p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v16

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    new-instance v10, Lkotlin/jvm/internal/v;

    invoke-direct {v10}, Lkotlin/jvm/internal/v;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P()I

    move-result v17

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_2
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/ui/common/drag/DragItem;

    new-instance v8, Ljc/q1;

    const/16 v0, 0xd

    invoke-direct {v8, v0, v9}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    new-instance v7, Lpf/x0;

    move-object v0, v7

    move-object/from16 v1, p0

    move/from16 v2, v16

    move-object/from16 v3, p2

    move-object v4, v15

    move-object/from16 v5, p5

    move-object v6, v10

    move-object v12, v7

    move-object v7, v9

    move-object v13, v8

    move/from16 v8, v17

    invoke-direct/range {v0 .. v8}, Lpf/x0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILandroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;Lkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/drag/DragItem;I)V

    new-instance v8, Lpf/y0;

    move-object v0, v8

    move-object/from16 v1, p3

    move-object v2, v9

    move-object/from16 v3, p0

    move/from16 v4, v16

    move-object/from16 v5, p2

    move-object v6, v15

    move-object/from16 v7, p5

    move-object v9, v8

    move-object v8, v10

    move-object/from16 p4, v15

    move-object v15, v9

    move/from16 v9, v17

    move-object/from16 v19, v10

    move-object v10, v14

    invoke-direct/range {v0 .. v10}, Lpf/y0;-><init>(Lcom/honeyspace/ui/common/drag/DragInfo;Lcom/honeyspace/ui/common/drag/DragItem;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILandroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;Lkotlin/jvm/internal/v;ILkotlin/jvm/internal/v;)V

    iget-object v0, v11, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-static {v0, v13, v12, v15}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L(Landroidx/databinding/ObservableArrayList;Lum/c;Lum/c;Lum/a;)V

    move-object/from16 v12, p2

    move-object/from16 v15, p4

    move-object/from16 v13, p5

    move-object/from16 v10, v19

    goto :goto_2

    :cond_3
    move-object v0, v10

    iget-boolean v1, v0, Lkotlin/jvm/internal/v;->e:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "endReorder "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v1, v0, Lkotlin/jvm/internal/v;->e:Z

    if-nez v1, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->F0()V

    goto :goto_3

    :cond_4
    iget-object v1, v11, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k1:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    iget-boolean v2, v14, Lkotlin/jvm/internal/v;->e:Z

    move-object/from16 v3, p3

    invoke-virtual {v1, v3, v2}, Lpf/k;->b(Lcom/honeyspace/ui/common/drag/DragInfo;Z)V

    :goto_3
    const/4 v1, -0x1

    iput v1, v11, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l1:I

    const/4 v1, 0x0

    iput-object v1, v11, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m1:Llf/i0;

    iget-boolean v0, v0, Lkotlin/jvm/internal/v;->e:Z

    return v0
.end method

.method public final J0(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "GetWorkspaceIconStyle"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public final K(I)Z
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llf/i0;

    invoke-virtual {v0}, Llf/i0;->c()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, p1, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    move v1, v2

    :cond_3
    :goto_1
    return v1
.end method

.method public final K0(Landroid/graphics/Point;)V
    .locals 4

    iget v0, p1, Landroid/graphics/Point;->x:I

    if-eqz v0, :cond_4

    iget v0, p1, Landroid/graphics/Point;->y:I

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, v0, Llf/s;->o:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/b;

    invoke-virtual {v2}, Llf/b;->f()I

    move-result v2

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llf/b;

    invoke-virtual {v0}, Llf/b;->c()I

    move-result v0

    add-int/2addr v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz v2, :cond_2

    iget-object v2, v2, Llf/s;->o:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v2, :cond_2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/b;

    invoke-virtual {v1}, Llf/b;->d()I

    move-result v1

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/b;

    invoke-virtual {v2}, Llf/b;->e()I

    move-result v2

    add-int/2addr v1, v2

    :cond_2
    new-instance v2, Landroid/graphics/Point;

    iget v3, p1, Landroid/graphics/Point;->x:I

    sub-int/2addr v3, v1

    iget p1, p1, Landroid/graphics/Point;->y:I

    sub-int/2addr p1, v0

    invoke-direct {v2, v3, p1}, Landroid/graphics/Point;-><init>(II)V

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "GetWorkspaceLayoutParameter"

    invoke-static {p1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    if-eqz p1, :cond_3

    const-string v0, "workspaceSize"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Save workspace width and height "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    return-void

    :cond_4
    :goto_1
    const-string p1, "View size is invalid"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final L0(Llf/i0;)V
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p0, p1}, Ljava/util/AbstractList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p1, Llf/i0;->l:Z

    invoke-virtual {p0, v0, p1}, Landroidx/databinding/ObservableArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final M()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s0:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final M0()V
    .locals 5

    new-instance v0, Lpf/a;

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v2, Landroid/graphics/Point;

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->y1:Lum/a;

    if-eqz v3, :cond_0

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    invoke-direct {v0, v1, v2, v4, v3}, Lpf/a;-><init>(Ljava/util/ArrayList;Landroid/graphics/Point;Lmf/b;Lum/a;)V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E1:Lpf/a;

    return-void

    :cond_0
    const-string p0, "widgetInfoRetriever"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final N()Lcom/honeyspace/sdk/HoneyState;
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L1:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->M1:Lcom/honeyspace/sdk/HoneyState;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N1:Lcom/honeyspace/sdk/HoneyState;

    :goto_0
    return-object p0
.end method

.method public final N0(I)V
    .locals 7

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lpf/k2;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lpf/k2;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final O()Lcom/honeyspace/ui/common/drag/ClipDataHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "clipDataHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final O0()V
    .locals 6

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lpf/l2;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lpf/l2;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final P()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-boolean v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X1:Z

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-ne v0, v1, :cond_1

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getDefaultCoverHomePage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getDefaultHomePage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getDefaultHomePage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final P0(Lcom/honeyspace/sdk/source/entity/PendingItem;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_SHORTCUT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setIntent(Landroid/content/Intent;)V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s1:Lum/c;

    if-eqz v1, :cond_0

    invoke-interface {v1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    return-void

    :cond_0
    const-string p0, "shortcutConfigurationRunnable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final Q([IIIIIILandroid/graphics/Point;Z)Z
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p7

    const-string v2, "naiveDroppedCell"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ll9/d;

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    invoke-direct {v3, v2}, Ll9/d;-><init>(Lmf/b;)V

    const/4 v2, -0x1

    move/from16 v4, p3

    if-ne v4, v2, :cond_0

    iget v4, v1, Landroid/graphics/Point;->x:I

    :cond_0
    move v5, v4

    move/from16 v4, p4

    if-ne v4, v2, :cond_1

    iget v1, v1, Landroid/graphics/Point;->y:I

    move v6, v1

    goto :goto_0

    :cond_1
    move v6, v4

    :goto_0
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v4, Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    move/from16 v7, p2

    invoke-static {v0, v7, v1, v4}, Ll9/d;->f(Landroidx/databinding/ObservableArrayList;III)Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/GridOccupancy;->getCells()[[Z

    move-result-object v0

    if-eqz p8, :cond_e

    monitor-enter v3

    :try_start_0
    const-string v7, "occupied"

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v16, 0x0

    const/4 v15, 0x1

    if-ltz v5, :cond_3

    if-ge v5, v1, :cond_3

    if-ltz v6, :cond_3

    if-lt v6, v4, :cond_2

    goto :goto_1

    :cond_2
    move/from16 v7, v16

    goto :goto_2

    :cond_3
    :goto_1
    move v7, v15

    :goto_2
    if-eqz v7, :cond_4

    monitor-exit v3

    goto/16 :goto_a

    :cond_4
    :try_start_1
    array-length v7, v0

    if-ne v7, v1, :cond_6

    aget-object v7, v0, v16

    array-length v7, v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v7, v4, :cond_5

    goto :goto_3

    :cond_5
    move/from16 v7, v16

    goto :goto_4

    :cond_6
    :goto_3
    move v7, v15

    :goto_4
    if-eqz v7, :cond_7

    monitor-exit v3

    goto/16 :goto_a

    :cond_7
    mul-int v14, v1, v4

    mul-int/2addr v6, v1

    add-int/2addr v6, v5

    move/from16 v5, p5

    move/from16 v13, p6

    if-gt v5, v15, :cond_9

    if-le v13, v15, :cond_8

    goto :goto_5

    :cond_8
    move/from16 v17, v16

    goto :goto_6

    :cond_9
    :goto_5
    move/from16 v17, v15

    :goto_6
    move v12, v6

    :goto_7
    if-ge v12, v14, :cond_b

    :try_start_2
    rem-int v7, v12, v1

    div-int v8, v12, v1

    move/from16 v9, p5

    move/from16 v10, p6

    move v11, v1

    move/from16 v18, v12

    move v12, v4

    move-object v13, v0

    move/from16 v19, v14

    move/from16 v14, v17

    move/from16 v20, v15

    move-object/from16 v15, p1

    invoke-static/range {v7 .. v15}, Ll9/d;->a(IIIIII[[ZZ[I)Z

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v7, :cond_a

    monitor-exit v3

    goto :goto_9

    :cond_a
    add-int/lit8 v12, v18, 0x1

    move/from16 v13, p6

    move/from16 v14, v19

    move/from16 v15, v20

    goto :goto_7

    :cond_b
    move/from16 v20, v15

    add-int/2addr v6, v2

    :goto_8
    if-ge v2, v6, :cond_d

    :try_start_3
    rem-int v7, v6, v1

    div-int v8, v6, v1

    move/from16 v9, p5

    move/from16 v10, p6

    move v11, v1

    move v12, v4

    move-object v13, v0

    move/from16 v14, v17

    move-object/from16 v15, p1

    invoke-static/range {v7 .. v15}, Ll9/d;->a(IIIIII[[ZZ[I)Z

    move-result v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v7, :cond_c

    monitor-exit v3

    :goto_9
    move/from16 v16, v20

    goto :goto_a

    :cond_c
    add-int/lit8 v6, v6, -0x1

    goto :goto_8

    :cond_d
    monitor-exit v3

    goto :goto_a

    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0

    :cond_e
    move v2, v4

    move-object/from16 v4, p1

    move/from16 v7, p5

    move/from16 v8, p6

    move v9, v1

    move v10, v2

    move-object v11, v0

    invoke-virtual/range {v3 .. v11}, Ll9/d;->c([IIIIIII[[Z)Z

    move-result v16

    :goto_a
    return v16
.end method

.method public final Q0()V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E1:Lpf/a;

    if-nez v0, :cond_0

    const-string v0, "cancelGrid. data is not initialized."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_0
    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->b0()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c0()I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_3

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    if-eqz v2, :cond_1

    iget v2, v2, Landroid/graphics/Point;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v3

    :goto_0
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Point;

    if-eqz v4, :cond_2

    iget v4, v4, Landroid/graphics/Point;->y:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_1

    :cond_2
    move-object v4, v3

    :goto_1
    iget v5, v0, Landroid/graphics/Point;->x:I

    iget v6, v0, Landroid/graphics/Point;->y:I

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "sync to grid, from : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "  to preference grid : "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v2}, Landroidx/databinding/ObservableArrayList;->clear()V

    invoke-virtual {v1, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j1:Lof/b;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lof/b;->invoke()Ljava/lang/Object;

    :cond_4
    iput-object v3, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j1:Lof/b;

    :goto_2
    return-void
.end method

.method public final R()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Point;

    if-eqz v0, :cond_0

    iget p0, v0, Landroid/graphics/Point;->x:I

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->b0()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final R0(ILandroid/graphics/Point;Landroid/graphics/Point;I)V
    .locals 5

    const-string v0, "targetCell"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetSpan"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Llf/i0;

    invoke-virtual {v2}, Llf/i0;->getId()I

    move-result v2

    if-ne v2, p4, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_0

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_5

    iget-object p4, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->b1:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p4}, Landroidx/databinding/ObservableArrayList;->clear()V

    iget v0, p2, Landroid/graphics/Point;->x:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_4

    iget v3, p2, Landroid/graphics/Point;->y:I

    if-eq v3, v2, :cond_4

    invoke-virtual {v1, v0}, Llf/i0;->g(I)V

    iget p2, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, p2}, Llf/i0;->h(I)V

    instance-of p2, v1, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz p2, :cond_3

    iget p2, p3, Landroid/graphics/Point;->x:I

    invoke-virtual {v1, p2}, Llf/i0;->setSpanX(I)V

    iget p2, p3, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, p2}, Llf/i0;->setSpanY(I)V

    :cond_3
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result p1

    invoke-virtual {v1, p1}, Llf/i0;->f(I)V

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result p1

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result p2

    invoke-virtual {v1}, Llf/i0;->getSpanX()I

    move-result p3

    invoke-virtual {v1}, Llf/i0;->getSpanY()I

    move-result v0

    const-string v2, "update item resized "

    const-string v3, ", "

    const-string v4, " "

    invoke-static {v2, p1, v3, p2, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    invoke-virtual {p4, v1}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast p0, Ljf/q;

    invoke-virtual {p0, v1}, Ljf/q;->D(Llf/i0;)V

    :cond_5
    return-void
.end method

.method public final S()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Point;

    if-eqz v0, :cond_0

    iget p0, v0, Landroid/graphics/Point;->y:I

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c0()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final S0(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 3

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x4

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/common/utils/SparseArrayExtension;->INSTANCE:Lcom/honeyspace/common/utils/SparseArrayExtension;

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v2, Ljf/q;

    invoke-virtual {v2}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/common/utils/SparseArrayExtension;->getValueArray(Landroid/util/SparseIntArray;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_1

    const/4 v1, 0x0

    :cond_1
    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "state? "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", updateDeletePageVisibility, "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final T()Landroidx/databinding/ObservableArrayList;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    return-object p0
.end method

.method public final T0(ZFZ)V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->F0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lgi/k;->c(Ljava/lang/Float;F)Z

    move-result v1

    if-eqz v1, :cond_0

    if-nez p1, :cond_1

    :cond_0
    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lgi/k;->c(Ljava/lang/Float;F)Z

    move-result v1

    if-eqz v1, :cond_4

    if-nez p1, :cond_4

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$OpenFolder;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    cmpg-float v1, p2, v2

    if-gez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_3

    return-void

    :cond_3
    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "updateHomeAlpha reverse: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    if-eqz p1, :cond_5

    sget-object v1, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getACCEL_2_INTERPOLATOR()Landroid/view/animation/AccelerateInterpolator;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F

    move-result p2

    goto :goto_1

    :cond_5
    sget-object v1, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getDEACCEL_2_INTERPOLATOR()Landroid/view/animation/DecelerateInterpolator;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result p2

    :goto_1
    if-eqz p1, :cond_6

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    goto :goto_2

    :cond_6
    sub-float v1, v2, p2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :goto_2
    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    if-nez p1, :cond_7

    if-eqz p3, :cond_7

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q0:Landroidx/lifecycle/MutableLiveData;

    new-instance p1, Lmm/f;

    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sub-float/2addr v2, p2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-direct {p1, p3, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_7
    return-void
.end method

.method public final U(I)Ljava/util/ArrayList;
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->c()I

    move-result v3

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v4

    if-ne v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public final U0(Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p2, Lpf/m2;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lpf/m2;

    iget v1, v0, Lpf/m2;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lpf/m2;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lpf/m2;

    invoke-direct {v0, p0, p2}, Lpf/m2;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lpf/m2;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lpf/m2;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lpf/m2;->h:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object p0, v0, Lpf/m2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    iput-object p0, v0, Lpf/m2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object p1, v0, Lpf/m2;->h:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput v3, v0, Lpf/m2;->k:I

    invoke-interface {p2, v2, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz p2, :cond_4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    invoke-virtual {p1, p0, p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->updateIconAndLabel(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/IconAndLabel;)V

    :cond_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final V(Llf/x;Landroid/graphics/Rect;Ljava/util/ArrayList;I)Z
    .locals 8

    const-string v0, "reorderInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intersectingItems"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p1, Llf/x;->c:Landroid/graphics/Point;

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget v2, p1, Llf/x;->d:I

    add-int/2addr v2, v1

    iget v3, p1, Llf/x;->e:I

    add-int/2addr v3, v0

    invoke-virtual {p2, v1, v0, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    const/4 v0, -0x1

    if-ne p4, v0, :cond_0

    iget p4, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l1:I

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Llf/i0;

    invoke-virtual {v4}, Llf/i0;->c()I

    move-result v4

    iget v5, p1, Llf/x;->h:I

    if-ne v4, v5, :cond_2

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Llf/i0;

    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result v2

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v4

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result v5

    invoke-virtual {p1}, Llf/i0;->getSpanX()I

    move-result v6

    add-int/2addr v6, v5

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v5

    invoke-virtual {p1}, Llf/i0;->getSpanY()I

    move-result v7

    add-int/2addr v7, v5

    invoke-direct {v1, v2, v4, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1}, Llf/i0;->getId()I

    move-result v2

    if-eq p4, v2, :cond_4

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result v2

    if-eq v2, v0, :cond_4

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v2

    if-eq v2, v0, :cond_4

    invoke-static {p2, v1}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2, v1}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    goto :goto_2

    :cond_5
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v3

    return p0
.end method

.method public final V0(FZ)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W1:Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->getInterpolatedValue(F)F

    move-result p1

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p2, v0

    sub-float p1, p2, p1

    :goto_0
    int-to-float p2, v0

    iget v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y:F

    sub-float/2addr v0, p2

    mul-float/2addr v0, p1

    add-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->r0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->z0:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {p2, v0}, Lnm/u;->s0(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->x0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->r0()Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, -0x1

    int-to-float p2, p2

    iget v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a0:F

    mul-float/2addr p2, v1

    goto :goto_1

    :cond_1
    iget p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a0:F

    :goto_1
    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p0:I

    int-to-float p2, p2

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {p2, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q0:Landroidx/lifecycle/MutableLiveData;

    new-instance v1, Lmm/f;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c0:Ljava/util/HashMap;

    invoke-static {p2, v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g0(Ljava/util/Map;Lcom/honeyspace/sdk/HomeScreen;F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final W()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final W0()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X0:Landroidx/databinding/ObservableArrayList;

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Llf/i0;

    invoke-virtual {v4}, Llf/i0;->getId()I

    move-result v5

    invoke-virtual {v1}, Llf/i0;->getId()I

    move-result v6

    if-ne v5, v6, :cond_3

    invoke-virtual {v4}, Llf/i0;->d()I

    move-result v5

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v6

    if-ne v5, v6, :cond_2

    invoke-virtual {v4}, Llf/i0;->e()I

    move-result v5

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v6

    if-ne v5, v6, :cond_2

    invoke-virtual {v4}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result v5

    if-eq v4, v5, :cond_3

    :cond_2
    const/4 v4, 0x1

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_1

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    :goto_2
    check-cast v3, Llf/i0;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Llf/i0;->d()I

    move-result v2

    invoke-virtual {v1, v2}, Llf/i0;->g(I)V

    invoke-virtual {v3}, Llf/i0;->e()I

    move-result v2

    invoke-virtual {v1, v2}, Llf/i0;->h(I)V

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v2, :cond_5

    invoke-virtual {v3}, Llf/i0;->getSpanX()I

    move-result v2

    invoke-virtual {v1, v2}, Llf/i0;->setSpanX(I)V

    invoke-virtual {v3}, Llf/i0;->getSpanY()I

    move-result v2

    invoke-virtual {v1, v2}, Llf/i0;->setSpanY(I)V

    :cond_5
    invoke-virtual {v3}, Llf/i0;->c()I

    move-result v2

    invoke-virtual {v1, v2}, Llf/i0;->f(I)V

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v2, Ljf/q;

    invoke-virtual {v2, v1}, Ljf/q;->D(Llf/i0;)V

    goto/16 :goto_0

    :cond_6
    invoke-virtual {v2}, Landroidx/databinding/ObservableArrayList;->clear()V

    return-void
.end method

.method public final X(I)Lcom/honeyspace/ui/common/GridOccupancy;
    .locals 2

    const-string v0, "repository"

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result p1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v0, Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-static {p0, p1, v1, v0}, Ll9/d;->f(Landroidx/databinding/ObservableArrayList;III)Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object p0

    return-object p0
.end method

.method public final X0(FZ)V
    .locals 4

    iget v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v2, v1, v0

    mul-float/2addr v2, p1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    int-to-float v3, v3

    sub-float p1, v3, p1

    :goto_0
    if-eqz p2, :cond_1

    sub-float/2addr v1, v2

    goto :goto_1

    :cond_1
    add-float v1, v0, v2

    :goto_1
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->r0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->z0:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Grid;

    invoke-static {p2, v0}, Lnm/u;->s0(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->x0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->r0()Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 p2, -0x1

    int-to-float p2, p2

    iget v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->b0:F

    mul-float/2addr p2, v1

    goto :goto_2

    :cond_2
    iget p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->b0:F

    :goto_2
    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q0:I

    int-to-float p2, p2

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q0:Landroidx/lifecycle/MutableLiveData;

    new-instance v1, Lmm/f;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c0:Ljava/util/HashMap;

    invoke-static {p2, v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g0(Ljava/util/Map;Lcom/honeyspace/sdk/HomeScreen;F)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P0:Ljava/util/Map;

    invoke-static {p2, v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g0(Ljava/util/Map;Lcom/honeyspace/sdk/HomeScreen;F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final Y(I)I
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X1:Z

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast p0, Ljf/q;

    invoke-virtual {p0, p1, v0}, Ljf/q;->s(IZ)I

    move-result p0

    return p0
.end method

.method public final Y0(FZ)V
    .locals 2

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

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C0:Ljava/util/Map;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Select;

    invoke-static {p2, v0}, Lnm/u;->s0(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c0:Ljava/util/HashMap;

    invoke-static {p2, v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g0(Ljava/util/Map;Lcom/honeyspace/sdk/HomeScreen;F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final Z(I)I
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X1:Z

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast p0, Ljf/q;

    invoke-virtual {p0, p1, v0}, Ljf/q;->t(IZ)I

    move-result p0

    return p0
.end method

.method public final a0()Lcom/honeyspace/ui/common/pagereorder/PageReorder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H1:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "pageReorder"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final b0()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-boolean v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X1:Z

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-ne v0, v1, :cond_1

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellXForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final c0()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-boolean v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X1:Z

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-ne v0, v1, :cond_1

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellYForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final d0(Landroid/util/ArrayMap;Landroid/util/ArrayMap;I)V
    .locals 5

    const-string v0, "map"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->c()I

    move-result v3

    invoke-virtual {p0, p3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v4

    if-ne v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_3
    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llf/i0;

    invoke-virtual {v0}, Llf/i0;->getId()I

    move-result v1

    iget v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l1:I

    if-eq v1, v2, :cond_3

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/CellAndSpan;

    if-eqz v1, :cond_3

    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {v0}, Llf/i0;->d()I

    move-result v3

    invoke-virtual {v0}, Llf/i0;->e()I

    move-result v0

    invoke-direct {v2, v3, v0}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p2, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_4
    return-void
.end method

.method public final e0()Lpf/k;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->saLoggingHelper:Lpf/k;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "saLoggingHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final f0(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->M:Ljava/lang/String;

    return-object p0
.end method

.method public final h0(I)Llf/i0;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Llf/i0;

    invoke-virtual {v1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    if-ne v1, p1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    check-cast v0, Llf/i0;

    return-object v0
.end method

.method public final i0(II)Llf/i0;
    .locals 1

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U(I)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Llf/i0;

    invoke-virtual {v0}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    if-ne v0, p1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    :goto_1
    check-cast p2, Llf/i0;

    return-object p2
.end method

.method public final j0()Landroid/graphics/Point;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz v0, :cond_3

    iget-object v0, v0, Llf/s;->m:Llf/r;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Llf/r;->R()Landroid/graphics/Point;

    move-result-object v0

    if-eqz v0, :cond_3

    iget v1, v0, Landroid/graphics/Point;->x:I

    if-eqz v1, :cond_0

    iget v1, v0, Landroid/graphics/Point;->y:I

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v1, Llf/s;->o:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/b;

    invoke-virtual {v3}, Llf/b;->f()I

    move-result v3

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/b;

    invoke-virtual {v1}, Llf/b;->c()I

    move-result v1

    add-int/2addr v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz p0, :cond_2

    iget-object p0, p0, Llf/s;->o:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/b;

    invoke-virtual {v2}, Llf/b;->d()I

    move-result v2

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Llf/b;

    invoke-virtual {p0}, Llf/b;->e()I

    move-result p0

    add-int/2addr v2, p0

    :cond_2
    new-instance p0, Landroid/graphics/Point;

    iget v3, v0, Landroid/graphics/Point;->x:I

    sub-int/2addr v3, v2

    iget v0, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr v0, v1

    invoke-direct {p0, v3, v0}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public final k0(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;)V
    .locals 12

    const-string v0, "hiddenType"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hideList"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iget-object v7, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Llf/i0;

    invoke-virtual {v10}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v10

    instance-of v11, v10, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v11, :cond_2

    check-cast v10, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v10

    invoke-static {v10, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    goto :goto_1

    :cond_2
    move v10, v5

    :goto_1
    if-eqz v10, :cond_1

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Llf/i0;

    invoke-virtual {v7, v5}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    instance-of v6, v5, Llf/b0;

    if-eqz v6, :cond_4

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v6, "it"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v3

    check-cast v6, Ljf/q;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, Ljf/q;->p(Llf/i0;)I

    move-result v5

    iget-boolean v8, v6, Ljf/q;->G:Z

    xor-int/2addr v8, v4

    iget-object v6, v6, Ljf/q;->x:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    invoke-virtual {v6, v5, p1, v8}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;->handleHidden(ILcom/honeyspace/sdk/database/field/HiddenType;Z)V

    goto :goto_2

    :cond_4
    return-void

    :cond_5
    iget-boolean v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    if-nez v1, :cond_9

    sget-object v1, Lcom/honeyspace/sdk/database/field/HiddenType;->GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-ne p1, v1, :cond_9

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v2

    if-eqz v2, :cond_6

    goto/16 :goto_5

    :cond_6
    const/4 v2, 0x0

    invoke-static {v1, v5, v4, v2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v1, v2, :cond_7

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    :cond_7
    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v1

    iget-object v5, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v5, v1, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    invoke-interface {v5, v1, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v1, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "hiddenItem.componentName.flattenToShortString()"

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v3

    check-cast v5, Ljf/q;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v6, v5, Ljf/q;->G:Z

    xor-int/2addr v6, v4

    iget-object v5, v5, Ljf/q;->x:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    invoke-virtual {v5, v1, v2, p1, v6}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;->handleHiddenByContainer(Ljava/lang/String;Ljava/util/List;Lcom/honeyspace/sdk/database/field/HiddenType;Z)V

    goto :goto_4

    :cond_9
    :goto_5
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T1:Lpf/n;

    invoke-interface {p0, v0}, Lpf/n;->i(Ljava/util/ArrayList;)V

    return-void
.end method

.method public final l0(IZ)I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    invoke-static {v0, p1}, Lt5/f;->r(Lmf/b;I)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    const-string v1, "empty page"

    check-cast v0, Ljf/q;

    invoke-virtual {v0, p1, v1}, Ljf/q;->w(ILjava/lang/String;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->S0(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_1
    const-string p2, "insertEmptyPage, rank = "

    const-string v0, ", id = "

    const-string v2, "}"

    invoke-static {p2, p1, v0, v1, v2}, Landroid/support/v4/media/e;->n(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1
.end method

.method public final m0(Lcom/honeyspace/sdk/source/entity/PendingItem;I)Z
    .locals 0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetFromAddItemActivity()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->r1:Lum/e;

    if-eqz p0, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p0, p1, p2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_0
    const-string p0, "widgetConfigurationRunnable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final n0(Ljava/lang/String;Landroid/os/UserHandle;)Z
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Llf/b0;

    if-eqz v4, :cond_0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/b0;

    iget-object v2, v2, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v3

    :cond_3
    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    sget-object p0, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x6

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;->getAppItems$default(Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;ZILjava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v1, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v3

    :cond_5
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Llf/d0;

    if-eqz v2, :cond_6

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_7
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llf/d0;

    iget-object v0, v0, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconItem;

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v2, :cond_9

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v1

    if-eqz v1, :cond_9

    return v3

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public final o0()Landroidx/lifecycle/MutableLiveData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->d0:Landroidx/lifecycle/MutableLiveData;

    return-object p0
.end method

.method public final onCleared()V
    .locals 2

    invoke-super {p0}, Landroidx/lifecycle/ViewModel;->onCleared()V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i0:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llf/i0;

    instance-of v1, v0, Llf/d0;

    if-eqz v1, :cond_0

    check-cast v0, Llf/d0;

    iget-object v0, v0, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v0

    sget-object v1, Lg1/r;->o:Lg1/r;

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->setRemoveFolder(Lum/e;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final p(Ljava/lang/String;)V
    .locals 4

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Llf/d0;

    if-eqz v3, :cond_1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_3

    return-void

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T:Lum/c;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final p0()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "IsNewDex"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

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

.method public final q(Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lpf/o;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lpf/o;

    iget v3, v2, Lpf/o;->l:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lpf/o;->l:I

    goto :goto_0

    :cond_0
    new-instance v2, Lpf/o;

    invoke-direct {v2, v0, v1}, Lpf/o;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lpf/o;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Lpf/o;->l:I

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

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Lpf/o;->i:Ljava/util/Iterator;

    iget-object v4, v2, Lpf/o;->h:Llf/i0;

    iget-object v10, v2, Lpf/o;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_3
    iget-object v0, v2, Lpf/o;->i:Ljava/util/Iterator;

    iget-object v4, v2, Lpf/o;->h:Llf/i0;

    iget-object v10, v2, Lpf/o;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getFolderId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getItems()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v15, v9

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v10, -0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0xc

    const/16 v17, 0x0

    iput-object v0, v2, Lpf/o;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v1, v2, Lpf/o;->h:Llf/i0;

    iput-object v4, v2, Lpf/o;->i:Ljava/util/Iterator;

    iput v6, v2, Lpf/o;->l:I

    move-object v14, v2

    move-object v6, v15

    move/from16 v15, v16

    move-object/from16 v16, v17

    invoke-static/range {v9 .. v16}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_5

    return-object v3

    :cond_5
    move-object v10, v0

    move-object v0, v4

    move-object v4, v1

    move-object v1, v9

    move-object v9, v6

    :goto_2
    move-object v12, v1

    check-cast v12, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v4}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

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

    iput-object v10, v2, Lpf/o;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v4, v2, Lpf/o;->h:Llf/i0;

    iput-object v0, v2, Lpf/o;->i:Ljava/util/Iterator;

    iput v7, v2, Lpf/o;->l:I

    invoke-interface {v1, v6, v2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_6

    return-object v3

    :cond_6
    :goto_3
    move-object v1, v4

    move-object v15, v9

    move-object v4, v0

    move-object v0, v10

    const/4 v6, 0x1

    goto :goto_1

    :cond_7
    move-object v6, v15

    invoke-virtual {v1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getNotifyItemChanged()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, v2, Lpf/o;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v1, v2, Lpf/o;->h:Llf/i0;

    iput-object v1, v2, Lpf/o;->i:Ljava/util/Iterator;

    iput v8, v2, Lpf/o;->l:I

    invoke-interface {v0, v5, v2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_8

    return-object v3

    :cond_8
    :goto_4
    return-object v5
.end method

.method public final q0(Llf/i0;)Z
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->V1:Ljava/util/HashMap;

    invoke-virtual {p1}, Llf/i0;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Llf/i0;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->S()I

    move-result v4

    invoke-direct {v2, v3, v4}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {p1}, Llf/i0;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/GridOccupancy;

    if-eqz v1, :cond_5

    instance-of v0, p1, Llf/h0;

    if-nez v0, :cond_1

    instance-of v0, p1, Llf/g0;

    if-eqz v0, :cond_2

    :cond_1
    invoke-virtual {p1}, Llf/i0;->d()I

    move-result v0

    invoke-virtual {p1}, Llf/i0;->getSpanX()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R()I

    move-result v0

    if-gt v2, v0, :cond_4

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v0

    invoke-virtual {p1}, Llf/i0;->getSpanY()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->S()I

    move-result v0

    if-le v2, v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Llf/i0;->d()I

    move-result v0

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v2

    invoke-virtual {p1}, Llf/i0;->getSpanX()I

    move-result v3

    invoke-virtual {p1}, Llf/i0;->getSpanY()I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/honeyspace/ui/common/GridOccupancy;->isOccupied(IIII)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "duplicate position item - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    const/4 p0, -0x1

    invoke-virtual {p1, p0}, Llf/i0;->f(I)V

    const/4 p0, 0x1

    return p0

    :cond_3
    invoke-virtual {p1}, Llf/i0;->d()I

    move-result v2

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v3

    invoke-virtual {p1}, Llf/i0;->getSpanX()I

    move-result v4

    invoke-virtual {p1}, Llf/i0;->getSpanY()I

    move-result v5

    const/4 v6, 0x1

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    goto :goto_1

    :cond_4
    :goto_0
    invoke-virtual {p1}, Llf/i0;->d()I

    move-result v2

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v3

    invoke-virtual {p1}, Llf/i0;->getSpanX()I

    move-result v4

    invoke-virtual {p1}, Llf/i0;->getSpanY()I

    move-result v5

    const/4 v6, 0x1

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    :cond_5
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method public final r(Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p2

    instance-of v1, v0, Lpf/p;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lpf/p;

    iget v2, v1, Lpf/p;->p:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lpf/p;->p:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lpf/p;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lpf/p;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v1, Lpf/p;->n:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v1, Lpf/p;->p:I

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
    iget-object v2, v1, Lpf/p;->i:Lkotlin/jvm/internal/v;

    iget-object v4, v1, Lpf/p;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_11

    :cond_3
    iget-object v2, v1, Lpf/p;->l:Ljava/util/Iterator;

    iget-object v4, v1, Lpf/p;->k:Llf/i0;

    iget-object v13, v1, Lpf/p;->j:Ljava/util/Iterator;

    iget-object v14, v1, Lpf/p;->i:Lkotlin/jvm/internal/v;

    iget-object v15, v1, Lpf/p;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iget-object v8, v1, Lpf/p;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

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
    iget-object v2, v1, Lpf/p;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v4, v1, Lpf/p;->l:Ljava/util/Iterator;

    iget-object v8, v1, Lpf/p;->k:Llf/i0;

    iget-object v13, v1, Lpf/p;->j:Ljava/util/Iterator;

    iget-object v14, v1, Lpf/p;->i:Lkotlin/jvm/internal/v;

    iget-object v15, v1, Lpf/p;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iget-object v7, v1, Lpf/p;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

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
    iget-object v2, v1, Lpf/p;->j:Ljava/util/Iterator;

    iget-object v4, v1, Lpf/p;->i:Lkotlin/jvm/internal/v;

    iget-object v7, v1, Lpf/p;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iget-object v8, v1, Lpf/p;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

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

    iget-object v13, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_c

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Llf/i0;

    instance-of v6, v15, Llf/b0;

    if-eqz v6, :cond_7

    check-cast v15, Llf/b0;

    iget-object v6, v15, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v6

    invoke-virtual {v6, v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equals(Ljava/lang/Object;)Z

    move-result v6

    goto :goto_4

    :cond_7
    instance-of v6, v15, Llf/d0;

    if-eqz v6, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getFolderItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v6

    invoke-virtual {v15}, Llf/i0;->getId()I

    move-result v10

    if-ne v6, v10, :cond_8

    goto :goto_3

    :cond_8
    check-cast v15, Llf/d0;

    iget-object v6, v15, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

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
    check-cast v14, Llf/i0;

    if-eqz v14, :cond_19

    instance-of v6, v14, Llf/b0;

    if-eqz v6, :cond_e

    iget-object v6, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v6, v14}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->getFolderItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getAddItemToLastRank()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v6

    new-instance v8, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    check-cast v14, Llf/b0;

    iget-object v10, v14, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/16 v22, 0xc

    const/16 v23, 0x0

    move-object/from16 v16, v8

    move-object/from16 v17, v10

    invoke-direct/range {v16 .. v23}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZILkotlin/jvm/internal/f;)V

    iput-object v2, v1, Lpf/p;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v0, v1, Lpf/p;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iput-object v3, v1, Lpf/p;->i:Lkotlin/jvm/internal/v;

    iput-object v4, v1, Lpf/p;->j:Ljava/util/Iterator;

    iput-object v11, v1, Lpf/p;->k:Llf/i0;

    iput-object v11, v1, Lpf/p;->l:Ljava/util/Iterator;

    iput v12, v1, Lpf/p;->p:I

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
    instance-of v6, v14, Llf/d0;

    if-eqz v6, :cond_19

    move-object v6, v14

    check-cast v6, Llf/d0;

    iget-object v6, v6, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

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

    check-cast v10, Llf/d0;

    iget-object v13, v10, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->size()I

    move-result v13

    if-gt v13, v9, :cond_16

    iget-object v10, v10, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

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

    invoke-static {v2, v13, v15, v9, v10}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    goto :goto_d

    :cond_16
    const/4 v9, 0x0

    :goto_d
    invoke-static {v2}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    new-instance v10, Lpf/q;

    invoke-direct {v10, v14, v8, v11}, Lpf/q;-><init>(Llf/i0;Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)V

    const/16 v21, 0x3

    const/16 v22, 0x0

    move-object/from16 v20, v10

    invoke-static/range {v17 .. v22}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v10

    iput-object v2, v1, Lpf/p;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v0, v1, Lpf/p;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iput-object v3, v1, Lpf/p;->i:Lkotlin/jvm/internal/v;

    iput-object v4, v1, Lpf/p;->j:Ljava/util/Iterator;

    iput-object v14, v1, Lpf/p;->k:Llf/i0;

    iput-object v6, v1, Lpf/p;->l:Ljava/util/Iterator;

    iput-object v8, v1, Lpf/p;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v13, 0x2

    iput v13, v1, Lpf/p;->p:I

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

    iput-object v8, v1, Lpf/p;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v15, v1, Lpf/p;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iput-object v14, v1, Lpf/p;->i:Lkotlin/jvm/internal/v;

    iput-object v0, v1, Lpf/p;->j:Ljava/util/Iterator;

    iput-object v4, v1, Lpf/p;->k:Llf/i0;

    iput-object v2, v1, Lpf/p;->l:Ljava/util/Iterator;

    iput-object v11, v1, Lpf/p;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v10, 0x3

    iput v10, v1, Lpf/p;->p:I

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

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v4

    if-eqz v4, :cond_1c

    invoke-virtual {v4}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    const-string v6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v4, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getNotifyItemChanged()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    iput-object v2, v1, Lpf/p;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v0, v1, Lpf/p;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iput-object v3, v1, Lpf/p;->i:Lkotlin/jvm/internal/v;

    iput-object v11, v1, Lpf/p;->j:Ljava/util/Iterator;

    iput-object v11, v1, Lpf/p;->k:Llf/i0;

    iput-object v11, v1, Lpf/p;->l:Ljava/util/Iterator;

    const/4 v2, 0x4

    iput v2, v1, Lpf/p;->p:I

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

    iput-object v11, v1, Lpf/p;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v11, v1, Lpf/p;->h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iput-object v11, v1, Lpf/p;->i:Lkotlin/jvm/internal/v;

    iput-object v11, v1, Lpf/p;->j:Ljava/util/Iterator;

    iput-object v11, v1, Lpf/p;->k:Llf/i0;

    iput-object v11, v1, Lpf/p;->l:Ljava/util/Iterator;

    const/4 v3, 0x5

    iput v3, v1, Lpf/p;->p:I

    invoke-interface {v0, v7, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_1d

    return-object v2

    :cond_1d
    move-object v5, v7

    :goto_13
    return-object v5
.end method

.method public final r0()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    invoke-static {p0}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final s(II)V
    .locals 11

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lpf/r;

    const/4 v6, 0x0

    move-object v1, v9

    move-object v2, p0

    move v3, p1

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lpf/r;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/database/entity/ItemData;ILkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 v10, 0x0

    move-object v5, v0

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move v9, p0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final s0(Landroid/content/Context;)Z
    .locals 2

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "content://com.sec.android.easyMover.BnRProvider/Restoring"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Check SmartSwitch restore provider whether it\'s in progress : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string p0, "TRUE"

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final t(Lcom/honeyspace/sdk/source/entity/PendingItem;ILandroid/content/Intent;)V
    .locals 34

    move-object/from16 v7, p0

    move-object/from16 v1, p1

    move-object/from16 v0, p3

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v2, "android.content.pm.extra.PIN_ITEM_REQUEST"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    instance-of v6, v2, Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v6, :cond_0

    check-cast v2, Landroid/content/pm/LauncherApps$PinItemRequest;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v9, "intent.toUri(0)"

    iget-object v10, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    iget-object v11, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v12

    if-nez v12, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {v12}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v13

    sget-object v14, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    invoke-virtual {v14, v12}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getIntent(Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;

    move-result-object v14

    invoke-virtual {v12}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v15

    move-object/from16 v30, v15

    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    const-class v5, Landroid/content/pm/LauncherApps;

    invoke-virtual {v11, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/LauncherApps;

    sget-object v16, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result v6

    invoke-virtual {v5, v12, v6}, Landroid/content/pm/LauncherApps;->getShortcutIconDrawable(Landroid/content/pm/ShortcutInfo;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    const/16 v6, 0x10

    invoke-virtual {v8, v5, v6}, Landroid/content/pm/PackageManager;->semGetDrawableForIconTray(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    const-string v6, "context.packageManager.s\u2026QUIRCLE\n                )"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v6

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v8

    const/16 v24, 0x0

    const/16 v26, 0x0

    move-object/from16 v16, v15

    const/4 v15, 0x4

    invoke-static {v5, v6, v8, v15}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-direct {v4, v3, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iget-object v3, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-interface {v3, v12}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->addShortcutInfo(Landroid/content/pm/ShortcutInfo;)V

    invoke-virtual {v2}, Landroid/content/pm/LauncherApps$PinItemRequest;->accept()Z

    new-instance v2, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-object/from16 v3, v16

    move-object v15, v2

    move-object v5, v10

    check-cast v5, Ljf/q;

    invoke-virtual {v5}, Ljf/q;->q()I

    move-result v16

    new-instance v5, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v17, v5

    invoke-direct {v5, v4}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v18, v4

    invoke-direct {v4, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/4 v4, 0x0

    invoke-virtual {v14, v4}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v29, v5

    invoke-static {v5, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "userHandle"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12}, Landroid/content/pm/ShortcutInfo;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v31

    const/16 v32, 0x1ff8

    const/16 v33, 0x0

    invoke-direct/range {v15 .. v33}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILkotlin/jvm/internal/f;)V

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v2, 0x0

    :goto_2
    if-nez v2, :cond_10

    const-string v2, "android.intent.extra.shortcut.INTENT"

    const-class v3, Landroid/content/Intent;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Intent;

    const-string v3, "android.intent.extra.shortcut.NAME"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v2, :cond_f

    if-eqz v3, :cond_f

    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v4

    if-nez v4, :cond_3

    goto/16 :goto_5

    :cond_3
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v5, Landroid/content/pm/ActivityInfo;->permission:Ljava/lang/String;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v8, "android.intent.action.CHOOSER"

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v12

    invoke-static {v8, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const-string v4, "Can\'t add legacy shortcut: chooser shortcut is not valid"

    invoke-static {v7, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_4
    iget-object v8, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean v8, v8, Landroid/content/pm/ActivityInfo;->exported:Z

    if-nez v8, :cond_5

    const-string v4, "Can\'t add legacy shortcut: exported is false"

    invoke-static {v7, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_5
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_6

    const-string v4, "Can\'t add legacy shortcut: packageName is empty"

    invoke-static {v7, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_6
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    invoke-virtual {v8, v6, v5}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_8

    const-string v4, "Can\'t add legacy shortcut: permission is not granted"

    invoke-static {v7, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_8
    invoke-static {v6}, Landroid/app/AppOpsManager;->permissionToOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    :goto_3
    const/4 v4, 0x1

    goto :goto_6

    :cond_9
    :try_start_0
    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-virtual {v5, v4, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v5, 0x17

    if-lt v4, v5, :cond_a

    const/4 v4, 0x1

    goto :goto_4

    :cond_a
    const/4 v4, 0x0

    :goto_4
    if-nez v4, :cond_b

    const-string v5, "Can\'t add legacy shortcut: targetSdkVersion is low"

    invoke-static {v7, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    const-string v4, "Can\'t add legacy shortcut: name not found"

    invoke-static {v7, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_5
    const/4 v4, 0x0

    :cond_b
    :goto_6
    if-nez v4, :cond_c

    goto/16 :goto_8

    :cond_c
    const-string v4, "android.intent.extra.shortcut.ICON"

    const-class v5, Landroid/graphics/Bitmap;

    invoke-virtual {v0, v4, v5}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_e

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getActivityInfo()Landroid/content/pm/LauncherActivityInfo;

    move-result-object v0

    if-eqz v0, :cond_d

    sget-object v4, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {v4}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/content/pm/LauncherActivityInfo;->semGetBadgedIconForIconTray(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v4}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v5

    invoke-virtual {v4}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v4

    const/4 v6, 0x4

    invoke-static {v0, v5, v4, v6}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_7

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_7
    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-direct {v4, v5, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    new-instance v0, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-object v11, v0

    check-cast v10, Ljf/q;

    invoke-virtual {v10}, Ljf/q;->q()I

    move-result v12

    new-instance v5, Landroidx/lifecycle/MutableLiveData;

    move-object v13, v5

    invoke-direct {v5, v4}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    move-object v14, v4

    invoke-direct {v4, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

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

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v25, v2

    invoke-static {v2, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getUser()Landroid/os/UserHandle;

    move-result-object v26

    const/16 v27, 0x0

    const v28, 0x9ff8

    const/16 v29, 0x0

    invoke-direct/range {v11 .. v29}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILkotlin/jvm/internal/f;)V

    goto :goto_9

    :cond_f
    :goto_8
    const/4 v3, 0x0

    const/4 v0, 0x0

    :goto_9
    move-object v6, v0

    goto :goto_a

    :cond_10
    const/4 v3, 0x0

    move-object v6, v2

    :goto_a
    if-eqz v6, :cond_1a

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getFolderTargetView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_12

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t1:Lum/e;

    if-eqz v0, :cond_11

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getFolderTargetView()Landroid/view/View;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getFolderTargetView()Landroid/view/View;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1c

    const/4 v11, 0x0

    move-object v4, v12

    invoke-direct/range {v4 .. v11}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, v2, v3}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_e

    :cond_11
    const-string v0, "shortcutFolderDropRunnable"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_12
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellX()I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_13

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellY()I

    move-result v0

    if-eq v0, v2, :cond_13

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getPageId()I

    move-result v0

    if-eq v0, v2, :cond_13

    const/4 v4, 0x1

    goto :goto_b

    :cond_13
    move v4, v3

    :goto_b
    if-eqz v4, :cond_14

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getPageId()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellX()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellY()I

    move-result v4

    const/4 v5, 0x0

    const/16 v8, 0x30

    move-object/from16 v0, p0

    move-object v1, v6

    move v6, v8

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZI)Llf/i0;

    goto/16 :goto_e

    :cond_14
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v8, 0x7c

    move-object/from16 v0, p0

    move/from16 v2, p2

    move v7, v8

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;IZZLum/f;Ljava/lang/String;I)Llf/i0;

    goto/16 :goto_e

    :cond_15
    const/4 v3, 0x0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellX()I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_16

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellY()I

    move-result v0

    if-eq v0, v2, :cond_16

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getPageId()I

    move-result v0

    if-eq v0, v2, :cond_16

    const/4 v4, 0x1

    goto :goto_c

    :cond_16
    move v4, v3

    :goto_c
    const-string v8, "widgetResizableFrameLambda"

    if-eqz v4, :cond_19

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getPageId()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellX()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellY()I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0x30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZI)Llf/i0;

    move-result-object v0

    instance-of v1, v0, Llf/h0;

    if-eqz v1, :cond_17

    check-cast v0, Llf/h0;

    goto :goto_d

    :cond_17
    const/4 v0, 0x0

    :goto_d
    if-eqz v0, :cond_1a

    iget-object v1, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w1:Lum/f;

    if-eqz v1, :cond_18

    invoke-virtual {v0}, Llf/h0;->c()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0}, Llf/h0;->getAppWidgetId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-wide/16 v3, 0x1f4

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v1, v2, v0, v3}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    :cond_18
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_19
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object v5, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w1:Lum/f;

    if-eqz v5, :cond_1b

    const/4 v6, 0x0

    const/16 v8, 0x5c

    move-object/from16 v0, p0

    move-object v1, v2

    move/from16 v2, p2

    move v7, v8

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;IZZLum/f;Ljava/lang/String;I)Llf/i0;

    :cond_1a
    :goto_e
    return-void

    :cond_1b
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final t0(Landroid/graphics/Rect;II)Z
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Llf/i0;

    invoke-virtual {v5}, Llf/i0;->c()I

    move-result v5

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v6

    if-ne v5, v6, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llf/i0;

    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {v0}, Llf/i0;->d()I

    move-result v2

    invoke-virtual {v0}, Llf/i0;->e()I

    move-result v5

    invoke-virtual {v0}, Llf/i0;->d()I

    move-result v6

    invoke-virtual {v0}, Llf/i0;->getSpanX()I

    move-result v7

    add-int/2addr v7, v6

    invoke-virtual {v0}, Llf/i0;->e()I

    move-result v6

    invoke-virtual {v0}, Llf/i0;->getSpanY()I

    move-result v8

    add-int/2addr v8, v6

    invoke-direct {v1, v2, v5, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v2, -0x1

    if-ne p3, v2, :cond_4

    iget v5, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l1:I

    goto :goto_2

    :cond_4
    move v5, p3

    :goto_2
    invoke-virtual {v0}, Llf/i0;->getId()I

    move-result v6

    if-eq v5, v6, :cond_3

    invoke-virtual {v0}, Llf/i0;->d()I

    move-result v5

    if-eq v5, v2, :cond_3

    invoke-virtual {v0}, Llf/i0;->e()I

    move-result v0

    if-eq v0, v2, :cond_3

    invoke-static {p1, v1}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_3

    return v3

    :cond_5
    return v4
.end method

.method public final u(Llf/i0;)V
    .locals 19

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget-object v9, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Llf/i0;->getId()I

    move-result v4

    if-ne v3, v4, :cond_1

    move v3, v2

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_0

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_3

    return-void

    :cond_3
    invoke-virtual/range {p1 .. p1}, Llf/i0;->c()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5

    invoke-virtual/range {p1 .. p1}, Llf/i0;->d()I

    move-result v0

    if-eq v0, v1, :cond_5

    invoke-virtual/range {p1 .. p1}, Llf/i0;->e()I

    move-result v0

    if-ne v0, v1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    goto :goto_3

    :cond_5
    :goto_2
    move v0, v2

    :goto_3
    if-eqz v0, :cond_b

    new-instance v6, Landroid/util/SparseIntArray;

    invoke-direct {v6}, Landroid/util/SparseIntArray;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P()I

    move-result v5

    new-instance v11, Ll9/d;

    iget-object v4, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    invoke-direct {v11, v4}, Ll9/d;-><init>(Lmf/b;)V

    iget-object v12, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual/range {p1 .. p1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v14

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v3, Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v0, Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget-boolean v13, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    if-eqz v13, :cond_6

    iget-object v13, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v13}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isFirstLoading()Z

    move-result v13

    if-eqz v13, :cond_6

    move/from16 v18, v2

    goto :goto_4

    :cond_6
    const/16 v18, 0x0

    :goto_4
    move-object v13, v6

    move v15, v5

    move/from16 v16, v3

    move/from16 v17, v0

    invoke-virtual/range {v11 .. v18}, Ll9/d;->e(Landroidx/databinding/ObservableArrayList;Landroid/util/SparseIntArray;Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZ)[I

    move-result-object v11

    aget v0, v11, v2

    if-eq v0, v1, :cond_9

    const/4 v0, 0x2

    aget v0, v11, v0

    if-ne v0, v1, :cond_7

    goto/16 :goto_6

    :cond_7
    invoke-virtual {v6}, Landroid/util/SparseIntArray;->size()I

    move-result v12

    const/4 v13, 0x0

    :goto_5
    if-ge v13, v12, :cond_8

    invoke-virtual {v6, v13}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v0

    invoke-virtual {v6, v13}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    iget-object v2, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v2, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const-string v14, "add new page rank="

    const-string v15, ", id="

    const-string v10, " by addRemainPage, item="

    invoke-static {v14, v0, v15, v1, v10}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", defaultPageRank="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v14, 0x0

    const/16 v15, 0x8

    const/16 v17, 0x0

    move-object/from16 v0, p0

    move-object v1, v2

    move-object v2, v3

    move-object v3, v10

    move-object v10, v4

    move-object v4, v14

    move v14, v5

    move v5, v15

    move-object v15, v6

    move-object/from16 v6, v17

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    add-int/lit8 v13, v13, 0x1

    move-object v4, v10

    move v5, v14

    move-object v6, v15

    goto :goto_5

    :cond_8
    move-object v10, v4

    const/4 v0, 0x0

    aget v0, v11, v0

    const/4 v1, 0x1

    aget v1, v11, v1

    const/4 v2, 0x2

    aget v2, v11, v2

    invoke-virtual {v8, v0}, Llf/i0;->f(I)V

    invoke-virtual {v8, v1}, Llf/i0;->g(I)V

    invoke-virtual {v8, v2}, Llf/i0;->h(I)V

    move-object v4, v10

    check-cast v4, Ljf/q;

    invoke-virtual {v4, v8}, Ljf/q;->D(Llf/i0;)V

    goto :goto_7

    :cond_9
    :goto_6
    move-object v10, v4

    instance-of v0, v8, Llf/h0;

    if-eqz v0, :cond_a

    move-object v0, v8

    check-cast v0, Llf/h0;

    const-string v1, "addRemainItem invalid position"

    invoke-virtual {v7, v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->H(Llf/h0;Ljava/lang/String;)V

    :cond_a
    const-string v0, "package removed"

    move-object v4, v10

    check-cast v4, Ljf/q;

    invoke-virtual {v4, v8, v0}, Ljf/q;->i(Llf/i0;Ljava/lang/String;)V

    return-void

    :cond_b
    :goto_7
    invoke-virtual {v9, v8}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final u0()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lpf/b2;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lpf/b2;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final v0(Lcom/honeyspace/sdk/ActivityResultInfo;I)V
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getRequestCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getResultCode()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Activity result received  requestCode : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", resultCode : "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getRequestCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getResultCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-eq v1, v3, :cond_c

    const/4 p1, 0x5

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    if-eq v1, p1, :cond_7

    const/16 p1, 0xf

    if-eq v1, p1, :cond_1

    goto/16 :goto_0

    :cond_1
    if-eq v2, v4, :cond_4

    if-eqz v2, :cond_2

    goto/16 :goto_0

    :cond_2
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result p1

    const-string p2, "CREATE_STACKED_WIDGET_CANCELED"

    invoke-virtual {v3, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->deleteAppWidgetId(ILjava/lang/String;)V

    :cond_3
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p1:Llf/i0;

    goto/16 :goto_0

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz p1, :cond_6

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p1:Llf/i0;

    if-eqz p2, :cond_6

    instance-of v1, p2, Llf/g0;

    if-nez v1, :cond_5

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->F(Llf/i0;)V

    :cond_5
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lpf/x;

    invoke-direct {v5, p1, p0, p2, v0}, Lpf/x;-><init>(Lcom/honeyspace/sdk/source/entity/PendingItem;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_6
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p1:Llf/i0;

    goto :goto_0

    :cond_7
    if-eq v2, v4, :cond_a

    if-eqz v2, :cond_8

    goto :goto_0

    :cond_8
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result p1

    const-string p2, "CREATE_APPWIDGET_CANCELED"

    invoke-virtual {v3, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->deleteAppWidgetId(ILjava/lang/String;)V

    :cond_9
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    goto :goto_0

    :cond_a
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz p1, :cond_b

    sget-object v1, Lcom/honeyspace/sdk/source/entity/PendingItem;->Companion:Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;

    invoke-virtual {v1, p1}, Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;->copy(Lcom/honeyspace/sdk/source/entity/PendingItem;)Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-result-object p1

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0, p1, p2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t(Lcom/honeyspace/sdk/source/entity/PendingItem;ILandroid/content/Intent;)V

    :cond_b
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    goto :goto_0

    :cond_c
    invoke-virtual {p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getResultCode()I

    move-result v1

    if-eq v1, v4, :cond_e

    if-eqz v1, :cond_d

    goto :goto_0

    :cond_d
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    goto :goto_0

    :cond_e
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v1, :cond_f

    sget-object v2, Lcom/honeyspace/sdk/source/entity/PendingItem;->Companion:Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;

    invoke-virtual {v2, v1}, Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;->copy(Lcom/honeyspace/sdk/source/entity/PendingItem;)Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getData()Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0, v1, p2, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t(Lcom/honeyspace/sdk/source/entity/PendingItem;ILandroid/content/Intent;)V

    :cond_f
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    :goto_0
    return-void
.end method

.method public final w0()Lkotlinx/coroutines/Job;
    .locals 6

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lpf/c2;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lpf/c2;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public final x(Llf/i0;Ljava/util/ArrayList;)V
    .locals 3

    instance-of v0, p1, Llf/h0;

    const/4 v1, 0x0

    const-string v2, "/"

    if-eqz v0, :cond_0

    check-cast p1, Llf/h0;

    iget-object p0, p1, Llf/h0;->o:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    instance-of v0, p1, Llf/g0;

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v1:Lum/c;

    if-eqz p0, :cond_1

    check-cast p1, Llf/g0;

    iget p1, p1, Llf/g0;->m:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const-string p0, "stackedWidgetChildRetriever"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    :goto_1
    return-void
.end method

.method public final x0(I)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->V1:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loadItems[Start] count=  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l0:Landroidx/lifecycle/MutableLiveData;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X1:Z

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->clearJobs()V

    :cond_0
    return-void
.end method

.method public final y(Landroid/content/ComponentName;Landroid/os/UserHandle;)I
    .locals 4

    const-string v0, "componentName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->allocateAppWidgetId()I

    move-result v1

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    invoke-static {v3}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    invoke-virtual {v3, v1, p2, p1, v2}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/os/UserHandle;Landroid/content/ComponentName;Landroid/os/Bundle;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const-string p2, "bindAppWidget"

    invoke-virtual {v0, v1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->deleteAppWidgetId(ILjava/lang/String;)V

    const/4 p2, 0x0

    :goto_0
    if-nez p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unable to bind app widget id : "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", component : "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0

    :cond_1
    return v1
.end method

.method public final y0()V
    .locals 3

    const-string v0, "save changes to Repository"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v2, Ljf/q;

    invoke-virtual {v2, v1}, Ljf/q;->D(Llf/i0;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final z(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v0, :cond_2

    const-string v1, "cancel config activity due to "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p1:Llf/i0;

    if-eqz p1, :cond_1

    const/16 p1, 0xf

    goto :goto_0

    :cond_1
    const/4 p1, 0x5

    :goto_0
    new-instance v0, Lcom/honeyspace/sdk/ActivityResultInfo;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p1, v1, v2}, Lcom/honeyspace/sdk/ActivityResultInfo;-><init>(IILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v0(Lcom/honeyspace/sdk/ActivityResultInfo;I)V

    :cond_2
    return-void
.end method

.method public final z0()V
    .locals 4

    iget v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l1:I

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v1, v0}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m1:Llf/i0;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k1:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v1, v3}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method
