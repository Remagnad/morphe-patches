.class public final Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;
.super Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.source "SourceFile"


# instance fields
.field private final gestureDetector:Landroid/view/GestureDetector;

.field private final listener:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;

.field private final name:Ljava/lang/String;

.field private final taskbarController:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

.field private final vibrator:Lcom/honeyspace/gesture/utils/Vibrator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/gesture/utils/Vibrator;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarController"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibrator"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->taskbarController:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    iput-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    const-string p2, "TaskbarStashInputConsumer"

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->name:Ljava/lang/String;

    new-instance p2, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;

    invoke-direct {p2, p0}, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;)V

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->listener:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;

    new-instance p3, Landroid/view/GestureDetector;

    invoke-direct {p3, p1, p2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->gestureDetector:Landroid/view/GestureDetector;

    return-void
.end method

.method public static final synthetic access$canStartSearcle(Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;F)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->canStartSearcle(F)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getTaskbarController$p(Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;)Lcom/honeyspace/common/ui/taskbar/TaskbarController;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->taskbarController:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    return-object p0
.end method

.method public static final synthetic access$getVibrator$p(Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;)Lcom/honeyspace/gesture/utils/Vibrator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    return-object p0
.end method

.method private final canStartSearcle(F)Z
    .locals 3

    sget-object v0, Lcom/honeyspace/common/utils/SearcleData;->Companion:Lcom/honeyspace/common/utils/SearcleData$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/SearcleData$Companion;->getRegion()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RectF;

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->taskbarController:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-interface {p0}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->getSearcleAvailable()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    iget p0, v0, Landroid/graphics/RectF;->left:F

    iget v0, v0, Landroid/graphics/RectF;->right:F

    cmpg-float v0, p1, v0

    const/4 v2, 0x1

    if-gtz v0, :cond_0

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_0

    move p0, v2

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    if-eqz p0, :cond_1

    move v1, v2

    :cond_1
    return v1
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->name:Ljava/lang/String;

    return-object p0
.end method

.method public onMotionEvent(Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {p0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return-void
.end method
