.class public final Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;
.super Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.source "SourceFile"


# instance fields
.field private final context:Landroid/content/Context;

.field private final enableAssistant:Z

.field private final enableRecentsKeyInject:Z

.field private final enableSearcle:Z

.field private final extraTouchSlop:I

.field private injectAppSwitch:Ljava/lang/Runnable;

.field private injectKey:Ljava/lang/Runnable;

.field private invokeSearcle:Z

.field private invokeSearcleJob:Lkotlinx/coroutines/Job;

.field private final invokeSearcleTimeout:J

.field private job:Lkotlinx/coroutines/Job;

.field private keyPressed:Z

.field private final motionPauseMinDisplacement:I

.field private final name:Ljava/lang/String;

.field private noMoreDetectSearcle:Z

.field private final regionManager:Lcom/honeyspace/gesture/region/RegionManager;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final sendKeyEvent:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private startAssistant:Z

.field private final systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

.field private final vibrator:Lcom/honeyspace/gesture/utils/Vibrator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;ZLcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;ZZLcom/honeyspace/sdk/systemui/SystemUiProxy;)V
    .locals 1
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

    const-string v0, "regionManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibrator"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemUiProxy"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->context:Landroid/content/Context;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 5
    iput-boolean p3, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->enableAssistant:Z

    .line 6
    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    .line 7
    iput-object p5, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    .line 8
    iput-boolean p6, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->enableSearcle:Z

    .line 9
    iput-boolean p7, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->enableRecentsKeyInject:Z

    .line 10
    iput-object p8, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    const-string p2, "HomeInputConsumer"

    .line 11
    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->name:Ljava/lang/String;

    .line 12
    new-instance p2, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$sendKeyEvent$1;

    invoke-direct {p2, p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$sendKeyEvent$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->sendKeyEvent:Lum/c;

    .line 13
    new-instance p2, Lcom/honeyspace/gesture/inputconsumer/a;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/honeyspace/gesture/inputconsumer/a;-><init>(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;I)V

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->injectKey:Ljava/lang/Runnable;

    .line 14
    new-instance p2, Lcom/honeyspace/gesture/inputconsumer/a;

    const/4 p4, 0x1

    invoke-direct {p2, p0, p4}, Lcom/honeyspace/gesture/inputconsumer/a;-><init>(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;I)V

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->injectAppSwitch:Ljava/lang/Runnable;

    .line 15
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p4, 0x7f0706ed

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->motionPauseMinDisplacement:I

    .line 16
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p2

    int-to-long p4, p2

    iput-wide p4, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcleTimeout:J

    .line 17
    sget-object p2, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->Companion:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;

    const/4 p4, 0x2

    const/4 p5, 0x0

    invoke-static {p2, p1, p3, p4, p5}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;->extraTouchSlop$default(Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;Landroid/content/Context;IILjava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->extraTouchSlop:I

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;ZLcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;ZZLcom/honeyspace/sdk/systemui/SystemUiProxy;ILkotlin/jvm/internal/f;)V
    .locals 10

    and-int/lit8 v0, p9, 0x40

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move v8, v0

    goto :goto_0

    :cond_0
    move/from16 v8, p7

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    move/from16 v7, p6

    move-object/from16 v9, p8

    .line 1
    invoke-direct/range {v1 .. v9}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;ZLcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;ZZLcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    return-void
.end method

.method public static final synthetic access$cancelAssistantTimeout(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->cancelAssistantTimeout()V

    return-void
.end method

.method public static final synthetic access$getInvokeSearcleTimeout$p(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcleTimeout:J

    return-wide v0
.end method

.method public static final synthetic access$getKeyPressed$p(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->keyPressed:Z

    return p0
.end method

.method public static final synthetic access$invokeSearcle(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcle()V

    return-void
.end method

.method public static final synthetic access$setKeyPressed$p(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->keyPressed:Z

    return-void
.end method

.method public static final synthetic access$startAssistant(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->startAssistant()V

    return-void
.end method

.method public static synthetic c(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->injectAppSwitch$lambda$1(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V

    return-void
.end method

.method private final cancelAssistantTimeout()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->job:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->job:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final cancelSearcle()V
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->enableSearcle:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "cancelSearcle"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->noMoreDetectSearcle:Z

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcleJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->cancelSearcle()V

    return-void
.end method

.method public static synthetic d(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->injectKey$lambda$0(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V

    return-void
.end method

.method private static final injectAppSwitch$lambda$1(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->sendKeyEvent:Lum/c;

    const/16 v0, 0xbb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final injectKey$lambda$0(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->sendKeyEvent:Lum/c;

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final invokeSearcle()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->enableSearcle:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->noMoreDetectSearcle:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "invokeSearcle"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->noMoreDetectSearcle:Z

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    iput-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcle:Z

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->invokeSearcle()V

    :cond_1
    :goto_0
    return-void
.end method

.method private final invokeSearcleTimeout()V
    .locals 7

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->noMoreDetectSearcle:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getInputConsumerScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$invokeSearcleTimeout$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$invokeSearcleTimeout$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcleJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final isStartedAssistantOrSearcle()Z
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->startAssistant:Z

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcle:Z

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

.method private final startAssistant()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->enableAssistant:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->cancelSearcle()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->startAssistant:Z

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getSettledAction()Lcom/honeyspace/gesture/session/SettledListener;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/gesture/entity/SettledEvent$StartAssistantEvent;

    invoke-direct {v0}, Lcom/honeyspace/gesture/entity/SettledEvent$StartAssistantEvent;-><init>()V

    invoke-interface {p0, v0}, Lcom/honeyspace/gesture/session/SettledListener;->onSettledEvent(Lcom/honeyspace/gesture/entity/SettledEvent;)V

    :cond_0
    return-void
.end method

.method private final startAssistantTimeout()V
    .locals 6

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->cancelAssistantTimeout()V

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$startAssistantTimeout$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$startAssistantTimeout$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->job:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final startSearcle()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->enableSearcle:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "startSearcle"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->startSearcle()V

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 4

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getCancelByActivated()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "onGestureMotionEvent return by cancelByActivated"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->startSearcle()V

    goto/16 :goto_4

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    sget-object v0, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_V()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/utils/Vibrator;->vibrate(I)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcleTimeout()V

    goto/16 :goto_4

    :cond_2
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    if-eqz v0, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    :goto_0
    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->cancelSearcle()V

    goto/16 :goto_4

    :cond_4
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDragInTaskbar;

    if-eqz v0, :cond_5

    move v2, v1

    goto :goto_1

    :cond_5
    instance-of v2, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    :goto_1
    if-eqz v2, :cond_d

    if-eqz v0, :cond_6

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDragInTaskbar;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDragInTaskbar;->asActionDrag()Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    move-result-object p1

    goto :goto_2

    :cond_6
    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    :goto_2
    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->noMoreDetectSearcle:Z

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->HOME:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p0, p1, v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->isNoGestureRegion(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/region/RegionManager$RegionType;Lcom/honeyspace/gesture/region/RegionManager;)Z

    return-void

    :cond_7
    iget v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->motionPauseMinDisplacement:I

    iget v2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->extraTouchSlop:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getDistanceY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    int-to-float v3, v0

    cmpl-float v2, v2, v3

    const/4 v3, 0x0

    if-ltz v2, :cond_8

    move v2, v1

    goto :goto_3

    :cond_8
    move v2, v3

    :goto_3
    iput-boolean v2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->noMoreDetectSearcle:Z

    if-eqz v2, :cond_9

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->cancelSearcle()V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->startAssistantTimeout()V

    return-void

    :cond_9
    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->isEasyLongPress(I)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcleJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_a

    move v3, v1

    :cond_a
    if-nez v3, :cond_13

    :cond_b
    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getDistanceX()F

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getDistanceY()F

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "restart timer: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcleJob:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_c

    const/4 v0, 0x0

    invoke-static {p1, v0, v1, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_c
    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcleTimeout()V

    goto/16 :goto_4

    :cond_d
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionCancel;

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->cancelSearcle()V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->cancelAssistantTimeout()V

    goto/16 :goto_4

    :cond_e
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    if-eqz v0, :cond_10

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->cancelSearcle()V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->isStartedAssistantOrSearcle()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getDelegateActivated()Z

    move-result v0

    if-nez v0, :cond_f

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->HOME:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p0, p1, v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->isNoGestureRegion(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/region/RegionManager$RegionType;Lcom/honeyspace/gesture/region/RegionManager;)Z

    move-result p1

    if-nez p1, :cond_f

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->injectKey:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_f
    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->cancelAssistantTimeout()V

    goto :goto_4

    :cond_10
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result p1

    if-nez p1, :cond_13

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->isStartedAssistantOrSearcle()Z

    move-result p1

    if-nez p1, :cond_13

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getDelegateActivated()Z

    move-result p1

    if-nez p1, :cond_13

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->injectKey:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_4

    :cond_11
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;

    if-eqz v0, :cond_12

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->cancelSearcle()V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result p1

    if-nez p1, :cond_13

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->isStartedAssistantOrSearcle()Z

    move-result p1

    if-nez p1, :cond_13

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getDelegateActivated()Z

    move-result p1

    if-nez p1, :cond_13

    iget-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->enableRecentsKeyInject:Z

    if-eqz p1, :cond_13

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->injectAppSwitch:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_4

    :cond_12
    instance-of p1, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$LongPress;

    if-eqz p1, :cond_13

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->invokeSearcle()V

    :cond_13
    :goto_4
    return-void
.end method
