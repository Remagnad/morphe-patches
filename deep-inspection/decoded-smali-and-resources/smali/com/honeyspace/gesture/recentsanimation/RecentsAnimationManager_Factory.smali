.class public final Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;",
        ">;"
    }
.end annotation


# instance fields
.field private final backgroundUtilsProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/BackgroundUtils;",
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

.field private final defaultDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final dvfsManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/boost/DvfsManager;",
            ">;"
        }
    .end annotation
.end field

.field private final inputConsumerProxyProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;",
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

.field private final pipProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/pip/d;",
            ">;"
        }
    .end annotation
.end field

.field private final pipSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/PipSource;",
            ">;"
        }
    .end annotation
.end field

.field private final roleComponentObserverProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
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

.field private final topTaskUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;",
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

.field private final userUnlockSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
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
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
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
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/PipSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/boost/DvfsManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/anim/WallpaperAnimator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/BackgroundUtils;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/pip/d;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->transitionDispatcherProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->mainDispatcherProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->defaultDispatcherProvider:Ljavax/inject/Provider;

    iput-object p6, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->topTaskUseCaseProvider:Ljavax/inject/Provider;

    iput-object p7, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->pipSourceProvider:Ljavax/inject/Provider;

    iput-object p8, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->dvfsManagerProvider:Ljavax/inject/Provider;

    iput-object p9, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->userUnlockSourceProvider:Ljavax/inject/Provider;

    iput-object p10, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->wallpaperAnimatorProvider:Ljavax/inject/Provider;

    iput-object p11, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->inputConsumerProxyProvider:Ljavax/inject/Provider;

    iput-object p12, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->backgroundUtilsProvider:Ljavax/inject/Provider;

    iput-object p13, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->roleComponentObserverProvider:Ljavax/inject/Provider;

    iput-object p14, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->pipProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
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
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/PipSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/boost/DvfsManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/anim/WallpaperAnimator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/BackgroundUtils;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/pip/d;",
            ">;)",
            "Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;"
        }
    .end annotation

    new-instance v15, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;

    move-object v0, v15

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

    invoke-direct/range {v0 .. v14}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v15
.end method

.method public static newInstance(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/datasource/PipSource;Lcom/honeyspace/common/boost/DvfsManager;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/transition/anim/WallpaperAnimator;Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Lcom/honeyspace/sdk/BackgroundUtils;)Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;
    .locals 14

    new-instance v13, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    move-object v0, v13

    move-object v1, p0

    move-object v2, p1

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

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/datasource/PipSource;Lcom/honeyspace/common/boost/DvfsManager;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/transition/anim/WallpaperAnimator;Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Lcom/honeyspace/sdk/BackgroundUtils;)V

    return-object v13
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;
    .locals 13

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->transitionDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->mainDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->defaultDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->topTaskUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->pipSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/gesture/datasource/PipSource;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->dvfsManagerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/common/boost/DvfsManager;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->userUnlockSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/common/utils/UserUnlockSource;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->wallpaperAnimatorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/transition/anim/WallpaperAnimator;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->inputConsumerProxyProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->backgroundUtilsProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/sdk/BackgroundUtils;

    invoke-static/range {v1 .. v12}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/datasource/PipSource;Lcom/honeyspace/common/boost/DvfsManager;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/transition/anim/WallpaperAnimator;Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Lcom/honeyspace/sdk/BackgroundUtils;)Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->roleComponentObserverProvider:Ljavax/inject/Provider;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->injectRoleComponentObserverProvider(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Ljavax/inject/Provider;)V

    .line 4
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->pipProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wm/shell/pip/d;

    invoke-static {v0, p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->injectPip(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lcom/android/wm/shell/pip/d;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->get()Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    move-result-object p0

    return-object p0
.end method
