.class public final Lxd/r0;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/taskbar/TaskbarConfigurationHandler;
.implements Lcom/honeyspace/ui/common/taskbar/LayoutAdjustable;


# instance fields
.field public final A:Ltd/a;

.field public final B:Ljava/lang/String;

.field public C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

.field public D:Landroid/widget/LinearLayout;

.field public E:Landroid/widget/ImageView;

.field public F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

.field public G:Lxd/d;

.field public H:Landroid/widget/FrameLayout;

.field public I:Landroid/widget/FrameLayout;

.field public J:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

.field public final K:Landroidx/lifecycle/ViewModelLazy;

.field public L:Lyd/c;

.field public M:Landroid/view/View;

.field public N:Lcom/honeyspace/common/utils/ConfigChecker;

.field public O:I

.field public P:Landroid/app/AlertDialog;

.field public final Q:Landroid/content/SharedPreferences;

.field public R:Z

.field public final S:Landroid/animation/AnimatorSet;

.field public T:Z

.field public U:J

.field public combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Landroid/content/Context;

.field public folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final h:Lcom/honeyspace/sdk/HoneySharedData;

.field public final i:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public final j:Lxd/m;

.field public final k:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final l:Ltd/b;

.field public locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final m:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

.field public final n:Lxd/x0;

.field public final o:Lxd/f1;

.field public final p:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final q:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final r:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final s:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

.field public final t:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

.field public taskbarEventHandler:Lxd/k;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public taskbarRecentTips:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public taskbarStashTips:Lcom/honeyspace/ui/common/tips/TaskbarStashTips;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final u:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final v:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

.field public final w:Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

.field public final x:Lcom/honeyspace/common/utils/BroadcastDispatcher;

.field public final y:Ln8/e;

