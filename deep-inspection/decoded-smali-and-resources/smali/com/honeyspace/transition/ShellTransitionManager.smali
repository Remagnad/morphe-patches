.class public final Lcom/honeyspace/transition/ShellTransitionManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;,
        Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;,
        Lcom/honeyspace/transition/ShellTransitionManager$Companion;,
        Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;,
        Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;,
        Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;,
        Lcom/honeyspace/transition/ShellTransitionManager$WhenMappings;
    }
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field

.field private static final ACTIVITY_ALIAS_TARGET_ACTIVITY_NAME:Ljava/lang/String; = "com.sec.android.app.launcher.Launcher"

.field private static final ANIMATION_MIN_PROGRESS:F = 0.3f

.field public static final CONTROL_REMOTE_APP_TRANSITION_PERMISSION:Ljava/lang/String; = "android.permission.CONTROL_REMOTE_APP_TRANSITION_ANIMATIONS"

.field public static final Companion:Lcom/honeyspace/transition/ShellTransitionManager$Companion;

.field private static final ENABLE_SHELL_TRANSITIONS:Z

.field private static final FORCE_LAUNCH_TASK_ON_HOME:Ljava/lang/String; = "android.activity.forceLaunchTaskOnHome"

.field private static final INVALID_TASK_ID:I = -0x1

.field private static final KEY_REMOTE_TRANSITION:Ljava/lang/String; = "remote_transition"

.field private static final LAUNCHER_COMPONENT_NAME:Landroid/content/ComponentName;

.field private static final LAUNCHER_PACKAGE_NAME:Ljava/lang/String; = "com.sec.android.app.launcher"

.field private static final ONE_UI_VERSION_5_1_1_SEM_PLATFORM_INT:I = 0x224d4

.field private static final STAGE_POSITION_UNDEFINED:I = -0x1

.field private static final transitionRunning:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private appCloseDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

.field private appCloseRunner:Lcom/honeyspace/transition/ShellAnimationRunner;

.field private appCloseTransition:Landroid/window/RemoteTransition;

.field private cancelCloseTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;

.field private closeGestureTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

.field private final contentsAnimator:Lcom/honeyspace/transition/anim/ContentsAnimator;

.field private final context:Landroid/content/Context;

.field private final displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

.field private final factory$delegate:Lmm/d;

.field private homePipDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

.field private isRunningGestureTransition:Z

.field private lifecycleObserver:Landroidx/lifecycle/LifecycleObserver;

.field private final mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

.field private final pendingIntent:Landroid/app/PendingIntent;

.field public proxy:Lcom/honeyspace/sdk/transition/ShellTransitions;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final recentTasks:Lg5/d;

.field private recentsAnimationController:Lcom/honeyspace/transition/remote/RecentsAnimationController;

.field private recentsCloseRunner:Lcom/honeyspace/transition/ShellAnimationRunner;

.field private recentsCloseTransition:Landroid/window/RemoteTransition;

.field private restRunnableList:Lcom/honeyspace/transition/utils/RunnableList;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field public screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final sharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private final spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field private final splitScreen:Lcom/android/wm/shell/splitscreen/d;

.field private final startingWindow:Lcom/android/wm/shell/startingsurface/d;

.field private final startingWindowListener:Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;

.field private final tag:Ljava/lang/String;

.field private taskStartParams:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Lmm/f;",
            ">;"
        }
    .end annotation
.end field

.field private final transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final transitionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/honeyspace/transition/anim/BaseAppTransition;",
            ">;"
        }
    .end annotation
.end field

.field public transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

.field private final wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

