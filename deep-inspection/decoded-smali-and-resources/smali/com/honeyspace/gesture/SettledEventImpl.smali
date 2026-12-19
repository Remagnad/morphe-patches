.class public final Lcom/honeyspace/gesture/SettledEventImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/session/SettledListener;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/SettledEventImpl$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/SettledEventImpl$Companion;

.field private static final OPA_BUNDLE_TRIGGER:Ljava/lang/String; = "triggered_by"

.field private static final OPA_BUNDLE_TRIGGER_DIAG_SWIPE_GESTURE:I = 0x53


# instance fields
.field private final context:Landroid/content/Context;

.field private final keyInjector:Lcom/honeyspace/gesture/keyinject/KeyInjector;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final splitScreen:Lcom/android/wm/shell/splitscreen/d;

.field private final systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

.field private final tag:Ljava/lang/String;

.field private final vibrator:Lcom/honeyspace/gesture/utils/Vibrator;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/SettledEventImpl$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/SettledEventImpl$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/SettledEventImpl;->Companion:Lcom/honeyspace/gesture/SettledEventImpl$Companion;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/keyinject/KeyInjector;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Lcom/honeyspace/gesture/utils/Vibrator;Lcom/android/wm/shell/splitscreen/d;)V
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

    const-string v0, "keyInjector"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemUiProxy"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibrator"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitScreen"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/SettledEventImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/SettledEventImpl;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/gesture/SettledEventImpl;->keyInjector:Lcom/honeyspace/gesture/keyinject/KeyInjector;

    iput-object p4, p0, Lcom/honeyspace/gesture/SettledEventImpl;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    iput-object p5, p0, Lcom/honeyspace/gesture/SettledEventImpl;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    iput-object p6, p0, Lcom/honeyspace/gesture/SettledEventImpl;->splitScreen:Lcom/android/wm/shell/splitscreen/d;

    const-string p1, "SettledEventImpl"

    iput-object p1, p0, Lcom/honeyspace/gesture/SettledEventImpl;->tag:Ljava/lang/String;

    return-void
.end method

.method private final closeSystemWindow(Ljava/lang/String;)V
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "closeSystemWindow, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/SettledEventImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/SettledEventImpl$closeSystemWindow$1;

    const/4 p0, 0x0

    invoke-direct {v4, p1, p0}, Lcom/honeyspace/gesture/SettledEventImpl$closeSystemWindow$1;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final injectKey(II)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "injectKey = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/SettledEventImpl;->keyInjector:Lcom/honeyspace/gesture/keyinject/KeyInjector;

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getCurrentUserId()I

    move-result v0

    invoke-interface {p0, p1, v0, p2}, Lcom/honeyspace/gesture/keyinject/KeyInjector;->injectKey(III)V

    return-void
.end method

.method private final notifyAccessibilityButtonClicked(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyAccessibilityButtonClicked = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/SettledEventImpl;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->notifyAccessibilityButtonClicked(I)V

    return-void
.end method

.method private final notifyAccessibilityButtonLongClicked()V
    .locals 1

    const-string v0, "notifyAccessibilityButtonLongClicked"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/SettledEventImpl;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->notifyAccessibilityButtonLongClicked()V

    return-void
.end method

.method private final startGoogleAssistant()V
    .locals 3

    const-string v0, "startGoogleAssistant"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/gesture/SettledEventImpl;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    sget-object v2, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_V()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/gesture/utils/Vibrator;->vibrate(I)V

    const-string v1, "triggered_by"

    const/16 v2, 0x53

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "invocation_type"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget-object p0, p0, Lcom/honeyspace/gesture/SettledEventImpl;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->startAssistant(Landroid/os/Bundle;)V

    return-void
.end method

.method private final startSplitByTwoTouchSwipeIfPossible()V
    .locals 1

    const-string v0, "startSplitByTwoTouchSwipeIfPossible"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/SettledEventImpl;->splitScreen:Lcom/android/wm/shell/splitscreen/d;

    const/4 v0, 0x4

    invoke-interface {p0, v0}, Lcom/android/wm/shell/splitscreen/d;->j(I)V

    return-void
.end method

.method private final stopScreenPinning()V
    .locals 2

    const-string v0, "stopScreenPinning"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/SettledEventImpl;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    sget-object v1, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_V()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/utils/Vibrator;->vibrate(I)V

    iget-object p0, p0, Lcom/honeyspace/gesture/SettledEventImpl;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->stopScreenPinning()V

    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/SettledEventImpl;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public onSettledEvent(Lcom/honeyspace/gesture/entity/SettledEvent;)V
    .locals 2

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSettledEvent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;->getKeyCode()I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;->getDisplayId()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/gesture/SettledEventImpl;->injectKey(II)V

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/gesture/entity/SettledEvent$StartAssistantEvent;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/gesture/SettledEventImpl;->startGoogleAssistant()V

    goto :goto_0

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/gesture/entity/SettledEvent$AccessibilityButtonClickedEvent;

    if-eqz v0, :cond_2

    check-cast p1, Lcom/honeyspace/gesture/entity/SettledEvent$AccessibilityButtonClickedEvent;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/SettledEvent$AccessibilityButtonClickedEvent;->getDisplayId()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/SettledEventImpl;->notifyAccessibilityButtonClicked(I)V

    goto :goto_0

    :cond_2
    instance-of v0, p1, Lcom/honeyspace/gesture/entity/SettledEvent$AccessibilityButtonLongClickedEvent;

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/gesture/SettledEventImpl;->notifyAccessibilityButtonLongClicked()V

    goto :goto_0

    :cond_3
    instance-of v0, p1, Lcom/honeyspace/gesture/entity/SettledEvent$CloseSystemWindowEvent;

    if-eqz v0, :cond_4

    check-cast p1, Lcom/honeyspace/gesture/entity/SettledEvent$CloseSystemWindowEvent;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/SettledEvent$CloseSystemWindowEvent;->getReason()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/SettledEventImpl;->closeSystemWindow(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    instance-of v0, p1, Lcom/honeyspace/gesture/entity/SettledEvent$StopScreenPinningEvent;

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/honeyspace/gesture/SettledEventImpl;->stopScreenPinning()V

    goto :goto_0

    :cond_5
    instance-of p1, p1, Lcom/honeyspace/gesture/entity/SettledEvent$StartSplitByTwoTouchSwipeEvent;

    if-eqz p1, :cond_6

    invoke-direct {p0}, Lcom/honeyspace/gesture/SettledEventImpl;->startSplitByTwoTouchSwipeIfPossible()V

    :cond_6
    :goto_0
    return-void
.end method
