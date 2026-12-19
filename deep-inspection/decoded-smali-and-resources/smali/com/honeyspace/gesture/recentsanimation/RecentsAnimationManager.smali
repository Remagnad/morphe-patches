.class public final Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;
.implements Lcom/honeyspace/sdk/transition/RecentsAnimation;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$Companion;,
        Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$Companion;

.field private static final HOME_FIXED_ORIENT_ENTER_WALLPAPER_SPEED_DELTA:F = 0.01f

.field private static final INFER_HOTSEAT_Y_POSITION:F = 0.88f

.field private static final RECENT_ENTER_BLUR_OFF_DURATION_MS:J = 0xfaL

.field private static final RECENT_ENTER_WALLPAPER_SPEED_DELTA:F = 0.04f

.field private static final TASKVIEW_POSITION_FROM_BOTTOM:F = 0.4f

.field private static final UPDATE_SYSUI_FLAGS_THRESHOLD:F = 0.85f


# instance fields
.field private final _swipeUpThresholdPassed:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

.field private capturedWallpaper:Landroid/graphics/Bitmap;

.field private final context:Landroid/content/Context;

.field private final defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field public displaySize:Landroid/graphics/Point;

.field private final dvfsManager:Lcom/honeyspace/common/boost/DvfsManager;

.field private endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

.field private finalCornerRadius:F

.field private finalDrawPosition:Landroid/graphics/RectF;

.field private final inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

.field private leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

.field private final mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private onCancelCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/a;",
            ">;"
        }
    .end annotation
.end field

.field private onFinishCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/a;",
            ">;"
        }
    .end annotation
.end field

.field private onRecentStartedCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/a;",
            ">;"
        }
    .end annotation
.end field

.field private onScreenshotFinishCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/e;",
            ">;"
        }
    .end annotation
.end field

.field private onStartCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/c;",
            ">;"
        }
    .end annotation
.end field

.field private onStartedCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/a;",
            ">;"
        }
    .end annotation
.end field

.field public pip:Lcom/android/wm/shell/pip/d;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final pipSource:Lcom/honeyspace/gesture/datasource/PipSource;

.field private final roleComponentObserver$delegate:Lmm/d;

.field public roleComponentObserverProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private setWindowBoundsInsets:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;",
            ">;"
        }
    .end annotation
.end field

.field private startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

.field public stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

.field private final styler$delegate:Lmm/d;

.field private final swipeUpThresholdPassed:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private targetView:Landroid/view/View;

.field private taskId:I

.field private final thresholdJob:Lkotlinx/coroutines/Job;

.field private final topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

.field private topTasksDrawCallback:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

.field private final wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

.field private final windowBounds$delegate:Lmm/d;

