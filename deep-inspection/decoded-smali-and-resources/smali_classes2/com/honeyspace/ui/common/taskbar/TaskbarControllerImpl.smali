.class public final Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/ui/taskbar/TaskbarController;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$Companion;,
        Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;,
        Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;,
        Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$WhenMappings;
    }
.end annotation


# static fields
.field private static final ACTION_TASKBAR_PERFORMED:Ljava/lang/String; = "com.samsung.android.launcher.TASKBAR_PERFORMED"

.field public static final Companion:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$Companion;

.field private static final LEFT_CONTEXTUAL_BUTTON_INDEX:I = 0x0

.field private static final NAVI_BAR_VIEW_INDEX:I = 0x3

.field private static final PERMISSION_TASKBAR_PERFORMED:Ljava/lang/String; = "com.samsung.android.launcher.permission.TASKBAR_PERFORMED"

.field private static final RIGHT_CONTEXTUAL_BUTTON_INDEX:I = 0x4

.field private static final TASKBAR_STASH_PREFERENCES_KEY:Ljava/lang/String; = "taskbar_stash"

.field private static final TASK_BAR_VIEW_INDEX:I = 0x2

.field private static final TASK_BAR_WINDOW_TYPE:I = 0x7e8


# instance fields
.field private final _floatingGestureProgress:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final _isFloatingTaskbar:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private _isGesture:Z

.field private final _isHiddenByKnox:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _sharedPreferences$delegate:Lmm/d;

.field private _taskbarAvailable:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _touchRegionHeight:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final applicationContext:Landroid/content/Context;

.field private final broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

.field private final combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field private final componentCallback:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1;

.field private config:Landroid/content/res/Configuration;

.field private final coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field private final defaultHomeChanged:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lkotlinx/coroutines/flow/Flow<",
            "Landroid/content/Intent;",
            ">;>;"
        }
    .end annotation
.end field

.field private final dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

.field private final generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation
.end field

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private final honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field private final honeyFactory:Lcom/honeyspace/sdk/HoneyFactory;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field public honeySpaceManager:Lcom/honeyspace/sdk/HoneySpaceManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

.field private final honeySpaceSingleDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

.field private final honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;

.field private imeShowing:Z

.field private layoutParams:Landroid/view/WindowManager$LayoutParams;

.field private final mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final tag:Ljava/lang/String;

.field private taskbarCreateJob:Lkotlinx/coroutines/Job;

.field private final taskbarInsetController:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

.field private final taskbarInsetsComputer:Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$OnComputeInsetsListener;

.field private taskbarPot:Lcom/honeyspace/sdk/Honey;

.field private final taskbarStashTips:Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

.field private final taskbarStyleInfo:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field private final taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

.field private taskbarWindowView:Landroid/view/ViewGroup;

.field private final tracker:Lcom/honeyspace/sdk/source/OverviewEventSource;

.field private final windowBounds$delegate:Lmm/d;

.field private windowContext:Landroid/content/Context;