.field public final z:Lcom/honeyspace/ui/common/util/TaskbarUtil;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Ltd/b;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lxd/x0;Lxd/f1;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/OpenThemeDataSource;Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;Lcom/honeyspace/common/utils/BroadcastDispatcher;Ln8/e;Lcom/honeyspace/ui/common/util/TaskbarUtil;Ltd/a;)V
    .locals 16
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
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

    const-string v0, "appContext"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibratorUtil"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarNavButtonController"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionUtil"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarIconResourceMapper"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarController"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarRemoteViewManager"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarStateChangeAnimator"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "openThemeDataSource"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarInsetController"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    move-object/from16 v15, p16

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarVisibilityController"

    move-object/from16 v15, p17

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dockedTaskbarAnimationHelper"

    move-object/from16 v15, p18

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    move-object/from16 v15, p19

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navigationModeSource"

    move-object/from16 v15, p20

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    move-object/from16 v15, p21

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "marqueeLogic"

    move-object/from16 v15, p22

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v15, 0x2

    move-object/from16 v14, p0

    invoke-direct {v14, v1, v0, v15, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V

    iput-object v2, v14, Lxd/r0;->e:Landroid/content/Context;

    iput-object v3, v14, Lxd/r0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v4, v14, Lxd/r0;->i:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object v5, v14, Lxd/r0;->j:Lxd/m;

    iput-object v6, v14, Lxd/r0;->k:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object v7, v14, Lxd/r0;->l:Ltd/b;

    iput-object v8, v14, Lxd/r0;->m:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    iput-object v9, v14, Lxd/r0;->n:Lxd/x0;

    iput-object v10, v14, Lxd/r0;->o:Lxd/f1;

    iput-object v11, v14, Lxd/r0;->p:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v12, v14, Lxd/r0;->q:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v13, v14, Lxd/r0;->r:Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-object/from16 v2, p14

    move-object v0, v14

    iput-object v2, v0, Lxd/r0;->s:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-object/from16 v2, p15

    iput-object v2, v0, Lxd/r0;->t:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    move-object/from16 v2, p16

    iput-object v2, v0, Lxd/r0;->u:Lcom/honeyspace/sdk/HoneySystemSource;

    move-object/from16 v2, p17

    move-object/from16 v3, p18

    iput-object v2, v0, Lxd/r0;->v:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    iput-object v3, v0, Lxd/r0;->w:Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    move-object/from16 v2, p19

    move-object/from16 v3, p20

    iput-object v2, v0, Lxd/r0;->x:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iput-object v3, v0, Lxd/r0;->y:Ln8/e;

    move-object/from16 v2, p21

    move-object/from16 v3, p22

    iput-object v2, v0, Lxd/r0;->z:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iput-object v3, v0, Lxd/r0;->A:Ltd/a;

    const-string v2, "TaskbarPot"

    iput-object v2, v0, Lxd/r0;->B:Ljava/lang/String;

    new-instance v2, Lxd/q0;

    invoke-direct {v2, v0}, Lxd/q0;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v3, Lr9/l;

    const/16 v4, 0x12

    invoke-direct {v3, v0, v4}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance v4, Landroidx/lifecycle/ViewModelLazy;

    const-class v5, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    invoke-static {v5}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v5

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object/from16 p2, v4

    move-object/from16 p3, v5

    move-object/from16 p4, v3

    move-object/from16 p5, v2

    move-object/from16 p6, v6

    move/from16 p7, v7

    move-object/from16 p8, v8

    invoke-direct/range {p2 .. p8}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v4, v0, Lxd/r0;->K:Landroidx/lifecycle/ViewModelLazy;

    const-string v2, "com.sec.android.app.launcher.prefs"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, v0, Lxd/r0;->Q:Landroid/content/SharedPreferences;

    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v2, v0, Lxd/r0;->S:Landroid/animation/AnimatorSet;

    const-string v2, "new_dex_welcome_dialog_shown"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lxd/r0;->T:Z

    return-void
.end method

.method public static final a(Lxd/r0;)I
    .locals 3

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lvd/d;->v()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    int-to-float v0, v0

    const v2, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz p0, :cond_1

    iget v1, p0, Lvd/d;->t:I

    :cond_1
    add-int/2addr v0, v1

    return v0
.end method

.method public static final b(Lxd/r0;)V
    .locals 3

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->O:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Lxd/v;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lxd/v;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Q:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Lxd/w;

    invoke-direct {v1, p0, v2}, Lxd/w;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final c(Lxd/r0;)V
    .locals 4

    iget-object v0, p0, Lxd/r0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "GestureResetHint"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    new-instance v3, Lxd/x;

    invoke-direct {v3, p0, v2}, Lxd/x;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    const-string v1, "GestureMoveHint"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Lxd/y;

    invoke-direct {v1, p0, v2}, Lxd/y;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    invoke-virtual {p0}, Lxd/r0;->n()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Lxd/a0;

    invoke-direct {v1, p0, v2}, Lxd/a0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->I:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Lxd/b0;

    invoke-direct {v1, p0, v2}, Lxd/b0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->M:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Lxd/c0;

    invoke-direct {v1, p0, v2}, Lxd/c0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->S:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Lxd/d0;

    invoke-direct {v1, p0, v2}, Lxd/d0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :goto_0
    return-void
.end method

.method public static final d(Lxd/r0;)V
    .locals 3

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->p:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNEED_DARK_NAVIGATIONBAR()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    iget-object v1, p0, Lxd/r0;->q:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v1, Lxd/g0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lxd/g0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public static final e(Lxd/r0;)V
    .locals 7

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->p:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lxd/j0;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lxd/j0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, p0, Lxd/r0;->L:Lyd/c;

    if-eqz v1, :cond_1

    check-cast v1, Lyd/b;

    iget-object v1, v1, Lyd/b;->x:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v2, Lxd/k0;

    invoke-direct {v2, p0, v0}, Lxd/k0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    :goto_0
    return-void
.end method

.method public static final f(Lxd/r0;)V
    .locals 4

    iget-object v0, p0, Lxd/r0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "TaskbarState"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v1, :cond_1

    iget-object v3, p0, Lxd/r0;->o:Lxd/f1;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    goto :goto_1

    :cond_1
    const-string p0, "taskbarContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_1
    if-eqz v0, :cond_3

    new-instance v1, Lxd/o0;

    invoke-direct {v1, p0, v2}, Lxd/o0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_3
    return-void
.end method

.method public static final g(Lxd/r0;)V
    .locals 5

    iget-object v0, p0, Lxd/r0;->e:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d023b

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const-string v2, "from(appContext)\n       \u2026out.welcome_dialog, null)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/app/AlertDialog$Builder;

    const v4, 0x7f14038b

    invoke-direct {v2, v0, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lxd/r0;->P:Landroid/app/AlertDialog;

    const v0, 0x7f0a0658

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "customLayout.findViewByI\u2026id.welcome_dialog_button)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lxd/r0;->P:Landroid/app/AlertDialog;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_0

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/view/Window;->setGravity(I)V

    const/16 v2, 0x7d8

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    :cond_0
    new-instance v1, Le2/a;

    const/16 v2, 0x14

    invoke-direct {v1, v2, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lxd/r0;->P:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lxd/r0;->T:Z

    iget-object v1, p0, Lxd/r0;->Q:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "new_dex_welcome_dialog_shown"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lxd/r0;->x:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-virtual {v1, v0}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v1, Lxd/p0;

    invoke-direct {v1, p0, v3}, Lxd/p0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final h(Lxd/r0;)V
    .locals 4

    iget-object v0, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    const/4 v1, 0x0

    const-string v2, "navigationBarButtonsLayout"

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v3, 0x5

    if-eq v0, v3, :cond_1

    iget-object p0, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->f()V

    goto :goto_0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public static s(Lxd/r0;IZI)V
    .locals 10

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->u:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :cond_1
    move v3, p1

    :goto_0
    and-int/lit8 p1, p3, 0x2

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p1, v1, :cond_2

    move v4, v1

    goto :goto_1

    :cond_2
    move v4, v0

    :goto_1
    and-int/lit8 p1, p3, 0x4

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->I:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p1, v1, :cond_3

    move v5, v1

    goto :goto_2

    :cond_3
    move v5, v0

    :goto_2
    and-int/lit8 p1, p3, 0x8

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_3

    :cond_4
    move p1, v0

    :goto_3
    and-int/lit8 v1, p3, 0x10

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->G:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    move v7, v1

    goto :goto_4

    :cond_5
    move v7, v0

    :goto_4
    and-int/lit8 p3, p3, 0x20

    if-eqz p3, :cond_7

    iget-object p2, p0, Lxd/r0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    const-string p3, "MoreTaskVisible"

    invoke-static {p2, p3}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-interface {p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    goto :goto_5

    :cond_6
    move v8, v0

    goto :goto_6

    :cond_7
    :goto_5
    move v8, p2

    :goto_6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "updateLayout() [count="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ",gesture="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, ",hint="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, ",floating="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, ",wide="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ",isMoreTaskButton="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p3, "]"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p2

    iget-object v2, p2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz v2, :cond_8

    iget-object p2, p0, Lxd/r0;->z:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getSearcleAvailable()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    move v6, p1

    invoke-virtual/range {v2 .. v9}, Lvd/d;->V(IZZZIZZ)V

    :cond_8
    if-eqz p1, :cond_b

    iget-object p1, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_b

    check-cast p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Lvd/d;->v()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-eqz p0, :cond_9

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :cond_9
    int-to-float p0, v0

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p0, p2

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    goto :goto_7

    :cond_a
    const-string p0, "taskbarContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_b
    :goto_7
    return-void
.end method


# virtual methods
.method public final adjustLayout(Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;)V
    .locals 3

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->getRunningCount()I

    move-result v0

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->v:Landroidx/databinding/ObservableField;

    invoke-virtual {v1}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->getTotalCount()I

    move-result v0

    if-le v1, v0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->getTotalCount()I

    move-result v1

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskbar/LayoutAdjustInfo;->getMoreButtonVisible()Z

    move-result p1

    const/16 v0, 0x1e

    invoke-static {p0, v1, p1, v0}, Lxd/r0;->s(Lxd/r0;IZI)V

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lvd/d;->z()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    :cond_2
    move-object p1, v0

    :goto_0
    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lvd/d;->A()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "adjustLayout: iconSize = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " iconWidth = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lxd/r0;->r()V

    return-void
.end method

.method public final changeState(Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 8

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v0, v0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_f

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$WidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$WidgetList;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    :goto_1
    if-eqz v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Grid;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    :goto_2
    if-eqz v0, :cond_3

    move v0, v2

    goto :goto_3

    :cond_3
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$OpenFolder;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    :goto_3
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const-string v6, "dividerView"

    if-eqz v0, :cond_7

    iget-object v0, p0, Lxd/r0;->D:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    cmpg-float v0, v0, v3

    if-nez v0, :cond_4

    move v0, v2

    goto :goto_4

    :cond_4
    move v0, v4

    :goto_4
    if-nez v0, :cond_a

    iget-object v0, p0, Lxd/r0;->D:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    mul-float v7, p2, v5

    sub-float/2addr v5, v7

    invoke-virtual {v0, v5}, Landroid/view/View;->setAlpha(F)V

    goto :goto_6

    :cond_5
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    iget-object v0, p0, Lxd/r0;->D:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    cmpg-float v0, v0, v5

    if-nez v0, :cond_8

    move v0, v2

    goto :goto_5

    :cond_8
    move v0, v4

    :goto_5
    if-nez v0, :cond_a

    iget-object v0, p0, Lxd/r0;->D:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_9

    mul-float/2addr v5, p2

    invoke-virtual {v0, v5}, Landroid/view/View;->setAlpha(F)V

    goto :goto_6

    :cond_9
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_a
    :goto_6
    iget-object v0, p0, Lxd/r0;->D:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v1

    cmpg-float v1, v1, v3

    if-nez v1, :cond_b

    goto :goto_7

    :cond_b
    move v2, v4

    :goto_7
    if-eqz v2, :cond_c

    const/16 v4, 0x8

    :cond_c
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v0, p1, p2}, Lcom/honeyspace/sdk/Honey;->changeState(Lcom/honeyspace/sdk/HoneyState;F)V

    goto :goto_8

    :cond_d
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_e
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_f
    return-void
.end method

.method public final configurationChanged(Landroid/content/res/Configuration;)V
    .locals 10

    const-string v0, "config"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lxd/r0;->N:Lcom/honeyspace/common/utils/ConfigChecker;

    const-string v1, "configChecker"

    const/4 v2, 0x0

    if-eqz v0, :cond_f

    invoke-virtual {v0, p1}, Lcom/honeyspace/common/utils/ConfigChecker;->isDarkModeChanged(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v3, "onDarkModeChanged()"

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, p0, Lxd/r0;->taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide()V

    iget-object v3, p0, Lxd/r0;->taskbarStashTips:Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->hide()V

    iget-object v3, p0, Lxd/r0;->taskbarRecentTips:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->hide()V

    invoke-virtual {p0}, Lxd/r0;->j()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lxd/u;

    invoke-direct {v7, p0, v2}, Lxd/u;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_0
    const-string p0, "taskbarRecentTips"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    const-string p0, "taskbarStashTips"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    const-string p0, "taskbarTips"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    :goto_0
    iget-object v3, p0, Lxd/r0;->N:Lcom/honeyspace/common/utils/ConfigChecker;

    if-eqz v3, :cond_e

    invoke-virtual {v3, p1}, Lcom/honeyspace/common/utils/ConfigChecker;->invoke(Landroid/content/res/Configuration;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {p0}, Lxd/r0;->n()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_6

    iget-object v1, p0, Lxd/r0;->w:Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->setConfigChanging(Z)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4

    new-instance v5, Lhc/c;

    const/16 v6, 0x10

    invoke-direct {v5, v6, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v1, v2, v5, v4, v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->invokeLayoutFinished$default(Landroid/view/View;Lkotlinx/coroutines/Job;Lum/a;ILjava/lang/Object;)V

    :cond_4
    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-ne v1, v4, :cond_5

    goto :goto_1

    :cond_5
    move v4, v3

    :goto_1
    invoke-virtual {p0, v4}, Lxd/r0;->t(Z)V

    :cond_6
    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->d()Lvd/d;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lvd/d;->Y()V

    :cond_7
    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->k()V

    invoke-virtual {p0}, Lxd/r0;->m()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iget-object v4, p0, Lxd/r0;->A:Ltd/a;

    invoke-virtual {v4, v1}, Ltd/a;->c(F)V

    const/16 v1, 0x3f

    invoke-static {p0, v3, v3, v1}, Lxd/r0;->s(Lxd/r0;IZI)V

    if-nez v0, :cond_8

    invoke-virtual {p0}, Lxd/r0;->r()V

    :cond_8
    iget-object v0, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->a(Landroid/content/res/Configuration;)V

    iget-object v0, p0, Lxd/r0;->J:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->j(Landroid/content/res/Configuration;)V

    iget-object v0, p0, Lxd/r0;->G:Lxd/d;

    if-eqz v0, :cond_a

    invoke-virtual {v0, p1}, Lxd/d;->e(Landroid/content/res/Configuration;)V

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_d

    iget p1, p1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    if-nez p1, :cond_9

    iget-object p0, p0, Lxd/r0;->j:Lxd/m;

    invoke-virtual {p0}, Lxd/m;->b()V

    goto :goto_2

    :cond_9
    iget-object p0, p0, Lxd/r0;->n:Lxd/x0;

    invoke-virtual {p0}, Lxd/x0;->b()V

    goto :goto_2

    :cond_a
    const-string p0, "navigationBarContextualLayout"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_b
    const-string p0, "navigationBarGesturesLayout"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_c
    const-string p0, "navigationBarButtonsLayout"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_d
    :goto_2
    return-void

    :cond_e
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_f
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final createView()Landroid/view/View;
    .locals 20

    move-object/from16 v8, p0

    const-string v0, "createView()"

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d0097

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static {v0, v1, v9, v10}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lud/a;

    const-string v0, "this"

    invoke-static {v7, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskBar"

    iget-object v6, v7, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-static {v6, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navbarButtonContainer"

    iget-object v5, v7, Lud/a;->m:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    invoke-static {v5, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v8, Lxd/r0;->w:Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    invoke-virtual {v0, v6, v5}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->setUp(Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v7, v8}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lvd/e;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->f()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->k()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-result-object v4

    iget-object v11, v8, Lxd/r0;->A:Ltd/a;

    invoke-direct {v1, v2, v3, v4, v11}, Lvd/e;-><init>(Landroid/content/Context;ZLcom/honeyspace/ui/common/dex/CombinedDexInfo;Ltd/a;)V

    iget-object v1, v1, Lvd/e;->b:Lvd/d;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    invoke-virtual {v7, v0}, Lud/a;->c(Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;)V

    iget-object v0, v8, Lxd/r0;->locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    if-eqz v0, :cond_1b

    iget-object v1, v7, Lud/a;->t:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarRoot;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarRoot;->setLocatedAppBouncing(Lcom/honeyspace/ui/common/LocatedAppBouncing;)V

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    invoke-virtual {v6, v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->setLayoutInfo(Lvd/d;)V

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    invoke-virtual {v6, v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->setFloating(Lkotlinx/coroutines/flow/StateFlow;)V

    new-instance v0, Lxd/p;

    invoke-direct {v0, v8, v10}, Lxd/p;-><init>(Lxd/r0;I)V

    invoke-virtual {v6, v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->setGestureProgress(Lum/c;)V

    new-instance v0, Lxd/p;

    const/4 v4, 0x1

    invoke-direct {v0, v8, v4}, Lxd/p;-><init>(Lxd/r0;I)V

    invoke-virtual {v6, v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->setVisibilityChanged(Lum/c;)V

    iput-object v6, v8, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    iget-object v0, v8, Lxd/r0;->k:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-virtual {v6, v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->setup(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V

    iget-object v0, v8, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v0, :cond_1a

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ly0/n0;->b(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lxd/n0;

    invoke-direct {v14, v8, v9}, Lxd/n0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_0
    new-instance v1, Lu9/g;

    invoke-direct {v1, v0, v8, v4}, Lu9/g;-><init>(Landroid/view/View;Lcom/honeyspace/common/log/LogTag;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :goto_0
    iget-object v0, v7, Lud/a;->e:Landroid/widget/LinearLayout;

    const-string v1, "divider"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v8, Lxd/r0;->D:Landroid/widget/LinearLayout;

    iput-object v5, v8, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    iget-object v0, v7, Lud/a;->n:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    const-string v1, "navbarGestureContainer"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v8, Lxd/r0;->J:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    iget-object v0, v7, Lud/a;->l:Landroid/widget/FrameLayout;

    const-string v1, "leftRemoteview"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v8, Lxd/r0;->H:Landroid/widget/FrameLayout;

    iget-object v0, v7, Lud/a;->p:Landroid/widget/FrameLayout;

    const-string v1, "rightRemoteview"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v8, Lxd/r0;->I:Landroid/widget/FrameLayout;

    iget-object v0, v7, Lud/a;->i:Landroid/widget/ImageView;

    const-string v1, "floatingAllAppsButton"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v8, Lxd/r0;->E:Landroid/widget/ImageView;

    iget-object v1, v8, Lxd/r0;->s:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080161

    invoke-virtual {v1, v2, v9}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const-string v2, "context.resources.getDra\u2026           null\n        )"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    sget-object v2, Lcom/honeyspace/sdk/source/entity/ThemeItem;->TASKBAR_ALL_APPS_LIGHT:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    sget-object v11, Lcom/honeyspace/sdk/source/entity/ThemeItem;->TASKBAR_ALL_APPS_DARK:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v1, v11}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "getThemeAppsBtnDrawable light="

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v12, ", dark="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v11, Landroid/graphics/drawable/LayerDrawable;

    new-array v12, v3, [Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v13, 0x7f080164

    invoke-virtual {v2, v13, v9}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :cond_2
    aput-object v2, v12, v10

    if-nez v1, :cond_3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080162

    invoke-virtual {v1, v2, v9}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_3
    aput-object v1, v12, v4

    invoke-direct {v11, v12}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    move-object v1, v11

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->n()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v8, Lxd/r0;->E:Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f130042

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_4
    const-string v0, "allAppsButton"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_5
    :goto_2
    iget-object v0, v7, Lud/a;->r:Landroid/view/View;

    iput-object v0, v8, Lxd/r0;->M:Landroid/view/View;

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->o()V

    const-string v0, "HotseatCount"

    iget-object v1, v8, Lxd/r0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->z:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v11, Lxd/e0;

    invoke-direct {v11, v8, v9}, Lxd/e0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2, v11}, Lkotlinx/coroutines/flow/FlowKt;->flowCombine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_6
    const-string v0, "HistoryCount"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_7

    const-string v2, "RunningCount"

    invoke-static {v1, v2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    new-instance v2, Lp8/b;

    invoke-direct {v2, v8, v9, v3}, Lp8/b;-><init>(Lcom/honeyspace/common/log/LogTag;Lkotlin/coroutines/Continuation;I)V

    invoke-static {v0, v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->flowCombine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_7
    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->u:Landroidx/lifecycle/MutableLiveData;

    new-instance v1, Lxd/p;

    invoke-direct {v1, v8, v3}, Lxd/p;-><init>(Lxd/r0;I)V

    new-instance v2, Lcom/honeyspace/ui/common/d;

    const/16 v3, 0x11

    invoke-direct {v2, v3, v1}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v0, v8, v2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_RECENT_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    iget-object v1, v8, Lxd/r0;->q:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v1, Lxd/f0;

    invoke-direct {v1, v8, v9}, Lxd/f0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->h()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_REALTIME_BLUR()Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object v0, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getScreenInches(Landroid/content/Context;)D

    move-result-wide v0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_8

    move v0, v4

    goto :goto_3

    :cond_8
    move v0, v10

    :goto_3
    new-instance v1, Landroid/view/SemBlurInfo$Builder;

    invoke-direct {v1, v10}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    if-eqz v0, :cond_9

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0b0040

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    goto :goto_4

    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0b0041

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    :goto_4
    invoke-virtual {v1, v0}, Landroid/view/SemBlurInfo$Builder;->setRadius(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0600bd

    invoke-static {v1, v2}, Ln0/g;->b(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/SemBlurInfo$Builder;->setBackgroundColor(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object v0

    const-string v1, "Builder(SemBlurInfo.BLUR\u2026\n                .build()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v8, Lxd/r0;->M:Landroid/view/View;

    if-eqz v1, :cond_b

    invoke-virtual {v1, v0}, Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    goto :goto_5

    :cond_a
    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->h()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_REALTIME_BLUR()Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, v8, Lxd/r0;->M:Landroid/view/View;

    if-eqz v0, :cond_b

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0600be

    invoke-static {v1, v2}, Ln0/g;->b(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_b
    :goto_5
    new-instance v0, Lxd/d;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    iget-object v14, v8, Lxd/r0;->y:Ln8/e;

    iget-object v1, v7, Lud/a;->k:Landroid/widget/FrameLayout;

    const-string v2, "leftContextualButton"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v7, Lud/a;->o:Landroid/widget/FrameLayout;

    const-string v3, "rightContextualButton"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v8, Lxd/r0;->H:Landroid/widget/FrameLayout;

    if-eqz v3, :cond_19

    iget-object v15, v8, Lxd/r0;->I:Landroid/widget/FrameLayout;

    if-eqz v15, :cond_18

    move-object v11, v0

    move-object/from16 v19, v15

    move-object v15, v7

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    invoke-direct/range {v11 .. v19}, Lxd/d;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ln8/e;Lud/a;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    iput-object v0, v8, Lxd/r0;->G:Lxd/d;

    iget-object v0, v8, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    const-string v11, "navigationBarButtonsLayout"

    if-eqz v0, :cond_17

    iget-object v2, v8, Lxd/r0;->taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    const-string v12, "taskbarTips"

    if-eqz v2, :cond_16

    iget-object v3, v8, Lxd/r0;->taskbarRecentTips:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    const-string v13, "taskbarRecentTips"

    if-eqz v3, :cond_15

    iget-object v14, v8, Lxd/r0;->i:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v15, v8, Lxd/r0;->j:Lxd/m;

    iget-object v1, v8, Lxd/r0;->l:Ltd/b;

    move-object/from16 v16, v1

    move-object/from16 v1, p0

    move v9, v4

    move-object v4, v14

    move-object v14, v5

    move-object v5, v15

    move-object v15, v6

    move-object/from16 v6, v16

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->d(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;Ltd/b;)V

    iget-object v0, v8, Lxd/r0;->J:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    if-eqz v0, :cond_14

    iget-object v2, v8, Lxd/r0;->taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    if-eqz v2, :cond_13

    iget-object v3, v8, Lxd/r0;->i:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v4, v8, Lxd/r0;->j:Lxd/m;

    iget-object v5, v8, Lxd/r0;->l:Ltd/b;

    move-object/from16 v1, p0

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->l(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;Ltd/b;)V

    iget-object v0, v8, Lxd/r0;->G:Lxd/d;

    if-eqz v0, :cond_12

    iget-object v2, v8, Lxd/r0;->taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    if-eqz v2, :cond_11

    iget-object v3, v8, Lxd/r0;->taskbarRecentTips:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    if-eqz v3, :cond_10

    iget-object v4, v8, Lxd/r0;->i:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v5, v8, Lxd/r0;->j:Lxd/m;

    iget-object v6, v8, Lxd/r0;->l:Ltd/b;

    iget-object v12, v8, Lxd/r0;->n:Lxd/x0;

    move-object/from16 v1, p0

    move-object v13, v7

    move-object v7, v12

    invoke-virtual/range {v0 .. v7}, Lxd/d;->h(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;Ltd/b;Lxd/x0;)V

    invoke-virtual {v13}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Ly0/y0;->e(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-virtual {v0}, Landroid/view/View;->isLayoutRequested()Z

    move-result v2

    if-nez v2, :cond_f

    new-instance v0, Lyd/b;

    invoke-virtual {v13}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->k()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-result-object v4

    invoke-direct {v0, v2, v13, v3, v4}, Lyd/b;-><init>(Landroid/view/View;Lud/a;Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V

    iput-object v0, v8, Lxd/r0;->L:Lyd/c;

    invoke-virtual {v0}, Lyd/b;->b()V

    new-instance v0, Lxd/n;

    invoke-direct {v0, v8, v10}, Lxd/n;-><init>(Lxd/r0;I)V

    invoke-virtual {v14, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    new-instance v0, Lxd/n;

    invoke-direct {v0, v8, v9}, Lxd/n;-><init>(Lxd/r0;I)V

    invoke-virtual {v15, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-virtual {v8, v10, v9}, Lxd/r0;->p(IZ)V

    invoke-static/range {p0 .. p0}, Lxd/r0;->f(Lxd/r0;)V

    invoke-static/range {p0 .. p0}, Lxd/r0;->b(Lxd/r0;)V

    invoke-static/range {p0 .. p0}, Lxd/r0;->c(Lxd/r0;)V

    invoke-static/range {p0 .. p0}, Lxd/r0;->e(Lxd/r0;)V

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->X:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v2, Lxd/h0;

    const/4 v3, 0x0

    invoke-direct {v2, v8, v3}, Lxd/h0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object v0, v8, Lxd/r0;->u:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/IconSource;->getIconCacheResetForTaskbar()Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object v0

    new-instance v2, Lxd/t;

    invoke-direct {v2, v8, v3}, Lxd/t;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-boolean v0, v8, Lxd/r0;->T:Z

    if-nez v0, :cond_c

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->n()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static/range {p0 .. p0}, Lxd/r0;->g(Lxd/r0;)V

    :cond_c
    iget-object v0, v8, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v0, :cond_e

    new-instance v2, Landroid/support/v4/media/j;

    const/4 v3, 0x7

    invoke-direct {v2, v8, v13, v3}, Landroid/support/v4/media/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->h()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->g()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v2, Lxd/q;

    const/4 v3, 0x0

    invoke-direct {v2, v8, v3}, Lxd/q;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_FLOATING_TASKBAR()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual/range {p0 .. p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->c()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v2, Lxd/r;

    invoke-direct {v2, v8, v3}, Lxd/r;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_d
    invoke-static/range {p0 .. p0}, Lxd/r0;->d(Lxd/r0;)V

    iget-object v3, v8, Lxd/r0;->v:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility$default(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;ZJILjava/lang/Object;)V

    goto :goto_6

    :cond_e
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_f
    new-instance v2, Lf/g;

    const/4 v3, 0x3

    invoke-direct {v2, v8, v13, v3}, Lf/g;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :goto_6
    invoke-virtual {v13}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_10
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_11
    const/4 v0, 0x0

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_12
    const/4 v0, 0x0

    const-string v1, "navigationBarContextualLayout"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_13
    const/4 v0, 0x0

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_14
    const/4 v0, 0x0

    const-string v1, "navigationBarGesturesLayout"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_15
    move-object v0, v9

    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_16
    move-object v0, v9

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_17
    move-object v0, v9

    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_18
    move-object v0, v9

    const-string v1, "rightRemoteViewContainer"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_19
    move-object v0, v9

    const-string v1, "leftRemoteViewContainer"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1a
    move-object v0, v9

    const-string v1, "taskbarContainer"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1b
    move-object v0, v9

    const-string v1, "locatedAppBouncing"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lxd/r0;->B:Ljava/lang/String;

    return-object p0
.end method

.method public final i(Z)V
    .locals 11

    iget-object v0, p0, Lxd/r0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "TaskbarState"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->p:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    const/4 v3, 0x0

    const-string v4, "navigationBarButtonsLayout"

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v5, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    cmpl-float v0, v0, v5

    if-lez v0, :cond_3

    move v0, v1

    goto :goto_1

    :cond_2
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_3
    move v0, v2

    :goto_1
    iget-object v6, p0, Lxd/r0;->S:Landroid/animation/AnimatorSet;

    invoke-virtual {v6}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v6}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_4
    iget-object v7, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    const-string v8, "taskbarContainer"

    if-eqz v7, :cond_12

    invoke-virtual {v7}, Landroid/view/View;->getTranslationX()F

    move-result v7

    if-eqz v0, :cond_9

    iget-object v9, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v9, :cond_8

    invoke-virtual {v9}, Landroid/view/View;->getRight()I

    move-result v9

    iget-object v10, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v10, :cond_7

    invoke-virtual {v10}, Landroid/view/View;->getLeft()I

    move-result v10

    if-le v9, v10, :cond_9

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v9

    iget-object v9, v9, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Q:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v9}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    if-eqz v9, :cond_9

    iget-object v0, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    iget-object v4, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v4

    goto :goto_2

    :cond_5
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_6
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_8
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_9
    if-eqz v0, :cond_e

    iget-object v0, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget-object v9, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v9, :cond_c

    invoke-virtual {v9}, Landroid/view/View;->getLeft()I

    move-result v9

    if-le v0, v9, :cond_e

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Q:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget-object v4, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    :goto_2
    sub-int/2addr v0, v4

    int-to-float v5, v0

    goto :goto_3

    :cond_a
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_b
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_c
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_d
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_e
    :goto_3
    if-nez p1, :cond_10

    iget-object p1, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz p1, :cond_f

    invoke-virtual {p1, v5}, Landroid/view/View;->setTranslationX(F)V

    iput-boolean v2, p0, Lxd/r0;->R:Z

    return-void

    :cond_f
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_10
    iget-object p1, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz p1, :cond_11

    sget-object v0, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    const/4 v3, 0x2

    new-array v3, v3, [F

    aput v7, v3, v2

    aput v5, v3, v1

    invoke-static {p1, v0, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-instance v0, Lm6/s;

    const/16 v1, 0xc

    invoke-direct {v0, v1, p0}, Lm6/s;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v6, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {v6}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :cond_11
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_12
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_13
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final j()V
    .locals 3

    iget-object v0, p0, Lxd/r0;->P:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_2

    iget-object v0, p0, Lxd/r0;->P:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lxd/r0;->P:Landroid/app/AlertDialog;

    :cond_2
    return-void
.end method

.method public final k()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;
    .locals 0

    iget-object p0, p0, Lxd/r0;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "combinedDexInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;
    .locals 0

    iget-object p0, p0, Lxd/r0;->K:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    return-object p0
.end method

.method public final m()V
    .locals 14

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x6

    const-string v3, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams"

    const-string v4, "taskbarContainer"

    const/4 v5, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v0, :cond_1

    const-string v4, "initFloatingTaskbar()"

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    invoke-static {v4, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v4, v2}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz v2, :cond_6

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->u:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v3, :cond_0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :cond_0
    const-string v1, "taskbarViewModel.totalCount.value ?: 0"

    invoke-static {v3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v6, v2

    invoke-virtual/range {v6 .. v13}, Lvd/d;->V(IZZZIZZ)V

    invoke-virtual {v2}, Lvd/d;->v()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    new-instance v2, Lxd/s;

    invoke-direct {v2, p0, v4, v0, v5}, Lxd/s;-><init>(Lxd/r0;Landroid/widget/RelativeLayout$LayoutParams;Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    goto :goto_2

    :cond_1
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_2
    iget-object v0, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v0, :cond_8

    const-string v6, "initDefaultTaskbar()"

    invoke-static {p0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v6, p0, Lxd/r0;->z:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    invoke-static {v7, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v3

    const v8, 0x7f0a05e0

    if-eqz v3, :cond_3

    invoke-virtual {v3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    goto :goto_0

    :cond_3
    move-object v3, v5

    :goto_0
    if-nez v3, :cond_4

    goto :goto_1

    :cond_4
    iput v6, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    :goto_1
    invoke-virtual {v7, v2, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/4 v2, -0x1

    iput v2, v7, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iput v1, v7, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v1, :cond_7

    iget-boolean v1, v1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    iget-object v2, p0, Lxd/r0;->m:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-interface {v2, v6, v1}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->updateTaskbarState(IZ)V

    iget-object p0, p0, Lxd/r0;->L:Lyd/c;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lyd/c;->b()V

    :cond_5
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/view/View;->setTranslationY(F)V

    :cond_6
    :goto_2
    return-void

    :cond_7
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_8
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method public final n()Z
    .locals 0

    invoke-virtual {p0}, Lxd/r0;->k()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final o()V
    .locals 13

    const-string v0, "rebuildChild()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "taskbarContainer"

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/Honey;

    iget-object v4, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v4, :cond_0

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, p0, Lxd/r0;->r:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v4}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    goto :goto_1

    :cond_2
    sget-object v4, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    :goto_1
    iget-object v5, p0, Lxd/r0;->p:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v5, v1, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v1

    const/4 v4, 0x0

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v8

    const/4 v6, 0x0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v5, p0

    invoke-static/range {v5 .. v11}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v5, -0x2

    if-eqz v0, :cond_4

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v7, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v7, :cond_3

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v8, 0x1

    invoke-virtual {v7, v0, v8, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    :goto_2
    iget-object v0, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->p:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v2, "create RunningTaskPot"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v7, 0x0

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v6, p0

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    goto :goto_3

    :cond_5
    const-string v3, "create HistoryPot"

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HISTORY:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v6

    const/16 v7, 0xb

    invoke-virtual {p0, v2, v3, v7, v6}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    :goto_3
    if-eqz v2, :cond_6

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    invoke-virtual {v0, v2, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    const/16 v0, 0x3f

    invoke-static {p0, v4, v4, v0}, Lxd/r0;->s(Lxd/r0;IZI)V

    invoke-virtual {p0}, Lxd/r0;->r()V

    return-void

    :cond_7
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final onCreate()V
    .locals 3

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onCreate()V

    new-instance v0, Lcom/honeyspace/common/utils/ConfigChecker;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    const-string v2, "context.resources.configuration"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/ConfigChecker;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lxd/r0;->N:Lcom/honeyspace/common/utils/ConfigChecker;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/android/systemui/navigationbar/BasicRuneWrapper;->NAVBAR_ENABLED:Z

    return-void
.end method

.method public final onDestroy()V
    .locals 3

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->u:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v0, p0, Lxd/r0;->L:Lyd/c;

    if-eqz v0, :cond_0

    check-cast v0, Lyd/b;

    iget-object v1, v0, Lyd/c;->e:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/FrameLayout;

    if-nez v2, :cond_0

    iget-object v0, v0, Lyd/b;->o:Landroid/content/Context;

    const-class v2, Landroid/view/WindowManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    :cond_0
    iget-object v0, p0, Lxd/r0;->w:Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->release()V

    iget-object v0, p0, Lxd/r0;->G:Lxd/d;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lxd/d;->u:Lcom/android/systemui/shared/rotation/RotationButtonController;

    invoke-virtual {v0}, Lcom/android/systemui/shared/rotation/RotationButtonController;->onDestroy()V

    invoke-virtual {p0}, Lxd/r0;->j()V

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onDestroy()V

    return-void

    :cond_1
    const-string p0, "navigationBarContextualLayout"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final p(IZ)V
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f060688

    invoke-virtual {p2, v1, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p2

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f06068a

    invoke-virtual {p2, v1, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p2

    :goto_1
    iget-object p0, p0, Lxd/r0;->M:Landroid/view/View;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_3

    instance-of v1, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_2

    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    :cond_2
    if-eqz v0, :cond_3

    const p0, 0xffffff

    and-int/2addr p0, p2

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_3
    return-void
.end method

.method public final q()V
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060689

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v0

    iget-object p0, p0, Lxd/r0;->M:Landroid/view/View;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_1

    instance-of v1, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_0

    move-object v2, p0

    check-cast v2, Landroid/graphics/drawable/GradientDrawable;

    :cond_0
    if-eqz v2, :cond_1

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_1
    return-void
.end method

.method public final r()V
    .locals 13

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lvd/d;->z()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lvd/d;->A()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v1

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "updateChildData: iconSize = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " iconWidth = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/Honey;

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lvd/d;->A()I

    move-result v3

    goto :goto_3

    :cond_2
    move v3, v4

    :goto_3
    iget-object v5, p0, Lxd/r0;->w:Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    invoke-virtual {v5, v3}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->setItemWidth(I)V

    new-instance v3, Lcom/honeyspace/sdk/HoneyData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v7

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Integer;

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v6

    iget-object v6, v6, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz v6, :cond_3

    invoke-virtual {v6}, Lvd/d;->z()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_4

    :cond_3
    move-object v6, v1

    :goto_4
    aput-object v6, v5, v4

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Lvd/d;->A()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_5

    :cond_4
    move-object v4, v1

    :goto_5
    const/4 v6, 0x1

    aput-object v4, v5, v6

    invoke-static {v5}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0xc

    const/4 v12, 0x0

    move-object v6, v3

    invoke-direct/range {v6 .. v12}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/Honey;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    goto :goto_2

    :cond_5
    return-void
.end method

.method public final refresh(I)V
    .locals 3

    const-string v0, "refresh()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lxd/r0;->folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "context.resources"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/model/FolderStyle;->initBackgroundData(Landroid/content/res/Resources;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->refresh(I)V

    goto :goto_1

    :cond_2
    return-void

    :cond_3
    const-string p0, "folderStyle"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final t(Z)V
    .locals 4

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->d0:Landroidx/databinding/ObservableField;

    if-eqz p1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableField;->set(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->l()V

    iget-object v0, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    const-string v1, "navigationBarButtonsLayout"

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->e(Z)V

    iget-object v0, p0, Lxd/r0;->G:Lxd/d;

    const-string v3, "navigationBarContextualLayout"

    if-eqz v0, :cond_5

    iput-boolean p1, v0, Lxd/d;->B:Z

    iget-object p1, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->f()V

    iget-object p1, p0, Lxd/r0;->J:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->p()V

    iget-object p1, p0, Lxd/r0;->G:Lxd/d;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lxd/d;->k()V

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->I:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    iput-boolean v0, p0, Lxd/r0;->R:Z

    :cond_1
    return-void

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    const-string p0, "navigationBarGesturesLayout"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_6
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final u()V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lxd/r0;->n:Lxd/x0;

    iget-object v2, v1, Lxd/x0;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    :cond_0
    iget-object v2, v0, Lxd/r0;->H:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    if-eqz v2, :cond_b

    iget-object v4, v0, Lxd/r0;->I:Landroid/widget/FrameLayout;

    if-eqz v4, :cond_a

    iput-object v2, v1, Lxd/x0;->g:Landroid/widget/FrameLayout;

    iput-object v4, v1, Lxd/x0;->h:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Lxd/x0;->d()Z

    iget-object v2, v1, Lxd/x0;->g:Landroid/widget/FrameLayout;

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    new-instance v5, Lxd/t0;

    invoke-direct {v5, v4}, Lxd/t0;-><init>(I)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    iget-object v2, v1, Lxd/x0;->h:Landroid/widget/FrameLayout;

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    new-instance v6, Lxd/t0;

    invoke-direct {v6, v5}, Lxd/t0;-><init>(I)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    invoke-virtual {v1, v4}, Lxd/x0;->c(I)Ltd/f;

    move-result-object v2

    invoke-virtual {v1, v5}, Lxd/x0;->c(I)Ltd/f;

    move-result-object v6

    iget-object v7, v1, Lxd/x0;->a:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0704e2

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v7

    iget-object v8, v1, Lxd/x0;->b:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    if-eqz v2, :cond_5

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->isNavigationGesture()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-virtual {v1}, Lxd/x0;->d()Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_0

    :cond_3
    move v9, v4

    goto :goto_1

    :cond_4
    :goto_0
    move v9, v5

    :goto_1
    if-eqz v9, :cond_5

    iget-object v9, v2, Ltd/f;->d:Landroid/view/View;

    invoke-virtual {v9, v4, v7, v4, v7}, Landroid/view/View;->setPadding(IIII)V

    iget-object v9, v1, Lxd/x0;->g:Landroid/widget/FrameLayout;

    invoke-static {v9}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v10

    invoke-static {v10}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Ltd/e;

    invoke-direct {v14, v2, v9, v3}, Ltd/e;-><init>(Ltd/f;Landroid/widget/FrameLayout;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    :cond_5
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lxd/u0;

    invoke-direct {v12, v1, v3}, Lxd/u0;-><init>(Lxd/x0;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_2
    if-eqz v6, :cond_7

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->isNavigationGesture()Z

    move-result v2

    if-eqz v2, :cond_6

    move v2, v4

    goto :goto_3

    :cond_6
    move v2, v5

    :goto_3
    if-eqz v2, :cond_7

    iget-object v2, v6, Ltd/f;->d:Landroid/view/View;

    invoke-virtual {v2, v4, v7, v4, v7}, Landroid/view/View;->setPadding(IIII)V

    iget-object v2, v1, Lxd/x0;->h:Landroid/widget/FrameLayout;

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v7

    invoke-static {v7}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v11, Ltd/e;

    invoke-direct {v11, v6, v2, v3}, Ltd/e;-><init>(Ltd/f;Landroid/widget/FrameLayout;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_4

    :cond_7
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lxd/v0;

    invoke-direct {v9, v1, v3}, Lxd/v0;-><init>(Lxd/x0;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_4
    iget-object v2, v0, Lxd/r0;->G:Lxd/d;

    const-string v6, "navigationBarContextualLayout"

    if-eqz v2, :cond_9

    invoke-virtual {v2, v5}, Lxd/d;->i(Z)Z

    move-result v2

    iget-object v0, v0, Lxd/r0;->G:Lxd/d;

    if-eqz v0, :cond_8

    invoke-virtual {v0, v4}, Lxd/d;->i(Z)Z

    move-result v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    invoke-static {v4}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lxd/w0;

    invoke-direct {v8, v2, v1, v0, v3}, Lxd/w0;-><init>(ZLxd/x0;ZLkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_8
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_9
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_a
    const-string v0, "rightRemoteViewContainer"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_b
    const-string v0, "leftRemoteViewContainer"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method
