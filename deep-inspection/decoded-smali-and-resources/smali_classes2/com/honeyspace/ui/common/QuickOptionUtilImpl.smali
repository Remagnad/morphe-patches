.class public final Lcom/honeyspace/ui/common/QuickOptionUtilImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation


# instance fields
.field private final backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

.field private final commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field private container:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

.field private final context:Landroid/content/Context;

.field private currentView:Landroid/view/View;

.field private final disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

.field private final downTouchPos:Landroid/graphics/PointF;

.field private final downTouchRawPos:Landroid/graphics/PointF;

.field private dragItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

.field private dragListener:Lcom/honeyspace/sdk/quickoption/DragListener;

.field private dragPosition:I

.field private dragView:Landroid/view/View;

.field private fromFolder:Z

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private final honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private newDownTouchPos:Landroid/graphics/PointF;

.field private final notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

.field private panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

.field private pot:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field private final saLogging:Lcom/honeyspace/common/log/SALogging;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private screen:Landroid/view/ViewGroup;

.field private final shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field private starDragJob:Lkotlinx/coroutines/Job;

.field private final startDragThreshold:I

.field private final tag:Ljava/lang/String;

.field private touchPressed:Z

.field private final userManager$delegate:Lmm/d;

.field private final windowBounds$delegate:Lmm/d;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/quickoption/DeepShortcut;Lcom/honeyspace/ui/common/quickoption/NotificationManager;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/common/log/SALogging;)V
    .locals 1
    .param p10    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "disableCandidateAppCache"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundUtils"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deepShortcut"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "notificationManager"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    invoke-static {p12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iput-object p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p4, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p5, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    iput-object p6, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object p8, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    iput-object p9, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p10, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->context:Landroid/content/Context;

    iput-object p11, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object p12, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->saLogging:Lcom/honeyspace/common/log/SALogging;

    const-string p1, "QuickOptionUtil"

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->tag:Ljava/lang/String;

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchPos:Landroid/graphics/PointF;

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchRawPos:Landroid/graphics/PointF;

    new-instance p1, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$dragListener$1;

    invoke-direct {p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$dragListener$1;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragListener:Lcom/honeyspace/sdk/quickoption/DragListener;

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->newDownTouchPos:Landroid/graphics/PointF;

    invoke-virtual {p10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$dimen;->app_widget_start_drag_threshold:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->startDragThreshold:I

    new-instance p1, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$userManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$userManager$2;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->userManager$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$windowBounds$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$windowBounds$2;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->windowBounds$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$1;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V

    invoke-interface {p7, p1}, Lcom/honeyspace/sdk/quickoption/DeepShortcut;->onStartDrag(Lum/a;)V

    new-instance p1, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$2;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V

    invoke-interface {p7, p1}, Lcom/honeyspace/sdk/quickoption/DeepShortcut;->onStartClick(Lum/a;)V

    new-instance p1, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$3;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$3;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V

    invoke-virtual {p8, p1}, Lcom/honeyspace/ui/common/quickoption/NotificationManager;->onExecuteNotification(Lum/a;)V

    return-void
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete$lambda$1(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$animateClose(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->animateClose(Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$closeComplete(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete()V

    return-void
.end method

.method public static final synthetic access$getCommonSettingsDataSource$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getDownTouchRawPos$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchRawPos:Landroid/graphics/PointF;

    return-object p0
.end method

.method public static final synthetic access$getDragItem$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    return-object p0
.end method

.method public static final synthetic access$getDragListener$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/quickoption/DragListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragListener:Lcom/honeyspace/sdk/quickoption/DragListener;

    return-object p0
.end method

.method public static final synthetic access$getDragView$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragView:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getFromFolder$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->fromFolder:Z

    return p0
.end method

.method public static final synthetic access$getGlobalSettingsDataSource$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-object p0
.end method

.method public static final synthetic access$getHoneyScreenManager$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/HoneyScreenManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-object p0
.end method

.method public static final synthetic access$getHoneySharedData$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public static final synthetic access$getSaLogging$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->saLogging:Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method public static final synthetic access$getScreen$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->screen:Landroid/view/ViewGroup;

    return-object p0
.end method

.method public static final synthetic access$setStarDragJob$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Lkotlinx/coroutines/Job;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->starDragJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$startDrag(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Landroid/graphics/PointF;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->startDrag(Landroid/graphics/PointF;)V

    return-void
.end method

.method private final animateClose(Landroid/view/View;)V
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->createCloseAnimation(Landroid/view/View;)Landroid/animation/AnimatorSet;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$animateClose$1;

    invoke-direct {v1, p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$animateClose$1;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public static synthetic b(Ljava/lang/Object;Lum/c;)V
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete$lambda$2(Lum/c;Ljava/lang/Object;)V

    return-void
.end method

.method private final clearStarDragJob()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->starDragJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->starDragJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final closeComplete()V
    .locals 12

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->screen:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    new-instance v2, Lz4/a;

    const/4 v3, 0x5

    invoke-direct {v2, v3, v0}, Lz4/a;-><init>(ILjava/lang/Object;)V

    const/16 v0, 0x10

    const/4 v3, 0x0

    invoke-static {v2, v0, v3}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/function/Supplier;IZ)Ljava/util/stream/Stream;

    move-result-object v0

    const-string v2, "stream({ Spliterators.sp\u2026literator.ORDERED, false)"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$2;->INSTANCE:Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$2;

    new-instance v3, Lu4/o0;

    const/16 v4, 0x19

    invoke-direct {v3, v4, v2}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$3;

    invoke-direct {v2, p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$3;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V

    new-instance v3, Lu4/p0;

    const/4 v4, 0x3

    invoke-direct {v3, v4, v2}, Lu4/p0;-><init>(ILum/c;)V

    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->pot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$4;

    invoke-direct {v5, p0, v1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$4;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->pot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->saLogging:Lcom/honeyspace/common/log/SALogging;

    iget-object v3, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->context:Landroid/content/Context;

    sget-object v4, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;

    invoke-virtual {v4, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->getScreenIdForQuickOptions(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "1050"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_1
    iput-object v1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->pot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object v1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->container:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    sget-object v2, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$6;->INSTANCE:Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$6;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/quickoption/NotificationManager;->onUpdateQuickOptionPopup(Lum/c;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    sget-object v2, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$7;->INSTANCE:Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$7;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/quickoption/NotificationManager;->onExecuteNotification(Lum/a;)V

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->setState(I)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragView:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    if-eqz v2, :cond_2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$8;

    invoke-direct {v5, p0, v1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$8;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    iget-object v2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->updateInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->completeFolderTitleEdit()V

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->destroy()V

    :cond_5
    iput-object v1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->currentView:Landroid/view/View;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_6
    const-string v0, "quick option HIDE_STATE"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private static final closeComplete$lambda$1(Lum/c;Ljava/lang/Object;)Z
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final closeComplete$lambda$2(Lum/c;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final getClassName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;
    .locals 3

    sget-object p0, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->getComponentName$default(Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;ZILjava/lang/Object;)Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PopupAnchorInfoUtils.get\u2026onentName(this).className"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getDeepShortcutList(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;",
            ")",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;"
        }
    .end annotation

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isWidgetItem()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isStackedWidgetItem()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getUserHandle(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/UserManager;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getPackageName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getUserHandle(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Landroid/os/UserHandle;

    move-result-object v2

    const/16 v3, 0x9

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getClassName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, v2, v3, p0}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutList(Ljava/lang/String;Landroid/os/UserHandle;ILjava/lang/String;)Ljava/util/List;

    move-result-object p0

    goto :goto_1

    :cond_1
    :goto_0
    sget-object p0, Lnm/o;->e:Lnm/o;

    :goto_1
    return-object p0
.end method

.method private final getNotification(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;",
            ")",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->isNotificationPreviewEnabled()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->isNotificationBadgingEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isDeepShortcutItem()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-ne v2, v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getPackageName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/quickoption/NotificationManager;->getActiveNotification(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/service/notification/StatusBarNotification;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/app/Notification;->getShortcutId()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getShortcutId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->isNotificationPreviewEnabled()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->isNotificationBadgingEnabled()Z

    move-result v0

    if-eqz v0, :cond_4

    move v1, v2

    :cond_4
    if-ne v2, v1, :cond_5

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getPackageName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/quickoption/NotificationManager;->getActiveNotification(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    goto :goto_3

    :cond_5
    sget-object v0, Lnm/o;->e:Lnm/o;

    :cond_6
    :goto_3
    return-object v0
.end method

.method private final getPackageName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;
    .locals 3

    sget-object p0, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->getComponentName$default(Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;ZILjava/lang/Object;)Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PopupAnchorInfoUtils.get\u2026entName(this).packageName"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getStartDragJob()Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final getUserHandle(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Landroid/os/UserHandle;
    .locals 3

    sget-object p0, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->getUserHandle$default(Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;ZILjava/lang/Object;)Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method

.method private final getUserManager()Landroid/os/UserManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->userManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    return-object p0
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->windowBounds$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method private final isNotificationBadgingEnabled()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBADGE_ENABLE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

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

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private final isNotificationPreviewEnabled()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNOTIFICATION_PREVIEW()Lcom/honeyspace/sdk/source/entity/SettingsKey;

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

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private final removeDragListener()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$removeDragListener$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$removeDragListener$1;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragListener:Lcom/honeyspace/sdk/quickoption/DragListener;

    return-void
.end method

.method private final setTouchPoint(Landroid/graphics/PointF;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->newDownTouchPos:Landroid/graphics/PointF;

    return-void
.end method

.method private final showForIconOnHoneyPot(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Z)V
    .locals 17

    move-object/from16 v13, p0

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete()V

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->screen:Landroid/view/ViewGroup;

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/common/plugin/PluginContextWrapper;

    if-eqz v0, :cond_0

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    :goto_0
    sget v1, Lcom/honeyspace/ui/common/R$layout;->popup_container:I

    iget-object v2, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->screen:Landroid/view/ViewGroup;

    const/4 v3, 0x0

    const-string v4, "screen"

    if-eqz v2, :cond_4

    const/4 v12, 0x0

    invoke-virtual {v0, v1, v2, v12}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.QuickOptionPopup"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    iput-object v0, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->container:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    move-object/from16 v9, p3

    invoke-virtual {v0, v9}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->inject(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    iget-object v0, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->container:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    if-eqz v0, :cond_2

    iget-object v2, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->screen:Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    new-instance v1, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$showForIconOnHoneyPot$1;

    move-object v5, v1

    invoke-direct {v1, v13}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$showForIconOnHoneyPot$1;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V

    iget-object v6, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iget-object v7, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v8, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getDeepShortcutList(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/util/List;

    move-result-object v10

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getNotification(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/util/List;

    move-result-object v11

    iget-object v14, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    iget-object v15, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v1, v13, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    move-object/from16 v16, v1

    move-object/from16 v1, p1

    move-object v3, v2

    move-object/from16 v2, p2

    move-object/from16 v4, p3

    move-object/from16 v9, p4

    move/from16 v12, p5

    move-object/from16 v13, p0

    invoke-virtual/range {v0 .. v16}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->populateAndShow(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/quickoption/NotificationManager;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;)V

    goto :goto_1

    :cond_1
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_2
    :goto_1
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->container:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    :cond_3
    move-object/from16 v1, p2

    iput-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->currentView:Landroid/view/View;

    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->setState(I)V

    const-string v1, "quick option PRE_DRAG"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_4
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public static synthetic showForIconOnHoneyPot$default(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;ZILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_0

    const/4 p4, 0x0

    :cond_0
    move-object v4, p4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->showForIconOnHoneyPot(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Z)V

    return-void
.end method

.method private final showForIconOnTopmost(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;)V
    .locals 12

    move-object v0, p0

    const-string v1, "showForIconOnTopmost"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete()V

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->screen:Landroid/view/ViewGroup;

    new-instance v1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    iget-object v2, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->context:Landroid/content/Context;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v3

    if-eqz v3, :cond_4

    const/16 v4, 0x7d8

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v3

    const-string v2, "context.createWindowCont\u2026       null\n            )"

    invoke-static {v3, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v6, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iget-object v7, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v8, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v9, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    iget-object v10, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->screen:Landroid/view/ViewGroup;

    if-eqz v10, :cond_3

    iget-object v11, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    move-object v2, v1

    move-object v5, v6

    move-object/from16 v6, p5

    invoke-direct/range {v2 .. v11}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/quickoption/NotificationManager;)V

    iput-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    new-instance v2, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$showForIconOnTopmost$1;

    invoke-direct {v2, p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$showForIconOnTopmost$1;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/common/ui/window/PanelWindow;->setOutsideTouchHandler(Lum/a;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v9, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getDeepShortcutList(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/util/List;

    move-result-object v7

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getNotification(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/util/List;

    move-result-object v8

    move-object v2, v9

    move-object/from16 v3, p4

    move-object v4, p3

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;-><init>(Ljava/lang/String;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v1, v9}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->setInfo(Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;)V

    :goto_0
    iget-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/PanelWindow;->create()V

    :cond_1
    iget-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/PanelWindow;->attach()V

    :cond_2
    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->setState(I)V

    move-object v1, p2

    iput-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->currentView:Landroid/view/View;

    return-void

    :cond_3
    const-string v0, "screen"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Required value was null."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic showForIconOnTopmost$default(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;ILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_0

    const/4 p4, 0x0

    :cond_0
    move-object v4, p4

    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    sget-object p5, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->CENTER_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    :cond_1
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->showForIconOnTopmost(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;)V

    return-void
.end method

.method private final startDrag(Landroid/graphics/PointF;)V
    .locals 9

    const-string v0, "PanelWindow - close due to startDrag"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v1, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/EditLockPopup;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->removeDragListener()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete()V

    return-void

    :cond_0
    iget-object v5, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    if-eqz v5, :cond_6

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragView:Landroid/view/View;

    if-eqz v0, :cond_6

    iget-object v2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const/4 v8, 0x0

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->container:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-interface {v2}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppListItem()Z

    move-result v2

    goto :goto_0

    :cond_1
    move v2, v8

    :goto_0
    if-nez v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    move v2, v8

    :goto_1
    if-eqz v2, :cond_5

    iget-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->screen:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    const-string v2, "screen"

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v3, "screen.context"

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->screen:Landroid/view/ViewGroup;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    const-string v0, "screen.rootView"

    invoke-static {v3, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createAndShow$default(Lcom/honeyspace/ui/common/util/EditLockPopup;Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;ILjava/lang/Object;)V

    sget-object p1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {p1, v8}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->setDragging(Z)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete()V

    return-void

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5
    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    iget-object v2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragListener:Lcom/honeyspace/sdk/quickoption/DragListener;

    iget v3, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragPosition:I

    invoke-interface {v2, v5, v0, v3, p1}, Lcom/honeyspace/sdk/quickoption/DragListener;->startDrag(Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ILandroid/graphics/PointF;)Z

    move-result p1

    invoke-virtual {v1, p1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->setDragging(Z)V

    :cond_6
    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->removeDragListener()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    const-string v0, "PanelWindow - close()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->clearStarDragJob()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete()V

    return-void
.end method

.method public closeDockedTaskBarQuickOption()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->destroy()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getTouchPoint()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->newDownTouchPos:Landroid/graphics/PointF;

    return-object p0
.end method

.method public handleKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    const/16 v2, 0x42

    if-ne v1, v2, :cond_5

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_5

    sget-object p1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    const-string p1, "quick option HIDE_STATE"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v0

    :cond_1
    iget-object v2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchPos:Landroid/graphics/PointF;

    const/4 v3, 0x0

    iput v3, v2, Landroid/graphics/PointF;->x:F

    iput v3, v2, Landroid/graphics/PointF;->y:F

    iget-object v2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchRawPos:Landroid/graphics/PointF;

    iput v3, v2, Landroid/graphics/PointF;->x:F

    iput v3, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "quick option SHOW_STATE"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->setState(I)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->clearStarDragJob()V

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragView:Landroid/view/View;

    instance-of p1, p0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz p1, :cond_4

    if-eqz p1, :cond_3

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->isRunningBounceAnimation()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->startBounceAnimation(Z)V

    goto :goto_1

    :cond_4
    instance-of p1, p0, Lcom/honeyspace/ui/common/Scrollable;

    if-eqz p1, :cond_5

    const-string p1, "null cannot be cast to non-null type com.honeyspace.ui.common.Scrollable"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/Scrollable;

    invoke-interface {p0}, Lcom/honeyspace/ui/common/Scrollable;->showIndicator()V

    :cond_5
    :goto_1
    return v0
.end method

.method public handleTouchEvent(Landroid/view/MotionEvent;Z)Z
    .locals 11

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    sget-object v4, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_a

    const/4 v8, -0x1

    if-eq v6, v7, :cond_4

    const/4 p2, 0x2

    if-eq v6, p2, :cond_2

    const/4 p1, 0x3

    if-eq v6, p1, :cond_1

    goto/16 :goto_4

    :cond_1
    iput-boolean v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->touchPressed:Z

    goto/16 :goto_4

    :cond_2
    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result p2

    if-ne p2, v8, :cond_3

    return v0

    :cond_3
    iget-object p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchPos:Landroid/graphics/PointF;

    iget p2, p2, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    sub-float/2addr p2, v2

    float-to-double v2, p2

    iget-object p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchPos:Landroid/graphics/PointF;

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr p2, p1

    float-to-double p1, p2

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    double-to-int p1, p1

    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result p2

    if-nez p2, :cond_10

    iget p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->startDragThreshold:I

    if-le p1, p2, :cond_10

    iget-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchRawPos:Landroid/graphics/PointF;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->startDrag(Landroid/graphics/PointF;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->clearStarDragJob()V

    goto/16 :goto_4

    :cond_4
    iput-boolean v0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->touchPressed:Z

    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result p1

    if-ne p1, v8, :cond_5

    return v0

    :cond_5
    iget-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchPos:Landroid/graphics/PointF;

    const/4 v1, 0x0

    iput v1, p1, Landroid/graphics/PointF;->x:F

    iput v1, p1, Landroid/graphics/PointF;->y:F

    iget-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchRawPos:Landroid/graphics/PointF;

    iput v1, p1, Landroid/graphics/PointF;->x:F

    iput v1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "quick option SHOW_STATE"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->setState(I)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->clearStarDragJob()V

    :cond_6
    iget-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragView:Landroid/view/View;

    instance-of v1, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v1, :cond_7

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->isRunningBounceAnimation()Z

    move-result p1

    if-nez p1, :cond_8

    if-eqz p2, :cond_8

    iget-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragView:Landroid/view/View;

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1, v7}, Lcom/honeyspace/ui/common/iconview/IconView;->startBounceAnimation(Z)V

    goto :goto_0

    :cond_7
    instance-of p2, p1, Lcom/honeyspace/ui/common/Scrollable;

    if-eqz p2, :cond_8

    const-string p2, "null cannot be cast to non-null type com.honeyspace.ui.common.Scrollable"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/ui/common/Scrollable;

    invoke-interface {p1}, Lcom/honeyspace/ui/common/Scrollable;->showIndicator()V

    :cond_8
    :goto_0
    if-nez v5, :cond_10

    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result p1

    if-ne p1, v7, :cond_10

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->container:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    if-eqz p0, :cond_9

    float-to-int p1, v2

    float-to-int p2, v3

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->containsTouch(II)Z

    move-result p0

    if-ne p0, v7, :cond_9

    move p0, v7

    goto :goto_1

    :cond_9
    move p0, v0

    :goto_1
    if-nez p0, :cond_10

    return v7

    :cond_a
    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeInGesture()Landroid/graphics/Point;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Point;->y:I

    iget-object v8, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->container:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    if-eqz v8, :cond_b

    float-to-int v9, v2

    float-to-int v10, v3

    invoke-virtual {v8, v9, v10}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->containsTouch(II)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    goto :goto_2

    :cond_b
    const/4 v8, 0x0

    :goto_2
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "QuickOption Touch_Event state = "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", eventY = "

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, ", eventX ="

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, " window Bounds = "

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " containerTouch = "

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result p2

    if-eq p2, v7, :cond_c

    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->getState()I

    move-result p2

    if-nez p2, :cond_f

    :cond_c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeInGesture()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    cmpg-float p2, p2, v1

    if-gez p2, :cond_f

    iget-object p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->container:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    if-eqz p2, :cond_d

    float-to-int v1, v2

    float-to-int v4, v3

    invoke-virtual {p2, v1, v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->containsTouch(II)Z

    move-result p2

    if-ne p2, v7, :cond_d

    move p2, v7

    goto :goto_3

    :cond_d
    move p2, v0

    :goto_3
    if-eqz p2, :cond_e

    iget-object p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    if-eqz p2, :cond_f

    :cond_e
    const-string p1, "PanelWindow - close due to ACTION_DOWN"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->removeDragListener()V

    return v7

    :cond_f
    iget-object p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchPos:Landroid/graphics/PointF;

    iput v2, p2, Landroid/graphics/PointF;->x:F

    iput v3, p2, Landroid/graphics/PointF;->y:F

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->setTouchPoint(Landroid/graphics/PointF;)V

    iput-boolean v7, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->touchPressed:Z

    iget-object p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchRawPos:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p2, Landroid/graphics/PointF;->x:F

    iget-object p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->downTouchRawPos:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->resetDrag()V

    :cond_10
    :goto_4
    return v0
.end method

.method public isQuickOptionWindowOpen()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->panel:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public resetDrag()V
    .locals 1

    const-string v0, "resetDrag"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->setDragging(Z)V

    return-void
.end method

.method public setDragListener(Lcom/honeyspace/sdk/quickoption/DragListener;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;I)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconItem"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragListener:Lcom/honeyspace/sdk/quickoption/DragListener;

    iput-object p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iput-object p3, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragView:Landroid/view/View;

    iput p4, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->dragPosition:I

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->touchPressed:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->getStartDragJob()Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->starDragJob:Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public showForIcon(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZ)V
    .locals 10

    move-object v8, p0

    move-object v9, p3

    const-string v0, "itemInfo"

    move-object v1, p1

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemView"

    move-object v2, p2

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPot"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppOverlayWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v3, v9

    check-cast v3, Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v5, 0x0

    const/16 v6, 0x10

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p4

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->showForIconOnTopmost$default(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    move-object v3, v9

    check-cast v3, Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->showForIconOnHoneyPot(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Z)V

    :goto_0
    move-object v0, v9

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object v0, v8, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->pot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$showForIcon$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$showForIcon$1;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    move/from16 v0, p6

    iput-boolean v0, v8, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->fromFolder:Z

    return-void
.end method
