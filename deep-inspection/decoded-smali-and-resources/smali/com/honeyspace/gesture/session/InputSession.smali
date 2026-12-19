.class public final Lcom/honeyspace/gesture/session/InputSession;
.super Lcom/honeyspace/gesture/session/Session;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/session/InputSession$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/session/InputSession$Companion;

.field private static final NOT_SET:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;


# instance fields
.field private activatedConsumer:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

.field private final context:Landroid/content/Context;

.field private final deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

.field private eventReceivingConsumers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;",
            ">;"
        }
    .end annotation
.end field

.field private final gestureCancelEvent:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final gestureMotionDetector:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

.field private gestureType:I

.field private final hasValidInputConsumer:Z

.field private final inputConsumers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;",
            ">;"
        }
    .end annotation
.end field

.field private final inputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

.field private final isOverviewDisabled:Z

.field private final listener:Lcom/honeyspace/gesture/session/ActionListener;

.field private needToFilterChildConsumer:Z

.field private needToGestureCancel:Z

.field private final regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final settledListener:Lcom/honeyspace/gesture/session/SettledListener;

.field private final tag:Ljava/lang/String;

.field private final userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/session/InputSession$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/session/InputSession$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/session/InputSession;->Companion:Lcom/honeyspace/gesture/session/InputSession$Companion;

    new-instance v0, Lcom/honeyspace/gesture/session/InputSession$Companion$NOT_SET$1;

    invoke-direct {v0}, Lcom/honeyspace/gesture/session/InputSession$Companion$NOT_SET$1;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/session/InputSession;->NOT_SET:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;Ljava/util/List;Lcom/honeyspace/gesture/session/ActionListener;Lcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/session/SettledListener;Lcom/honeyspace/common/utils/UserUnlockSource;Z)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroid/content/Context;",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;",
            ">;",
            "Lcom/honeyspace/gesture/session/ActionListener;",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            "Lcom/honeyspace/gesture/entity/DeviceState;",
            "IZ",
            "Lcom/honeyspace/gesture/session/SettledListener;",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            "Z)V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v7, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v8, p10

    move-object/from16 v9, p11

    const-string v10, "scope"

    invoke-static {p1, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "context"

    invoke-static {p2, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "inputMonitor"

    invoke-static {p3, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "inputConsumers"

    invoke-static {v7, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "listener"

    invoke-static {v4, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "regionPosition"

    invoke-static {v5, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "deviceState"

    invoke-static {v6, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "settledListener"

    invoke-static {v8, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "userUnlockSource"

    invoke-static {v9, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/Session;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/gesture/session/InputSession;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object v2, v0, Lcom/honeyspace/gesture/session/InputSession;->context:Landroid/content/Context;

    iput-object v3, v0, Lcom/honeyspace/gesture/session/InputSession;->inputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    iput-object v7, v0, Lcom/honeyspace/gesture/session/InputSession;->inputConsumers:Ljava/util/List;

    iput-object v4, v0, Lcom/honeyspace/gesture/session/InputSession;->listener:Lcom/honeyspace/gesture/session/ActionListener;

    iput-object v5, v0, Lcom/honeyspace/gesture/session/InputSession;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    iput-object v6, v0, Lcom/honeyspace/gesture/session/InputSession;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    iput-object v8, v0, Lcom/honeyspace/gesture/session/InputSession;->settledListener:Lcom/honeyspace/gesture/session/SettledListener;

    iput-object v9, v0, Lcom/honeyspace/gesture/session/InputSession;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    move/from16 v1, p12

    iput-boolean v1, v0, Lcom/honeyspace/gesture/session/InputSession;->isOverviewDisabled:Z

    const-string v1, "InputSession"

    iput-object v1, v0, Lcom/honeyspace/gesture/session/InputSession;->tag:Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/gesture/session/InputSession;->eventReceivingConsumers:Ljava/util/List;

    new-instance v8, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

    const/4 v4, 0x0

    new-instance v6, Lcom/honeyspace/gesture/session/InputSession$gestureMotionDetector$1;

    invoke-direct {v6, p0}, Lcom/honeyspace/gesture/session/InputSession$gestureMotionDetector$1;-><init>(Ljava/lang/Object;)V

    move-object v1, v8

    move-object/from16 v3, p6

    move-object v5, v6

    move/from16 v6, p9

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;ILum/c;Z)V

    iput-object v8, v0, Lcom/honeyspace/gesture/session/InputSession;->gestureMotionDetector:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

    const/4 v1, 0x1

    iput v1, v0, Lcom/honeyspace/gesture/session/InputSession;->gestureType:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    invoke-static {v2, v2, v3, v4, v3}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    iput-object v4, v0, Lcom/honeyspace/gesture/session/InputSession;->gestureCancelEvent:Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v4, "|"

    const/4 v5, 0x0

    const/4 v6, 0x0

    sget-object v8, Lcom/honeyspace/gesture/session/InputSession$1;->INSTANCE:Lcom/honeyspace/gesture/session/InputSession$1;

    const/16 v9, 0x1e

    move-object/from16 p5, p4

    move-object/from16 p6, v4

    move-object/from16 p7, v5

    move-object/from16 p8, v6

    move-object/from16 p9, v8

    move/from16 p10, v9

    invoke-static/range {p5 .. p10}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "inputConsumers = "

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface/range {p4 .. p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    iget-object v6, v0, Lcom/honeyspace/gesture/session/InputSession;->listener:Lcom/honeyspace/gesture/session/ActionListener;

    invoke-virtual {v5, v6}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setAction(Lcom/honeyspace/gesture/session/ActionListener;)V

    iget-object v6, v0, Lcom/honeyspace/gesture/session/InputSession;->settledListener:Lcom/honeyspace/gesture/session/SettledListener;

    invoke-virtual {v5, v6}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setSettledAction(Lcom/honeyspace/gesture/session/SettledListener;)V

    new-instance v6, Lcom/honeyspace/gesture/session/InputSession$2$1;

    invoke-direct {v6, p0}, Lcom/honeyspace/gesture/session/InputSession$2$1;-><init>(Lcom/honeyspace/gesture/session/InputSession;)V

    invoke-virtual {v5, v6}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->launchOnActivate(Lum/c;)V

    goto :goto_0

    :cond_0
    iget-object v4, v0, Lcom/honeyspace/gesture/session/InputSession;->inputConsumers:Ljava/util/List;

    instance-of v5, v4, Ljava/util/Collection;

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    sget-object v6, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v6

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    xor-int/2addr v5, v1

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v2

    :goto_2
    iput-boolean v1, v0, Lcom/honeyspace/gesture/session/InputSession;->hasValidInputConsumer:Z

    iget-object v1, v0, Lcom/honeyspace/gesture/session/InputSession;->eventReceivingConsumers:Ljava/util/List;

    iget-object v2, v0, Lcom/honeyspace/gesture/session/InputSession;->inputConsumers:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/gesture/session/InputSession$4;

    invoke-direct {v5, p0, v3}, Lcom/honeyspace/gesture/session/InputSession$4;-><init>(Lcom/honeyspace/gesture/session/InputSession;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x3

    const/4 v11, 0x0

    move-object p1, v1

    move-object p2, v8

    move-object p3, v9

    move-object/from16 p4, v5

    move/from16 p5, v10

    move-object/from16 p6, v11

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v5, Lcom/honeyspace/gesture/session/InputSession$5;

    invoke-direct {v5, p0, v3}, Lcom/honeyspace/gesture/session/InputSession$5;-><init>(Lcom/honeyspace/gesture/session/InputSession;Lkotlin/coroutines/Continuation;)V

    move-object p1, v1

    move-object/from16 p4, v5

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v5, Lcom/honeyspace/gesture/session/InputSession$6;

    invoke-direct {v5, p0, v3}, Lcom/honeyspace/gesture/session/InputSession$6;-><init>(Lcom/honeyspace/gesture/session/InputSession;Lkotlin/coroutines/Continuation;)V

    move-object p1, v1

    move-object p2, v2

    move-object p3, v4

    move-object/from16 p4, v5

    move/from16 p5, v6

    move-object/from16 p6, v7

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object v1, Lcom/honeyspace/gesture/session/InputSession;->NOT_SET:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    iput-object v1, v0, Lcom/honeyspace/gesture/session/InputSession;->activatedConsumer:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    return-void
.end method

.method public static final synthetic access$getActivatedConsumer$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->activatedConsumer:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    return-object p0
.end method

.method public static final synthetic access$getGestureCancelEvent$p(Lcom/honeyspace/gesture/session/InputSession;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->gestureCancelEvent:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public static final synthetic access$getHoneySpaceManager(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/sdk/HoneySpaceManager;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/InputSession;->getHoneySpaceManager()Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getInputConsumers$p(Lcom/honeyspace/gesture/session/InputSession;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->inputConsumers:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getInputMonitor$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->inputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    return-object p0
.end method

.method public static final synthetic access$getNOT_SET$cp()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/session/InputSession;->NOT_SET:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    return-object v0
.end method

.method public static final synthetic access$getUserUnlockSource$p(Lcom/honeyspace/gesture/session/InputSession;)Lcom/honeyspace/common/utils/UserUnlockSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    return-object p0
.end method

.method public static final synthetic access$needPilferPointers(Lcom/honeyspace/gesture/session/InputSession;Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/session/InputSession;->needPilferPointers(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$setActivatedConsumer$p(Lcom/honeyspace/gesture/session/InputSession;Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/InputSession;->activatedConsumer:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    return-void
.end method

.method public static final synthetic access$setNeedToFilterChildConsumer$p(Lcom/honeyspace/gesture/session/InputSession;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/session/InputSession;->needToFilterChildConsumer:Z

    return-void
.end method

.method public static final synthetic access$setNeedToGestureCancel$p(Lcom/honeyspace/gesture/session/InputSession;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/session/InputSession;->needToGestureCancel:Z

    return-void
.end method

.method private final getHoneySpaceManager()Lcom/honeyspace/sdk/HoneySpaceManager;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->context:Landroid/content/Context;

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

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySpaceManager$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p0

    return-object p0
.end method

.method private final needPilferPointers(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/DeviceState;->getNaviMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/NaviMode;->S_GESTURE:Lcom/honeyspace/sdk/NaviMode;

    if-eq v0, v1, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/InputSession;->isOverviewDisabled:Z

    if-eqz p0, :cond_1

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SpayInputConsumer"

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .locals 10

    const-string v0, "pw"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "InputSession["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getOpenedTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/gesture/session/Session;->asDateString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getClosedTime()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/honeyspace/gesture/session/Session;->asDateString(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "  time: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ~ "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/session/InputSession;->inputConsumers:Ljava/util/List;

    const/4 v0, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    sget-object v5, Lcom/honeyspace/gesture/session/InputSession$dump$1;->INSTANCE:Lcom/honeyspace/gesture/session/InputSession$dump$1;

    const/16 v9, 0x1f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v6, 0x1f

    invoke-static/range {v1 .. v6}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "  inputConsumers="

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/honeyspace/gesture/session/InputSession;->eventReceivingConsumers:Ljava/util/List;

    sget-object v6, Lcom/honeyspace/gesture/session/InputSession$dump$2;->INSTANCE:Lcom/honeyspace/gesture/session/InputSession$dump$2;

    move-object v3, v0

    move-object v4, v7

    move-object v5, v8

    move v7, v9

    invoke-static/range {v2 .. v7}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "  eventReceivingConsumers="

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession;->activatedConsumer:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  activatedConsumer="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/InputSession;->needToFilterChildConsumer:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  needToFilterChildConsumer="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getDeviceState()Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    return-object p0
.end method

.method public final getGestureType()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/session/InputSession;->gestureType:I

    return p0
.end method

.method public final getHasValidInputConsumer()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/InputSession;->hasValidInputConsumer:Z

    return p0
.end method

.method public final getListener()Lcom/honeyspace/gesture/session/ActionListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->listener:Lcom/honeyspace/gesture/session/ActionListener;

    return-object p0
.end method

.method public final getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public onClose()V
    .locals 0

    invoke-super {p0}, Lcom/honeyspace/gesture/session/Session;->onClose()V

    return-void
.end method

.method public final onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 1

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->eventReceivingConsumers:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-virtual {v0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onMotionEvent(ILandroid/view/MotionEvent;)V
    .locals 5

    const-string v0, "event"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getOpened()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getClosed()Z

    move-result v0

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lcom/honeyspace/gesture/session/InputSession;->needToFilterChildConsumer:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession;->eventReceivingConsumers:Ljava/util/List;

    iget-object v2, p0, Lcom/honeyspace/gesture/session/InputSession;->activatedConsumer:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-static {v0, v2}, Lcom/honeyspace/gesture/session/InputSessionKt;->access$splitBy(Ljava/util/List;Ljava/lang/Object;)Lmm/f;

    move-result-object v0

    iget-object v2, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setDelegateActivated(Z)V

    goto :goto_0

    :cond_0
    invoke-static {p2}, Lcom/honeyspace/gesture/session/InputSessionKt;->access$obtainCancel(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v2

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-virtual {v3, v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->motionEvent(Landroid/view/MotionEvent;)V

    iget-object v4, p0, Lcom/honeyspace/gesture/session/InputSession;->eventReceivingConsumers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Landroid/view/MotionEvent;->recycle()V

    iput-boolean v1, p0, Lcom/honeyspace/gesture/session/InputSession;->needToFilterChildConsumer:Z

    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_3

    iput p1, p0, Lcom/honeyspace/gesture/session/InputSession;->gestureType:I

    :cond_3
    iget-boolean p1, p0, Lcom/honeyspace/gesture/session/InputSession;->needToGestureCancel:Z

    if-eqz p1, :cond_6

    invoke-static {p2}, Lcom/honeyspace/gesture/session/InputSessionKt;->access$obtainCancel(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iget-boolean p2, p0, Lcom/honeyspace/gesture/session/InputSession;->hasValidInputConsumer:Z

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/honeyspace/gesture/session/InputSession;->gestureMotionDetector:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

    invoke-virtual {p2, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->onTouchEvent(Landroid/view/MotionEvent;)V

    :cond_4
    iget-object p2, p0, Lcom/honeyspace/gesture/session/InputSession;->eventReceivingConsumers:Ljava/util/List;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-virtual {v0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->motionEvent(Landroid/view/MotionEvent;)V

    goto :goto_2

    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    iput-boolean v1, p0, Lcom/honeyspace/gesture/session/InputSession;->needToGestureCancel:Z

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->close()V

    return-void

    :cond_6
    iget-boolean p1, p0, Lcom/honeyspace/gesture/session/InputSession;->hasValidInputConsumer:Z

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/honeyspace/gesture/session/InputSession;->gestureMotionDetector:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

    invoke-virtual {p1, p2}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->onTouchEvent(Landroid/view/MotionEvent;)V

    :cond_7
    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession;->eventReceivingConsumers:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-virtual {p1, p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->motionEvent(Landroid/view/MotionEvent;)V

    goto :goto_3

    :cond_8
    return-void
.end method

.method public final setGestureType(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/session/InputSession;->gestureType:I

    return-void
.end method
