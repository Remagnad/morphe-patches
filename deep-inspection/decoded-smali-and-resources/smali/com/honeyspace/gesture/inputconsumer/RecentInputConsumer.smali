.class public final Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;
.super Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.source "SourceFile"


# instance fields
.field private injectKey:Ljava/lang/Runnable;

.field private final name:Ljava/lang/String;

.field private final regionManager:Lcom/honeyspace/gesture/region/RegionManager;

.field private final vibrator:Lcom/honeyspace/gesture/utils/Vibrator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "regionManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibrator"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    const-string p1, "RecentInputConsumer"

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->name:Ljava/lang/String;

    new-instance p1, Landroidx/activity/b;

    const/16 p2, 0x11

    invoke-direct {p1, p2, p0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->injectKey:Ljava/lang/Runnable;

    return-void
.end method

.method public static synthetic c(Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->injectKey$lambda$0(Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;)V

    return-void
.end method

.method private static final injectKey$lambda$0(Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->injectKey:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getSettledAction()Lcom/honeyspace/gesture/session/SettledListener;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;

    const/16 v1, 0xbb

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;-><init>(II)V

    invoke-interface {p0, v0}, Lcom/honeyspace/gesture/session/SettledListener;->onSettledEvent(Lcom/honeyspace/gesture/entity/SettledEvent;)V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->name:Ljava/lang/String;

    return-object p0
.end method

.method public onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 2

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    sget-object v0, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_W()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/utils/Vibrator;->vibrate(I)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->RECENT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p0, p1, v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->isNoGestureRegion(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/region/RegionManager$RegionType;Lcom/honeyspace/gesture/region/RegionManager;)Z

    goto :goto_0

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getDelegateActivated()Z

    move-result v0

    if-nez v0, :cond_3

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->RECENT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p0, p1, v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->isNoGestureRegion(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/region/RegionManager$RegionType;Lcom/honeyspace/gesture/region/RegionManager;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->injectKey:Ljava/lang/Runnable;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_2
    instance-of p1, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getDelegateActivated()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->injectKey:Ljava/lang/Runnable;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_3
    :goto_0
    return-void
.end method
