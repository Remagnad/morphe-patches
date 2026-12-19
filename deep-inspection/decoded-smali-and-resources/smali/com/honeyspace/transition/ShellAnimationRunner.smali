.class public final Lcom/honeyspace/transition/ShellAnimationRunner;
.super Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/ShellAnimationRunner$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/transition/ShellAnimationRunner$Companion;

.field private static final DEFAULT_DELEGATE:Lcom/honeyspace/transition/ShellAnimationRunner$Companion$DEFAULT_DELEGATE$1;


# instance fields
.field private animationResult:Lcom/honeyspace/transition/anim/AnimationResult;

.field private delegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

.field private delegateWeak:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private endCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final handler:Landroid/os/Handler;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private startCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private final transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/transition/ShellAnimationRunner$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/ShellAnimationRunner$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/ShellAnimationRunner;->Companion:Lcom/honeyspace/transition/ShellAnimationRunner$Companion;

    new-instance v0, Lcom/honeyspace/transition/ShellAnimationRunner$Companion$DEFAULT_DELEGATE$1;

    invoke-direct {v0}, Lcom/honeyspace/transition/ShellAnimationRunner$Companion$DEFAULT_DELEGATE$1;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/ShellAnimationRunner;->DEFAULT_DELEGATE:Lcom/honeyspace/transition/ShellAnimationRunner$Companion$DEFAULT_DELEGATE$1;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p1, "ShellAnimationRunner"

    iput-object p1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->tag:Ljava/lang/String;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->handler:Landroid/os/Handler;

    sget-object p1, Lcom/honeyspace/transition/ShellAnimationRunner$startCallback$1;->INSTANCE:Lcom/honeyspace/transition/ShellAnimationRunner$startCallback$1;

    iput-object p1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->startCallback:Lum/a;

    sget-object p1, Lcom/honeyspace/transition/ShellAnimationRunner$endCallback$1;->INSTANCE:Lcom/honeyspace/transition/ShellAnimationRunner$endCallback$1;

    iput-object p1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->endCallback:Lum/a;

    return-void
.end method

