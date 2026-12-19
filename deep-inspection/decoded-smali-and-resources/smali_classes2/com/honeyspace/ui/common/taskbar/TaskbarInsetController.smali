.class public final Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$Companion;

.field private static final INSET_UPDATE_DELAY:J = 0x15eL


# instance fields
.field private final _insetsChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/n;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private final dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private imeShowing:Z

.field private initialized:Z

.field private insetSize:I

.field private final insetsChanged:Lkotlinx/coroutines/flow/SharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/SharedFlow<",
            "Lmm/n;",
            ">;"
        }
    .end annotation
.end field

.field private final insetsOwner:Landroid/os/IBinder;

.field private lastImeFlag:J

.field private layoutParams:Landroid/view/WindowManager$LayoutParams;

.field private final navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;

.field private final taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field private taskbarWindowView:Landroid/view/ViewGroup;

.field private final windowBounds$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->Companion:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$Companion;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 3
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navigationSizeSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p3, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    iput-object p6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    const-string p5, "TaskbarInsetController"

    iput-object p5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->tag:Ljava/lang/String;

    new-instance p5, Landroid/os/Binder;

    invoke-direct {p5}, Landroid/os/Binder;-><init>()V

    iput-object p5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetsOwner:Landroid/os/IBinder;

    new-instance p5, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$windowBounds$2;

    invoke-direct {p5, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$windowBounds$2;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;)V

    invoke-static {p5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p5

    iput-object p5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->windowBounds$delegate:Lmm/d;

    const/4 p5, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-static {p5, p5, v0, v1, v0}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p5

    iput-object p5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->_insetsChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {p5}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p5

    iput-object p5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetsChanged:Lkotlinx/coroutines/flow/SharedFlow;

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->lastImeFlag:J

    const-string p5, "IsTaskbarStashed"

    invoke-static {p4, p5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p4

    invoke-static {p4}, Lgi/k;->j(Ljava/lang/Object;)V

    sget-object p5, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {p5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_HINT()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {p3, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-virtual {p5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATIONBAR_BUTTON_TO_HIDE_KEYBOARD()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p5

    invoke-interface {p3, p5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p3

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getSearcleAvailable()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p5

    new-instance p6, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$1;

    invoke-direct {p6, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$1;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {p4, v1, p3, p5, p6}, Lkotlinx/coroutines/flow/FlowKt;->combine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/h;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p3

    new-instance p4, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$2;

    invoke-direct {p4, p0, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$2;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;Lkotlin/coroutines/Continuation;)V

    invoke-static {p3, p4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p2}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getInitialized$p(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->initialized:Z

    return p0
.end method

.method public static final synthetic access$get_insetsChanged$p(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->_insetsChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public static final synthetic access$onTaskbarWindowHeightOrInsetsChanged(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->onTaskbarWindowHeightOrInsetsChanged()V

    return-void
.end method

.method private final getDefaultHeight()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->context:Landroid/content/Context;

    if-eqz p0, :cond_0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result p0

    return p0

    :cond_0
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getGestureEnabled()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private final getGestureHintOn()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_HINT()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private final getShowKeyboardButton()Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->isHideKeyboardButtonOn()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->isVoiceButtonOn()Z

    move-result p0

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

.method private final getStashHeight()I
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getGestureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getNavibarHeight()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->context:Landroid/content/Context;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->task_bar_gesture_hint_size:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    :goto_0
    return p0

    :cond_1
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getTaskbarHeight()I
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->isNewDex()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getDefaultHeight()I

    move-result p0

    goto :goto_2

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getGestureEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->imeShowing:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getShowKeyboardButton()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getDefaultHeight()I

    move-result p0

    goto :goto_2

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getGestureHintOn()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->isFloatingTaskbar()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->isStash()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getDefaultHeight()I

    move-result p0

    goto :goto_2

    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getStashHeight()I

    move-result p0

    goto :goto_2

    :cond_4
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->isFloatingTaskbar()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->isStash()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getDefaultHeight()I

    move-result p0

    goto :goto_2

    :cond_6
    :goto_1
    const/4 p0, 0x0

    goto :goto_2

    :cond_7
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getDefaultHeight()I

    move-result p0

    :goto_2
    return p0
.end method

.method private final getTaskbarHeightForIme()I
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->isNewDex()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getDefaultHeight()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getGestureEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getShowKeyboardButton()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getDefaultHeight()I

    move-result p0

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getGestureHintOn()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getStashHeight()I

    move-result p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getDefaultHeight()I

    move-result p0

    :goto_0
    return p0
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->windowBounds$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method private final isFloatingTaskbar()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v1, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_TYPE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_2

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_FLOATING_TASKBAR()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private final isHideKeyboardButtonOn()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATIONBAR_BUTTON_TO_HIDE_KEYBOARD()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private final isNewDex()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "IsNewDex"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method private final isStash()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "IsTaskbarStashed"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final isVoiceButtonOn()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getSHOW_KEYBOARD_BUTTON()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private final onTaskbarWindowHeightOrInsetsChanged()V
    .locals 11

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getTaskbarHeight()I

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetSize:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onTaskbarWindowHeightOrInsetsChanged "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v1, "layoutParams"

    const/4 v2, 0x0

    if-eqz v0, :cond_7

    invoke-static {v0}, Lcom/android/systemui/shared/launcher/WindowManagerLayoutParamsCompat;->getProvidedInsets(Landroid/view/WindowManager$LayoutParams;)[Landroid/view/InsetsFrameProvider;

    move-result-object v0

    const/4 v3, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x5

    new-array v0, v0, [Landroid/view/InsetsFrameProvider;

    new-instance v4, Landroid/view/InsetsFrameProvider;

    iget-object v5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetsOwner:Landroid/os/IBinder;

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v6

    invoke-direct {v4, v5, v3, v6}, Landroid/view/InsetsFrameProvider;-><init>(Ljava/lang/Object;II)V

    aput-object v4, v0, v3

    new-instance v4, Landroid/view/InsetsFrameProvider;

    iget-object v5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetsOwner:Landroid/os/IBinder;

    invoke-static {}, Landroid/view/WindowInsets$Type;->tappableElement()I

    move-result v6

    invoke-direct {v4, v5, v3, v6}, Landroid/view/InsetsFrameProvider;-><init>(Ljava/lang/Object;II)V

    const/4 v5, 0x1

    aput-object v4, v0, v5

    new-instance v4, Landroid/view/InsetsFrameProvider;

    iget-object v6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetsOwner:Landroid/os/IBinder;

    invoke-static {}, Landroid/view/WindowInsets$Type;->mandatorySystemGestures()I

    move-result v7

    invoke-direct {v4, v6, v3, v7}, Landroid/view/InsetsFrameProvider;-><init>(Ljava/lang/Object;II)V

    const/4 v6, 0x2

    aput-object v4, v0, v6

    new-instance v4, Landroid/view/InsetsFrameProvider;

    iget-object v6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetsOwner:Landroid/os/IBinder;

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemGestures()I

    move-result v7

    invoke-direct {v4, v6, v3, v7}, Landroid/view/InsetsFrameProvider;-><init>(Ljava/lang/Object;II)V

    const/4 v6, 0x3

    aput-object v4, v0, v6

    new-instance v4, Landroid/view/InsetsFrameProvider;

    iget-object v6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetsOwner:Landroid/os/IBinder;

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemGestures()I

    move-result v7

    invoke-direct {v4, v6, v5, v7}, Landroid/view/InsetsFrameProvider;-><init>(Ljava/lang/Object;II)V

    const/4 v5, 0x4

    aput-object v4, v0, v5

    :cond_0
    iget-object v4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v4, :cond_6

    invoke-static {v4, v0}, Lcom/android/systemui/shared/launcher/WindowManagerLayoutParamsCompat;->setProvidedInsets(Landroid/view/WindowManager$LayoutParams;[Landroid/view/InsetsFrameProvider;)V

    array-length v1, v0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_5

    aget-object v5, v0, v4

    invoke-virtual {v5}, Landroid/view/InsetsFrameProvider;->getType()I

    move-result v6

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v7

    if-ne v6, v7, :cond_1

    iget v6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetSize:I

    invoke-static {v3, v3, v3, v6}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/InsetsFrameProvider;->setInsetsSize(Landroid/graphics/Insets;)Landroid/view/InsetsFrameProvider;

    goto :goto_2

    :cond_1
    invoke-virtual {v5}, Landroid/view/InsetsFrameProvider;->getType()I

    move-result v6

    invoke-static {}, Landroid/view/WindowInsets$Type;->mandatorySystemGestures()I

    move-result v7

    if-ne v6, v7, :cond_2

    iget-object v6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-virtual {v6}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getInfo()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v6

    invoke-interface {v6}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    invoke-static {v3, v3, v3, v6}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/InsetsFrameProvider;->setInsetsSize(Landroid/graphics/Insets;)Landroid/view/InsetsFrameProvider;

    goto :goto_2

    :cond_2
    invoke-virtual {v5}, Landroid/view/InsetsFrameProvider;->getType()I

    move-result v6

    invoke-static {}, Landroid/view/WindowInsets$Type;->tappableElement()I

    move-result v7

    if-ne v6, v7, :cond_4

    iget v6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetSize:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getStashHeight()I

    move-result v7

    if-gt v6, v7, :cond_3

    move v6, v3

    goto :goto_1

    :cond_3
    iget v6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetSize:I

    :goto_1
    invoke-static {v3, v3, v3, v6}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/InsetsFrameProvider;->setInsetsSize(Landroid/graphics/Insets;)Landroid/view/InsetsFrameProvider;

    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->onTaskbarWindowHeightOrInsetsChangedForIme()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->updateViewLayout()V

    iget-object v5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$onTaskbarWindowHeightOrInsetsChanged$1;

    invoke-direct {v8, p0, v2}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$onTaskbarWindowHeightOrInsetsChanged$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_6
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_7
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method private final onTaskbarWindowHeightOrInsetsChangedForIme()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_4

    invoke-static {v0}, Lcom/android/systemui/shared/launcher/WindowManagerLayoutParamsCompat;->getProvidedInsets(Landroid/view/WindowManager$LayoutParams;)[Landroid/view/InsetsFrameProvider;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    new-array v1, v1, [Landroid/view/InsetsFrameProvider$InsetsSizeOverride;

    new-instance v2, Landroid/view/InsetsFrameProvider$InsetsSizeOverride;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getTaskbarHeightForIme()I

    move-result v3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, p0

    const/4 p0, 0x0

    invoke-static {p0, p0, p0, v3}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v3

    const/16 v4, 0x7db

    invoke-direct {v2, v4, v3}, Landroid/view/InsetsFrameProvider$InsetsSizeOverride;-><init>(ILandroid/graphics/Insets;)V

    aput-object v2, v1, p0

    array-length v2, v0

    :goto_0
    if-ge p0, v2, :cond_3

    aget-object v3, v0, p0

    invoke-virtual {v3}, Landroid/view/InsetsFrameProvider;->getType()I

    move-result v4

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v5

    if-eq v4, v5, :cond_1

    invoke-virtual {v3}, Landroid/view/InsetsFrameProvider;->getType()I

    move-result v4

    invoke-static {}, Landroid/view/WindowInsets$Type;->tappableElement()I

    move-result v5

    if-ne v4, v5, :cond_2

    :cond_1
    invoke-virtual {v3, v1}, Landroid/view/InsetsFrameProvider;->setInsetsSizeOverrides([Landroid/view/InsetsFrameProvider$InsetsSizeOverride;)Landroid/view/InsetsFrameProvider;

    :cond_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    const-string p0, "layoutParams"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final updateViewLayout()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->context:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    const-class v2, Landroid/view/WindowManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->taskbarWindowView:Landroid/view/ViewGroup;

    const-string v3, "taskbarWindowView"

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v4, "layoutParams"

    if-eqz v2, :cond_4

    iget-boolean v5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->imeShowing:Z

    if-eqz v5, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getTaskbarHeightForIme()I

    move-result v5

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v5, v6

    goto :goto_0

    :cond_0
    iget v5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetSize:I

    :goto_0
    iput v5, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->taskbarWindowView:Landroid/view/ViewGroup;

    if-eqz v2, :cond_3

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v2, v5, v5, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->taskbarWindowView:Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz p0, :cond_1

    invoke-interface {v0, v2, p0}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_1
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    :goto_1
    return-void

    :cond_6
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final extendTaskbarHeight(ZI)V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->context:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const-class v2, Landroid/view/WindowManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->taskbarWindowView:Landroid/view/ViewGroup;

    const-string v3, "taskbarWindowView"

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const-string v4, "layoutParams"

    if-eqz v2, :cond_3

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getTaskbarHeight()I

    move-result p1

    add-int/2addr p1, p2

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->getTaskbarHeight()I

    move-result p1

    :goto_0
    iput p1, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->taskbarWindowView:Landroid/view/ViewGroup;

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz p0, :cond_1

    invoke-interface {v0, p1, p0}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_1
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_1
    return-void

    :cond_5
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getImeShowing()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->imeShowing:Z

    return p0
.end method

.method public final getInsetsChanged()Lkotlinx/coroutines/flow/SharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/SharedFlow<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->insetsChanged:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final init(Landroid/content/Context;Landroid/view/WindowManager$LayoutParams;Landroid/view/ViewGroup;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "layoutParams"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarWindowView"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput-object p3, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->taskbarWindowView:Landroid/view/ViewGroup;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->onTaskbarWindowHeightOrInsetsChanged()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->initialized:Z

    return-void
.end method

.method public final onIMEWindowStatusChanged(JII)V
    .locals 3

    const-wide/32 v0, 0x40000

    and-long/2addr v0, p1

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-virtual {v2, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->canShowIMESwitcher(JII)Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->imeShowing:Z

    iget-wide p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->lastImeFlag:J

    cmp-long p1, p1, v0

    if-eqz p1, :cond_0

    iput-wide v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->lastImeFlag:J

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->onTaskbarWindowHeightOrInsetsChangedForIme()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->updateViewLayout()V

    :cond_0
    return-void
.end method

.method public final onTaskbarSideBackGestureInsetsChanged(II)V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_7

    invoke-static {v0}, Lcom/android/systemui/shared/launcher/WindowManagerLayoutParamsCompat;->getProvidedInsets(Landroid/view/WindowManager$LayoutParams;)[Landroid/view/InsetsFrameProvider;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v2, :cond_3

    aget-object v6, v0, v4

    invoke-virtual {v6}, Landroid/view/InsetsFrameProvider;->getType()I

    move-result v7

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemGestures()I

    move-result v8

    if-ne v7, v8, :cond_1

    goto :goto_1

    :cond_1
    move v5, v3

    :goto_1
    if-eqz v5, :cond_2

    invoke-interface {v1, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_4

    return-void

    :cond_4
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/InsetsFrameProvider;

    if-eqz v0, :cond_5

    invoke-virtual {v0, v3}, Landroid/view/InsetsFrameProvider;->setSource(I)Landroid/view/InsetsFrameProvider;

    move-result-object v0

    invoke-static {p1, v3, v3, v3}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/InsetsFrameProvider;->setInsetsSize(Landroid/graphics/Insets;)Landroid/view/InsetsFrameProvider;

    move-result-object v0

    invoke-static {p1, v3, v3, v3}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/InsetsFrameProvider;->setMinimalInsetsSizeInDisplayCutoutSafe(Landroid/graphics/Insets;)Landroid/view/InsetsFrameProvider;

    :cond_5
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/InsetsFrameProvider;

    if-eqz p1, :cond_6

    invoke-virtual {p1, v3}, Landroid/view/InsetsFrameProvider;->setSource(I)Landroid/view/InsetsFrameProvider;

    move-result-object p1

    invoke-static {v3, v3, p2, v3}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/InsetsFrameProvider;->setInsetsSize(Landroid/graphics/Insets;)Landroid/view/InsetsFrameProvider;

    move-result-object p1

    invoke-static {v3, v3, p2, v3}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/InsetsFrameProvider;->setMinimalInsetsSizeInDisplayCutoutSafe(Landroid/graphics/Insets;)Landroid/view/InsetsFrameProvider;

    :cond_6
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->updateViewLayout()V

    return-void

    :cond_7
    const-string p0, "layoutParams"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final setImeShowing(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->imeShowing:Z

    return-void
.end method

.method public final update()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$update$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController$update$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
