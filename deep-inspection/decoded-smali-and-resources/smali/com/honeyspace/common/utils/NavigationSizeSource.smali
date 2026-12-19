.class public final Lcom/honeyspace/common/utils/NavigationSizeSource;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/NavigationSizeSource$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field private static final ACTION_OVERLAY_CHANGED:Ljava/lang/String; = "android.intent.action.OVERLAY_CHANGED"

.field public static final Companion:Lcom/honeyspace/common/utils/NavigationSizeSource$Companion;

.field private static final NAVBAR_SIZE:Ljava/lang/String; = "navigation_bar_height"

.field private static final NAVIGATION_BAR_SIZE_RES_NAME:Ljava/lang/String; = "navigation_bar_gesture_height"


# instance fields
.field private final _info:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _navibarGestureBaseHeight:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _navibarHeight:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final androidResource$delegate:Lmm/d;

.field private final context:Landroid/content/Context;

.field private final density:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final displayManager$delegate:Lmm/d;

.field private final gestureHint:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final gestureSensitivityScale:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final info:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final navibarGestureBaseHeight:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final navibarHeight:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;

.field private final taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

.field private final windowContext$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/utils/NavigationSizeSource$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/NavigationSizeSource$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->Companion:Lcom/honeyspace/common/utils/NavigationSizeSource$Companion;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/TaskChangerSource;)V
    .locals 15
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object v0, p0

    move-object/from16 v7, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    const-string v4, "scope"

    invoke-static {v7, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "context"

    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "globalSettingsDataSource"

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "taskChangerSource"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v7, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->context:Landroid/content/Context;

    iput-object v3, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    const-string v1, "NavigationSizeSource"

    iput-object v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->tag:Ljava/lang/String;

    new-instance v1, Lcom/honeyspace/common/utils/NavigationSizeSource$androidResource$2;

    invoke-direct {v1, p0}, Lcom/honeyspace/common/utils/NavigationSizeSource$androidResource$2;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->androidResource$delegate:Lmm/d;

    new-instance v1, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v3, Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;->GLOBAL:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    sget-object v4, Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;->INT:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "navigation_bar_gesture_hint"

    invoke-direct {v1, v3, v6, v4, v5}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    new-instance v4, Lcom/honeyspace/common/utils/NavigationSizeSource$special$$inlined$map$1;

    invoke-direct {v4, v1}, Lcom/honeyspace/common/utils/NavigationSizeSource$special$$inlined$map$1;-><init>(Lkotlinx/coroutines/flow/Flow;)V

    sget-object v8, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->WhileSubscribed$default(Lkotlinx/coroutines/flow/SharingStarted$Companion;JJILjava/lang/Object;)Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object v1

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v7, v1, v5}, Lkotlinx/coroutines/flow/FlowKt;->stateIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureHint:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v4, Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;->FLOAT:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    const/high16 v5, 0x3f200000    # 0.625f

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const-string v6, "bottom_gesture_inset_scale"

    invoke-direct {v1, v3, v6, v4, v5}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureSensitivityScale:Lkotlinx/coroutines/flow/StateFlow;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->_info:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->info:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->_navibarGestureBaseHeight:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->navibarGestureBaseHeight:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->_navibarHeight:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->navibarHeight:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Lcom/honeyspace/common/utils/NavigationSizeSource$displayManager$2;

    invoke-direct {v1, p0}, Lcom/honeyspace/common/utils/NavigationSizeSource$displayManager$2;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->displayManager$delegate:Lmm/d;

    new-instance v1, Lcom/honeyspace/common/utils/NavigationSizeSource$windowContext$2;

    invoke-direct {v1, p0}, Lcom/honeyspace/common/utils/NavigationSizeSource$windowContext$2;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->windowContext$delegate:Lmm/d;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource;->density:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v4, Lcom/honeyspace/common/utils/NavigationSizeSource$1;

    const/4 v10, 0x0

    invoke-direct {v4, p0, v10}, Lcom/honeyspace/common/utils/NavigationSizeSource$1;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v4, Lcom/honeyspace/common/utils/NavigationSizeSource$2;

    invoke-direct {v4, p0, v10}, Lcom/honeyspace/common/utils/NavigationSizeSource$2;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;Lkotlin/coroutines/Continuation;)V

    move-object v3, v9

    move v5, v11

    move-object v6, v12

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/NavigationSizeSource$3;

    invoke-direct {v3, p0, v10}, Lcom/honeyspace/common/utils/NavigationSizeSource$3;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object/from16 v0, p1

    move-object v2, v8

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$broadcastReceiver(Lcom/honeyspace/common/utils/NavigationSizeSource;Lum/e;)Landroid/content/BroadcastReceiver;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/NavigationSizeSource;->broadcastReceiver(Lum/e;)Landroid/content/BroadcastReceiver;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$createWindowContext(Lcom/honeyspace/common/utils/NavigationSizeSource;I)Landroid/content/Context;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/NavigationSizeSource;->createWindowContext(I)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getDensity$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->density:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$getGestureSensitivityScale$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/StateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureSensitivityScale:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public static final synthetic access$getScope$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public static final synthetic access$getTaskChangerSource$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lcom/honeyspace/common/utils/TaskChangerSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    return-object p0
.end method