.field private final windowContext$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->Companion:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$Companion;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/datasource/PipSource;Lcom/honeyspace/common/boost/DvfsManager;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/transition/anim/WallpaperAnimator;Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Lcom/honeyspace/sdk/BackgroundUtils;)V
    .locals 1
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "topTaskUseCase"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pipSource"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dvfsManager"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userUnlockSource"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "wallpaperAnimator"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inputConsumerProxy"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundUtils"

    invoke-static {p12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p4, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p5, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p6, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iput-object p7, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->pipSource:Lcom/honeyspace/gesture/datasource/PipSource;

    iput-object p8, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->dvfsManager:Lcom/honeyspace/common/boost/DvfsManager;

    iput-object p9, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    iput-object p10, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    iput-object p11, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    iput-object p12, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    const-string p3, "RecentsAnimationManager"

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->tag:Ljava/lang/String;

    new-instance p3, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$roleComponentObserver$2;

    invoke-direct {p3, p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$roleComponentObserver$2;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    invoke-static {p3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->roleComponentObserver$delegate:Lmm/d;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onStartCallbacks:Ljava/util/List;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onStartedCallbacks:Ljava/util/List;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onRecentStartedCallbacks:Ljava/util/List;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onCancelCallbacks:Ljava/util/List;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onFinishCallbacks:Ljava/util/List;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onScreenshotFinishCallbacks:Ljava/util/List;

    invoke-static {p2}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result p2

    iput p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalCornerRadius:F

    new-instance p2, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$windowBounds$2;

    invoke-direct {p2, p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$windowBounds$2;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->windowBounds$delegate:Lmm/d;

    new-instance p2, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$windowContext$2;

    invoke-direct {p2, p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$windowContext$2;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->windowContext$delegate:Lmm/d;

    new-instance p2, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$styler$2;

    invoke-direct {p2, p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$styler$2;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->styler$delegate:Lmm/d;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->_swipeUpThresholdPassed:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->swipeUpThresholdPassed:Lkotlinx/coroutines/flow/StateFlow;

    const/4 p4, 0x0

    const/4 p5, 0x0

    new-instance p6, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$thresholdJob$1;

    const/4 p2, 0x0

    invoke-direct {p6, p0, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$thresholdJob$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lkotlin/coroutines/Continuation;)V

    const/4 p7, 0x3

    const/4 p8, 0x0

    move-object p3, p1

    invoke-static/range {p3 .. p8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->thresholdJob:Lkotlinx/coroutines/Job;

    new-instance p1, Lcom/android/systemui/shared/condition/d;

    const/4 p2, 0x5

    invoke-direct {p1, p2, p0}, Lcom/android/systemui/shared/condition/d;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->setWindowBoundsInsets:Ljava/util/function/Consumer;

    sget-object p1, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$topTasksDrawCallback$1;->INSTANCE:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$topTasksDrawCallback$1;

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->topTasksDrawCallback:Lum/c;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$lambda$3(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method public static final synthetic access$getBackgroundUtils$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/sdk/BackgroundUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    return-object p0
.end method

.method public static final synthetic access$getCapturedWallpaper$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->capturedWallpaper:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public static final synthetic access$getDvfsManager$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/common/boost/DvfsManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->dvfsManager:Lcom/honeyspace/common/boost/DvfsManager;

    return-object p0
.end method

.method public static final synthetic access$getLeashUpdater$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    return-object p0
.end method

.method public static final synthetic access$getMainDispatcher$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method public static final synthetic access$getOnScreenshotFinishCallbacks$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onScreenshotFinishCallbacks:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getRoleComponentObserver(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/gesture/utils/RoleComponentObserver;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSetWindowBoundsInsets$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Ljava/util/function/Consumer;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->setWindowBoundsInsets:Ljava/util/function/Consumer;

    return-object p0
.end method

.method public static final synthetic access$getSystemController(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/sdk/HoneySystemController;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getTargetView$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getTopTaskUseCase$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    return-object p0
.end method

.method public static final synthetic access$getTopTasksDrawCallback$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lum/c;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->topTasksDrawCallback:Lum/c;

    return-object p0
.end method

.method public static final synthetic access$getUserUnlockSource$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/common/utils/UserUnlockSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    return-object p0
.end method

.method public static final synthetic access$getWallpaperAnimator$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/transition/anim/WallpaperAnimator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    return-object p0
.end method

.method public static final synthetic access$getWindowBounds(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getWindowContext(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Landroid/content/Context;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$get_swipeUpThresholdPassed$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->_swipeUpThresholdPassed:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$isHomeOrRecentTarget(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/app/WindowConfiguration;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->isHomeOrRecentTarget(Landroid/app/WindowConfiguration;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$setCapturedWallpaper$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->capturedWallpaper:Landroid/graphics/Bitmap;

    return-void
.end method

.method public static final synthetic access$setTargetView$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    return-void
.end method

.method public static final synthetic access$startHomeActivity(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startHomeActivity()V

    return-void
.end method

.method public static synthetic b(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$lambda$1(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method public static synthetic c(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startHomeEntering()V

    return-void
.end method

.method private final canPipTransition(Landroid/view/RemoteAnimationTarget;)Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->pipSource:Lcom/honeyspace/gesture/datasource/PipSource;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/datasource/PipSource;->getPipIsActive()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string p1, "pip is already actived"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_0
    if-eqz p1, :cond_1

    iget-boolean p0, p1, Landroid/view/RemoteAnimationTarget;->allowEnterPip:Z

    goto :goto_0

    :cond_1
    move p0, v1

    :goto_0
    if-eqz p0, :cond_3

    if-eqz p1, :cond_2

    iget-object p0, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz p0, :cond_2

    iget-object p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->pictureInPictureParams:Landroid/app/PictureInPictureParams;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/PictureInPictureParams;->isAutoEnterEnabled()Z

    move-result p0

    goto :goto_1

    :cond_2
    move p0, v1

    :goto_1
    if-eqz p0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method private final captureWallpaperWhenFixedOrientation()V
    .locals 7

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->isFixedOrientation()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final classifyTargets([Landroid/view/RemoteAnimationTarget;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/view/RemoteAnimationTarget;",
            "Ljava/util/ArrayList<",
            "Landroid/view/RemoteAnimationTarget;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/view/RemoteAnimationTarget;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/view/RemoteAnimationTarget;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-static {p1}, Lnm/j;->h1([Ljava/lang/Object;)Lan/c;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lan/a;->s()I

    move-result v0

    invoke-virtual {p0}, Lan/a;->t()I

    move-result p0

    if-gt v0, p0, :cond_3

    :goto_1
    aget-object v1, p1, v0

    iget v2, v1, Landroid/view/RemoteAnimationTarget;->windowType:I

    const/16 v3, 0x7f2

    if-eq v2, v3, :cond_2

    const/16 v3, 0xa48

    if-eq v2, v3, :cond_1

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_1
    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    if-eq v0, p0, :cond_3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static synthetic d(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$lambda$12(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method private final deltaRotation(II)I
    .locals 0

    sub-int/2addr p2, p1

    if-gez p2, :cond_0

    add-int/lit8 p2, p2, 0x4

    :cond_0
    return p2
.end method

.method public static synthetic e(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startHomeEntering$lambda$24(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method public static synthetic f(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->setWindowBoundsInsets$lambda$0(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;)V

    return-void
.end method

.method private final finishController(ZZ)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "finishController() toHome = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", sendUserLeaveHint = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getPip()Lcom/android/wm/shell/pip/d;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/wm/shell/pip/d;->C()V

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->resume()V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->targetRelease()V

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/honeyspace/sdk/HoneySystemController;->finishGestureTransition(ZZ)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_FINISHED()I

    move-result p2

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HANDLER_INVALIDATED()I

    move-result p1

    or-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method private final forEachSafeAndClear(Ljava/util/List;Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT;>;",
            "Lum/c;",
            ")V"
        }
    .end annotation

    :cond_0
    invoke-static {p1}, Lnm/l;->A0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p2, p0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_0

    return-void
.end method

.method public static synthetic g(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$lambda$2(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method private final getAvailableWindowBounds()Landroid/graphics/RectF;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->isFixedOrientation()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getLastUpdateInfo()Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getAvailableWindowBounds()Landroid/graphics/RectF;

    move-result-object v1

    :cond_1
    :goto_0
    return-object v1
.end method

.method private final getCurrentDrawPosition()Landroid/graphics/RectF;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lnm/j;->g1([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/RemoteAnimationTarget;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->getLeashInfo(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getDrawPosition()Landroid/graphics/RectF;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Point;->y:I

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move-object v0, p0

    :goto_0
    return-object v0
.end method

.method private final getKeepClearAreaForHotseat(I)Landroid/graphics/Rect;
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Point;->y:I

    if-nez p1, :cond_0

    new-instance p1, Landroid/graphics/Rect;

    int-to-float v1, p0

    const v2, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v2, 0x0

    invoke-direct {p1, v2, v1, v0, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    :goto_0
    return-object p1
.end method

.method private final getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->roleComponentObserver$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-roleComponentObserver>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    return-object p0
.end method

.method private final getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->styler$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    return-object p0
.end method

.method private final getSystemController()Lcom/honeyspace/sdk/HoneySystemController;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySystemController$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    return-object p0
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->windowBounds$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method private final getWindowContext()Landroid/content/Context;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->windowContext$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-windowContext>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic h(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$lambda$10(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method private final hasTranslucentTarget(Ljava/util/ArrayList;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/RemoteAnimationTarget;",
            ">;)Z"
        }
    .end annotation

    instance-of p0, p1, Ljava/util/Collection;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/RemoteAnimationTarget;

    iget-boolean p1, p1, Landroid/view/RemoteAnimationTarget;->isTranslucent:Z

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method public static synthetic i(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$lambda$6(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method private final initStateCallbacks()V
    .locals 5

    const-string v0, "initStateCallbacks"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/gesture/utils/MultiStateCallback;

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_NAMES()[Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;-><init>([Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->setStateCallbacks(Lcom/honeyspace/gesture/utils/MultiStateCallback;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_START()I

    move-result v2

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/4 v4, 0x2

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_START_BYKEY()I

    move-result v2

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v4, 0xa

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_START_HOME_SCREEN()I

    move-result v3

    or-int/2addr v2, v3

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v4, 0xb

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_START_RECENTS_SCREEN()I

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_APPEARED()I

    move-result v3

    or-int/2addr v2, v3

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v4, 0xc

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_START_RECENTS_ACTIVITY()I

    move-result v3

    or-int/2addr v2, v3

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v4, 0xd

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_START_TASK_SCREEN()I

    move-result v3

    or-int/2addr v2, v3

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v4, 0xe

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_END()I

    move-result v3

    or-int/2addr v2, v3

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v4, 0xf

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HOME_ANIMATION_END()I

    move-result v3

    or-int/2addr v2, v3

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v4, 0x10

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HOME_PIP_ANIMATION_END()I

    move-result v3

    or-int/2addr v2, v3

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v4, 0x11

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HANDLER_INVALIDATED()I

    move-result v2

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v4, 0x12

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_CANCELED()I

    move-result v3

    or-int/2addr v2, v3

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/4 v4, 0x3

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_CANCELED()I

    move-result v2

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/4 v4, 0x4

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/4 v4, 0x5

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_APPEARED()I

    move-result v2

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/4 v4, 0x6

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HOME_ANIMATION_START()I

    move-result v2

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/4 v4, 0x7

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HOME_ANIMATION_END()I

    move-result v2

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v4, 0x8

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_APPEAR_TASKLISTVIEW()I

    move-result v1

    or-int/2addr v1, v2

    new-instance v2, Lcom/honeyspace/gesture/recentsanimation/d;

    const/16 v3, 0x9

    invoke-direct {v2, p0, v3}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    return-void
.end method

.method private static final initStateCallbacks$lambda$1(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startGestureTransition(Z)V

    return-void
.end method

.method private static final initStateCallbacks$lambda$10(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onRecentStartedCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onRecentStartedCallbacks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private static final initStateCallbacks$lambda$11(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "AppCloseAnimation"

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-static {v0, p0}, Landroid/os/Trace;->beginAsyncSection(Ljava/lang/String;I)V

    return-void
.end method

.method private static final initStateCallbacks$lambda$12(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "AppCloseAnimation"

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-static {v0, p0}, Landroid/os/Trace;->endAsyncSection(Ljava/lang/String;I)V

    return-void
.end method

.method private static final initStateCallbacks$lambda$13(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->overLayBlurAnimation()V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->captureWallpaperWhenFixedOrientation()V

    return-void
.end method

.method private static final initStateCallbacks$lambda$2(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onSettledOnTarget(ZZ)V

    return-void
.end method

.method private static final initStateCallbacks$lambda$3(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onSettledOnTarget(ZZ)V

    return-void
.end method

.method private static final initStateCallbacks$lambda$4(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onSettledOnTarget(ZZ)V

    return-void
.end method

.method private static final initStateCallbacks$lambda$6(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onCancelCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onCancelCallbacks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private static final initStateCallbacks$lambda$8(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onStartedCallbacks:Ljava/util/List;

    :cond_0
    invoke-static {p0}, Lnm/l;->A0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_0

    return-void
.end method

.method private static final synthetic initStateCallbacks$startGestureTransition(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startGestureTransition$default(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;ZILjava/lang/Object;)V

    return-void
.end method

.method private final invalidate()V
    .locals 3

    const-string v0, "invalidate"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->end()V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->thresholdJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->clear()V

    :cond_0
    iput-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    iput-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    iput-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    iput-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->capturedWallpaper:Landroid/graphics/Bitmap;

    sget-object v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->clear()V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onStartCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onStartedCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onRecentStartedCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onCancelCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onScreenshotFinishCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$invalidate$1;->INSTANCE:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$invalidate$1;

    iput-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->topTasksDrawCallback:Lum/c;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->notifyFinish()V

    return-void
.end method

.method private final isFixedOrientation()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getHomeTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemController;->getCurrentRootTarget()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private final isHomeOrRecentTarget(Landroid/app/WindowConfiguration;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    invoke-virtual {p1}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result p0

    const/4 p1, 0x2

    if-ne p0, p1, :cond_0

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

.method public static synthetic j(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$lambda$13(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method public static synthetic k(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$lambda$11(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method public static synthetic l(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startRecentEntering()V

    return-void
.end method

.method public static synthetic m(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startRecentEntering$lambda$25(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method private final moveTask(Lcom/honeyspace/sdk/source/entity/LeashTask;)V
    .locals 5

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneySystemController;->finishRunningTransition(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getTargetRect()Landroid/graphics/Rect;

    move-result-object v0

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iput-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalDrawPosition:Landroid/graphics/RectF;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getCornerRadius()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalCornerRadius:F

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;-><init>(Landroid/graphics/Point;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalDrawPosition:Landroid/graphics/RectF;

    const-string v2, "finalDrawPosition"

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->setDrawPosition(Landroid/graphics/RectF;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getCornerRadius()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->setCornerRadius(F)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getAnimationProgress()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->setAnimationProgress(F)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getFullScreenProgress()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->setFullScreenProgress(F)V

    sget-object v1, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    new-instance v4, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$moveTask$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lcom/honeyspace/sdk/source/entity/LeashTask;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    const/4 p1, 0x2

    invoke-static {v1, v4, v3, p1, v3}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->repeatOnUpdate$default(Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;Lum/c;Lum/c;ILjava/lang/Object;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalDrawPosition:Landroid/graphics/RectF;

    if-eqz p0, :cond_0

    invoke-virtual {v1, p0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->animateToFinalPosition(Landroid/graphics/RectF;)V

    return-void

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public static synthetic n(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->invalidate()V

    return-void
.end method

.method private final notifyFinish()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onFinishCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onFinishCallbacks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public static synthetic o(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$startGestureTransition(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method private final onGestureEnd()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onGestureEnd: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;->isLauncher()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    sget-object v2, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->getHOME()Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    move-result-object v2

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finishController(ZZ)V

    return-void
.end method

.method private final onSettledOnTarget(ZZ)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSettledOnTarget, toHome = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", sendUserLeaveHint = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finishController(ZZ)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_SETTLED_ON_TARGET()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method private static final onTasksAppeared$lambda$22(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/view/View;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->hideHomeTarget(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private final overLayBlurAnimation()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->leashOverLayBlurAnimation$default(Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;ZJIILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static synthetic p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onTasksAppeared$lambda$22(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/view/View;)V

    return-void
.end method

.method private final postDisplayRotation(IFFLandroid/graphics/Matrix;)V
    .locals 1

    const/4 p0, 0x1

    const/4 v0, 0x0

    if-eq p1, p0, :cond_2

    const/4 p0, 0x2

    if-eq p1, p0, :cond_1

    const/4 p0, 0x3

    if-eq p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p0, 0x42b40000    # 90.0f

    invoke-virtual {p4, p0}, Landroid/graphics/Matrix;->postRotate(F)Z

    invoke-virtual {p4, p3, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    :cond_1
    const/high16 p0, 0x43340000    # 180.0f

    invoke-virtual {p4, p0}, Landroid/graphics/Matrix;->postRotate(F)Z

    invoke-virtual {p4, p3, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    :cond_2
    const/high16 p0, 0x43870000    # 270.0f

    invoke-virtual {p4, p0}, Landroid/graphics/Matrix;->postRotate(F)Z

    invoke-virtual {p4, v0, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :goto_0
    return-void
.end method

.method public static synthetic q(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$lambda$4(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method public static synthetic r(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startRecentsActivityInternal()V

    return-void
.end method

.method private final requestScreenshotTaskForBelowTranslucentTarget(Ljava/util/ArrayList;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/RemoteAnimationTarget;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->hasTranslucentTarget(Ljava/util/ArrayList;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "Will request screenshot for below layers due to translucent task."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$requestScreenshotTaskForBelowTranslucentTarget$1;

    const/4 v0, 0x0

    invoke-direct {v4, p1, p0, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$requestScreenshotTaskForBelowTranslucentTarget$1;-><init>(Ljava/util/ArrayList;Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic s(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onGestureEnd()V

    return-void
.end method

.method private final setWallpaperSpeedDeltaWhenFixedOrientation()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->isFixedOrientation()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    const v0, 0x3c23d70a    # 0.01f

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->setSpeedDelta(F)V

    :cond_0
    return-void
.end method

.method private static final setWindowBoundsInsets$lambda$0(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->setWindowBoundsInsets:Ljava/util/function/Consumer;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->setWindowBoundsInsets(Landroid/graphics/Insets;)V

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setWindowBoundsInsets = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final startGestureTransition(Z)V
    .locals 15

    move-object v10, p0

    move/from16 v11, p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startGestureTransition, byKey: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isDefaultHome()Z

    move-result v0

    if-eqz v0, :cond_3

    if-nez v11, :cond_2

    iget-object v0, v10, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isHomeTask()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneySystemController;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemController;->isRecentsActivityStarted()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemController;->isOpenTransitionOnGoing()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->getMyHomeIntentForGesture()Landroid/content/Intent;

    move-result-object v0

    goto :goto_1

    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->getRecentIntent()Landroid/content/Intent;

    move-result-object v0

    goto :goto_1

    :cond_3
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->getRecentIntent()Landroid/content/Intent;

    move-result-object v0

    :goto_1
    move-object v12, v0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->getRecentIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {v12, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    new-instance v14, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x3c

    const/4 v9, 0x0

    move-object v0, v14

    move-object v1, p0

    move/from16 v2, p1

    move v3, v13

    invoke-direct/range {v0 .. v9}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;ZZZZZLandroid/content/ComponentName;ILkotlin/jvm/internal/f;)V

    iput-object v14, v10, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    iget-object v1, v10, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iget-object v2, v10, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->context:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isDefaultHomeTask(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/HoneySystemController;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result v1

    if-nez v1, :cond_4

    const/4 v1, 0x1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    move v5, v1

    move/from16 v1, p1

    move v2, v13

    move-object v3, v12

    move-object v4, p0

    invoke-interface/range {v0 .. v5}, Lcom/honeyspace/sdk/HoneySystemController;->startGestureTransition(ZZLandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_START_RECENTS_TRANSITION()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method public static synthetic startGestureTransition$default(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startGestureTransition(Z)V

    return-void
.end method

.method private final startHomeActivity()V
    .locals 1

    const-string v0, "startHomeActivity"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->getHomeIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private final startHomeEntering()V
    .locals 18

    move-object/from16 v0, p0

    const-string v1, "startHomeEntering"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->sendLauncher(Landroid/graphics/Point;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->setWallpaperSpeedDeltaWhenFixedOrientation()V

    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->_swipeUpThresholdPassed:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HOME_ANIMATION_START()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    const-string v3, "startingInfo"

    const/4 v4, 0x0

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isDefaultHome()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v1

    invoke-virtual {v2}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_START_RECENTS_ACTIVITY()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isRecentsStarted()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_1
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startHomeActivity()V

    :cond_2
    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v1, :cond_4

    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {v1, v2}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->hideRecentTarget(Landroid/view/View;)V

    goto :goto_1

    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startHomeActivity()V

    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v1, :cond_4

    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {v1, v2}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->hideRecentTarget(Landroid/view/View;)V

    :cond_4
    :goto_1
    iget-object v5, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v5, :cond_5

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->leashOverLayBlurAnimation$default(Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;ZJIILjava/lang/Object;)V

    :cond_5
    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v1

    if-eqz v1, :cond_6

    iget v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->taskId:I

    invoke-virtual {v1, v2}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->findTask(I)Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    goto :goto_2

    :cond_6
    move-object v1, v4

    :goto_2
    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->canPipTransition(Landroid/view/RemoteAnimationTarget;)Z

    move-result v2

    const/4 v5, 0x1

    if-eqz v2, :cond_8

    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    const/4 v3, 0x0

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    if-eqz v2, :cond_7

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_7

    goto :goto_3

    :cond_7
    move v5, v3

    :goto_3
    invoke-direct {v0, v1, v5}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startPipTransition(Landroid/view/RemoteAnimationTarget;Z)V

    return-void

    :cond_8
    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isDefaultHome()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getCurrentDrawPosition()Landroid/graphics/RectF;

    move-result-object v1

    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalDrawPosition:Landroid/graphics/RectF;

    const-string v6, "finalDrawPosition"

    if-eqz v2, :cond_11

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "startHomeEntering, current = "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", final = "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v7

    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isDefaultHome()Z

    move-result v8

    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->getTopComponentName()Landroid/content/ComponentName;

    move-result-object v9

    const/4 v10, 0x1

    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getUnfilteredApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    move-object v11, v1

    goto :goto_4

    :cond_a
    move-object v11, v4

    :goto_4
    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getWallpapers()[Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    move-object v12, v1

    goto :goto_5

    :cond_b
    move-object v12, v4

    :goto_5
    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getNonApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v1

    move-object v13, v1

    goto :goto_6

    :cond_c
    move-object v13, v4

    :goto_6
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getAvailableWindowBounds()Landroid/graphics/RectF;

    move-result-object v14

    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v1, :cond_d

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getLastUpdateInfo()Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getCornerRadius()F

    move-result v1

    goto :goto_7

    :cond_d
    iget v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalCornerRadius:F

    :goto_7
    move v15, v1

    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalDrawPosition:Landroid/graphics/RectF;

    if-eqz v1, :cond_e

    new-instance v2, Lcom/honeyspace/gesture/recentsanimation/d;

    invoke-direct {v2, v0, v5}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    invoke-interface/range {v7 .. v17}, Lcom/honeyspace/sdk/HoneySystemController;->startCloseTransition(ZLandroid/content/ComponentName;Z[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V

    return-void

    :cond_e
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_f
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_10
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_11
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_12
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_13
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method private static final startHomeEntering$lambda$24(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "startHomeEntering onAnimationEnd"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HOME_ANIMATION_END()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method private final startLeashControl(Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;)V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    const/4 v1, 0x0

    const-string v2, "startingInfo"

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isLauncherStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemController;->getCurrentRootTarget()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showAppearedLeashOverlayTarget(Landroid/view/View;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showHomeTarget(Landroid/view/View;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x6

    const/4 v8, 0x0

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->closeStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ZILjava/lang/Object;)V

    goto/16 :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemController;->getCurrentRecentTarget()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->getFromHome()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->getByKey()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->playHomeToRecentAnimation()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->hideRecentTarget(Landroid/view/View;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {p1, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showAppearedLeashOverlayTarget(Landroid/view/View;)V

    goto :goto_0

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isRecentsVisible()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {p1, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showAppearedLeashOverlayTarget(Landroid/view/View;)V

    return-void

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->getByKey()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xe

    const/4 v8, 0x0

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->closeStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ZILjava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->hideHomeTarget(Landroid/view/View;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showRecentTarget(Landroid/view/View;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {p1, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showAppearedLeashOverlayTarget(Landroid/view/View;)V

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showRecentTarget(Landroid/view/View;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {p1, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showAppearedLeashOverlayTarget(Landroid/view/View;)V

    :goto_0
    return-void

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final startPipTransition(Landroid/view/RemoteAnimationTarget;Z)V
    .locals 10

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object v1, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz v1, :cond_0

    iget-object v1, v1, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    if-eqz v1, :cond_0

    iget-object v1, v1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/app/WindowConfiguration;->getDisplayRotation()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    if-eqz p2, :cond_1

    move p2, v1

    goto :goto_1

    :cond_1
    move p2, v0

    :goto_1
    invoke-direct {p0, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getKeepClearAreaForHotseat(I)Landroid/graphics/Rect;

    move-result-object v7

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v2

    if-nez v1, :cond_2

    iget v2, v2, Landroid/graphics/Point;->x:I

    goto :goto_2

    :cond_2
    iget v2, v2, Landroid/graphics/Point;->y:I

    :goto_2
    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v3

    if-nez v1, :cond_3

    iget v3, v3, Landroid/graphics/Point;->y:I

    goto :goto_3

    :cond_3
    iget v3, v3, Landroid/graphics/Point;->x:I

    :goto_3
    int-to-float v3, v3

    invoke-direct {p0, v1, p2, v2, v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->transformedMatrix(IIFF)Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v3

    if-nez v1, :cond_4

    iget v3, v3, Landroid/graphics/Point;->x:I

    goto :goto_4

    :cond_4
    iget v3, v3, Landroid/graphics/Point;->y:I

    :goto_4
    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v4

    if-nez v1, :cond_5

    iget v4, v4, Landroid/graphics/Point;->y:I

    goto :goto_5

    :cond_5
    iget v4, v4, Landroid/graphics/Point;->x:I

    :goto_5
    int-to-float v4, v4

    invoke-direct {p0, p2, v1, v3, v4}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->transformedMatrix(IIFF)Landroid/graphics/Matrix;

    move-result-object v1

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getCurrentDrawPosition()Landroid/graphics/RectF;

    move-result-object v3

    invoke-virtual {v2, v8, v3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getPip()Lcom/android/wm/shell/pip/d;

    move-result-object v2

    const/4 v9, 0x0

    if-eqz p1, :cond_6

    iget-object v3, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz v3, :cond_6

    iget-object v3, v3, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    goto :goto_6

    :cond_6
    move-object v3, v9

    :goto_6
    if-eqz p1, :cond_7

    iget-object v4, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz v4, :cond_7

    iget-object v4, v4, Landroid/app/ActivityManager$RunningTaskInfo;->topActivityInfo:Landroid/content/pm/ActivityInfo;

    goto :goto_7

    :cond_7
    move-object v4, v9

    :goto_7
    if-eqz p1, :cond_8

    iget-object v5, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz v5, :cond_8

    iget-object v5, v5, Landroid/app/ActivityManager$RunningTaskInfo;->pictureInPictureParams:Landroid/app/PictureInPictureParams;

    goto :goto_8

    :cond_8
    move-object v5, v9

    :goto_8
    move v6, p2

    invoke-interface/range {v2 .. v7}, Lcom/android/wm/shell/pip/d;->m(Landroid/content/ComponentName;Landroid/content/pm/ActivityInfo;Landroid/app/PictureInPictureParams;ILandroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v2

    const/16 v3, 0xc

    new-array v3, v3, [Lmm/f;

    const-string v4, "toHome"

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v5}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object v4

    aput-object v4, v3, v0

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v0

    goto :goto_9

    :cond_9
    move-object v0, v9

    :goto_9
    const-string v4, "recentsAnimationTargets"

    invoke-static {v4, v0}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object v0

    const/4 v4, 0x1

    aput-object v0, v3, v4

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v0

    goto :goto_a

    :cond_a
    move-object v0, v9

    :goto_a
    const-string v4, "apps"

    invoke-static {v4, v0}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object v0

    const/4 v4, 0x2

    aput-object v0, v3, v4

    const-string v0, "runningTaskTarget"

    invoke-static {v0, p1}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object v0

    const/4 v4, 0x3

    aput-object v0, v3, v4

    const-string v0, "startBounds"

    invoke-static {v0, v8}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object v0

    const/4 v4, 0x4

    aput-object v0, v3, v4

    const-string v0, "destinationBounds"

    invoke-static {v0, v2}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object v0

    const/4 v4, 0x5

    aput-object v0, v3, v4

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->pipSource:Lcom/honeyspace/gesture/datasource/PipSource;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/datasource/PipSource;->getCornerRadius()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v4, "cornerRadius"

    invoke-static {v4, v0}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object v0

    const/4 v4, 0x6

    aput-object v0, v3, v4

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->pipSource:Lcom/honeyspace/gesture/datasource/PipSource;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/datasource/PipSource;->getShadowRadius()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v4, "shadowRadius"

    invoke-static {v4, v0}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object v0

    const/4 v4, 0x7

    aput-object v0, v3, v4

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->windowRotation(Landroid/view/RemoteAnimationTarget;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v4, "windowRotation"

    invoke-static {v4, v0}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object v0

    const/16 v4, 0x8

    aput-object v0, v3, v4

    const-string v0, "homeRotation"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v0, p2}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object p2

    const/16 v0, 0x9

    aput-object p2, v3, v0

    const-string p2, "attachedView"

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-static {p2, v0}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object p2

    const/16 v0, 0xa

    aput-object p2, v3, v0

    const-string p2, "homeToWindowPositionMap"

    invoke-static {p2, v1}, Lzn/a;->l0(Ljava/lang/String;Ljava/lang/Object;)Lmm/f;

    move-result-object p2

    const/16 v0, 0xb

    aput-object p2, v3, v0

    invoke-static {v3}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object p2

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isDefaultHome()Z

    move-result v1

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;

    invoke-direct {v3, p0, v8, v2, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$startPipTransition$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/graphics/RectF;Landroid/graphics/Rect;Landroid/view/RemoteAnimationTarget;)V

    invoke-interface {v0, v1, p2, v3}, Lcom/honeyspace/sdk/HoneySystemController;->startPipTransition(ZLjava/util/Map;Lum/c;)V

    return-void

    :cond_b
    const-string p0, "startingInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9
.end method

.method private final startRecentEntering()V
    .locals 8

    const-string v0, "startRecentEntering"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_FINISHED()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->getPlayHomeToRecentAnimation()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    const-wide/16 v3, 0xfa

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->leashOverLayBlurAnimation$default(Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;ZJIILjava/lang/Object;)V

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    const v1, 0x3d23d70a    # 0.04f

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->setSpeedDelta(F)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    if-eqz v0, :cond_3

    new-instance v1, Lcom/honeyspace/gesture/recentsanimation/d;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/honeyspace/gesture/recentsanimation/d;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void

    :cond_4
    const-string p0, "startingInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private static final startRecentEntering$lambda$25(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {v0, p0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->hideHomeTarget(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private final startRecentsActivityInternal()V
    .locals 3

    const-string v0, "startRecentsActivityInternal"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isDefaultHome()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->getRecentIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/honeyspace/sdk/HoneySystemController;->startActivity(Landroid/content/Intent;Lum/c;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getRecentTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v2

    :cond_1
    if-eqz v2, :cond_2

    const-string v0, "Recent target restart attempt. So, May not receive onTaskAppeared."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_APPEARED()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    :cond_2
    return-void
.end method

.method public static synthetic t(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks$lambda$8(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method

.method private final transformedMatrix(IIFF)Landroid/graphics/Matrix;
    .locals 1

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->deltaRotation(II)I

    move-result p1

    invoke-direct {p0, p1, p3, p4, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->postDisplayRotation(IFFLandroid/graphics/Matrix;)V

    return-object v0
.end method

.method private final updateWindowAnimationProgress(I)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$updateWindowAnimationProgress$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final windowRotation(Landroid/view/RemoteAnimationTarget;)I
    .locals 0

    if-eqz p1, :cond_0

    iget-object p0, p1, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->configuration:Landroid/content/res/Configuration;

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/WindowConfiguration;->getDisplayRotation()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public appearTaskListView()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_APPEAR_TASKLISTVIEW()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onStartedCallbacks:Ljava/util/List;

    new-instance v1, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$appearTaskListView$2;

    invoke-direct {v1, p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$appearTaskListView$2;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public backToHomeActivity()V
    .locals 2

    const-string v0, "backToHomeActivity"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->getHOME()Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->_swipeUpThresholdPassed:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isDefaultHome()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->getMyHomeIntentForGesture()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->getHomeIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public cancel()V
    .locals 1

    const-string v0, "cancel"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_CANCELED()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method public finish()V
    .locals 3

    const-string v0, "finish"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_START_HOME_SCREEN()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_END()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->dvfsManager:Lcom/honeyspace/common/boost/DvfsManager;

    invoke-virtual {p0}, Lcom/honeyspace/common/boost/DvfsManager;->releaseHomeGesture()V

    return-void
.end method

.method public finishOnLockScreen(Z)V
    .locals 10

    const-string v0, "finishOnLockScreen"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/source/entity/LeashTask;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Point;->y:I

    const/4 v6, 0x0

    invoke-direct {v4, v6, v6, v1, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x20

    const/4 v9, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/honeyspace/sdk/source/entity/LeashTask;-><init>(Landroid/view/View;FLandroid/graphics/Rect;FFZILkotlin/jvm/internal/f;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->moveTask(Lcom/honeyspace/sdk/source/entity/LeashTask;)V

    sget-object v0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    new-instance v1, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;

    invoke-direct {v1, p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Z)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->runOnceOnEnd(Lum/a;)V

    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->displaySize:Landroid/graphics/Point;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "displaySize"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getPip()Lcom/android/wm/shell/pip/d;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->pip:Lcom/android/wm/shell/pip/d;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "pip"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getRoleComponentObserverProvider()Ljavax/inject/Provider;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->roleComponentObserverProvider:Ljavax/inject/Provider;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "roleComponentObserverProvider"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public final getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "stateCallbacks"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getSwipeUpThresholdPassed()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->swipeUpThresholdPassed:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->taskId:I

    return p0
.end method

.method public hideLeashOverlayTarget()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemController;->getCurrentRecentTarget()Landroid/view/View;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->hideAppearedLeashOverlayTarget(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public final init(ILandroid/graphics/Point;)V
    .locals 2

    const-string v0, "displaySize"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "init"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->taskId:I

    invoke-virtual {p0, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->setDisplaySize(Landroid/graphics/Point;)V

    new-instance p1, Landroid/graphics/Rect;

    iget v0, p2, Landroid/graphics/Point;->x:I

    iget p2, p2, Landroid/graphics/Point;->y:I

    const/4 v1, 0x0

    invoke-direct {p1, v1, v1, v0, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalDrawPosition:Landroid/graphics/RectF;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onStartedCallbacks:Ljava/util/List;

    iget-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->_swipeUpThresholdPassed:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->initStateCallbacks()V

    return-void
.end method

.method public launchOnRecentStarted(Lum/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_APPEARED()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onRecentStartedCallbacks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public launchOnStart(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onStartCallbacks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public launchOnStarted(Lum/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onStartedCallbacks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public move(Lcom/honeyspace/sdk/source/entity/LeashTask;)V
    .locals 4

    const-string v0, "leashTask"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HOME_ANIMATION_START()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "move return, already start home"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getTargetRect()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->updateWindowAnimationProgress(I)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getTargetRect()Landroid/graphics/Rect;

    move-result-object v0

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iput-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalDrawPosition:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_CANCELED()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getTargetRect()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LeashTask;->getAnimationProgress()F

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "move, "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", progress : "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->moveTask(Lcom/honeyspace/sdk/source/entity/LeashTask;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "move return"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationCanceled(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/systemui/shared/recents/model/ThumbnailData;",
            ">;)V"
        }
    .end annotation

    const-string p1, "onAnimationCanceled"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/HoneySystemController;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->_swipeUpThresholdPassed:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_CANCELED()I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_HANDLER_INVALIDATED()I

    move-result p1

    or-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method public onAnimationStart(Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/RectF;F)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p6

    const-string v2, "onAnimationStart"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_CANCELED()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v1

    invoke-virtual {v3}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    const-string v1, "onAnimationStart return by animation canceled"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v6, p2

    invoke-direct {v0, v6, v2, v4, v5}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->classifyTargets([Landroid/view/RemoteAnimationTarget;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    new-instance v13, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v6, v6, [Landroid/view/RemoteAnimationTarget;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Landroid/view/RemoteAnimationTarget;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    new-array v7, v7, [Landroid/view/RemoteAnimationTarget;

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Landroid/view/RemoteAnimationTarget;

    const/4 v14, 0x1

    move-object/from16 v8, p3

    invoke-direct {v13, v6, v8, v7, v14}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;-><init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V

    const/4 v15, 0x0

    invoke-static {v15, v5}, Lnm/m;->J0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/RemoteAnimationTarget;

    invoke-virtual {v13, v5}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->setLeashOverlayTarget(Landroid/view/RemoteAnimationTarget;)V

    invoke-virtual {v13}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v5

    invoke-static {v5}, Lnm/j;->g1([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/RemoteAnimationTarget;

    if-eqz v5, :cond_1

    sget-object v6, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    iget-object v5, v5, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v5}, Landroid/app/WindowConfiguration;->getMaxBounds()Landroid/graphics/Rect;

    move-result-object v5

    const-string v7, "it.windowConfiguration.maxBounds"

    invoke-static {v5, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v6, v7}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->reset(Landroid/graphics/RectF;)V

    :cond_1
    invoke-direct {v0, v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->requestScreenshotTaskForBelowTranslucentTarget(Ljava/util/ArrayList;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    iget-object v6, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v2, v5, v6, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->setRecentStyleData(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V

    new-instance v2, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    iget-object v5, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    const/16 v16, 0x0

    const-string v17, "startingInfo"

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->getFromHome()Z

    move-result v5

    if-eqz v5, :cond_2

    new-array v5, v15, [Landroid/view/RemoteAnimationTarget;

    goto :goto_0

    :cond_2
    invoke-virtual {v13}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v5

    :goto_0
    move-object v8, v5

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [Landroid/view/RemoteAnimationTarget;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    const-string v5, "nonApps.toArray(arrayOfNulls(nonApps.size))"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v9, v4

    check-cast v9, [Landroid/view/RemoteAnimationTarget;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneScale()Landroid/graphics/PointF;

    move-result-object v10

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getListSceneScale()Landroid/graphics/PointF;

    move-result-object v11

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v12

    move-object v6, v2

    move-object v7, v13

    invoke-direct/range {v6 .. v12}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;-><init>(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/PointF;Landroid/graphics/PointF;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    invoke-direct {v0, v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startLeashControl(Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;)V

    iput-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v1, :cond_5

    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v4, 0x0

    cmpg-float v2, v2, v4

    if-nez v2, :cond_3

    move v2, v14

    goto :goto_1

    :cond_3
    move v2, v15

    :goto_1
    if-nez v2, :cond_5

    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->height()F

    move-result v2

    cmpg-float v2, v2, v4

    if-nez v2, :cond_4

    goto :goto_2

    :cond_4
    move v14, v15

    :goto_2
    if-nez v14, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "onAnimationStart, reset = "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    invoke-virtual {v2, v1}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->reset(Landroid/graphics/RectF;)V

    iget v2, v1, Landroid/graphics/RectF;->bottom:F

    float-to-int v2, v2

    invoke-direct {v0, v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->updateWindowAnimationProgress(I)V

    iput-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalDrawPosition:Landroid/graphics/RectF;

    move/from16 v1, p7

    iput v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finalCornerRadius:F

    :cond_5
    iget-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isRecentsStarted()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v1

    invoke-virtual {v3}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_APPEARED()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v1

    invoke-virtual {v3}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemController;->enableInputConsumer()V

    return-void

    :cond_7
    invoke-static/range {v17 .. v17}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v16

    :cond_8
    invoke-static/range {v17 .. v17}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v16
.end method

.method public onSwitchToScreenshot(Ljava/lang/Runnable;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/transition/RecentsAnimation$DefaultImpls;->onSwitchToScreenshot(Lcom/honeyspace/sdk/transition/RecentsAnimation;Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method public onTasksAppeared([Landroid/view/RemoteAnimationTarget;)V
    .locals 6

    const-string v0, "app"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onTasksAppeared"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_d

    aget-object v3, p1, v2

    iget-object v4, v3, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v4}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemController;->getCurrentRecentTarget()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0, v3}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->setAppearedRecentTarget(Landroid/view/RemoteAnimationTarget;)V

    :goto_1
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showAppearedRecentTarget(Landroid/view/View;)V

    :cond_1
    if-eqz p1, :cond_2

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/c;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/gesture/recentsanimation/c;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_2
    const-string p1, "onTasksAppeared, set to recent remote target"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_APPEARED()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void

    :cond_3
    iget-object v3, v3, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v3}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_c

    iget-object v3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    const/4 v4, 0x0

    const-string v5, "startingInfo"

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isDefaultHome()Z

    move-result v3

    if-eqz v3, :cond_8

    iget-object v3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->getByKey()Z

    move-result v3

    if-nez v3, :cond_c

    iget-object v3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->startingInfo:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isRecentsStarted()Z

    move-result v3

    if-eqz v3, :cond_c

    const-string v0, "onTasksAppeared, launcher"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemController;->getCurrentRootTarget()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v1, :cond_4

    invoke-virtual {v1, v0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showAppearedTargets(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;)V

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz p0, :cond_5

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->hideRecentTarget(Landroid/view/View;)V

    :cond_5
    return-void

    :cond_6
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_7
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_8
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_9

    iget-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->targetView:Landroid/view/View;

    invoke-virtual {v0, v2, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showAppearedTargets(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;)V

    :cond_9
    const-string p1, "onTasksAppeared, 3rd party launcher"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result p1

    if-nez p1, :cond_a

    invoke-direct {p0, v1, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finishController(ZZ)V

    :cond_a
    return-void

    :cond_b
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_d
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->leashUpdater:Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    if-eqz v0, :cond_f

    array-length v2, p1

    const/4 v3, 0x1

    if-gt v2, v3, :cond_e

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getApps()[Landroid/view/RemoteAnimationTarget;

    move-result-object v2

    array-length v2, v2

    if-le v2, v3, :cond_f

    :cond_e
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemController;->getCurrentRootTarget()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->showAppearedTargets(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;)V

    invoke-virtual {v0, v2}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->hideHomeTarget(Landroid/view/View;)V

    invoke-virtual {v0, v2}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->hideAppearedLeashOverlayTarget(Landroid/view/View;)V

    :cond_f
    invoke-direct {p0, v1, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finishController(ZZ)V

    return-void
.end method

.method public repeatOnCancel(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onCancelCallbacks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public repeatOnFinish(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onFinishCallbacks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public repeatOnTopDrawUpdate(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->topTasksDrawCallback:Lum/c;

    return-void
.end method

.method public runOnScreenshotTaskFinish(Lum/e;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onScreenshotFinishCallbacks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public screenshotTasks(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "taskIds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$screenshotTasks$1;

    const/4 v0, 0x0

    invoke-direct {v4, p1, p0, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$screenshotTasks$1;-><init>(Ljava/util/List;Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setDisplaySize(Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->displaySize:Landroid/graphics/Point;

    return-void
.end method

.method public final setPip(Lcom/android/wm/shell/pip/d;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->pip:Lcom/android/wm/shell/pip/d;

    return-void
.end method

.method public final setRoleComponentObserverProvider(Ljavax/inject/Provider;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->roleComponentObserverProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public final setStateCallbacks(Lcom/honeyspace/gesture/utils/MultiStateCallback;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    return-void
.end method

.method public final setTaskId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->taskId:I

    return-void
.end method

.method public start(ILandroid/graphics/Point;Z)V
    .locals 3

    const-string v0, "displaySize"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "start"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->dvfsManager:Lcom/honeyspace/common/boost/DvfsManager;

    invoke-virtual {v0}, Lcom/honeyspace/common/boost/DvfsManager;->boostHomeGesture()V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_STARTED()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_RECENTS_ANIMATION_FINISHED()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "gesture restarted: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    sget-object v1, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->getHOME()Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    move-result-object v2

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->getHOME()Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    move-result-object v1

    invoke-static {v2, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onSettledOnTarget(ZZ)V

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->init(ILandroid/graphics/Point;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p2

    if-eqz p3, :cond_1

    sget-object p3, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {p3}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_START_BYKEY()I

    move-result p3

    goto :goto_0

    :cond_1
    sget-object p3, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {p3}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_START()I

    move-result p3

    :goto_0
    invoke-virtual {p2, p3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->onStartCallbacks:Ljava/util/List;

    :cond_2
    invoke-static {p0}, Lnm/l;->A0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_3

    check-cast p2, Lum/c;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p2, Lmm/n;->a:Lmm/n;

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    :goto_1
    if-nez p2, :cond_2

    return-void
.end method

.method public startHomeQuickSwitchAnimation(FZ)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/HoneySystemController;->startHomeQuickSwitchAnimation(FZ)V

    return-void
.end method

.method public startHomeScreen()V
    .locals 1

    const-string v0, "startHomeScreen"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->getHOME()Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_START_HOME_SCREEN()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method public startRecentsActivity()V
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_START_RECENTS_ACTIVITY()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method public startRecentsScreen()V
    .locals 1

    const-string v0, "startRecentsScreen"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget$Companion;->getRECENTS()Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->endTarget:Lcom/honeyspace/gesture/recentsanimation/GestureEndTarget;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getStateCallbacks()Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/GestureState;->Companion:Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_GESTURE_START_RECENTS_SCREEN()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method public wallpaperAnimatorStart()V
    .locals 9

    const-string v0, "wallpaperAnimatorStart"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->wallpaperAnimator:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xe

    const/4 v8, 0x0

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->closeStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ZILjava/lang/Object;)V

    return-void
.end method
