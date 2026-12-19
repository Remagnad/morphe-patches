.class public final Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public A:Z

.field public B:Lkotlinx/coroutines/Job;

.field public C:Z

.field public D:I

.field public E:Z

.field public final F:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final G:Lkotlinx/coroutines/flow/StateFlow;

.field public final H:Landroid/os/PowerManager;

.field public final I:Lpb/l;

.field public final e:Landroid/content/Context;

.field public final h:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final i:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final j:Lcom/honeyspace/sdk/HoneySharedData;

.field public final k:Lmb/a;

.field public final l:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final m:Lcom/honeyspace/sdk/HoneyActionController;

.field public final n:Lcom/honeyspace/ui/common/model/PackageEventOperator;

.field public final o:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final p:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

.field public final q:Ljava/lang/String;

.field public final r:Landroidx/lifecycle/MutableLiveData;

.field public final s:Landroidx/lifecycle/MutableLiveData;

.field public final t:Landroidx/lifecycle/MutableLiveData;

.field public taskbarRecentTips:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final u:Landroidx/lifecycle/MutableLiveData;

.field public final v:Ljava/util/ArrayList;

.field public final w:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public x:I

.field public final y:Landroidx/lifecycle/MutableLiveData;

.field public final z:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lmb/a;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/sdk/source/RecentTaskDataSource;)V
    .locals 31
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lmb/a;",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            "Lcom/honeyspace/sdk/HoneyActionController;",
            "Lcom/honeyspace/ui/common/model/PackageEventOperator<",
            "Llb/a;",
            ">;",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            "Lcom/honeyspace/common/ui/taskbar/TaskbarController;",
            "Lcom/honeyspace/sdk/source/RecentTaskDataSource;",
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

    const-string v11, "context"

    invoke-static {v1, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "ioDispatcher"

    invoke-static {v2, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "mainDispatcher"

    invoke-static {v3, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "honeySharedData"

    invoke-static {v4, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "historyRepository"

    invoke-static {v5, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "globalSettingsDataSource"

    invoke-static {v6, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "honeyActionController"

    invoke-static {v7, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "packageEventOperator"

    invoke-static {v8, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "preferenceDataSource"

    invoke-static {v9, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "taskbarController"

    invoke-static {v10, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "recentTaskDataSource"

    move-object/from16 v12, p11

    invoke-static {v12, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->e:Landroid/content/Context;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->j:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v5, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->k:Lmb/a;

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->l:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->m:Lcom/honeyspace/sdk/HoneyActionController;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->n:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iput-object v9, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->o:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v10, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->p:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    const-string v2, "HistoryViewModel"

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->q:Ljava/lang/String;

    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v3}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->r:Landroidx/lifecycle/MutableLiveData;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->s:Landroidx/lifecycle/MutableLiveData;

    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v3, v5}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->t:Landroidx/lifecycle/MutableLiveData;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->u:Landroidx/lifecycle/MutableLiveData;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->v:Ljava/util/ArrayList;

    const/16 v5, 0x64

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    iput-object v5, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->w:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v5, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_MAX_RECENT_COUNT()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v7

    invoke-interface {v6, v7}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    iput v7, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->x:I

    new-instance v7, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v13, v7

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

    const/16 v29, 0x7fff

    const/16 v30, 0x0

    invoke-direct/range {v13 .. v30}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    new-instance v10, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v10, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v10, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    const-string v7, "com.sec.android.app.launcher.prefs"

    const/4 v10, 0x0

    invoke-virtual {v1, v7, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->z:Landroid/content/SharedPreferences;

    const/4 v11, 0x1

    iput-boolean v11, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->A:Z

    const-string v13, "is_recent_tips_shown"

    invoke-interface {v7, v13, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v13

    iput-boolean v13, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->C:Z

    const-string v13, "recent_click_count"

    invoke-interface {v7, v13, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    iput v7, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->D:I

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_RECENT_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v7

    invoke-interface {v6, v7}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->G:Lkotlinx/coroutines/flow/StateFlow;

    const-string v7, "power"

    invoke-virtual {v1, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v7, "null cannot be cast to non-null type android.os.PowerManager"

    invoke-static {v1, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/os/PowerManager;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->H:Landroid/os/PowerManager;

    new-instance v1, Lpb/l;

    invoke-direct {v1, v0}, Lpb/l;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->I:Lpb/l;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_RECENT_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {v6, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    new-instance v7, Lpb/a;

    const/4 v10, 0x0

    invoke-direct {v7, v0, v10}, Lpb/a;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v7}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    invoke-static {v1, v7}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    const-string v1, "TaskbarState"

    invoke-static {v4, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    new-instance v4, Lpb/b;

    invoke-direct {v4, v0, v10}, Lpb/b;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_MAX_RECENT_COUNT()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {v6, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    new-instance v4, Lpb/c;

    invoke-direct {v4, v0, v10}, Lpb/c;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {v6, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    new-instance v4, Lpb/d;

    invoke-direct {v4, v0, v10}, Lpb/d;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-interface/range {p9 .. p9}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getAppsButton()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    new-instance v4, Lpb/e;

    invoke-direct {v4, v0, v10}, Lpb/e;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-interface/range {p11 .. p11}, Lcom/honeyspace/sdk/source/RecentTaskDataSource;->getCachedList()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    new-instance v4, Lpb/f;

    invoke-direct {v4, v0, v10}, Lpb/f;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object/from16 p1, p8

    move-object/from16 p2, v3

    move-object/from16 p3, v1

    move-object/from16 p4, v2

    move/from16 p5, v4

    move/from16 p6, v5

    move-object/from16 p7, v6

    invoke-static/range {p1 .. p7}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->registerAppBadgeEvent$default(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;IILjava/lang/Object;)V

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-virtual {v8, v3, v0}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->registerAppTimerEvent(Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;)V

    return-void
.end method

.method public static final a(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Llb/a;)Z
    .locals 6

    iget-object p0, p1, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    check-cast p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "item.item.component.componentName.packageName"

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result p1

    invoke-virtual {v0, p0, p1}, Lcom/honeyspace/common/utils/TaskStateChecker;->isShowingPackage(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_0
    instance-of p1, p0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz p1, :cond_3

    check-cast p0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v0, v1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    sget-object v3, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "children.componentKey.componentName.packageName"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v2

    invoke-virtual {v3, v4, v2}, Lcom/honeyspace/common/utils/TaskStateChecker;->isShowingPackage(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ne v0, p0, :cond_3

    :goto_1
    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public static synthetic e(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;JLjava/lang/String;I)V
    .locals 1

    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_0

    const-wide/16 p1, 0xc8

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    const-string p3, "Update"

    :cond_1
    invoke-virtual {p0, p3, p1, p2}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->d(Ljava/lang/String;J)V

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->k:Lmb/a;

    check-cast v0, Ljb/d;

    invoke-virtual {v0}, Ljb/d;->a()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->o:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getAppsButton()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    add-int/2addr v1, v0

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->l:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v2, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto :goto_0

    :cond_0
    const/16 v0, 0xc

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, 0x10

    goto :goto_0

    :cond_2
    const/16 v0, 0xa

    :goto_0
    sub-int/2addr v0, v1

    iget p0, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->x:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x2

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public final c(Landroid/view/View;Llb/a;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, " "

    const-string v3, "Unable to launch. intent = "

    const-string v4, "startActivityFromRecents "

    const-string v5, "view"

    invoke-static {v0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "item"

    move-object/from16 v6, p2

    invoke-static {v6, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    :try_start_0
    invoke-virtual/range {p2 .. p2}, Llb/a;->a()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    instance-of v8, v7, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v8, :cond_3

    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->m:Lcom/honeyspace/sdk/HoneyActionController;

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyActionController;->getStartPairActivity()Lum/f;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Llb/a;->b()Lcom/honeyspace/ui/common/util/GroupTask;

    move-result-object v8

    if-nez v8, :cond_0

    move-object v8, v7

    check-cast v8, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    const/4 v11, 0x2

    invoke-static {v8, v9, v10, v11, v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->createStartIntentMessage$default(Lcom/honeyspace/sdk/source/entity/PairAppsItem;ZZILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    goto :goto_2

    :cond_0
    invoke-virtual/range {p2 .. p2}, Llb/a;->b()Lcom/honeyspace/ui/common/util/GroupTask;

    move-result-object v8

    invoke-static {v8}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v8

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v9

    const/4 v10, 0x6

    iput v10, v9, Landroid/os/Message;->what:I

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLeftTopTaskId()I

    move-result v11

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getRightBottomTaskId()I

    move-result v12

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellTaskId()I

    move-result v13

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v14

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v15

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getTopTaskPercent()F

    move-result v10

    goto :goto_0

    :cond_1
    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLeftTaskPercent()F

    move-result v10

    :goto_0
    move/from16 v16, v10

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellLeftTaskPercent()F

    move-result v8

    goto :goto_1

    :cond_2
    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellTopTaskPercent()F

    move-result v8

    :goto_1
    move/from16 v17, v8

    invoke-static/range {v11 .. v17}, Lcom/android/wm/shell/splitscreen/h;->a(IIIZIFF)Lcom/android/wm/shell/splitscreen/h;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/wm/shell/splitscreen/h;->b()Landroid/os/Bundle;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    move-object v8, v9

    :goto_2
    const-string v9, "if (item.taskInfo == nul\u2026                        }"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4, v8, v7, v0}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_3
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    iget-object v7, v1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->e:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Landroid/view/Display;->getDisplayId()I

    move-result v10

    :cond_4
    invoke-virtual {v0, v10}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    invoke-virtual {v0, v9}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    invoke-virtual/range {p2 .. p2}, Llb/a;->b()Lcom/honeyspace/ui/common/util/GroupTask;

    move-result-object v7

    if-eqz v7, :cond_5

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v7

    if-eqz v7, :cond_5

    iget-object v7, v7, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v7, :cond_5

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v8

    iget v9, v7, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {v8, v9, v0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->startActivityFromRecents(ILandroid/app/ActivityOptions;)Z

    move-result v0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", result:"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_5
    :goto_3
    iget-object v0, v1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->p:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-interface {v0}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->taskbarPerformed()V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    invoke-virtual/range {p2 .. p2}, Llb/a;->b()Lcom/honeyspace/ui/common/util/GroupTask;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v4

    if-eqz v4, :cond_6

    iget-object v4, v4, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v4, :cond_6

    iget-object v5, v4, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->baseIntent:Landroid/content/Intent;

    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :catch_1
    move-exception v0

    invoke-virtual/range {p2 .. p2}, Llb/a;->b()Lcom/honeyspace/ui/common/util/GroupTask;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v4

    if-eqz v4, :cond_7

    iget-object v4, v4, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz v4, :cond_7

    iget-object v5, v4, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->baseIntent:Landroid/content/Intent;

    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_4
    return-void
.end method

.method public final d(Ljava/lang/String;J)V
    .locals 10

    const-string v0, "reason"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->B:Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    const-string v0, "LauncherShowing"

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->j:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, v1, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    if-nez v0, :cond_4

    const-string v0, "RecentShowing"

    invoke-static {v2, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, v1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    if-nez v1, :cond_4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->H:Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "TaskbarState"

    invoke-static {v2, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v0, Lpb/j;

    const/4 v9, 0x0

    move-object v4, v0

    move-object v5, p0

    move-wide v6, p2

    move-object v8, p1

    invoke-direct/range {v4 .. v9}, Lpb/j;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->B:Lkotlinx/coroutines/Job;

    return-void

    :cond_4
    :goto_2
    const-string p1, "task bar is not showing. skip load history items"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->q:Ljava/lang/String;

    return-object p0
.end method

.method public final onCleared()V
    .locals 1

    invoke-super {p0}, Landroidx/lifecycle/ViewModel;->onCleared()V

    invoke-static {}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->getInstance()Lcom/android/systemui/shared/system/TaskStackChangeListeners;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->I:Lpb/l;

    invoke-virtual {v0, p0}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->unregisterTaskStackListener(Lcom/android/systemui/shared/system/TaskStackChangeListener;)V

    return-void
.end method
