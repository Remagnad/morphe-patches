.class public final Lcom/honeyspace/transition/ShellTransitionManager_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/transition/ShellTransitionManager;",
        ">;"
    }
.end annotation


# instance fields
.field private final contentsAnimatorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/anim/ContentsAnimator;",
            ">;"
        }
    .end annotation
.end field

.field private final contextProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private final displayHelperProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/DisplayHelper;",
            ">;"
        }
    .end annotation
.end field

.field private final mainDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final mainImmediateDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final proxyProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/transition/ShellTransitions;",
            ">;"
        }
    .end annotation
.end field

.field private final recentTasksProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lg5/d;",
            ">;"
        }
    .end annotation
.end field

.field private final scopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field

.field private final screenMgrProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;"
        }
    .end annotation
.end field

.field private final sharedDataProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;"
        }
    .end annotation
.end field

.field private final spaceInfoProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final splitScreenProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/splitscreen/d;",
            ">;"
        }
    .end annotation
.end field

.field private final startingWindowProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/startingsurface/d;",
            ">;"
        }
    .end annotation
.end field

.field private final transitionDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final wallpaperAnimatorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/anim/WallpaperAnimator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/startingsurface/d;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/splitscreen/d;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/DisplayHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lg5/d;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/anim/ContentsAnimator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/anim/WallpaperAnimator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/transition/ShellTransitions;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->mainImmediateDispatcherProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->mainDispatcherProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->transitionDispatcherProvider:Ljavax/inject/Provider;

    iput-object p6, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->startingWindowProvider:Ljavax/inject/Provider;

    iput-object p7, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->splitScreenProvider:Ljavax/inject/Provider;

    iput-object p8, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->spaceInfoProvider:Ljavax/inject/Provider;

    iput-object p9, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->displayHelperProvider:Ljavax/inject/Provider;

    iput-object p10, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->recentTasksProvider:Ljavax/inject/Provider;

    iput-object p11, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->sharedDataProvider:Ljavax/inject/Provider;

    iput-object p12, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->contentsAnimatorProvider:Ljavax/inject/Provider;

    iput-object p13, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->wallpaperAnimatorProvider:Ljavax/inject/Provider;

    iput-object p14, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->proxyProvider:Ljavax/inject/Provider;

    iput-object p15, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->screenMgrProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/transition/ShellTransitionManager_Factory;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/startingsurface/d;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/splitscreen/d;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/DisplayHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lg5/d;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/anim/ContentsAnimator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/anim/WallpaperAnimator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/transition/ShellTransitions;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;)",
            "Lcom/honeyspace/transition/ShellTransitionManager_Factory;"
        }
    .end annotation

    new-instance v16, Lcom/honeyspace/transition/ShellTransitionManager_Factory;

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

    invoke-direct/range {v0 .. v15}, Lcom/honeyspace/transition/ShellTransitionManager_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v16
.end method

.method public static newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/android/wm/shell/startingsurface/d;Lcom/android/wm/shell/splitscreen/d;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/common/utils/DisplayHelper;Lg5/d;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/transition/anim/WallpaperAnimator;)Lcom/honeyspace/transition/ShellTransitionManager;
    .locals 15

    new-instance v14, Lcom/honeyspace/transition/ShellTransitionManager;

    move-object v0, v14

    move-object v1, p0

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

    invoke-direct/range {v0 .. v13}, Lcom/honeyspace/transition/ShellTransitionManager;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/android/wm/shell/startingsurface/d;Lcom/android/wm/shell/splitscreen/d;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/common/utils/DisplayHelper;Lg5/d;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/transition/anim/WallpaperAnimator;)V

    return-object v14
.end method


# virtual methods
.method public get()Lcom/honeyspace/transition/ShellTransitionManager;
    .locals 14

    .line 2
    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->mainImmediateDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->mainDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->transitionDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->startingWindowProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/android/wm/shell/startingsurface/d;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->splitScreenProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/android/wm/shell/splitscreen/d;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->spaceInfoProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->displayHelperProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/common/utils/DisplayHelper;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->recentTasksProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lg5/d;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->sharedDataProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->contentsAnimatorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/transition/anim/ContentsAnimator;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->wallpaperAnimatorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-static/range {v1 .. v13}, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/android/wm/shell/startingsurface/d;Lcom/android/wm/shell/splitscreen/d;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/common/utils/DisplayHelper;Lg5/d;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/transition/anim/WallpaperAnimator;)Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->proxyProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/transition/ShellTransitions;

    invoke-static {v0, v1}, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->injectProxy(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransitions;)V

    .line 4
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->screenMgrProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v0, p0}, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->injectScreenMgr(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->get()Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object p0

    return-object p0
.end method