.field private widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x1

    new-array v1, v0, [Lbn/o;

    new-instance v2, Lkotlin/jvm/internal/q;

    const-class v3, Lcom/honeyspace/transition/ShellTransitionManager;

    const-string v4, "toHome"

    const-string v5, "<v#0>"

    invoke-direct {v2, v3, v4, v5}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/jvm/internal/a0;->b(Lkotlin/jvm/internal/q;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sput-object v1, Lcom/honeyspace/transition/ShellTransitionManager;->$$delegatedProperties:[Lbn/o;

    new-instance v1, Lcom/honeyspace/transition/ShellTransitionManager$Companion;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/honeyspace/transition/ShellTransitionManager$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v1, Lcom/honeyspace/transition/ShellTransitionManager;->Companion:Lcom/honeyspace/transition/ShellTransitionManager$Companion;

    const-string v1, "persist.wm.debug.shell_transit"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/honeyspace/sdk/SemWrapperKt;->getBuildVersion()I

    move-result v1

    const v2, 0x224d4

    if-le v1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    sput-boolean v0, Lcom/honeyspace/transition/ShellTransitionManager;->ENABLE_SHELL_TRANSITIONS:Z

    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.sec.android.app.launcher"

    const-string v2, "com.sec.android.app.launcher.Launcher"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/transition/ShellTransitionManager;->LAUNCHER_COMPONENT_NAME:Landroid/content/ComponentName;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionRunning:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/android/wm/shell/startingsurface/d;Lcom/android/wm/shell/splitscreen/d;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/common/utils/DisplayHelper;Lg5/d;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/transition/anim/WallpaperAnimator;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainImmediateDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "startingWindow"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitScreen"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayHelper"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentTasks"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sharedData"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentsAnimator"

    invoke-static {p12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "wallpaperAnimator"

    invoke-static {p13, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager;->mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p4, p0, Lcom/honeyspace/transition/ShellTransitionManager;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p5, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p6, p0, Lcom/honeyspace/transition/ShellTransitionManager;->startingWindow:Lcom/android/wm/shell/startingsurface/d;

    iput-object p7, p0, Lcom/honeyspace/transition/ShellTransitionManager;->splitScreen:Lcom/android/wm/shell/splitscreen/d;

    iput-object p8, p0, Lcom/honeyspace/transition/ShellTransitionManager;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object p9, p0, Lcom/honeyspace/transition/ShellTransitionManager;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    iput-object p10, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentTasks:Lg5/d;

    iput-object p11, p0, Lcom/honeyspace/transition/ShellTransitionManager;->sharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p12, p0, Lcom/honeyspace/transition/ShellTransitionManager;->contentsAnimator:Lcom/honeyspace/transition/anim/ContentsAnimator;

    iput-object p13, p0, Lcom/honeyspace/transition/ShellTransitionManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    const-string p2, "ShellTransitionManager"

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->tag:Ljava/lang/String;

    new-instance p2, Lcom/honeyspace/transition/ShellTransitionManager$factory$2;

    invoke-direct {p2, p0}, Lcom/honeyspace/transition/ShellTransitionManager$factory$2;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->factory$delegate:Lmm/d;

    new-instance p2, Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;

    invoke-direct {p2, p0}, Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->startingWindowListener:Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;

    new-instance p3, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    const/4 p4, -0x1

    const-string p5, ""

    invoke-direct {p3, p4, p5}, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;-><init>(ILjava/lang/String;)V

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager;->widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    const/4 p3, 0x2

    new-array p3, p3, [Lmm/f;

    new-instance p4, Lmm/f;

    invoke-direct {p4, v0, p12}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p5, 0x0

    aput-object p4, p3, p5

    new-instance p4, Lmm/f;

    invoke-direct {p4, v1, p13}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p7, 0x1

    aput-object p4, p3, p7

    invoke-static {p3}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionMap:Ljava/util/Map;

    new-instance p3, Lcom/honeyspace/transition/ShellTransitionManager$1;

    invoke-direct {p3}, Lcom/honeyspace/transition/ShellTransitionManager$1;-><init>()V

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager;->taskStartParams:Ljava/util/LinkedHashMap;

    invoke-interface {p6, p2}, Lcom/android/wm/shell/startingsurface/d;->A(Lcom/android/wm/shell/startingsurface/g;)V

    sget-object p2, Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;->INSTANCE:Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;

    invoke-virtual {p2, p1}, Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;->bind(Landroid/content/Context;)V

    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const p3, 0x3000008

    invoke-static {p1, p5, p2, p3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    const-string p2, "getActivity(\n           \u2026LL_IN_COMPONENT\n        )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->pendingIntent:Landroid/app/PendingIntent;

    new-instance p1, Lcom/honeyspace/transition/data/AppTransitionParams;

    sget-object p2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/common/Rune$Companion;->getAPP_TRANSITION_ANIMATION_TYPE()Ljava/lang/String;

    move-result-object p2

    const-string p3, "Rune.APP_TRANSITION_ANIMATION_TYPE"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lcom/honeyspace/transition/data/AppTransitionParams;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/transition/data/AppTransitionParams;->getParams()Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->setTransitionParams(Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;)V

    sget-object p1, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getTransitionParams()Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAppAdaptiveIconAnimEnabled()Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->setAdaptiveAnimAllowed(Z)V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/ShellTransitionManager;ZZILandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/honeyspace/transition/ShellTransitionManager;->startGestureTransition$lambda$20(Lcom/honeyspace/transition/ShellTransitionManager;ZZILandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V

    return-void
.end method

.method public static final synthetic access$executeRestRunnables(Lcom/honeyspace/transition/ShellTransitionManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->executeRestRunnables()V

    return-void
.end method

.method public static final synthetic access$getCancelCloseTransitionInfo$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->cancelCloseTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;

    return-object p0
.end method

.method public static final synthetic access$getCloseGestureTransitionInfo$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->closeGestureTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    return-object p0
.end method

.method public static final synthetic access$getContentsAnimator$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/anim/ContentsAnimator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->contentsAnimator:Lcom/honeyspace/transition/anim/ContentsAnimator;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/transition/ShellTransitionManager;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getENABLE_SHELL_TRANSITIONS$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/transition/ShellTransitionManager;->ENABLE_SHELL_TRANSITIONS:Z

    return v0
.end method

.method public static final synthetic access$getMainImmediateDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method public static final synthetic access$getRecentsAnimationController$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/remote/RecentsAnimationController;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsAnimationController:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    return-object p0
.end method

.method public static final synthetic access$getScope$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public static final synthetic access$getTaskStartParams$p(Lcom/honeyspace/transition/ShellTransitionManager;)Ljava/util/LinkedHashMap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->taskStartParams:Ljava/util/LinkedHashMap;

    return-object p0
.end method

.method public static final synthetic access$getTransitionDispatcher$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method public static final synthetic access$getTransitionRunning$cp()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionRunning:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object v0
.end method

.method public static final synthetic access$getWallpaperAnimator$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/anim/WallpaperAnimator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    return-object p0
.end method

.method public static final synthetic access$getWidgetConfigInfoHolder$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    return-object p0
.end method

.method public static final synthetic access$handleRecentActivityAppeared(Lcom/honeyspace/transition/ShellTransitionManager;I[Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager;->handleRecentActivityAppeared(I[Landroid/view/RemoteAnimationTarget;)V

    return-void
.end method

.method public static final synthetic access$myHomeResumed(Lcom/honeyspace/transition/ShellTransitionManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->myHomeResumed()V

    return-void
.end method

.method public static final synthetic access$setCancelCloseTransitionInfo$p(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->cancelCloseTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;

    return-void
.end method

.method public static final synthetic access$setCloseGestureTransitionInfo$p(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->closeGestureTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    return-void
.end method

.method public static final synthetic access$setRecentsAnimationController$p(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/transition/remote/RecentsAnimationController;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsAnimationController:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    return-void
.end method

.method private final addLaunchCookie(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Landroid/app/ActivityOptions;)V
    .locals 0

    sget-object p0, Lcom/honeyspace/transition/utils/ObjectWrapper;->Companion:Lcom/honeyspace/transition/utils/ObjectWrapper$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/utils/ObjectWrapper$Companion;->wrap(Ljava/lang/Object;)Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->setLaunchCookie(Landroid/app/ActivityOptions;Landroid/os/IBinder;)V

    return-void
.end method

.method public static synthetic b(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions$lambda$6$lambda$4(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method public static synthetic c(Lcom/honeyspace/transition/ShellTransitionManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->finishGestureTransition$lambda$24(Lcom/honeyspace/transition/ShellTransitionManager;)V

    return-void
.end method

.method public static synthetic d(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->startShellTransition$lambda$47(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V

    return-void
.end method

.method private final duration(Lkotlinx/coroutines/CoroutineScope;J)Lkotlinx/coroutines/CoroutineScope;
    .locals 6

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/transition/ShellTransitionManager$duration$1;

    const/4 p0, 0x0

    invoke-direct {v3, p2, p3, p0}, Lcom/honeyspace/transition/ShellTransitionManager$duration$1;-><init>(JLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object p1
.end method

.method public static synthetic e(Lum/a;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getLaunchTaskWithoutAnimationOptions$lambda$0(Lum/a;)V

    return-void
.end method

.method private final executeRestRunnables()V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->restRunnableList:Lcom/honeyspace/transition/utils/RunnableList;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/transition/ShellTransitionManager$executeRestRunnables$1$1;

    const/4 v7, 0x0

    invoke-direct {v4, v0, p0, v7}, Lcom/honeyspace/transition/ShellTransitionManager$executeRestRunnables$1$1;-><init>(Lcom/honeyspace/transition/utils/RunnableList;Lcom/honeyspace/transition/ShellTransitionManager;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iput-object v7, p0, Lcom/honeyspace/transition/ShellTransitionManager;->restRunnableList:Lcom/honeyspace/transition/utils/RunnableList;

    :cond_0
    return-void
.end method

.method public static synthetic f(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/transition/ShellTransitionManager;->startShellTransitionForShortcut$lambda$51(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V

    return-void
.end method

.method private static final finishGestureTransition$lambda$24(Lcom/honeyspace/transition/ShellTransitionManager;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->closeGestureTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    if-eqz v0, :cond_2

    const-string v1, "closeGestureTransitionInfo callbacks run and finish"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->getStartRecentsTransitionCallback()Ljava/lang/Runnable;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->getStartShellTransitionCallback()Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->closeGestureTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    :cond_2
    return-void
.end method

.method public static synthetic g(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions$lambda$6$lambda$3(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method private final getActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    instance-of v1, p1, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_2

    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_1

    check-cast p1, Landroid/app/Activity;

    goto :goto_0

    :cond_1
    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    :goto_0
    return-object p1

    :cond_2
    return-object v0
.end method

.method private static final getActivityLaunchOptions$lambda$2$lambda$1(Lcom/honeyspace/transition/utils/TaskRestartedDuringLaunchListener;)V
    .locals 1

    const-string v0, "$restartedListener"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/TaskRestartedDuringLaunchListener;->unregister()V

    return-void
.end method

.method private static final getActivityLaunchOptions$lambda$6$lambda$3(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 1

    const-string v0, "$it"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->playAppEnterCancelRunnable()V

    return-void
.end method

.method private static final getActivityLaunchOptions$lambda$6$lambda$4(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 1

    const-string v0, "$it"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->playAppEnterCancelRunnable()V

    return-void
.end method

.method private static final getActivityLaunchOptions$lambda$6$lambda$5(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 1

    const-string v0, "$it"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->playTransferCallback()V

    return-void
.end method

.method private final getFactory()Lcom/honeyspace/transition/ShellAnimationDelegateFactory;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->factory$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;

    return-object p0
.end method

.method private final getLaunchTaskWithoutAnimationOptions(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->context:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getEndCallback()Lum/a;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/transition/c;

    const/4 v2, 0x4

    invoke-direct {v1, v2, v0}, Lcom/honeyspace/transition/c;-><init>(ILjava/lang/Object;)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    const/4 v2, 0x0

    invoke-static {p0, v2, v2, v1, v0}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->makeCustomAnimation(Landroid/content/Context;IILjava/lang/Runnable;Landroid/os/Handler;)Landroid/app/ActivityOptions;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    :cond_0
    invoke-virtual {p0, v2}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    new-instance p1, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    new-instance v0, Lcom/honeyspace/transition/utils/RunnableList;

    invoke-direct {v0}, Lcom/honeyspace/transition/utils/RunnableList;-><init>()V

    invoke-direct {p1, p0, v0}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;-><init>(Landroid/app/ActivityOptions;Lcom/honeyspace/transition/utils/RunnableList;)V

    return-object p1
.end method

.method private static final getLaunchTaskWithoutAnimationOptions$lambda$0(Lum/a;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final getLegacyLaunchOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;
    .locals 3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {p0, v2, v2, v0, v1}, Landroid/app/ActivityOptions;->makeClipRevealAnimation(Landroid/view/View;IIII)Landroid/app/ActivityOptions;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/ActivityOptions;->setSplashScreenStyle(I)Landroid/app/ActivityOptions;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    :goto_0
    invoke-virtual {p0, v2}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    new-instance p1, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    new-instance v0, Lcom/honeyspace/transition/utils/RunnableList;

    invoke-direct {v0}, Lcom/honeyspace/transition/utils/RunnableList;-><init>()V

    invoke-direct {p1, p0, v0}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;-><init>(Landroid/app/ActivityOptions;Lcom/honeyspace/transition/utils/RunnableList;)V

    return-object p1
.end method

.method private final getRemoteTransition(Landroid/window/IRemoteTransition;Ljava/lang/String;)Landroid/window/RemoteTransition;
    .locals 1

    sget-boolean v0, Lcom/honeyspace/transition/ShellTransitionManager;->ENABLE_SHELL_TRANSITIONS:Z

    if-eqz v0, :cond_0

    new-instance v0, Landroid/window/RemoteTransition;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/systemui/shared/launcher/ContextCompat;->getIApplicationThread(Landroid/content/Context;)Landroid/app/IApplicationThread;

    move-result-object p0

    invoke-direct {v0, p1, p0, p2}, Landroid/window/RemoteTransition;-><init>(Landroid/window/IRemoteTransition;Landroid/app/IApplicationThread;Ljava/lang/String;)V

    return-object v0

    :cond_0
    new-instance p0, Landroid/window/RemoteTransition;

    invoke-direct {p0, p1}, Landroid/window/RemoteTransition;-><init>(Landroid/window/IRemoteTransition;)V

    return-object p0
.end method

.method private final getViewBounds(Landroid/view/View;)Landroid/graphics/Rect;
    .locals 5

    const/4 p0, 0x2

    new-array p0, p0, [I

    invoke-virtual {p1, p0}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    aget v1, p0, v1

    const/4 v2, 0x1

    aget v3, p0, v2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v4, v1

    aget p0, p0, v2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr p1, p0

    invoke-direct {v0, v1, v3, v4, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public static synthetic h(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/Intent;Landroid/app/ActivityOptions;Landroid/view/IRecentsAnimationRunner;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/transition/ShellTransitionManager;->startGestureTransition$lambda$21(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/Intent;Landroid/app/ActivityOptions;Landroid/view/IRecentsAnimationRunner;)V

    return-void
.end method

.method private final handleOpenTransition(Ljava/lang/Runnable;)Z
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getAnimationOngoing()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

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
    if-eqz v0, :cond_2

    const-string v0, "end openTransition before start"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getOpenDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->endAnimation()V

    :cond_1
    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/transition/ShellTransitionManager$handleOpenTransition$1;

    const/4 v0, 0x0

    invoke-direct {v5, p0, p1, v0}, Lcom/honeyspace/transition/ShellTransitionManager$handleOpenTransition$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Ljava/lang/Runnable;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return v1

    :cond_2
    return v2
.end method

.method private final handleRecentActivityAppeared(I[Landroid/view/RemoteAnimationTarget;)V
    .locals 10

    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_6

    aget-object v3, p2, v2

    iget-object v4, v3, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v4}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_5

    iget-object v3, v3, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v3, v3, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    iget-object v3, v3, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v3}, Landroid/app/WindowConfiguration;->getDisplayRotation()I

    move-result v3

    const/4 v4, 0x1

    if-ltz v3, :cond_0

    rem-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_1

    :cond_0
    move v3, v1

    :goto_1
    const/4 v5, 0x2

    if-ne p1, v5, :cond_1

    move v6, v4

    goto :goto_2

    :cond_1
    move v6, v1

    :goto_2
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "recentLand: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, ", launcherLand: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v7

    sget-object v8, Lcom/honeyspace/sdk/RecentScreen$Transition;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Transition;

    const/4 v9, 0x0

    invoke-static {v7, v8, v1, v5, v9}, Lcom/honeyspace/sdk/transition/ContentsAnimation$DefaultImpls;->updateBackground$default(Lcom/honeyspace/sdk/transition/ContentsAnimation;Lcom/honeyspace/sdk/HoneyState;ZILjava/lang/Object;)V

    if-eqz v3, :cond_2

    if-eqz v6, :cond_3

    :cond_2
    if-nez v3, :cond_4

    if-eqz v6, :cond_4

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v3

    sget-object v5, Lcom/honeyspace/sdk/RecentScreen$NormalLand;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$NormalLand;

    invoke-interface {v3, v5, v4}, Lcom/honeyspace/sdk/transition/ContentsAnimation;->updateBackground(Lcom/honeyspace/sdk/HoneyState;Z)V

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v3

    sget-object v5, Lcom/honeyspace/sdk/RecentScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Normal;

    invoke-interface {v3, v5, v4}, Lcom/honeyspace/sdk/transition/ContentsAnimation;->updateBackground(Lcom/honeyspace/sdk/HoneyState;Z)V

    :cond_5
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method

.method private final hasControlRemoteAppTransitionPermission()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->context:Landroid/content/Context;

    const-string v0, "android.permission.CONTROL_REMOTE_APP_TRANSITION_ANIMATIONS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static synthetic i(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions$lambda$6$lambda$5(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void
.end method

.method private final isNewDex()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->sharedData:Lcom/honeyspace/sdk/HoneySharedData;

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

.method private final isPhoneType()Z
    .locals 1

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static synthetic j(Lcom/honeyspace/transition/utils/TaskRestartedDuringLaunchListener;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions$lambda$2$lambda$1(Lcom/honeyspace/transition/utils/TaskRestartedDuringLaunchListener;)V

    return-void
.end method

.method public static synthetic k(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/ComponentName;ZLandroid/app/Activity;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static/range {p0 .. p10}, Lcom/honeyspace/transition/ShellTransitionManager;->startCloseTransition$lambda$26(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/ComponentName;ZLandroid/app/Activity;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V

    return-void
.end method

.method private final myHomeResumed()V
    .locals 1

    const-string v0, "myHomeResumed"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getOpenDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    invoke-virtual {p0}, Lcom/honeyspace/common/performance/JankWrapper;->getCurrentCuj()Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/performance/JankWrapper;->cancel(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    :cond_0
    return-void
.end method

.method private final setRemoteTransition(Landroid/app/Activity;Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V
    .locals 13

    sget-object v0, Lcom/honeyspace/transition/ShellTransitionManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "closeRunner.toRemoteTransition()"

    const/4 v4, 0x1

    if-eq p2, v0, :cond_2

    const/4 v0, 0x3

    if-eq p2, v0, :cond_0

    goto/16 :goto_0

    :cond_0
    new-instance p2, Lcom/honeyspace/transition/ShellAnimationRunner;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-direct {p2, v0, v5}, Lcom/honeyspace/transition/ShellAnimationRunner;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsCloseRunner:Lcom/honeyspace/transition/ShellAnimationRunner;

    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getFactory()Lcom/honeyspace/transition/ShellAnimationDelegateFactory;

    move-result-object v0

    sget-object v5, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->RECENTS_CLOSE_REGISTER:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    iget-object v6, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionMap:Ljava/util/Map;

    invoke-virtual {v0, v5, v6}, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->getDelegate(Lcom/honeyspace/sdk/transition/ShellTransition$Type;Ljava/util/Map;)Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object v0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance v6, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    invoke-direct {v6, v2, v4, v1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(IILkotlin/jvm/internal/f;)V

    invoke-virtual {v6, v5}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setNeedContentsAnimation(Z)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x6

    const/4 v12, 0x0

    move-object v7, v0

    invoke-static/range {v7 .. v12}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->setInfo$default(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;ILjava/lang/Object;)V

    :cond_1
    invoke-virtual {p2, v0, v4}, Lcom/honeyspace/transition/ShellAnimationRunner;->setDelegate(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Z)V

    invoke-virtual {p2}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->toRemoteTransition()Landroid/window/IRemoteTransition;

    move-result-object p1

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "QuickstepLaunchHomeFromRecents"

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager;->getRemoteTransition(Landroid/window/IRemoteTransition;Ljava/lang/String;)Landroid/window/RemoteTransition;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsCloseTransition:Landroid/window/RemoteTransition;

    goto :goto_0

    :cond_2
    new-instance p2, Lcom/honeyspace/transition/ShellAnimationRunner;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-direct {p2, v0, v5}, Lcom/honeyspace/transition/ShellAnimationRunner;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->appCloseRunner:Lcom/honeyspace/transition/ShellAnimationRunner;

    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getFactory()Lcom/honeyspace/transition/ShellAnimationDelegateFactory;

    move-result-object v0

    sget-object v5, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->APP_CLOSE:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    iget-object v6, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionMap:Ljava/util/Map;

    invoke-virtual {v0, v5, v6}, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->getDelegate(Lcom/honeyspace/sdk/transition/ShellTransition$Type;Ljava/util/Map;)Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->appCloseDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_3

    iget-object v8, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "setRemoteTransition with rootView:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v6, p0

    move-object v7, p1

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    new-instance p1, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    invoke-direct {p1, v2, v4, v1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(IILkotlin/jvm/internal/f;)V

    invoke-virtual {p1, v5}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v11, 0x6

    move-object v7, v0

    invoke-static/range {v7 .. v12}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->setInfo$default(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;ILjava/lang/Object;)V

    :cond_3
    invoke-virtual {p2, v0, v4}, Lcom/honeyspace/transition/ShellAnimationRunner;->setDelegate(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Z)V

    invoke-virtual {p2}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->toRemoteTransition()Landroid/window/IRemoteTransition;

    move-result-object p1

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "QuickstepLaunchHome"

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager;->getRemoteTransition(Landroid/window/IRemoteTransition;Ljava/lang/String;)Landroid/window/RemoteTransition;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->appCloseTransition:Landroid/window/RemoteTransition;

    :goto_0
    return-void
.end method

.method private static final startCloseTransition$lambda$26(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/ComponentName;ZLandroid/app/Activity;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V
    .locals 11

    move-object v0, p0

    const-string v1, "this$0"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getCornerRadius()F

    move-result v1

    move v8, v1

    goto :goto_0

    :cond_0
    move/from16 v8, p8

    :goto_0
    iget-object v1, v0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getCurrentRect()Landroid/graphics/RectF;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v9, v1

    goto :goto_2

    :cond_2
    :goto_1
    move-object/from16 v9, p9

    :goto_2
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v10, p10

    invoke-virtual/range {v0 .. v10}, Lcom/honeyspace/transition/ShellTransitionManager;->startCloseTransition(Landroid/content/ComponentName;ZLandroid/app/Activity;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final startGestureTransition$lambda$20(Lcom/honeyspace/transition/ShellTransitionManager;ZZILandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$intent"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$listener"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p6}, Lcom/honeyspace/transition/ShellTransitionManager;->startGestureTransition(ZZILandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V

    return-void
.end method

.method private static final startGestureTransition$lambda$21(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/Intent;Landroid/app/ActivityOptions;Landroid/view/IRecentsAnimationRunner;)V
    .locals 7

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$intent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$runner"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentTasks:Lg5/d;

    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->pendingIntent:Landroid/app/PendingIntent;

    invoke-virtual {p2}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v4

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/systemui/shared/launcher/ContextCompat;->getIApplicationThread(Landroid/content/Context;)Landroid/app/IApplicationThread;

    move-result-object v5

    move-object v3, p1

    move-object v6, p3

    invoke-interface/range {v1 .. v6}, Lg5/d;->S(Landroid/app/PendingIntent;Landroid/content/Intent;Landroid/os/Bundle;Landroid/app/IApplicationThread;Landroid/view/IRecentsAnimationRunner;)V

    return-void
.end method

.method public static synthetic startPipTransition$default(Lcom/honeyspace/transition/ShellTransitionManager;Ljava/util/Map;Landroid/app/Activity;Lum/c;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    sget-object p3, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$1;->INSTANCE:Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$1;

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/transition/ShellTransitionManager;->startPipTransition(Ljava/util/Map;Landroid/app/Activity;Lum/c;)V

    return-void
.end method

.method private static final startPipTransition$lambda$33(Ljava/util/Map;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/transition/ShellTransitionManager;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static synthetic startShellTransition$default(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager;->startShellTransition(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Z)V

    return-void
.end method

.method private static final startShellTransition$lambda$47(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/transition/ShellTransitionManager;->startShellTransition(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Z)V

    return-void
.end method

.method public static synthetic startShellTransitionForShortcut$default(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;ZZILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move p4, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/ShellTransitionManager;->startShellTransitionForShortcut(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;ZZ)V

    return-void
.end method

.method private static final startShellTransitionForShortcut$lambda$51(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/honeyspace/transition/ShellTransitionManager;->startShellTransitionForShortcut(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;ZZ)V

    return-void
.end method

.method private final useTransferCallback()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getOpenOngoing()Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    move-result-object p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    sget-object v0, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->APP_LAUNCH:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    if-ne p0, v0, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    return v1
.end method


# virtual methods
.method public final enableInputConsumer()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsAnimationController:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->enableInputConsumer()V

    :cond_0
    return-void
.end method

.method public final finishGestureTransition(ZZ)V
    .locals 9

    const-string v0, "finishGestureTransition"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->isRunningGestureTransition:Z

    new-instance v0, Lcom/honeyspace/transition/c;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/transition/c;-><init>(ILjava/lang/Object;)V

    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsAnimationController:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1, p2}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->finish(ZZ)V

    sget-object p1, Lcom/honeyspace/transition/ShellTransitionManager;->transitionRunning:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object v3, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1;

    invoke-direct {v6, p0, v0, v2}, Lcom/honeyspace/transition/ShellTransitionManager$finishGestureTransition$1$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Ljava/lang/Runnable;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/transition/c;->run()V

    :goto_0
    iput-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsAnimationController:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    sget-object v2, Lmm/n;->a:Lmm/n;

    :cond_1
    if-nez v2, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/transition/c;->run()V

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->executeRestRunnables()V

    return-void
.end method

.method public final finishRunningTransition(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)V
    .locals 8

    const-string v0, "transition"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/transition/ShellTransitionManager$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/honeyspace/transition/ShellTransitionManager;->mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/transition/ShellTransitionManager$finishRunningTransition$2;

    invoke-direct {v5, p0, v1}, Lcom/honeyspace/transition/ShellTransitionManager$finishRunningTransition$2;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->contentsAnimator:Lcom/honeyspace/transition/anim/ContentsAnimator;

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/ContentsAnimator;->end()V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/transition/ShellTransitionManager$finishRunningTransition$1;

    invoke-direct {v3, p0, v1}, Lcom/honeyspace/transition/ShellTransitionManager$finishRunningTransition$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    return-void
.end method

.method public final getActivityLaunchOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;
    .locals 19

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const-string v0, "info"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/ShellTransitionManager;->hasControlRemoteAppTransitionPermission()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getLegacyLaunchOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->TASK_LAUNCH:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    if-ne v0, v1, :cond_1

    move-object v0, v7

    check-cast v0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getAnimate()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {v6, v0}, Lcom/honeyspace/transition/ShellTransitionManager;->getLaunchTaskWithoutAnimationOptions(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    move-result-object v0

    return-object v0

    :cond_1
    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->init(Landroid/view/View;)V

    new-instance v0, Lcom/honeyspace/transition/utils/TaskRestartedDuringLaunchListener;

    invoke-direct {v0}, Lcom/honeyspace/transition/utils/TaskRestartedDuringLaunchListener;-><init>()V

    new-instance v8, Lcom/honeyspace/transition/utils/RunnableList;

    invoke-direct {v8}, Lcom/honeyspace/transition/utils/RunnableList;-><init>()V

    new-instance v1, Lcom/honeyspace/transition/c;

    const/4 v9, 0x1

    invoke-direct {v1, v9, v8}, Lcom/honeyspace/transition/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/utils/TaskRestartedDuringLaunchListener;->register(Ljava/lang/Runnable;)V

    new-instance v1, Lcom/honeyspace/transition/c;

    const/4 v10, 0x2

    invoke-direct {v1, v10, v0}, Lcom/honeyspace/transition/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v8, v1}, Lcom/honeyspace/transition/utils/RunnableList;->add(Ljava/lang/Runnable;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getTransitionParams()Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS()J

    move-result-wide v13

    const/16 v0, 0x78

    int-to-long v0, v0

    sub-long v0, v13, v0

    const/16 v2, 0x60

    int-to-long v2, v2

    sub-long v15, v0, v2

    new-instance v12, Lcom/honeyspace/transition/ShellAnimationRunner;

    iget-object v0, v6, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v6, Lcom/honeyspace/transition/ShellTransitionManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-direct {v12, v0, v1}, Lcom/honeyspace/transition/ShellAnimationRunner;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getFactory()Lcom/honeyspace/transition/ShellAnimationDelegateFactory;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    move-result-object v1

    iget-object v2, v6, Lcom/honeyspace/transition/ShellTransitionManager;->transitionMap:Ljava/util/Map;

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->getDelegate(Lcom/honeyspace/sdk/transition/ShellTransition$Type;Ljava/util/Map;)Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object v11

    iget-object v0, v6, Lcom/honeyspace/transition/ShellTransitionManager;->taskStartParams:Ljava/util/LinkedHashMap;

    invoke-interface {v11, v7, v0, v8}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;)V

    const/4 v5, 0x0

    const/4 v4, 0x0

    invoke-static {v12, v11, v5, v10, v4}, Lcom/honeyspace/transition/ShellAnimationRunner;->setDelegate$default(Lcom/honeyspace/transition/ShellAnimationRunner;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;ZILjava/lang/Object;)V

    new-instance v3, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    iget-object v2, v6, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    move-result-object v17

    new-instance v1, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$1;

    invoke-direct {v1, v6}, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    move-object v0, v3

    move-object/from16 v18, v1

    move-object/from16 v1, p0

    move-object v10, v3

    move-object v3, v11

    move-object v9, v4

    move-object/from16 v4, v17

    move v9, v5

    move-object/from16 v5, v18

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Type;Lum/a;)V

    iput-object v10, v6, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    new-instance v0, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$2;

    invoke-direct {v0, v6}, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$2;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    new-instance v1, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$3;

    invoke-direct {v1, v6}, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$3;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    invoke-virtual {v12, v0, v1}, Lcom/honeyspace/transition/ShellAnimationRunner;->setCallbacks(Lum/a;Lum/a;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->WIDGET_LAUNCH:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    const-wide/16 v2, 0x0

    if-ne v0, v1, :cond_2

    new-instance v0, Lcom/honeyspace/transition/e;

    invoke-direct {v0, v11, v9}, Lcom/honeyspace/transition/e;-><init>(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;I)V

    const/4 v1, 0x0

    invoke-virtual {v12, v0, v1, v2, v3}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->registerAnimationMergeCallback(Ljava/lang/Runnable;Ljava/lang/Runnable;J)V

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/honeyspace/transition/e;

    const/4 v1, 0x1

    invoke-direct {v0, v11, v1}, Lcom/honeyspace/transition/e;-><init>(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;I)V

    new-instance v1, Lcom/honeyspace/transition/e;

    const/4 v4, 0x2

    invoke-direct {v1, v11, v4}, Lcom/honeyspace/transition/e;-><init>(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;I)V

    invoke-virtual {v12, v0, v1, v2, v3}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->registerAnimationMergeCallback(Ljava/lang/Runnable;Ljava/lang/Runnable;J)V

    :goto_0
    new-instance v0, Landroid/view/RemoteAnimationAdapter;

    move-object v1, v12

    check-cast v1, Landroid/view/IRemoteAnimationRunner;

    move-object v11, v0

    move-object v2, v12

    move-object v12, v1

    invoke-direct/range {v11 .. v16}, Landroid/view/RemoteAnimationAdapter;-><init>(Landroid/view/IRemoteAnimationRunner;JJ)V

    invoke-virtual {v2}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->toRemoteTransition()Landroid/window/IRemoteTransition;

    move-result-object v1

    const-string v2, "runner.toRemoteTransition()"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "QuickstepLaunch"

    invoke-direct {v6, v1, v2}, Lcom/honeyspace/transition/ShellTransitionManager;->getRemoteTransition(Landroid/window/IRemoteTransition;Ljava/lang/String;)Landroid/window/RemoteTransition;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->makeRemoteAnimation(Landroid/view/RemoteAnimationAdapter;Landroid/window/RemoteTransition;)Landroid/app/ActivityOptions;

    move-result-object v0

    const-string v1, "makeRemoteAnimation(\n   \u2026ickstepLaunch\")\n        )"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/transition/ShellTransitionManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    invoke-static {v0, v3, v4}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->setRecentSourceInfo(Landroid/app/ActivityOptions;J)Landroid/app/ActivityOptions;

    goto :goto_1

    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    invoke-static {v0, v3, v4}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->setLauncherSourceInfo(Landroid/app/ActivityOptions;J)Landroid/app/ActivityOptions;

    :goto_1
    invoke-virtual {v0, v2}, Landroid/app/ActivityOptions;->setSplashScreenStyle(I)Landroid/app/ActivityOptions;

    invoke-virtual {v0, v2}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    invoke-virtual {v0, v9}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    iget-object v1, v6, Lcom/honeyspace/transition/ShellTransitionManager;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/DisplayHelper;->getClassicDexDisplay()Landroid/view/Display;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v2, v6, Lcom/honeyspace/transition/ShellTransitionManager;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Landroid/view/Display;->getDisplayId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    :cond_4
    invoke-direct {v6, v7, v0}, Lcom/honeyspace/transition/ShellTransitionManager;->addLaunchCookie(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Landroid/app/ActivityOptions;)V

    new-instance v1, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    invoke-direct {v1, v0, v8}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;-><init>(Landroid/app/ActivityOptions;Lcom/honeyspace/transition/utils/RunnableList;)V

    return-object v1
.end method

.method public final getOpenTransitionInfo()Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    return-object p0
.end method

.method public final getPipTransaction()Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->homePipDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->getPipTransaction()Landroid/window/PictureInPictureSurfaceTransaction;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final getProxy()Lcom/honeyspace/sdk/transition/ShellTransitions;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->proxy:Lcom/honeyspace/sdk/transition/ShellTransitions;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "proxy"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "screenMgr"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getScreenshotTask(I)Lcom/android/systemui/shared/recents/model/ThumbnailData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsAnimationController:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->getScreenshotTask(I)Lcom/android/systemui/shared/recents/model/ThumbnailData;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTransitionParams()Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "transitionParams"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWidgetIdHolder()Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    return-object p0
.end method

.method public final handleOnGoingTransitionBeforeStart(Ljava/lang/Runnable;)Z
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->closeGestureTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    const-string v2, "closeGestureTransitionInfo handling"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->setStartShellTransitionCallback(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->getCloseDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->endAnimation()V

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->getAnimator()Landroid/animation/Animator;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/animation/Animator;->cancel()V

    :cond_1
    sget-object p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->clear()V

    return v1

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->cancelCloseTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;

    if-eqz v0, :cond_5

    const-string v2, "end cancelTransitionInfo before start"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;->getAnimator()Landroid/animation/Animator;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/animation/Animator;->cancel()V

    :cond_3
    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;->getCloseDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->endAnimation()V

    :cond_4
    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/transition/ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1;

    const/4 v0, 0x0

    invoke-direct {v5, p0, p1, v0}, Lcom/honeyspace/transition/ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Ljava/lang/Runnable;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return v1

    :cond_5
    invoke-direct {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->handleOpenTransition(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method public final isOpenTransitionOnGoing()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getOpenOngoing()Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method public final isRunningAppLaunchTransition()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getOpenOngoing()Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method public final isRunningCloseTransition()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->cancelCloseTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->closeGestureTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final isRunningContentsAnimator()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->contentsAnimator:Lcom/honeyspace/transition/anim/ContentsAnimator;

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/ContentsAnimator;->isRunning()Z

    move-result p0

    return p0
.end method

.method public final isRunningGestureTransition()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->isRunningGestureTransition:Z

    return p0
.end method

.method public final isRunningTaskLaunchTransition()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getOpenOngoing()Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getOpenDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    instance-of p0, p0, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    return v1
.end method

.method public final registerRemoteTransitions(Landroid/app/Activity;Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V
    .locals 5

    const-string v0, "type"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-boolean v0, Lcom/honeyspace/transition/ShellTransitionManager;->ENABLE_SHELL_TRANSITIONS:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getProxy()Lcom/honeyspace/sdk/transition/ShellTransitions;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/ShellTransitions;->shareTransactionQueue()V

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->lifecycleObserver:Landroidx/lifecycle/LifecycleObserver;

    if-nez v0, :cond_4

    new-instance v0, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    instance-of v1, p1, Landroidx/activity/i;

    if-eqz v1, :cond_1

    move-object v1, p1

    check-cast v1, Landroidx/activity/i;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroidx/activity/i;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, v0}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    :cond_2
    iput-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->lifecycleObserver:Landroidx/lifecycle/LifecycleObserver;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {v0}, Ly0/y0;->d(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getWallpaperAnimator$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->setToken(Landroid/os/IBinder;)V

    goto :goto_1

    :cond_3
    new-instance v1, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$lambda$10$$inlined$doOnAttach$1;

    invoke-direct {v1, v0, p0, v0}, Lcom/honeyspace/transition/ShellTransitionManager$registerRemoteTransitions$lambda$10$$inlined$doOnAttach$1;-><init>(Landroid/view/View;Lcom/honeyspace/transition/ShellTransitionManager;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->hasControlRemoteAppTransitionPermission()Z

    move-result v0

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/ShellTransitionManager;->setRemoteTransition(Landroid/app/Activity;Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V

    new-instance p1, Landroid/window/TransitionFilter;

    invoke-direct {p1}, Landroid/window/TransitionFilter;-><init>()V

    const/16 v0, 0x100

    iput v0, p1, Landroid/window/TransitionFilter;->mNotFlags:I

    const/4 v0, 0x2

    new-array v1, v0, [Landroid/window/TransitionFilter$Requirement;

    new-instance v2, Landroid/window/TransitionFilter$Requirement;

    invoke-direct {v2}, Landroid/window/TransitionFilter$Requirement;-><init>()V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Landroid/window/TransitionFilter$Requirement;

    invoke-direct {v2}, Landroid/window/TransitionFilter$Requirement;-><init>()V

    const/4 v4, 0x1

    aput-object v2, v1, v4

    iput-object v1, p1, Landroid/window/TransitionFilter;->mRequirements:[Landroid/window/TransitionFilter$Requirement;

    iget-object v1, p1, Landroid/window/TransitionFilter;->mRequirements:[Landroid/window/TransitionFilter$Requirement;

    aget-object v1, v1, v3

    iput v0, v1, Landroid/window/TransitionFilter$Requirement;->mActivityType:I

    iget-object v1, p1, Landroid/window/TransitionFilter;->mRequirements:[Landroid/window/TransitionFilter$Requirement;

    aget-object v1, v1, v3

    sget-object v2, Lcom/honeyspace/transition/ShellTransitionManager;->LAUNCHER_COMPONENT_NAME:Landroid/content/ComponentName;

    iput-object v2, v1, Landroid/window/TransitionFilter$Requirement;->mTopActivity:Landroid/content/ComponentName;

    iget-object v1, p1, Landroid/window/TransitionFilter;->mRequirements:[Landroid/window/TransitionFilter$Requirement;

    aget-object v1, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_0

    iput-object v2, v1, Landroid/window/TransitionFilter$Requirement;->mModes:[I

    iget-object v1, p1, Landroid/window/TransitionFilter;->mRequirements:[Landroid/window/TransitionFilter$Requirement;

    aget-object v1, v1, v3

    iput v4, v1, Landroid/window/TransitionFilter$Requirement;->mOrder:I

    iget-object v1, p1, Landroid/window/TransitionFilter;->mRequirements:[Landroid/window/TransitionFilter$Requirement;

    aget-object v1, v1, v4

    sget-object v2, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->APP_CLOSE:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    if-ne p2, v2, :cond_6

    move v3, v4

    goto :goto_2

    :cond_6
    const/4 v3, 0x3

    :goto_2
    iput v3, v1, Landroid/window/TransitionFilter$Requirement;->mActivityType:I

    iget-object v1, p1, Landroid/window/TransitionFilter;->mRequirements:[Landroid/window/TransitionFilter$Requirement;

    aget-object v1, v1, v4

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    iput-object v0, v1, Landroid/window/TransitionFilter$Requirement;->mModes:[I

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getProxy()Lcom/honeyspace/sdk/transition/ShellTransitions;

    move-result-object v0

    if-ne p2, v2, :cond_7

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->appCloseTransition:Landroid/window/RemoteTransition;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    goto :goto_3

    :cond_7
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsCloseTransition:Landroid/window/RemoteTransition;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    :goto_3
    invoke-interface {v0, p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransitions;->registerRemoteTransition(Landroid/window/RemoteTransition;Landroid/window/TransitionFilter;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x1
        0x3
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x4
    .end array-data
.end method

.method public final resetStartingWindowListener()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->startingWindowListener:Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/ShellTransitionManager$StartingWindowListener;->setTransitionManager(Lcom/honeyspace/transition/ShellTransitionManager;)V

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->startingWindow:Lcom/android/wm/shell/startingsurface/d;

    invoke-interface {p0, v1}, Lcom/android/wm/shell/startingsurface/d;->A(Lcom/android/wm/shell/startingsurface/g;)V

    return-void
.end method

.method public final runTheRest(Ljava/lang/Runnable;)V
    .locals 8

    const-string v0, "rest"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "runTheRest() called"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->restRunnableList:Lcom/honeyspace/transition/utils/RunnableList;

    if-eqz v0, :cond_0

    const-string v1, "runTheRest, add. if already destroyed, immediately execute"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/honeyspace/transition/utils/RunnableList;->add(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lcom/honeyspace/transition/ShellTransitionManager;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/transition/ShellTransitionManager$runTheRest$2$1;

    const/4 v0, 0x0

    invoke-direct {v5, p0, p1, v0}, Lcom/honeyspace/transition/ShellTransitionManager$runTheRest$2$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Ljava/lang/Runnable;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    return-void
.end method

.method public final setCancelAnimationDelegate()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getOpenDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->setCancelAnimationDelegate(Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;)V

    :cond_0
    return-void
.end method

.method public final setFinishTaskTransaction(ILandroid/window/PictureInPictureSurfaceTransaction;Landroid/view/SurfaceControl;)V
    .locals 2

    const-string v0, "finishTransaction"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setFinishTaskTransaction "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsAnimationController:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->setFinishTaskTransaction(ILandroid/window/PictureInPictureSurfaceTransaction;Landroid/view/SurfaceControl;)V

    :cond_0
    return-void
.end method

.method public final setOpenTransitionInfo(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    return-void
.end method

.method public final setProxy(Lcom/honeyspace/sdk/transition/ShellTransitions;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->proxy:Lcom/honeyspace/sdk/transition/ShellTransitions;

    return-void
.end method

.method public final setRunningGestureTransition(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->isRunningGestureTransition:Z

    return-void
.end method

.method public final setScreenMgr(Lcom/honeyspace/sdk/HoneyScreenManager;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-void
.end method

.method public final setTransitionParams(Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    return-void
.end method

.method public final setWillFinishToHome(Z)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsAnimationController:Lcom/honeyspace/transition/remote/RecentsAnimationController;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/remote/RecentsAnimationController;->setWillFinishToHome(Z)V

    :cond_0
    return-void
.end method

.method public final startActivityFromRecents(Lcom/android/systemui/shared/recents/model/Task$TaskKey;Landroid/app/ActivityOptions;)Z
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "options"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "startActivityFromRecents"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->startActivityFromRecents(Lcom/android/systemui/shared/recents/model/Task$TaskKey;Landroid/app/ActivityOptions;)Z

    move-result p0

    return p0
.end method

.method public startCancelAnimation(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLjava/lang/Runnable;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "rootView"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "startCancelAnimation"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getFactory()Lcom/honeyspace/transition/ShellAnimationDelegateFactory;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->APP_CLOSE:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    iget-object v4, v0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionMap:Ljava/util/Map;

    invoke-virtual {v2, v3, v4}, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->getDelegate(Lcom/honeyspace/sdk/transition/ShellTransition$Type;Ljava/util/Map;)Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;

    const/4 v4, 0x2

    const/4 v11, 0x0

    invoke-direct {v3, v2, v11, v4, v11}, Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;-><init>(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/Animator;ILkotlin/jvm/internal/f;)V

    iput-object v3, v0, Lcom/honeyspace/transition/ShellTransitionManager;->cancelCloseTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;

    new-instance v3, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5, v11}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(IILkotlin/jvm/internal/f;)V

    invoke-virtual {v3, v1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v10, 0x0

    move-object v5, v2

    invoke-static/range {v5 .. v10}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->setInfo$default(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;ILjava/lang/Object;)V

    if-eqz p4, :cond_0

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v11

    :goto_0
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lgi/k;->c(Ljava/lang/Float;F)Z

    move-result v3

    if-nez v3, :cond_3

    if-eqz p4, :cond_1

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    :cond_1
    invoke-static {v11, v4}, Lgi/k;->c(Ljava/lang/Float;F)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    move-object/from16 v9, p4

    goto :goto_2

    :cond_3
    :goto_1
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/transition/ShellTransitionManagerKt;->toRect(Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object v1

    move-object v9, v1

    :goto_2
    const/4 v10, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x1

    const/16 v14, 0x14

    const/4 v15, 0x0

    move-object v5, v2

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move/from16 v11, p5

    invoke-static/range {v5 .. v15}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCurrentShellAnimator$default(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZILjava/lang/Object;)Landroid/animation/AnimatorSet;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v2, v0, Lcom/honeyspace/transition/ShellTransitionManager;->cancelCloseTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;

    if-nez v2, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v2, v1}, Lcom/honeyspace/transition/ShellTransitionManager$CancelClosingTransitionInfo;->setAnimator(Landroid/animation/Animator;)V

    :goto_3
    new-instance v2, Lcom/honeyspace/transition/ShellTransitionManager$startCancelAnimation$lambda$46$lambda$45$lambda$44$$inlined$doOnEnd$1;

    move-object/from16 v3, p6

    invoke-direct {v2, v0, v3}, Lcom/honeyspace/transition/ShellTransitionManager$startCancelAnimation$lambda$46$lambda$45$lambda$44$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    :cond_5
    return-void
.end method

.method public final startCloseRecents(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V
    .locals 1

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->context:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method

.method public final startCloseTransition(Landroid/content/ComponentName;ZLandroid/app/Activity;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V
    .locals 24

    move-object/from16 v12, p0

    move/from16 v13, p2

    new-instance v14, Lcom/honeyspace/transition/h;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lcom/honeyspace/transition/h;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/ComponentName;ZLandroid/app/Activity;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V

    invoke-direct {v12, v14}, Lcom/honeyspace/transition/ShellTransitionManager;->handleOpenTransition(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startCloseTransition, toHome: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", startRect: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/RecentScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Normal;

    xor-int/lit8 v3, v13, 0x1

    invoke-interface {v0, v2, v3}, Lcom/honeyspace/sdk/transition/ContentsAnimation;->updateBackground(Lcom/honeyspace/sdk/HoneyState;Z)V

    if-nez v13, :cond_1

    return-void

    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getFactory()Lcom/honeyspace/transition/ShellAnimationDelegateFactory;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->APP_CLOSE:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    iget-object v3, v12, Lcom/honeyspace/transition/ShellTransitionManager;->transitionMap:Ljava/util/Map;

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->getDelegate(Lcom/honeyspace/sdk/transition/ShellTransition$Type;Ljava/util/Map;)Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object v0

    if-eqz p3, :cond_2

    invoke-virtual/range {p3 .. p3}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    new-instance v3, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-direct {v3, v4, v6, v5}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(IILkotlin/jvm/internal/f;)V

    invoke-virtual {v3, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x6

    const/4 v9, 0x0

    move-object v4, v0

    invoke-static/range {v4 .. v9}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->setInfo$default(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;ILjava/lang/Object;)V

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0xc0

    const/16 v23, 0x0

    move-object v13, v0

    move-object/from16 v14, p4

    move-object/from16 v15, p5

    move-object/from16 v16, p6

    move-object/from16 v17, p9

    move-object/from16 v18, p7

    move/from16 v19, p8

    invoke-static/range {v13 .. v23}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->getCurrentShellAnimator$default(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZILjava/lang/Object;)Landroid/animation/AnimatorSet;

    move-result-object v1

    if-eqz v1, :cond_2

    new-instance v3, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;

    move-object/from16 p2, v3

    move-object/from16 p3, p0

    move-object/from16 p4, p1

    move-object/from16 p5, p10

    move-object/from16 p6, v0

    move-object/from16 p7, v1

    invoke-direct/range {p2 .. p7}, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/ComponentName;Ljava/lang/Runnable;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Landroid/animation/AnimatorSet;)V

    invoke-virtual {v1, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnEnd$1;

    invoke-direct {v0, v12}, Lcom/honeyspace/transition/ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    invoke-virtual {v1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    sget-object v3, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_CLOSE_TO_HOME:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const-string v4, "gesture"

    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/honeyspace/common/performance/JankWrapper;->addCujInstrumentation(Landroid/animation/Animator;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    :cond_2
    return-void
.end method

.method public final startGestureTransition(ZZILandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V
    .locals 13

    move-object v9, p0

    move-object/from16 v0, p4

    move/from16 v10, p6

    const-string v1, "intent"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "listener"

    move-object/from16 v11, p5

    invoke-static {v11, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->useTransferCallback()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v12, Lcom/honeyspace/transition/f;

    move-object v1, v12

    move-object v2, p0

    move v3, p1

    move v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/transition/f;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;ZZILandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V

    invoke-direct {p0, v12}, Lcom/honeyspace/transition/ShellTransitionManager;->handleOpenTransition(Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startGestureTransition homeIsOnTop: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v8

    if-eqz v10, :cond_1

    if-eqz p2, :cond_2

    :cond_1
    invoke-static {v8}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->setTransientLaunch(Landroid/app/ActivityOptions;)Landroid/app/ActivityOptions;

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {v8, v1, v2}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->setRecentSourceInfo(Landroid/app/ActivityOptions;J)Landroid/app/ActivityOptions;

    new-instance v12, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;

    move-object v1, v12

    move-object v2, p0

    move v3, p1

    move/from16 v4, p6

    move v5, p2

    move-object/from16 v6, p5

    move/from16 v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;ZZZLcom/honeyspace/sdk/transition/RecentsAnimation;I)V

    move-object v6, v12

    check-cast v6, Landroid/view/IRecentsAnimationRunner;

    const/4 v1, 0x1

    iput-boolean v1, v9, Lcom/honeyspace/transition/ShellTransitionManager;->isRunningGestureTransition:Z

    iget-object v1, v9, Lcom/honeyspace/transition/ShellTransitionManager;->restRunnableList:Lcom/honeyspace/transition/utils/RunnableList;

    const/4 v7, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/RunnableList;->isEmpty()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_0

    :cond_3
    move-object v1, v7

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "set restRunnableList: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v9, Lcom/honeyspace/transition/ShellTransitionManager;->restRunnableList:Lcom/honeyspace/transition/utils/RunnableList;

    if-nez v1, :cond_4

    new-instance v1, Lcom/honeyspace/transition/utils/RunnableList;

    invoke-direct {v1}, Lcom/honeyspace/transition/utils/RunnableList;-><init>()V

    :cond_4
    iput-object v1, v9, Lcom/honeyspace/transition/ShellTransitionManager;->restRunnableList:Lcom/honeyspace/transition/utils/RunnableList;

    :try_start_0
    sget-boolean v1, Lcom/honeyspace/transition/ShellTransitionManager;->ENABLE_SHELL_TRANSITIONS:Z

    if-eqz v1, :cond_7

    new-instance v1, Lcom/honeyspace/transition/g;

    invoke-direct {v1, p0, v0, v8, v6}, Lcom/honeyspace/transition/g;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/Intent;Landroid/app/ActivityOptions;Landroid/view/IRecentsAnimationRunner;)V

    iget-object v0, v9, Lcom/honeyspace/transition/ShellTransitionManager;->closeGestureTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->getStartRecentsTransitionCallback()Ljava/lang/Runnable;

    move-result-object v2

    if-nez v2, :cond_5

    if-eqz p1, :cond_5

    const-string v2, "Recents animation starting by recents key is pending"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/ShellTransitionManager$ClosingTransitionInfo;->setStartRecentsTransitionCallback(Ljava/lang/Runnable;)V

    sget-object v0, Lmm/n;->a:Lmm/n;

    goto :goto_1

    :cond_5
    iget-object v0, v9, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v9, Lcom/honeyspace/transition/ShellTransitionManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$2$1;

    invoke-direct {v4, p0, v6, v7}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$2$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/view/IRecentsAnimationRunner;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object p1, v0

    move-object p2, v2

    move-object/from16 p3, v3

    move-object/from16 p4, v4

    move/from16 p5, v5

    move-object/from16 p6, v6

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    :goto_1
    if-nez v0, :cond_8

    :cond_6
    invoke-virtual {v1}, Lcom/honeyspace/transition/g;->run()V

    goto :goto_2

    :cond_7
    new-instance v8, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move/from16 v4, p6

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;ZZZLandroid/view/IRecentsAnimationRunner;)V

    iget-object v1, v9, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v9, Lcom/honeyspace/transition/ShellTransitionManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$3;

    invoke-direct {v4, p0, v0, v8, v7}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$3;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Landroid/content/Intent;Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$legacyListener$1;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x2

    const/4 v5, 0x0

    move-object p1, v1

    move-object p2, v2

    move-object/from16 p3, v3

    move-object/from16 p4, v4

    move/from16 p5, v0

    move-object/from16 p6, v5

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_8
    :goto_2
    return-void
.end method

.method public final startHomeQuickSwitchAnimation(FZ)V
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/transition/ContentsAnimation;->playQuickSwitchAnimation(FZ)V

    return-void
.end method

.method public final startPairActivity(Landroid/os/Message;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/view/View;)V
    .locals 5

    const-string v0, "message"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->isPhoneType()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getTransitionParams()Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v3

    iget-object v4, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionMap:Ljava/util/Map;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;Lcom/honeyspace/sdk/HoneyScreenManager;Ljava/util/Map;)V

    new-instance v1, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, v4, v2, v3}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(IILkotlin/jvm/internal/f;)V

    invoke-virtual {v1, p3}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setIcon(Landroid/graphics/drawable/Drawable;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v4

    :cond_0
    invoke-virtual {v1, v4}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setIconSize(I)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/honeyspace/transition/PairAppsShellTransitionRunner;->setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V

    sget-object p2, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    invoke-virtual {p2, p3}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->init(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p2

    check-cast v0, Landroid/window/IRemoteTransition;

    const-string p3, "startPairActivity"

    invoke-direct {p0, v0, p3}, Lcom/honeyspace/transition/ShellTransitionManager;->getRemoteTransition(Landroid/window/IRemoteTransition;Ljava/lang/String;)Landroid/window/RemoteTransition;

    move-result-object p3

    check-cast p3, Landroid/os/Parcelable;

    const-string v0, "remote_transition"

    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    :cond_1
    sget-object p2, Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;->INSTANCE:Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->context:Landroid/content/Context;

    invoke-virtual {p2, p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager$MultiWindowService;->startPairActivity(Landroid/content/Context;Landroid/os/Message;)V

    return-void
.end method

.method public final startPipTransition(Ljava/util/Map;Landroid/app/Activity;Lum/c;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/app/Activity;",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "transitionInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "endCallback"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->startPipTransition$lambda$33(Ljava/util/Map;)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startPipTransition, toHome: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/transition/ShellTransitionManager;->startPipTransition$lambda$33(Ljava/util/Map;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/sdk/RecentScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Normal;

    const/4 p2, 0x2

    invoke-static {p0, p1, v1, p2, v2}, Lcom/honeyspace/sdk/transition/ContentsAnimation$DefaultImpls;->updateBackground$default(Lcom/honeyspace/sdk/transition/ContentsAnimation;Lcom/honeyspace/sdk/HoneyState;ZILjava/lang/Object;)V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getFactory()Lcom/honeyspace/transition/ShellAnimationDelegateFactory;

    move-result-object v0

    sget-object v3, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->HOME_PIP:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    iget-object v4, p0, Lcom/honeyspace/transition/ShellTransitionManager;->transitionMap:Ljava/util/Map;

    invoke-virtual {v0, v3, v4}, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->getDelegate(Lcom/honeyspace/sdk/transition/ShellTransition$Type;Ljava/util/Map;)Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object v0

    instance-of v3, v0, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

    if-eqz v3, :cond_1

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

    goto :goto_0

    :cond_1
    move-object v3, v2

    :goto_0
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    new-instance v4, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    const/4 v5, 0x1

    invoke-direct {v4, v1, v5, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(IILkotlin/jvm/internal/f;)V

    invoke-virtual {v4, p2}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v10, 0x0

    move-object v5, v0

    invoke-static/range {v5 .. v10}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;->setInfo$default(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;ILjava/lang/Object;)V

    invoke-interface {v0, p1}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->getCurrentShellAnimator(Ljava/util/Map;)Landroid/animation/AnimatorSet;

    move-result-object p1

    if-eqz p1, :cond_2

    new-instance p2, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnStart$1;

    invoke-direct {p2, p0}, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    invoke-virtual {p1, p2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p2, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnEnd$1;

    invoke-direct {p2, p0, p3, v3}, Lcom/honeyspace/transition/ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lum/c;Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;)V

    invoke-virtual {p1, p2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    :cond_2
    iput-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->homePipDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    return-void
.end method

.method public final startShellTransition(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Z)V
    .locals 7

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    new-instance p2, Lf/e;

    const/16 v0, 0x13

    invoke-direct {p2, v0, p0, p1}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/transition/ShellTransitionManager;->handleOnGoingTransitionBeforeStart(Ljava/lang/Runnable;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getIntent()Landroid/content/Intent;

    move-result-object p2

    if-eqz p2, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startShellTransition "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {p2}, Landroid/content/Intent;->getFlags()I

    move-result v3

    and-int/lit16 v3, v3, 0x4000

    if-nez v3, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/honeyspace/transition/ShellTransitionManager;->getViewBounds(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getUser()Landroid/os/UserHandle;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getUser()Landroid/os/UserHandle;

    move-result-object v4

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    if-eqz v3, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v3, p2, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "info.targetView.context"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    const-class v4, Landroid/content/pm/LauncherApps;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/LauncherApps;

    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->toBundle()Landroid/os/Bundle;

    move-result-object v6

    invoke-virtual {v3, v4, p1, v5, v6}, Landroid/content/pm/LauncherApps;->startMainActivity(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "android.activity.forceLaunchTaskOnHome"

    invoke-virtual {v3, v4, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    new-instance v4, Lcom/honeyspace/common/reflection/ContextReflection;

    invoke-direct {v4}, Lcom/honeyspace/common/reflection/ContextReflection;-><init>()V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v4, v1, p2, v3, p1}, Lcom/honeyspace/common/reflection/ContextReflection;->startActivityAsUser(Ljava/lang/Object;Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->isNewDex()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-direct {p0, v1}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1, v2}, Landroid/app/Activity;->moveTaskToBack(Z)Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    :goto_0
    const-string p1, ""

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :catch_2
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :catch_3
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_5

    goto :goto_2

    :cond_5
    move v2, v4

    :goto_2
    if-eqz v2, :cond_6

    :try_start_1
    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->removeCategory(Ljava/lang/String;)V

    const-string v2, "android.intent.category.DEFAULT"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x10000000

    invoke-virtual {p2, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v1, p2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4

    goto :goto_3

    :catch_4
    sget v0, Lcom/honeyspace/transition/R$string;->app_disabled:I

    invoke-static {v1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unable to launch. exception: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", intent = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_6
    :goto_3
    return-void
.end method

.method public final startShellTransitionForShortcut(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;ZZ)V
    .locals 6

    const-string v0, "activity "

    const-string v1, "info"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "item"

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p4, :cond_0

    new-instance p4, Lcom/honeyspace/transition/d;

    invoke-direct {p4, p0, p1, p2, p3}, Lcom/honeyspace/transition/d;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V

    invoke-virtual {p0, p4}, Lcom/honeyspace/transition/ShellTransitionManager;->handleOnGoingTransitionBeforeStart(Ljava/lang/Runnable;)Z

    move-result p4

    if-eqz p4, :cond_0

    return-void

    :cond_0
    const-string p4, "fail to start shortcut - "

    if-eqz p3, :cond_2

    :try_start_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    const-class v0, Landroid/content/pm/LauncherApps;

    invoke-virtual {p3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    check-cast v0, Landroid/content/pm/LauncherApps;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_1

    const-string p3, ""

    :cond_1
    move-object v1, p3

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getShortcutId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->toBundle()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual/range {v0 .. v5}, Landroid/content/pm/LauncherApps;->startShortcut(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p3

    if-eqz p3, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    :goto_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " view context "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p3, p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :catch_1
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->context:Landroid/content/Context;

    sget p1, Lcom/honeyspace/transition/R$string;->activity_not_found:I

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

.method public final startSplitTask(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;)V
    .locals 24

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const-string v0, "info"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/ShellTransitionManager;->hasControlRemoteAppTransitionPermission()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getFreezeTaskList()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {v8}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->setFreezeRecentTasksList(Landroid/app/ActivityOptions;)Landroid/app/ActivityOptions;

    :cond_1
    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getTargetView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->init(Landroid/view/View;)V

    new-instance v9, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;

    iget-object v0, v6, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v9, v0}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    new-instance v10, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    iget-object v2, v6, Lcom/honeyspace/transition/ShellTransitionManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/honeyspace/transition/ShellTransitionManager$startSplitTask$1;

    invoke-direct {v3}, Lcom/honeyspace/transition/ShellTransitionManager$startSplitTask$1;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    move-result-object v4

    new-instance v5, Lcom/honeyspace/transition/ShellTransitionManager$startSplitTask$2;

    invoke-direct {v5, v6}, Lcom/honeyspace/transition/ShellTransitionManager$startSplitTask$2;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    move-object v0, v10

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Type;Lum/a;)V

    iput-object v10, v6, Lcom/honeyspace/transition/ShellTransitionManager;->openTransitionInfo:Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    new-instance v0, Lcom/honeyspace/transition/ShellTransitionManager$startSplitTask$3;

    invoke-direct {v0, v6}, Lcom/honeyspace/transition/ShellTransitionManager$startSplitTask$3;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    new-instance v1, Lcom/honeyspace/transition/ShellTransitionManager$startSplitTask$4;

    invoke-direct {v1, v6}, Lcom/honeyspace/transition/ShellTransitionManager$startSplitTask$4;-><init>(Lcom/honeyspace/transition/ShellTransitionManager;)V

    invoke-virtual {v9, v0, v1}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->setCallbacks(Lum/a;Lum/a;)V

    invoke-virtual {v9, v7}, Lcom/honeyspace/transition/SplitTaskShellTransitionRunner;->setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;)V

    check-cast v9, Landroid/window/IRemoteTransition;

    const-string v0, "LaunchSplitPair"

    invoke-direct {v6, v9, v0}, Lcom/honeyspace/transition/ShellTransitionManager;->getRemoteTransition(Landroid/window/IRemoteTransition;Ljava/lang/String;)Landroid/window/RemoteTransition;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v6, Lcom/honeyspace/transition/ShellTransitionManager;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    move v1, v3

    goto :goto_1

    :cond_3
    :goto_0
    move v1, v4

    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v2, v2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v2, v2, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v4, v4, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v4, v4, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getCellTaskId()I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getSplitPosition()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getSplitRatio()F

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getStackedVertically()Z

    move-result v11

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getCellPosition()I

    move-result v12

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getCellRatio()F

    move-result v13

    const-string v14, "startSplitTask, taskId1: "

    const-string v15, ", taskId2: "

    const-string v3, ", taskId3: "

    invoke-static {v14, v2, v15, v4, v3}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", splitPosition: "

    const-string v4, ", splitRatio: "

    invoke-static {v2, v5, v3, v9, v4}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ", stackedVertically: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", cellPosition: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", cellRatio: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ", isSupport3Split: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v1, :cond_4

    iget-object v10, v6, Lcom/honeyspace/transition/ShellTransitionManager;->splitScreen:Lcom/android/wm/shell/splitscreen/d;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v11, v1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {v8}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v12

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v13, v1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    const/4 v14, 0x0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getCellTaskId()I

    move-result v15

    const/16 v16, 0x0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getSplitPosition()I

    move-result v17

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getSplitRatio()F

    move-result v18

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getCellPosition()I

    move-result v19

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getCellRatio()F

    move-result v20

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getStackedVertically()Z

    move-result v21

    const/16 v23, 0x0

    move-object/from16 v22, v0

    invoke-interface/range {v10 .. v23}, Lcom/android/wm/shell/splitscreen/d;->q(ILandroid/os/Bundle;ILandroid/os/Bundle;ILandroid/os/Bundle;IFIFZLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V

    return-void

    :cond_4
    iget-object v10, v6, Lcom/honeyspace/transition/ShellTransitionManager;->splitScreen:Lcom/android/wm/shell/splitscreen/d;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v11, v1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {v8}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v12

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v13, v1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    const/4 v14, 0x0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getSplitPosition()I

    move-result v15

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getSplitRatio()F

    move-result v16

    const/16 v18, 0x0

    move-object/from16 v17, v0

    invoke-interface/range {v10 .. v18}, Lcom/android/wm/shell/splitscreen/d;->k(ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final startSplitTaskWithoutAnimation(I)V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->splitScreen:Lcom/android/wm/shell/splitscreen/d;

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move v1, p1

    invoke-interface/range {v0 .. v8}, Lcom/android/wm/shell/splitscreen/d;->k(ILandroid/os/Bundle;ILandroid/os/Bundle;IFLandroid/window/RemoteTransition;Lcom/android/internal/logging/InstanceId;)V

    return-void
.end method

.method public final unregisterRemoteTransitions(Landroid/app/Activity;)V
    .locals 3

    sget-object v0, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->clear()V

    sget-object v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->clear()V

    sget-boolean v0, Lcom/honeyspace/transition/ShellTransitionManager;->ENABLE_SHELL_TRANSITIONS:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getProxy()Lcom/honeyspace/sdk/transition/ShellTransitions;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/ShellTransitions;->unshareTransactionQueue()V

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->setToken(Landroid/os/IBinder;)V

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager;->lifecycleObserver:Landroidx/lifecycle/LifecycleObserver;

    if-eqz v0, :cond_3

    instance-of v2, p1, Landroidx/activity/i;

    if-eqz v2, :cond_1

    check-cast p1, Landroidx/activity/i;

    goto :goto_0

    :cond_1
    move-object p1, v1

    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroidx/activity/i;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle;->removeObserver(Landroidx/lifecycle/LifecycleObserver;)V

    :cond_2
    iput-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->lifecycleObserver:Landroidx/lifecycle/LifecycleObserver;

    :cond_3
    invoke-direct {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->hasControlRemoteAppTransitionPermission()Z

    move-result p1

    if-nez p1, :cond_4

    return-void

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->appCloseTransition:Landroid/window/RemoteTransition;

    const/4 v0, 0x1

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getProxy()Lcom/honeyspace/sdk/transition/ShellTransitions;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/honeyspace/sdk/transition/ShellTransitions;->unregisterRemoteTransition(Landroid/window/RemoteTransition;)V

    iput-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->appCloseTransition:Landroid/window/RemoteTransition;

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->appCloseRunner:Lcom/honeyspace/transition/ShellAnimationRunner;

    if-eqz p1, :cond_5

    invoke-virtual {p1, v1, v0}, Lcom/honeyspace/transition/ShellAnimationRunner;->setDelegate(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Z)V

    :cond_5
    iput-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->appCloseRunner:Lcom/honeyspace/transition/ShellAnimationRunner;

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->appCloseDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    if-eqz p1, :cond_6

    invoke-interface {p1}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->destroy()V

    :cond_6
    iput-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->appCloseDelegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    :cond_7
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsCloseTransition:Landroid/window/RemoteTransition;

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getProxy()Lcom/honeyspace/sdk/transition/ShellTransitions;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/honeyspace/sdk/transition/ShellTransitions;->unregisterRemoteTransition(Landroid/window/RemoteTransition;)V

    iput-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsCloseTransition:Landroid/window/RemoteTransition;

    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsCloseRunner:Lcom/honeyspace/transition/ShellAnimationRunner;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/honeyspace/transition/ShellAnimationRunner;->getDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-interface {p1}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->destroy()V

    :cond_8
    iget-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsCloseRunner:Lcom/honeyspace/transition/ShellAnimationRunner;

    if-eqz p1, :cond_9

    invoke-virtual {p1, v1, v0}, Lcom/honeyspace/transition/ShellAnimationRunner;->setDelegate(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Z)V

    :cond_9
    iput-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager;->recentsCloseRunner:Lcom/honeyspace/transition/ShellAnimationRunner;

    :cond_a
    return-void
.end method