.method public static final synthetic access$finishExistingAnimation(Lcom/honeyspace/transition/ShellAnimationRunner;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/ShellAnimationRunner;->finishExistingAnimation()V

    return-void
.end method

.method public static final synthetic access$getEndCallback$p(Lcom/honeyspace/transition/ShellAnimationRunner;)Lum/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->endCallback:Lum/a;

    return-object p0
.end method

.method public static final synthetic access$setEndCallback$p(Lcom/honeyspace/transition/ShellAnimationRunner;Lum/a;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->endCallback:Lum/a;

    return-void
.end method

.method public static final synthetic access$setStartCallback$p(Lcom/honeyspace/transition/ShellAnimationRunner;Lum/a;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->startCallback:Lum/a;

    return-void
.end method

.method public static synthetic c(Ljava/lang/Runnable;Lcom/honeyspace/transition/ShellAnimationRunner;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/ShellAnimationRunner;->onAnimationStart$lambda$5$lambda$4(Ljava/lang/Runnable;Lcom/honeyspace/transition/ShellAnimationRunner;)V

    return-void
.end method

.method public static synthetic d(Lcom/honeyspace/transition/ShellAnimationRunner;I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/honeyspace/transition/ShellAnimationRunner;->onAnimationStart$lambda$5(Lcom/honeyspace/transition/ShellAnimationRunner;I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic e(Lcom/honeyspace/transition/ShellAnimationRunner;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/ShellAnimationRunner;->onAnimationStart$lambda$5$lambda$3(Lcom/honeyspace/transition/ShellAnimationRunner;)V

    return-void
.end method

.method private final finishExistingAnimation()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->animationResult:Lcom/honeyspace/transition/anim/AnimationResult;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "finishExistingAnimation, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->animationResult:Lcom/honeyspace/transition/anim/AnimationResult;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/transition/anim/AnimationResult;->finish()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->animationResult:Lcom/honeyspace/transition/anim/AnimationResult;

    return-void
.end method

.method private static final onAnimationStart$lambda$5(Lcom/honeyspace/transition/ShellAnimationRunner;I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V
    .locals 10

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->startCallback:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    invoke-direct {p0}, Lcom/honeyspace/transition/ShellAnimationRunner;->finishExistingAnimation()V

    new-instance v0, Lcom/honeyspace/transition/anim/AnimationResult;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/transition/anim/AnimationResult;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iput-object v0, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->animationResult:Lcom/honeyspace/transition/anim/AnimationResult;

    new-instance v1, Lcom/honeyspace/transition/c;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0}, Lcom/honeyspace/transition/c;-><init>(ILjava/lang/Object;)V

    new-instance v2, Lf/e;

    const/16 v3, 0x12

    invoke-direct {v2, v3, p5, p0}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/transition/anim/AnimationResult;->setFinishRunnable(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellAnimationRunner;->getDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    move-result-object v4

    iget-object v9, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->animationResult:Lcom/honeyspace/transition/anim/AnimationResult;

    move v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-interface/range {v4 .. v9}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V

    return-void
.end method

.method private static final onAnimationStart$lambda$5$lambda$3(Lcom/honeyspace/transition/ShellAnimationRunner;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->animationResult:Lcom/honeyspace/transition/anim/AnimationResult;

    return-void
.end method

.method private static final onAnimationStart$lambda$5$lambda$4(Ljava/lang/Runnable;Lcom/honeyspace/transition/ShellAnimationRunner;)V
    .locals 7

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    iget-object v1, p1, Lcom/honeyspace/transition/ShellAnimationRunner;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/transition/ShellAnimationRunner$onAnimationStart$r$1$2$1;

    const/4 p0, 0x0

    invoke-direct {v4, p1, p0}, Lcom/honeyspace/transition/ShellAnimationRunner$onAnimationStart$r$1$2$1;-><init>(Lcom/honeyspace/transition/ShellAnimationRunner;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic setDelegate$default(Lcom/honeyspace/transition/ShellAnimationRunner;Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/ShellAnimationRunner;->setDelegate(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Z)V

    return-void
.end method


# virtual methods
.method public final getDelegate()Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->delegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->delegateWeak:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    move-object v0, p0

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/transition/ShellAnimationRunner;->DEFAULT_DELEGATE:Lcom/honeyspace/transition/ShellAnimationRunner$Companion$DEFAULT_DELEGATE$1;

    const-string p0, "null cannot be cast to non-null type com.honeyspace.transition.delegate.ShellAnimationDelegate"

    invoke-static {v0, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public onAnimationCancelled()V
    .locals 7

    const-string v0, "onAnimationCancelled"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/transition/ShellAnimationRunner$onAnimationCancelled$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/transition/ShellAnimationRunner$onAnimationCancelled$1;-><init>(Lcom/honeyspace/transition/ShellAnimationRunner;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V
    .locals 14

    move-object v7, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    const-string v0, ", mode-"

    const-string v1, ") : taskId-"

    const/4 v2, 0x0

    if-eqz v3, :cond_0

    array-length v6, v3

    move v8, v2

    move v9, v8

    :goto_0
    if-ge v8, v6, :cond_0

    aget-object v10, v3, v8

    add-int/lit8 v11, v9, 0x1

    iget v12, v10, Landroid/view/RemoteAnimationTarget;->taskId:I

    iget v10, v10, Landroid/view/RemoteAnimationTarget;->mode:I

    const-string v13, "[onAnimationStart] appTarget("

    invoke-static {v13, v9, v1, v12, v0}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {p0, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    add-int/lit8 v8, v8, 0x1

    move v9, v11

    goto :goto_0

    :cond_0
    if-eqz v4, :cond_1

    array-length v6, v4

    move v8, v2

    move v9, v8

    :goto_1
    if-ge v8, v6, :cond_1

    aget-object v10, v4, v8

    add-int/lit8 v11, v9, 0x1

    iget v12, v10, Landroid/view/RemoteAnimationTarget;->taskId:I

    iget v10, v10, Landroid/view/RemoteAnimationTarget;->mode:I

    const-string v13, "[onAnimationStart] wallpaperTarget("

    invoke-static {v13, v9, v1, v12, v0}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {p0, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    add-int/lit8 v8, v8, 0x1

    move v9, v11

    goto :goto_1

    :cond_1
    if-eqz v5, :cond_2

    array-length v6, v5

    move v8, v2

    :goto_2
    if-ge v2, v6, :cond_2

    aget-object v9, v5, v2

    add-int/lit8 v10, v8, 0x1

    iget v11, v9, Landroid/view/RemoteAnimationTarget;->taskId:I

    iget v9, v9, Landroid/view/RemoteAnimationTarget;->mode:I

    const-string v12, "[onAnimationStart] nonAppTarget("

    invoke-static {v12, v8, v1, v11, v0}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    move v8, v10

    goto :goto_2

    :cond_2
    new-instance v8, Lcom/honeyspace/transition/b;

    move-object v0, v8

    move-object v1, p0

    move v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/transition/b;-><init>(Lcom/honeyspace/transition/ShellAnimationRunner;I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V

    iget-object v0, v7, Lcom/honeyspace/transition/ShellAnimationRunner;->handler:Landroid/os/Handler;

    invoke-static {v0, v8}, Lcom/android/systemui/shared/recents/utilities/Utilities;->postAtFrontOfQueueAsynchronously(Landroid/os/Handler;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final setCallbacks(Lum/a;Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "startCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "endCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->startCallback:Lum/a;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->endCallback:Lum/a;

    return-void
.end method

.method public final setDelegate(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Z)V
    .locals 0

    if-eqz p2, :cond_0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->delegate:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/honeyspace/transition/ShellAnimationRunner;->delegateWeak:Ljava/lang/ref/WeakReference;

    :goto_0
    return-void
.end method