.method public static final synthetic access$getWindowContext(Lcom/honeyspace/common/utils/NavigationSizeSource;)Landroid/content/Context;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$get_info$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->_info:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_navibarGestureBaseHeight$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->_navibarGestureBaseHeight:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_navibarHeight$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->_navibarHeight:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$loadGestureBarHeight(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lmm/k;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->loadGestureBarHeight()Lmm/k;

    move-result-object p0

    return-object p0
.end method

.method private final bottomGestureHeight()I
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getAndroidResource()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "navigation_bar_gesture_height"

    const-string v2, "dimen"

    invoke-direct {p0, v1, v2}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getResId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method private final broadcastReceiver(Lum/e;)Landroid/content/BroadcastReceiver;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")",
            "Landroid/content/BroadcastReceiver;"
        }
    .end annotation

    new-instance p0, Lcom/honeyspace/common/utils/NavigationSizeSource$broadcastReceiver$1;

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/NavigationSizeSource$broadcastReceiver$1;-><init>(Lum/e;)V

    return-object p0
.end method

.method private final createWindowContext(I)Landroid/content/Context;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->context:Landroid/content/Context;

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p0

    const-string p1, "context.createWindowCont\u2026           null\n        )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final gestureInsetScale(Z)F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_SEARCLE()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureSensitivityScale()F

    move-result v0

    :goto_0
    return v0
.end method

.method private final gestureSensitivityScale()F
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureSensitivityScale:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    goto :goto_0

    :cond_0
    const/high16 p0, 0x3f200000    # 0.625f

    :goto_0
    return p0
.end method

.method private final getAndroidResource()Landroid/content/res/Resources;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->androidResource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-androidResource>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/res/Resources;

    return-object p0
.end method

.method private final getDisplayManager()Landroid/hardware/display/DisplayManager;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->displayManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-displayManager>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/hardware/display/DisplayManager;

    return-object p0
.end method

.method private final getResId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "android"

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private final getWindowContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->windowContext$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method

.method private final loadGestureBarHeight()Lmm/k;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/k;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->bottomGestureHeight()I

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->softNaviHeight()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/TaskChangerSource;->getTaskChangerGestureSize()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    new-instance v2, Lmm/k;

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/TaskChangerSource;->getTaskChangerGestureSize()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v2, p0, v0, v1}, Lmm/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureHintEnabled()Z

    move-result v2

    invoke-direct {p0, v2}, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureInsetScale(Z)F

    move-result v2

    new-instance v3, Lmm/k;

    int-to-float v4, v0

    mul-float/2addr v2, v4

    float-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v3, v2, v0, v1}, Lmm/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loadGestureBarHeight "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3
.end method

.method private final softNaviHeight()I
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getAndroidResource()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "navigation_bar_height"

    const-string v2, "dimen"

    invoke-direct {p0, v1, v2}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getResId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final gestureHintEnabled()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureHint:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final getGestureHint()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureHint:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getInfo()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->info:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getNavibarGestureBaseHeight()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->navibarGestureBaseHeight:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getNavibarHeight()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->navibarHeight:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final updateNaviSize()V
    .locals 7

    const-string v0, "naviSize update: manual"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
