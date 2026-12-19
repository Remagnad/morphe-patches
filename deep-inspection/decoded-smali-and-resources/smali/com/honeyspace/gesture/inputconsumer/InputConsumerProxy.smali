.class public final Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$Companion;

.field private static final EDGE_WIDTH_RATIO:F = 0.04f


# instance fields
.field private controller:Lcom/android/systemui/shared/system/InputConsumerController;

.field private final displayRotationUseCase:Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;

.field private displaySize:Landroid/graphics/Point;

.field private endListenerCallback:Ljava/lang/Runnable;

.field private final gestureTouchEventTracker:Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;

.field private final mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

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

.field private final tag:Ljava/lang/String;

.field private touchInProgress:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$Companion;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gestureTouchEventTracker"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayRotationUseCase"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->gestureTouchEventTracker:Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;

    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->displayRotationUseCase:Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;

    const-string p1, "InputConsumerProxy"

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$roleComponentObserver$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$roleComponentObserver$2;-><init>(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->roleComponentObserver$delegate:Lmm/d;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Landroid/view/InputEvent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->sendToHomeInputProxy(Landroid/view/InputEvent;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getDisplayRotationUseCase$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->displayRotationUseCase:Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;

    return-object p0
.end method

.method public static final synthetic access$getEndListenerCallback$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->endListenerCallback:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static final synthetic access$getGestureTouchEventTracker$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->gestureTouchEventTracker:Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;

    return-object p0
.end method

.method public static final synthetic access$getRoleComponentObserver(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Lcom/honeyspace/gesture/utils/RoleComponentObserver;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getTouchInProgress$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->touchInProgress:Z

    return p0
.end method

.method public static final synthetic access$inEdgeHandleRegion(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->inEdgeHandleRegion(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$setTouchInProgress$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->touchInProgress:Z

    return-void
.end method

.method public static synthetic b(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->end$lambda$0(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)V

    return-void
.end method

.method public static synthetic c(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Landroid/view/InputEvent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->sendToRecentInputProxy(Landroid/view/InputEvent;)Z

    move-result p0

    return p0
.end method

.method private static final end$lambda$0(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->endListening()V

    return-void
.end method

.method private final endListening()V
    .locals 1

    const-string v0, "end"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->controller:Lcom/android/systemui/shared/system/InputConsumerController;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/shared/system/InputConsumerController;->setInputListener(Lcom/android/systemui/shared/system/InputConsumerController$InputListener;)V

    :cond_0
    return-void
.end method

.method private final getRoleComponentObserver()Lcom/honeyspace/gesture/utils/RoleComponentObserver;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->roleComponentObserver$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-roleComponentObserver>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    return-object p0
.end method

.method private final inEdgeHandleRegion(Landroid/view/MotionEvent;)Z
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->displaySize:Landroid/graphics/Point;

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    const v2, 0x3d23d70a    # 0.04f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p0, p0, Landroid/graphics/Point;->x:I

    int-to-float p0, p0

    const v0, 0x3f75c28f    # 0.96f

    mul-float/2addr p0, v0

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0

    :cond_2
    const-string p0, "displaySize"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final sendToHomeInputProxy(Landroid/view/InputEvent;)Z
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->sendToInputProxy$default(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Landroid/view/InputEvent;ZILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final sendToInputProxy(Landroid/view/InputEvent;Z)Z
    .locals 6

    instance-of v0, p1, Landroid/view/MotionEvent;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    check-cast p1, Landroid/view/MotionEvent;

    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;

    const/4 v4, 0x0

    invoke-direct {v3, p1, p0, p2, v4}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToInputProxy$1;-><init>(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic sendToInputProxy$default(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Landroid/view/InputEvent;ZILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->sendToInputProxy(Landroid/view/InputEvent;Z)Z

    move-result p0

    return p0
.end method

.method private final sendToRecentInputProxy(Landroid/view/InputEvent;)Z
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->sendToInputProxy(Landroid/view/InputEvent;Z)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final end()V
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->touchInProgress:Z

    if-eqz v0, :cond_0

    new-instance v0, Landroidx/activity/b;

    const/16 v1, 0x10

    invoke-direct {v0, v1, p0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->endListenerCallback:Ljava/lang/Runnable;

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->endListening()V

    return-void
.end method

.method public final getController()Lcom/android/systemui/shared/system/InputConsumerController;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->controller:Lcom/android/systemui/shared/system/InputConsumerController;

    return-object p0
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

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->roleComponentObserverProvider:Ljavax/inject/Provider;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "roleComponentObserverProvider"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final sendLauncher(Landroid/graphics/Point;)V
    .locals 2

    const-string v0, "displaySize"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "start launcher proxy"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->displaySize:Landroid/graphics/Point;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->endListenerCallback:Ljava/lang/Runnable;

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->controller:Lcom/android/systemui/shared/system/InputConsumerController;

    if-eqz p1, :cond_0

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/honeyspace/gesture/inputconsumer/d;-><init>(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;I)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/shared/system/InputConsumerController;->setInputListener(Lcom/android/systemui/shared/system/InputConsumerController$InputListener;)V

    :cond_0
    return-void
.end method

.method public final sendRecent(Landroid/graphics/Point;)V
    .locals 2

    const-string v0, "displaySize"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "start recent proxy"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->displaySize:Landroid/graphics/Point;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->endListenerCallback:Ljava/lang/Runnable;

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->controller:Lcom/android/systemui/shared/system/InputConsumerController;

    if-eqz p1, :cond_0

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/d;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/honeyspace/gesture/inputconsumer/d;-><init>(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;I)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/shared/system/InputConsumerController;->setInputListener(Lcom/android/systemui/shared/system/InputConsumerController$InputListener;)V

    :cond_0
    return-void
.end method

.method public final sendToRecentsMotionEvent(Landroid/view/MotionEvent;)V
    .locals 7

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToRecentsMotionEvent$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$sendToRecentsMotionEvent$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Landroid/view/MotionEvent;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setController(Lcom/android/systemui/shared/system/InputConsumerController;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->controller:Lcom/android/systemui/shared/system/InputConsumerController;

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

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->roleComponentObserverProvider:Ljavax/inject/Provider;

    return-void
.end method