.field private final windowManager$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->Companion:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/HoneyFactory;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/honeyspace/sdk/source/OverviewEventSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/ui/common/tips/TaskbarStashTips;Lcom/honeyspace/ui/common/util/TaskbarUtil;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;)V
    .locals 17
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
            "Lcom/honeyspace/sdk/HoneyFactory;",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            "Lcom/honeyspace/ui/common/dex/CombinedDexInfo;",
            "Lcom/honeyspace/common/utils/ClassicDexModeHelper;",
            "Lcom/honeyspace/sdk/source/OverviewEventSource;",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            "Lcom/honeyspace/ui/common/tips/TaskbarStashTips;",
            "Lcom/honeyspace/ui/common/util/TaskbarUtil;",
            "Lcom/honeyspace/common/utils/BroadcastDispatcher;",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            "Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;",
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

    const-string v0, "applicationContext"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceScope"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceSingleDispatcher"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyFactory"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "generatedComponentManager"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarInsetController"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarVisibilityController"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "combinedDexInfo"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dexModeHelper"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tracker"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemController"

    move-object/from16 v15, p16

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarStashTips"

    move-object/from16 v15, p17

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    move-object/from16 v15, p18

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    move-object/from16 v15, p19

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    move-object/from16 v15, p20

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hotseatAndTaskbarSALoggingHelper"

    move-object/from16 v15, p21

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v0, p0

    move-object/from16 v15, p16

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    iput-object v2, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    iput-object v3, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v4, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySpaceSingleDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    iput-object v5, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeyFactory:Lcom/honeyspace/sdk/HoneyFactory;

    iput-object v6, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v7, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v8, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarInsetController:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    iput-object v9, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    iput-object v10, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v11, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object v12, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    iput-object v13, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->tracker:Lcom/honeyspace/sdk/source/OverviewEventSource;

    iput-object v14, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-object/from16 v3, p15

    iput-object v3, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v15, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;

    move-object/from16 v5, p17

    move-object/from16 v6, p18

    iput-object v5, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarStashTips:Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    iput-object v6, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    move-object/from16 v5, p19

    iput-object v5, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    const-string v6, "TaskbarControllerImpl"

    iput-object v6, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->tag:Ljava/lang/String;

    new-instance v6, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$windowBounds$2;

    invoke-direct {v6, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$windowBounds$2;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)V

    invoke-static {v6}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowBounds$delegate:Lmm/d;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->createWidowLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v6

    iput-object v6, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_touchRegionHeight:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    iput-object v7, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_floatingGestureProgress:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v13, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$windowManager$2;

    invoke-direct {v13, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$windowManager$2;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)V

    invoke-static {v13}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v13

    iput-object v13, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowManager$delegate:Lmm/d;

    new-instance v13, Ln0/f;

    const/4 v14, 0x5

    invoke-direct {v13, v14, v0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    iput-object v13, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarInsetsComputer:Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$OnComputeInsetsListener;

    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v13}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v14

    iput-object v14, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isFloatingTaskbar:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v14, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$_sharedPreferences$2;

    invoke-direct {v14, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$_sharedPreferences$2;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)V

    invoke-static {v14}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v14

    iput-object v14, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_sharedPreferences$delegate:Lmm/d;

    sget-object v14, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v15

    invoke-interface {v10, v15}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v15

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    const/4 v1, 0x1

    if-nez v15, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-ne v15, v1, :cond_1

    move v15, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v15, 0x0

    :goto_1
    iput-boolean v15, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isGesture:Z

    new-instance v15, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1;

    invoke-direct {v15, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)V

    iput-object v15, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->componentCallback:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1;

    invoke-static {v13}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v13

    iput-object v13, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isHiddenByKnox:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_AVAILABLE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v15

    invoke-interface {v10, v15}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v15

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    if-nez v15, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-ne v15, v1, :cond_3

    move v15, v1

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v15, 0x0

    :goto_3
    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    invoke-static {v15}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v15

    iput-object v15, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_taskbarAvailable:Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v15, "android.intent.action.ACTION_PREFERRED_ACTIVITY_CHANGED"

    filled-new-array {v15}, [Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v5, v15}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v5

    invoke-static {v5}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    iput-object v5, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->defaultHomeChanged:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v15, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v15}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result v16

    const/4 v1, 0x0

    if-eqz v16, :cond_6

    new-instance v8, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$1;

    invoke-direct {v8, v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    invoke-static {v6, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    new-instance v6, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$2;

    invoke-direct {v6, v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$2;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v7, v6}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    invoke-static {v6, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-interface/range {p20 .. p20}, Lcom/honeyspace/sdk/source/TaskbarEventSource;->getTaskbarEvent()Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    new-instance v7, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$3;

    invoke-direct {v7, v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$3;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6, v7}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    invoke-static {v6, v4}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    const-string v4, "TaskbarLongClickEvent"

    invoke-static {v3, v4}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    if-eqz v3, :cond_4

    new-instance v4, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$4;

    invoke-direct {v4, v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$4;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-static {v3, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_4
    invoke-virtual {v14}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v3

    invoke-interface {v10, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-virtual {v14}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_TYPE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v4

    invoke-interface {v10, v4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    new-instance v6, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$5;

    invoke-direct {v6, v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$5;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4, v6}, Lkotlinx/coroutines/flow/FlowKt;->combine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v15}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_FLOATING_TASKBAR()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v14}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_TYPE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v3

    invoke-interface {v10, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-virtual {v14}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v4

    invoke-interface {v10, v4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    new-instance v6, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$6;

    invoke-direct {v6, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$6;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4, v6}, Lkotlinx/coroutines/flow/FlowKt;->flowCombine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    new-instance v4, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$7;

    invoke-direct {v4, v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$7;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_5
    invoke-virtual/range {p9 .. p9}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    invoke-virtual/range {p8 .. p8}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getInsetsChanged()Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object v4

    iget-object v6, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_taskbarAvailable:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v7, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$8;

    invoke-direct {v7, v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$8;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4, v6, v7}, Lkotlinx/coroutines/flow/FlowKt;->combine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/g;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    new-instance v4, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$9;

    invoke-direct {v4, v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$9;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p21 .. p21}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->startTaskBar()V

    :cond_6
    iget-object v3, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_taskbarAvailable:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual/range {p11 .. p11}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-virtual/range {p12 .. p12}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->getDexModeState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v6

    new-instance v7, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;

    invoke-direct {v7, v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    move-object/from16 p3, v3

    move-object/from16 p4, v4

    move-object/from16 p5, v6

    move-object/from16 p6, v13

    move-object/from16 p7, v5

    move-object/from16 p8, v7

    invoke-static/range {p3 .. p8}, Lkotlinx/coroutines/flow/FlowKt;->combine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/i;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    sget-object v3, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x3

    const/4 v9, 0x0

    move-object/from16 p3, v3

    move-wide/from16 p4, v4

    move-wide/from16 p6, v6

    move/from16 p8, v8

    move-object/from16 p9, v9

    invoke-static/range {p3 .. p9}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->WhileSubscribed$default(Lkotlinx/coroutines/flow/SharingStarted$Companion;JJILjava/lang/Object;)Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object v3

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getTaskbarStyleInfo()Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->stateIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarStyleInfo:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$InsetsInfo;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarInsetsComputer$lambda$1(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$InsetsInfo;)V

    return-void
.end method

.method public static final synthetic access$createView(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->createView()V

    return-void
.end method

.method public static final synthetic access$getApplicationContext$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getGlobalSettingsDataSource$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-object p0
.end method

.method public static final synthetic access$getHoneySharedData$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public static final synthetic access$getLayoutParams$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method public static final synthetic access$getTaskbarPot$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lcom/honeyspace/sdk/Honey;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarPot:Lcom/honeyspace/sdk/Honey;

    return-object p0
.end method

.method public static final synthetic access$getTaskbarStyleInfo(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;ZZZ)Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getTaskbarStyleInfo(ZZZ)Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getTaskbarVisibilityController$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    return-object p0
.end method

.method public static final synthetic access$getTaskbarWindowView$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    return-object p0
.end method

.method public static final synthetic access$getTracker$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lcom/honeyspace/sdk/source/OverviewEventSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->tracker:Lcom/honeyspace/sdk/source/OverviewEventSource;

    return-object p0
.end method

.method public static final synthetic access$getWindowBounds(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getWindowContext$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$get_isFloatingTaskbar$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isFloatingTaskbar:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_isGesture$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isGesture:Z

    return p0
.end method

.method public static final synthetic access$get_taskbarAvailable$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_taskbarAvailable:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$handleNavigationBarEvent(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lcom/android/systemui/shared/navigationbar/NavBarEvents;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->handleNavigationBarEvent(Lcom/android/systemui/shared/navigationbar/NavBarEvents;)V

    return-void
.end method

.method public static final synthetic access$isEnteringStandAloneMode(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->isEnteringStandAloneMode(Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$removeView(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->removeView()V

    return-void
.end method

.method public static final synthetic access$setConfig$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Landroid/content/res/Configuration;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->config:Landroid/content/res/Configuration;

    return-void
.end method

.method public static final synthetic access$setWindowSlippery(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Landroid/view/WindowManager$LayoutParams;ZI)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->setWindowSlippery(Landroid/view/WindowManager$LayoutParams;ZI)V

    return-void
.end method

.method public static final synthetic access$set_isGesture$p(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isGesture:Z

    return-void
.end method

.method public static final synthetic access$shouldDestroyTaskbarOnFold(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->shouldDestroyTaskbarOnFold()Z

    move-result p0

    return p0
.end method

.method private final addRect(Landroid/graphics/Region;IIII)Z
    .locals 0

    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/graphics/Rect;-><init>(IIII)V

    sget-object p2, Landroid/graphics/Region$Op;->UNION:Landroid/graphics/Region$Op;

    invoke-virtual {p1, p0, p2}, Landroid/graphics/Region;->op(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z

    move-result p0

    return p0
.end method

.method private final addToWindow(Landroid/view/ViewGroup;)V
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarInsetController:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, v1, v2, p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->init(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;Landroid/view/ViewGroup;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p1, v1}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addToWindow() added "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarInsetsComputer:Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$OnComputeInsetsListener;

    invoke-static {p1, p0}, Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper;->addOnComputeInsetsListener(Landroid/view/ViewTreeObserver;Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$OnComputeInsetsListener;)V

    :cond_0
    return-void
.end method

.method private final createView()V
    .locals 14

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->getPrimaryDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "displayContext"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->createWindowContext(Landroid/content/Context;)Landroid/content/Context;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "create taskbar context:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-class v2, Lcom/honeyspace/ui/common/taskbar/DataParserEntryPoint;

    invoke-static {v0, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskbar/DataParserEntryPoint;

    invoke-interface {v0}, Lcom/honeyspace/ui/common/taskbar/DataParserEntryPoint;->getDataParser()Lcom/honeyspace/ui/common/parser/DataParser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/parser/DataParser;->fillDefaultData()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->createWidowLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    :goto_0
    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeyFactory:Lcom/honeyspace/sdk/HoneyFactory;

    new-instance v4, Lcom/honeyspace/sdk/HoneyInfo;

    iget-object v5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->TASKBAR:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v3, v5, v6}, Lcom/honeyspace/sdk/HoneyInfo;-><init>(Lcom/honeyspace/sdk/Honey;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Lcom/honeyspace/sdk/HoneyData;

    iget-object v6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v7, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x8

    const/4 v13, 0x0

    move-object v7, v5

    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    invoke-interface {v2, v4, v5, v0}, Lcom/honeyspace/sdk/HoneyFactory;->create(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;Landroid/content/Context;)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->addToWindow(Landroid/view/ViewGroup;)V

    goto :goto_1

    :cond_1
    move-object v0, v3

    :goto_1
    iput-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarPot:Lcom/honeyspace/sdk/Honey;

    iget-object v4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v6, 0x0

    new-instance v7, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$createView$2;

    invoke-direct {v7, p0, v3}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$createView$2;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final createWidowLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 7

    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0x7e8

    const v4, 0x840008

    const/4 v5, -0x3

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const-string v0, "TaskbarWindow"

    invoke-virtual {v6, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    const/16 v0, 0x50

    iput v0, v6, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v0, 0x40

    invoke-virtual {v6, v0}, Landroid/view/WindowManager$LayoutParams;->semAddPrivateFlags(I)V

    const/4 v0, 0x0

    invoke-virtual {v6, v0}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    const/16 v1, 0x30

    iput v1, v6, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    const/4 v1, 0x3

    iput v1, v6, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isGesture:Z

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v3, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_TYPE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_0
    invoke-direct {p0, v6, v1, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->setWindowSlippery(Landroid/view/WindowManager$LayoutParams;ZI)V

    return-object v6
.end method

.method private final createWindowContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 3

    new-instance v0, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;

    invoke-direct {v0}, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;-><init>()V

    invoke-virtual {v0}, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;->getTypeNaviPanel()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->componentCallback:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    new-instance v0, Landroid/view/ContextThemeWrapper;

    const v2, 0x10302e3

    invoke-direct {v0, p1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->componentCallback:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1;

    invoke-virtual {v0, v2}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->config:Landroid/content/res/Configuration;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->setConfiguration(Landroid/content/res/Configuration;)V

    return-object p1
.end method

.method private final getLeftContextualContainer()Landroid/view/View;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_1
    move-object p0, v1

    :goto_1
    if-eqz p0, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    :cond_2
    return-object v1
.end method

.method private final getNaviButtonContainer()Landroid/view/View;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_1
    move-object p0, v0

    :goto_1
    if-eqz p0, :cond_2

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method private final getNaviButtonWidth(I)I
    .locals 4

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getHARD_KEY_MODEL()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->config:Landroid/content/res/Configuration;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v2, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_BUTTON_POSITION()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "navi position : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getNaviButtonContainer()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result p0

    move v1, p0

    goto :goto_1

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getNaviButtonContainer()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v1

    :cond_3
    sub-int/2addr p1, v1

    move v1, p1

    :cond_4
    :goto_1
    return v1
.end method

.method private final getRightContextualContainer()Landroid/view/View;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_1
    move-object p0, v0

    :goto_1
    if-eqz p0, :cond_2

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method private final getTaskbarContainer()Landroid/view/View;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_1
    move-object p0, v0

    :goto_1
    if-eqz p0, :cond_2

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method private final getTaskbarStyleInfo()Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 2
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->isStandAloneMode()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 3
    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;

    sget-object v1, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->NONE:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->isDefaultHome()Z

    move-result p0

    invoke-direct {v0, v2, v1, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;-><init>(ZLcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;Z)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_taskbarAvailable:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz v0, :cond_2

    :cond_1
    const/4 v2, 0x1

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isHiddenByKnox:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-direct {p0, v2, v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getTaskbarStyleInfo(ZZZ)Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private final getTaskbarStyleInfo(ZZZ)Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;
    .locals 1

    .line 5
    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;

    if-nez p1, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    if-nez p3, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p2, :cond_2

    .line 6
    sget-object p2, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->DOCKED_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    goto :goto_1

    .line 7
    :cond_2
    sget-object p2, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->DEFAULT_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    .line 8
    :goto_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->isDefaultHome()Z

    move-result p0

    .line 9
    invoke-direct {v0, p1, p2, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;-><init>(ZLcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;Z)V

    return-object v0
.end method

.method private final getTaskbarTouchHeight()I
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->imeShowing:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isFloatingTaskbar:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->get_isStash()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->floating_task_bar_touch_height:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result p0

    :goto_0
    return p0
.end method

.method private final getTouchHeight()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isFloatingTaskbar:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getTaskbarContainer()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    move-object v1, v0

    check-cast v1, Ljava/lang/Boolean;

    :cond_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_touchRegionHeight:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_1

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getTaskbarTouchHeight()I

    move-result p0

    :goto_1
    return p0
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowBounds$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method private final getWindowManager()Landroid/view/WindowManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    return-object p0
.end method

.method private final get_isStash()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "IsTaskbarStashed"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isGesture:Z

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    return v1
.end method

.method private final get_sharedPreferences()Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_sharedPreferences$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method

.method private final handleNavigationBarEvent(Lcom/android/systemui/shared/navigationbar/NavBarEvents;)V
    .locals 2

    invoke-virtual {p1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getEventType()Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    :goto_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getHiddenByKnox()Z

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ON_UPDATE_TASKBAR_VIS_BY_KNOX "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isHiddenByKnox:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v0, p1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isHiddenByKnox:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private final isDefaultHome()Z
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->INSTANCE:Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultHome(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private final isEnteringStandAloneMode(Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;)Z
    .locals 0

    instance-of p0, p1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$ENTERING;

    if-eqz p0, :cond_0

    check-cast p1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$ENTERING;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$ENTERING;->getTargetMode()Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$STANDALONE;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isFloatingTaskbarShowing()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isFloatingTaskbar:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_touchRegionHeight:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final isHome()Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;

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

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private final isUnnecessaryTouchRegion()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isGesture:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getHARD_KEY_MODEL()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->imeShowing:Z

    if-eqz v0, :cond_4

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->config:Landroid/content/res/Configuration;

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v2, 0x5

    if-ne p0, v2, :cond_2

    move p0, v1

    goto :goto_0

    :cond_2
    move p0, v0

    :goto_0
    if-eqz p0, :cond_3

    goto :goto_1

    :cond_3
    move v1, v0

    :cond_4
    :goto_1
    return v1
.end method

.method private final migrateSharedPref()V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    const-string v1, "com.android.launcher3.prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    const-string v3, "com.sec.android.app.launcher.prefs"

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "task_bar_migration_already_done"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    return-void

    :cond_1
    const-string v4, "migrateSharedPref()"

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "is_task_bar_stash_tips_shown"

    const-string v6, "is_recent_tips_shown"

    const-string v7, "is_task_bar_tips_shown"

    const-string v8, "is_task_bar_hide_tips_shown"

    filled-new-array {v7, v8, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v0, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v1, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    invoke-interface {v4, v6, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_3
    const-string v5, "enter_app_count"

    const-string v6, "recent_click_count"

    const-string v7, "task_bark_recent_max_count"

    filled-new-array {v5, v6, v7}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v0, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v1, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_4

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    const/4 v8, 0x2

    goto :goto_2

    :cond_5
    move v8, v2

    :goto_2
    invoke-interface {v0, v6, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-interface {v4, v6, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    :cond_6
    const/4 v0, 0x1

    invoke-interface {v4, v3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private final removeToWindow(Landroid/view/View;)V
    .locals 3

    const-string v0, "removeToWindow() removed "

    if-eqz p1, :cond_0

    :try_start_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    invoke-interface {v1, v2}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez p1, :cond_0

    :try_start_1
    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarInsetsComputer:Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$OnComputeInsetsListener;

    invoke-static {p1}, Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper;->removeOnComputeInsetsListener(Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$OnComputeInsetsListener;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    const-string p1, "view not found"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private final removeView()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->removeToWindow(Landroid/view/View;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->componentCallback:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$componentCallback$1;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarPot:Lcom/honeyspace/sdk/Honey;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->onDestroy()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarPot:Lcom/honeyspace/sdk/Honey;

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    :cond_1
    return-void
.end method

.method private final setWindowSlippery(Landroid/view/WindowManager$LayoutParams;ZI)V
    .locals 1

    const/high16 v0, 0x20000000

    if-eqz p2, :cond_0

    if-nez p3, :cond_0

    iget p2, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const p3, -0x20000001

    and-int/2addr p2, p3

    goto :goto_0

    :cond_0
    iget p2, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/2addr p2, v0

    :goto_0
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int p1, p2, v0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "setWindowSlippery() isSlippery="

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " flag="

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final shouldDestroyTaskbarOnFold()Z
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v1, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    const/4 v3, 0x1

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_5

    :goto_0
    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getULTRA_POWER_SAVING_MODE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v2, v3, :cond_5

    :goto_1
    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getMINIMAL_BATTERY_USE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v2, v3, :cond_5

    :goto_2
    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getEASY_MODE_SWITCH()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_5

    :goto_3
    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->isLockToAppActive()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isHiddenByKnox:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->INSTANCE:Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->windowContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultHome(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_4

    :cond_4
    const/4 v3, 0x0

    :cond_5
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "shouldDestroyTaskbarOnFold(): "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v3
.end method

.method private static final taskbarInsetsComputer$lambda$1(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$InsetsInfo;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$InsetsInfo;->touchableRegion:Landroid/graphics/Region;

    const-string v1, "touchableRegion"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->updateTouchRect(Landroid/graphics/Region;)V

    const/4 p0, 0x3

    invoke-virtual {p1, p0}, Lcom/android/systemui/shared/launcher/ViewTreeObserverWrapper$InsetsInfo;->setTouchableInsets(I)V

    return-void
.end method

.method private final updateTouchRect(Landroid/graphics/Region;)V
    .locals 9

    invoke-virtual {p1}, Landroid/graphics/Region;->setEmpty()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->isFloatingTaskbarShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_FLOATING_TASKBAR()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getTaskbarContainer()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    sub-int v3, v1, v3

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v5

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->addRect(Landroid/graphics/Region;IIII)Z

    goto/16 :goto_1

    :cond_0
    iget-object v6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    if-eqz v6, :cond_7

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->isUnnecessaryTouchRegion()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isGesture:Z

    if-nez v0, :cond_3

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getHARD_KEY_MODEL()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getLeftContextualContainer()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getRightContextualContainer()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v1

    :cond_2
    move v7, v1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getTouchHeight()I

    move-result v8

    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v1

    sub-int v3, v1, v8

    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v1

    add-int v4, v1, v0

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v5

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->addRect(Landroid/graphics/Region;IIII)Z

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v0

    sub-int v2, v0, v7

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v0

    sub-int v3, v0, v8

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->addRect(Landroid/graphics/Region;IIII)Z

    goto/16 :goto_1

    :cond_3
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v3

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v5

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->addRect(Landroid/graphics/Region;IIII)Z

    goto/16 :goto_1

    :cond_4
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->isHome()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_isGesture:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->imeShowing:Z

    if-eqz v0, :cond_5

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getHARD_KEY_MODEL()Z

    move-result v0

    if-nez v0, :cond_6

    :cond_5
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getNaviButtonWidth(I)I

    move-result v7

    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getTouchHeight()I

    move-result v1

    sub-int v3, v0, v1

    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v0

    add-int v4, v0, v7

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v5

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->addRect(Landroid/graphics/Region;IIII)Z

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v0

    sub-int v2, v0, v7

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getTouchHeight()I

    move-result v1

    sub-int v3, v0, v1

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v5

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->addRect(Landroid/graphics/Region;IIII)Z

    goto :goto_1

    :cond_6
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->getTouchHeight()I

    move-result v1

    sub-int v3, v0, v1

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v5

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->addRect(Landroid/graphics/Region;IIII)Z

    :cond_7
    :goto_1
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "taskbar destroy "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarCreateJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->removeView()V

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->destroy()V

    return-void
.end method

.method public extendTaskbarHeight(ZI)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarInsetController:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->extendTaskbarHeight(ZI)V

    return-void
.end method

.method public final getHoneySpaceManager()Lcom/honeyspace/sdk/HoneySpaceManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySpaceManager:Lcom/honeyspace/sdk/HoneySpaceManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeySpaceManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getSearcleAvailable()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getSearcleAvailable()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getView()Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    return-object p0
.end method

.method public initialize()V
    .locals 3

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "taskbar initialize "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->migrateSharedPref()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarCreateJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarStyleInfo:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v2, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$initialize$1;->INSTANCE:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$initialize$1;

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->distinctUntilChanged(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v2, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$initialize$2;

    invoke-direct {v2, p0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$initialize$2;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarCreateJob:Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->init()V

    return-void
.end method

.method public isStashTipsShowing()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarStashTips:Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->isShowing()Z

    move-result p0

    return p0
.end method

.method public moveHintDistance(IIII)V
    .locals 11

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v10, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$moveHintDistance$1;

    const/4 v9, 0x0

    move-object v3, v10

    move-object v4, p0

    move v5, p1

    move v6, p2

    move v7, p3

    move v8, p4

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$moveHintDistance$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;IIIILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public needUnStash()Z
    .locals 1

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->get_isStash()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onIMEWindowStatusChanged(JII)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->canShowIMESwitcher(JII)Z

    move-result v0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->imeShowing:Z

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarInsetController:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->onIMEWindowStatusChanged(JII)V

    return-void
.end method

.method public resetHintVI()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$resetHintVI$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$resetHintVI$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setHoneySpaceManager(Lcom/honeyspace/sdk/HoneySpaceManager;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySpaceManager:Lcom/honeyspace/sdk/HoneySpaceManager;

    return-void
.end method

.method public taskbarPerformed()V
    .locals 2

    const-string v0, "onTaskbarPerformed"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->applicationContext:Landroid/content/Context;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.android.launcher.TASKBAR_PERFORMED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.samsung.android.launcher.permission.TASKBAR_PERFORMED"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method public unStash()V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->get_sharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "taskbar_stash"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public updateFloatingGestureProgress(F)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_floatingGestureProgress:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public updateTaskbarAvailable(Z)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_taskbarAvailable:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public updateTaskbarState(IZ)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateTaskbarState() : isShowing:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " height:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarWindowView:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarInsetController:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->update()V

    :cond_0
    if-nez p2, :cond_2

    iget-object p2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->taskbarVisibilityController:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_touchRegionHeight:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->_touchRegionHeight:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method
