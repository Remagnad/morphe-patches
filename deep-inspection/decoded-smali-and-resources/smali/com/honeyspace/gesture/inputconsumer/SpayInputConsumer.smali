.class public final Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;
.super Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.source "SourceFile"


# instance fields
.field private final deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

.field private final name:Ljava/lang/String;

.field private final systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

.field private final vibrator:Lcom/honeyspace/gesture/utils/Vibrator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/entity/DeviceState;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/utils/Vibrator;)V
    .locals 1

    const-string v0, "deviceState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemGestureUseCase"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibrator"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iput-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    const-string p1, "SpayInputConsumer"

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getDeviceState()Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final getSystemGestureUseCase()Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    return-object p0
.end method

.method public onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 2

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getCancelByActivated()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "onGestureMotionEvent return by activated"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/DeviceState;->getNaviMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/NaviMode;->S_GESTURE:Lcom/honeyspace/sdk/NaviMode;

    if-eq p1, v0, :cond_1

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isOverviewDisabled()Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_1
    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    goto :goto_0

    :cond_2
    instance-of p1, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/DeviceState;->getNaviMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/NaviMode;->NO_BUTTON:Lcom/honeyspace/sdk/NaviMode;

    if-ne p1, v0, :cond_3

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    sget-object v0, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_W()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/utils/Vibrator;->vibrate(I)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getSettledAction()Lcom/honeyspace/gesture/session/SettledListener;

    move-result-object p0

    new-instance p1, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;

    const/16 v0, 0xbb

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;-><init>(II)V

    invoke-interface {p0, p1}, Lcom/honeyspace/gesture/session/SettledListener;->onSettledEvent(Lcom/honeyspace/gesture/entity/SettledEvent;)V

    :cond_3
    :goto_0
    return-void
.end method
