.class public Lcom/honeyspace/ui/common/FastRecyclerView;
.super Landroid/view/ViewGroup;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/FastRecyclerView$Companion;,
        Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;,
        Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewDataObserver;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/FastRecyclerView$Companion;

.field private static final DEBUG_LOG_MAX_SIZE:I = 0x1388

.field public static final DEFAULT_VISIBLE_CELL_LAYOUT_COUNT:I = 0x1

.field private static final DIRECTION_LEFT:I = 0x1

.field private static final DIRECTION_RIGHT:I = 0x2

.field public static final INVALID_PAGE:I = -0x1

.field private static final INVALID_POINTER:I = -0x1

.field public static final MULTI_VISIBLE_CELL_LAYOUT_COUNT:I = 0x2

.field private static final PAGE_SCROLL_MAX_DURATION_MS:I = 0x384

.field public static final RESET_OVERSCROLL_DELAY_MS:J = 0x32L

.field private static final SCROLL_DEBUG:Z = false

.field private static final SCROLL_DELTA_MINUS:I = -0x1

.field private static final SCROLL_DELTA_PLUS:I = 0x1

.field private static final SIGNIFICANT_MOVE_THRESHOLD:F = 0.4f

.field private static final SNAP_DURATION_NUMBER_FROM_GOOGLE:I = 0x5

.field public static final SYNC_ON_GUIDE_COUNT:I = 0x3

.field private static final TOUCH_LOG_CANCEL:C = 'C'

.field private static final TOUCH_LOG_DOWN:C = 'D'

.field private static final TOUCH_LOG_MOVE:C = 'M'

.field private static final TOUCH_LOG_SCROLL:C = 'S'

.field private static final TOUCH_LOG_UP:C = 'U'

.field private static final TRANSLATION_X:Ljava/lang/String; = "translationX"


# instance fields
.field private final accessibilityUtils$delegate:Lmm/d;

.field private adapter:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter<",
            "Landroidx/recyclerview/widget/t2;",
            ">;"
        }
    .end annotation
.end field

.field private final allowExtraTranslationX:Z

.field private final allowOverScroll:Z

.field private final availableHeightForSyncOnGuide:I

.field private final availableWidthForSyncOnGuide:I

.field private final componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation
.end field

.field private final coverSyncHelper$delegate:Lmm/d;

.field private currentPage:I

.field private final dataObserver:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewDataObserver;

.field private duringTranslationPageAnim:Z

.field private final dvfsManager$delegate:Lmm/d;

.field private firstLayout:Z

.field private flingThresholdVelocity:I

.field private frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

.field private final frViewTag:Ljava/lang/String;

.field private hintPageExtraWidth:[I

.field private final homeAppContext:Landroid/content/Context;

.field private final honeySpaceComponentEntryPoint:Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

.field private insets:Landroid/graphics/Rect;

.field private isDragging:Z

.field private isMultiSelectMode:Z

.field private isPageScrolling:Z

.field private final isRtl:Z

.field private isScrolledInDragState:Z

.field private isShowingHintPages:Z

.field private isTracingNow:Z

.field private final isValidCellLayoutRank:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final isValidToDrawChild:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private lastMotionRemainder:F

.field private layoutStyle:Lcom/honeyspace/ui/common/model/LayoutStyle;

.field private maxScroll:I

.field private final maximumVelocity$delegate:Lmm/d;

.field private minFlingVelocity:I

.field private minScroll:I

.field private minSnapVelocity:I

.field private moveVelocityTracker:Landroid/view/VelocityTracker;

.field private needToUpdateScrollerX:Z

.field private nextPage:I

.field private onCurrentPageCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private onTransitionEndCallbackCancellable:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lum/a;",
            ">;"
        }
    .end annotation
.end field

.field private final orientationHandler$delegate:Lmm/d;

.field private overScrollEndJob:Lkotlinx/coroutines/Job;

.field private pageScrolls:[I

.field private pageSpacing:I

.field private final pageSpacingForSyncOnGuide:I

.field private final pagingTouchSlop$delegate:Lmm/d;

.field private final primaryTouchRecorder$delegate:Lmm/d;

.field private pullingPagesAnim:Landroid/animation/ObjectAnimator;

.field private final saLogging$delegate:Lmm/d;

.field private final screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private final scrollPosDebug:Ljava/lang/StringBuffer;

.field private final scroller$delegate:Lmm/d;

.field private supportLoopPage:Z

.field private suppressLayout:Z

.field private syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

.field private final syncOnGuideCountKey:Ljava/lang/String;

.field private totalMotion:F

.field private touchPointerId:I

.field private final touchPosDebug:Ljava/lang/StringBuffer;

.field private final touchSlop$delegate:Lmm/d;

.field private final touchSlopScale:F

.field private translateAllPages:F

.field private translatePagesOffset:F

.field private unboundedScroll:I

.field private visibleCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/FastRecyclerView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/FastRecyclerView;->Companion:Lcom/honeyspace/ui/common/FastRecyclerView$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 66
    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 67
    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 9

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p2, "FastRecyclerView"

    .line 2
    iput-object p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewTag:Ljava/lang/String;

    const/4 p2, -0x1

    .line 3
    iput p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPointerId:I

    .line 4
    new-instance p3, Lcom/honeyspace/ui/common/FastRecyclerView$touchSlop$2;

    invoke-direct {p3, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$touchSlop$2;-><init>(Landroid/content/Context;)V

    invoke-static {p3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchSlop$delegate:Lmm/d;

    .line 5
    new-instance p3, Lcom/honeyspace/ui/common/FastRecyclerView$pagingTouchSlop$2;

    invoke-direct {p3, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$pagingTouchSlop$2;-><init>(Landroid/content/Context;)V

    invoke-static {p3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pagingTouchSlop$delegate:Lmm/d;

    .line 6
    new-instance p3, Lcom/honeyspace/ui/common/FastRecyclerView$maximumVelocity$2;

    invoke-direct {p3, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$maximumVelocity$2;-><init>(Landroid/content/Context;)V

    invoke-static {p3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->maximumVelocity$delegate:Lmm/d;

    const/high16 p3, 0x3f800000    # 1.0f

    .line 7
    iput p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchSlopScale:F

    .line 8
    sget-object p3, Lcom/honeyspace/ui/common/FastRecyclerView$primaryTouchRecorder$2;->INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerView$primaryTouchRecorder$2;

    invoke-static {p3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->primaryTouchRecorder$delegate:Lmm/d;

    .line 9
    iput p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    const/4 p2, 0x1

    .line 10
    iput-boolean p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->firstLayout:Z

    .line 11
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p3

    const/4 v0, 0x0

    if-ne p3, p2, :cond_0

    move p3, p2

    goto :goto_0

    :cond_0
    move p3, v0

    :goto_0
    iput-boolean p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    .line 12
    new-instance p3, Lcom/honeyspace/ui/common/FastRecyclerView$orientationHandler$2;

    invoke-direct {p3, p0}, Lcom/honeyspace/ui/common/FastRecyclerView$orientationHandler$2;-><init>(Lcom/honeyspace/ui/common/FastRecyclerView;)V

    invoke-static {p3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->orientationHandler$delegate:Lmm/d;

    .line 13
    new-instance p3, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewDataObserver;

    invoke-direct {p3, p0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewDataObserver;-><init>(Lcom/honeyspace/ui/common/FastRecyclerView;)V

    iput-object p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->dataObserver:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewDataObserver;

    .line 14
    new-instance p3, Lcom/honeyspace/ui/common/FastRecyclerView$scroller$2;

    invoke-direct {p3, p1, p0}, Lcom/honeyspace/ui/common/FastRecyclerView$scroller$2;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/FastRecyclerView;)V

    invoke-static {p3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->scroller$delegate:Lmm/d;

    .line 15
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->insets:Landroid/graphics/Rect;

    .line 16
    iput p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    const/4 p3, 0x2

    new-array v1, p3, [I

    .line 17
    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    .line 18
    sget-object v1, Lcom/honeyspace/ui/common/FastRecyclerView$isValidToDrawChild$1;->INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerView$isValidToDrawChild$1;

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isValidToDrawChild:Lum/c;

    .line 19
    sget-object v1, Lcom/honeyspace/ui/common/FastRecyclerView$isValidCellLayoutRank$1;->INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerView$isValidCellLayoutRank$1;

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isValidCellLayoutRank:Lum/c;

    .line 20
    instance-of v1, p1, Lcom/honeyspace/common/plugin/PluginContextWrapper;

    if-eqz v1, :cond_1

    move-object v1, p1

    check-cast v1, Lcom/honeyspace/common/plugin/PluginContextWrapper;

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/common/plugin/PluginContextWrapper;->getHomeAppContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_3

    .line 21
    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 22
    :cond_3
    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->homeAppContext:Landroid/content/Context;

    .line 23
    const-class v2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    .line 24
    invoke-static {v1, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    .line 25
    invoke-interface {v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    .line 26
    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    goto :goto_2

    :cond_4
    move v2, v0

    .line 27
    :goto_2
    invoke-interface {v1, v2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object v1

    const-class v2, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    .line 28
    invoke-static {v1, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "get(\n        componentMa\u2026ryPoint::class.java\n    )"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->honeySpaceComponentEntryPoint:Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    .line 29
    new-instance v2, Lcom/honeyspace/ui/common/FastRecyclerView$dvfsManager$2;

    invoke-direct {v2, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$dvfsManager$2;-><init>(Landroid/content/Context;)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->dvfsManager$delegate:Lmm/d;

    .line 30
    new-instance v2, Lcom/honeyspace/ui/common/model/LayoutStyle;

    invoke-direct {v2, p1}, Lcom/honeyspace/ui/common/model/LayoutStyle;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->layoutStyle:Lcom/honeyspace/ui/common/model/LayoutStyle;

    .line 31
    new-instance v2, Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    .line 32
    invoke-interface {v1}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v4

    .line 33
    invoke-interface {v1}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v5

    .line 34
    invoke-interface {v1}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v6

    .line 35
    invoke-interface {v1}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v7

    .line 36
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    move-object v3, v2

    .line 37
    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneyScreenManager;Lkotlinx/coroutines/CoroutineScope;)V

    .line 38
    iput-object v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    .line 39
    iput-boolean p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->allowOverScroll:Z

    .line 40
    new-instance v1, Lcom/honeyspace/ui/common/FastRecyclerView$coverSyncHelper$2;

    invoke-direct {v1, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$coverSyncHelper$2;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->coverSyncHelper$delegate:Lmm/d;

    .line 41
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->onTransitionEndCallbackCancellable:Ljava/util/ArrayList;

    .line 42
    sget-object v1, Lcom/honeyspace/ui/common/ScreenManagerUtil;->INSTANCE:Lcom/honeyspace/ui/common/ScreenManagerUtil;

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/ScreenManagerUtil;->getScreenManager(Landroid/content/Context;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    .line 43
    iput-boolean p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->allowExtraTranslationX:Z

    .line 44
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPosDebug:Ljava/lang/StringBuffer;

    .line 45
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollPosDebug:Ljava/lang/StringBuffer;

    const-string v1, ""

    .line 46
    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuideCountKey:Ljava/lang/String;

    .line 47
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->availableWidthForSyncOnGuide:I

    .line 48
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->availableHeightForSyncOnGuide:I

    .line 49
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageSpacing()I

    move-result v1

    iput v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageSpacingForSyncOnGuide:I

    .line 50
    new-instance v1, Lcom/honeyspace/ui/common/FastRecyclerView$saLogging$2;

    invoke-direct {v1, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$saLogging$2;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->saLogging$delegate:Lmm/d;

    .line 51
    new-instance v1, Lcom/honeyspace/ui/common/FastRecyclerView$accessibilityUtils$2;

    invoke-direct {v1, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$accessibilityUtils$2;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->accessibilityUtils$delegate:Lmm/d;

    .line 52
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->min_fling_velocity:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minFlingVelocity:I

    .line 53
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->min_page_snap_velocity:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minSnapVelocity:I

    .line 54
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    .line 55
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$integer;->config_pageSnapAnimationDuration:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 56
    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->setPageSnapAnimationDuration(I)V

    .line 57
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->fling_threshold_velocity:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->flingThresholdVelocity:I

    .line 58
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->pulling_pages_offset:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    .line 59
    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->translatePagesOffset:F

    .line 60
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 61
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 62
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportCoverSyncPage()Z

    move-result p1

    if-eqz p1, :cond_5

    move p2, p3

    .line 63
    :cond_5
    iput p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    .line 64
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportCoverSyncPage()Z

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "coverMainSync:  "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->applyInsets()V

    return-void
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)V
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->observePageMoved$lambda$5(Lum/c;Ljava/lang/Object;)V

    return-void
.end method

.method private final abortScrollerAnimation(Z)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "abortScrollerAnimation() resetNextPage: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/OverScroller;->abortAnimation()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCellLayoutAlpha(Z)V

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    :cond_0
    return-void
.end method

.method public static final synthetic access$getCurrentPage$p(Lcom/honeyspace/ui/common/FastRecyclerView;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    return p0
.end method

.method public static final synthetic access$getDvfsManager(Lcom/honeyspace/ui/common/FastRecyclerView;)Lcom/honeyspace/common/boost/DvfsManager;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getDvfsManager()Lcom/honeyspace/common/boost/DvfsManager;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getPageSnapDuration(Lcom/honeyspace/ui/common/FastRecyclerView;)I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageSnapDuration()I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getSnapToFinalPage(Lcom/honeyspace/ui/common/FastRecyclerView;ZI)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSnapToFinalPage(ZI)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$prepareViewHolder(Lcom/honeyspace/ui/common/FastRecyclerView;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->prepareViewHolder(I)V

    return-void
.end method

.method public static final synthetic access$setDuringTranslationPageAnim$p(Lcom/honeyspace/ui/common/FastRecyclerView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->duringTranslationPageAnim:Z

    return-void
.end method

.method public static final synthetic access$setPullingPagesAnim$p(Lcom/honeyspace/ui/common/FastRecyclerView;Landroid/animation/ObjectAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pullingPagesAnim:Landroid/animation/ObjectAnimator;

    return-void
.end method

.method private final addMovementForVelocity(Landroid/view/MotionEvent;)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->moveVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->moveVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->moveVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_1
    return-void
.end method

.method private final animateTranslationPage(Landroid/view/View;FFJZ)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p2, v0, v1

    const/4 v1, 0x1

    aput p3, v0, v1

    const-string p3, "translationX"

    .line 2
    invoke-static {p1, p3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 3
    new-instance p3, Lkotlin/jvm/internal/v;

    invoke-direct {p3}, Lkotlin/jvm/internal/v;-><init>()V

    .line 4
    invoke-virtual {p1, p4, p5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 5
    new-instance p4, Lcom/honeyspace/ui/common/e;

    invoke-direct {p4, p2, p3, p0}, Lcom/honeyspace/ui/common/e;-><init>(FLkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/FastRecyclerView;)V

    invoke-virtual {p1, p4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 6
    new-instance p2, Lcom/honeyspace/ui/common/FastRecyclerView$animateTranslationPage$lambda$30$$inlined$doOnStart$1;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/FastRecyclerView$animateTranslationPage$lambda$30$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/ui/common/FastRecyclerView;)V

    .line 7
    invoke-virtual {p1, p2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 8
    new-instance p2, Lcom/honeyspace/ui/common/FastRecyclerView$animateTranslationPage$lambda$30$$inlined$doOnEnd$1;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/FastRecyclerView$animateTranslationPage$lambda$30$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/ui/common/FastRecyclerView;)V

    .line 9
    invoke-virtual {p1, p2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 10
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    .line 11
    iput-boolean p6, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isShowingHintPages:Z

    return-void
.end method

.method private final animateTranslationPage(ZLandroid/view/View;FFZ)V
    .locals 9

    if-eqz p1, :cond_0

    const-wide/16 v0, 0xc8

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    move-wide v6, v0

    move-object v2, p0

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v8, p5

    .line 1
    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/ui/common/FastRecyclerView;->animateTranslationPage(Landroid/view/View;FFJZ)V

    return-void
.end method

.method private static final animateTranslationPage$lambda$30$lambda$27(FLkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/FastRecyclerView;Landroid/animation/ValueAnimator;)V
    .locals 1

    const-string v0, "$isInvalidated"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-static {p3, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    iget-boolean p0, p1, Lkotlin/jvm/internal/v;->e:Z

    if-nez p0, :cond_0

    invoke-virtual {p2}, Landroid/view/View;->invalidate()V

    const/4 p0, 0x1

    iput-boolean p0, p1, Lkotlin/jvm/internal/v;->e:Z

    :cond_0
    return-void
.end method

.method public static synthetic b(FLkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/FastRecyclerView;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/FastRecyclerView;->animateTranslationPage$lambda$30$lambda$27(FLkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/FastRecyclerView;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final computeMaxScroll()I
    .locals 2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    :goto_0
    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v1

    :cond_1
    return v1
.end method

.method private final computeMinScroll()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method private final computeScrollHelper()Z
    .locals 5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/OverScroller;->computeScrollOffset()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getOrientationHandler()Lcom/honeyspace/ui/common/PortraitPagedViewHandler;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/PortraitPagedViewHandler;->getPrimaryScroll(Landroid/view/View;)I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/OverScroller;->getCurrX()I

    move-result v2

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->unboundedScroll:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/OverScroller;->getCurrX()I

    move-result v2

    if-eq v0, v2, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/OverScroller;->getCurrX()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollToWithOverScroll(I)V

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return v1

    :cond_2
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq v0, v2, :cond_6

    iget-boolean v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isDragging:Z

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pullingPagesAnim:Landroid/animation/ObjectAnimator;

    if-nez v4, :cond_3

    iget v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->validateNewPage(I)I

    move-result v0

    invoke-virtual {p0, v4, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateDragPageBackgroundAlpha(II)V

    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->showHintPages(Z)V

    :cond_3
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->validateNewPage(I)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->onEndPageScrolling()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportInfiniteLoop()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrollingForLooping()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetScroll()V

    :cond_4
    iput v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateCurrentPage(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-direct {p0, v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCellLayoutAlpha(Z)V

    :cond_5
    invoke-virtual {p0, v3, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->announcePageInfo(ZZ)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->printScrollPosLog()V

    :cond_6
    sget-object v0, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isTracingNow:Z

    if-eqz v0, :cond_7

    iput-boolean v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isTracingNow:Z

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[HS] PageSwipe::"

    invoke-static {v1, v0}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-static {v0, p0}, Landroid/os/Trace;->endAsyncSection(Ljava/lang/String;I)V

    :cond_7
    return v3
.end method

.method private final createSyncOnGuideView()V
    .locals 10

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".createSyncOnGuideView() childCount: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    const-string v2, "context"

    const/4 v3, 0x0

    if-le v0, v1, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSyncOnGuideCountKey()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x3

    invoke-virtual {v0, v1, v2, v4}, Lcom/honeyspace/common/utils/CoverSyncHelper;->setSyncOnGuideCount(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/SyncOnGuide;->removeViewFromParent()V

    :cond_0
    iput-object v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isCoverDisplay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/SyncOnGuide;->removeViewFromParent()V

    :cond_2
    iput-object v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    return-void

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    if-nez v0, :cond_4

    new-instance v0, Lcom/honeyspace/ui/common/SyncOnGuide;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/SyncOnGuide;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_5

    move-object v3, v1

    check-cast v3, Landroid/view/ViewGroup;

    :cond_5
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSyncOnGuideCountKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lcom/honeyspace/ui/common/SyncOnGuide;->createView(Landroid/view/ViewGroup;Ljava/lang/String;)V

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAvailableWidthForSyncOnGuide()I

    move-result v5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAvailableHeightForSyncOnGuide()I

    move-result v6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageSpacingForSyncOnGuide()I

    move-result v8

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getTopMarginForSyncOnGuide()I

    move-result v9

    move-object v4, v0

    invoke-virtual/range {v4 .. v9}, Lcom/honeyspace/ui/common/SyncOnGuide;->updateView(IILandroid/graphics/Rect;II)V

    const/16 p0, 0x8

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/SyncOnGuide;->changeSyncOnGuideVisibility(I)V

    :cond_6
    return-void
.end method

.method public static synthetic createViewHolder$default(Lcom/honeyspace/ui/common/FastRecyclerView;IZILjava/lang/Object;)Landroidx/recyclerview/widget/t2;
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->createViewHolder(IZ)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: createViewHolder"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final distanceInfluenceForSnapDuration(F)F
    .locals 0

    const/high16 p0, 0x3f000000    # 0.5f

    sub-float/2addr p1, p0

    const p0, 0x3ef1463a

    mul-float/2addr p1, p0

    float-to-double p0, p1

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private final ensureWithinScrollBounds(I)I
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v1

    :goto_1
    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minScroll:I

    if-ge v1, v2, :cond_2

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v2

    if-gt v2, v1, :cond_1

    goto :goto_3

    :cond_1
    move v1, v2

    goto :goto_1

    :cond_2
    :goto_2
    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->maxScroll:I

    if-le v1, v2, :cond_4

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v2

    if-lt v2, v1, :cond_3

    goto :goto_4

    :cond_3
    :goto_3
    move v1, v2

    goto :goto_2

    :cond_4
    :goto_4
    return p1
.end method

.method private final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->accessibilityUtils$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method private final getBottomScrollOffset()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method private final getChildOffset(I)I
    .locals 2

    const/4 v0, 0x0

    if-ltz p1, :cond_1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-le p1, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getOrientationHandler()Lcom/honeyspace/ui/common/PortraitPagedViewHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/PortraitPagedViewHandler;->getChildStart(Landroid/view/View;)I

    move-result v0

    :cond_1
    :goto_0
    return v0
.end method

.method private final getChildOffsetForLooping(I)I
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportInfiniteLoop()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result p0

    float-to-int v1, p0

    :cond_0
    return v1
.end method

.method private final getChildVisibleSize(I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->coverSyncHelper$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/CoverSyncHelper;

    return-object p0
.end method

.method private final getDestinationPage()I
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getOrientationHandler()Lcom/honeyspace/ui/common/PortraitPagedViewHandler;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/PortraitPagedViewHandler;->getPrimaryScroll(Landroid/view/View;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getDestinationPage(I)I

    move-result p0

    return p0
.end method

.method private final getDestinationPage(I)I
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageNearestToCenterOfScreen(I)I

    move-result p0

    return p0
.end method

.method private final getDisplacementFromScreenCenter(II)I
    .locals 2

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildVisibleSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildOffset(I)I

    move-result v1

    add-int/2addr v1, v0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildOffsetForLooping(I)I

    move-result p0

    add-int/2addr v1, p0

    sub-int/2addr v1, p2

    return v1
.end method

.method private final getDvfsManager()Lcom/honeyspace/common/boost/DvfsManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->dvfsManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/boost/DvfsManager;

    return-object p0
.end method

.method private final getHintPageWidth()F
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->layoutStyle:Lcom/honeyspace/ui/common/model/LayoutStyle;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/LayoutStyle;->getLayoutInfo()Lcom/honeyspace/ui/common/model/LayoutInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getHintPageWidth()I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->layoutStyle:Lcom/honeyspace/ui/common/model/LayoutStyle;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/LayoutStyle;->getLayoutInfo()Lcom/honeyspace/ui/common/model/LayoutInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getHintPageWidthPadding()I

    move-result p0

    :goto_0
    add-int/2addr v0, p0

    int-to-float p0, v0

    return p0
.end method

.method private final getMaximumVelocity()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->maximumVelocity$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final getOrientationHandler()Lcom/honeyspace/ui/common/PortraitPagedViewHandler;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->orientationHandler$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandler;

    return-object p0
.end method

.method private final getPageAt(I)Landroid/view/View;
    .locals 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-gt v0, p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getPageAt e: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", index: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", pageCount: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private final getPageExtraGap()I
    .locals 2

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageSpacing:I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p0

    sub-int p0, v0, p0

    :goto_0
    return p0
.end method

.method private final getPageNearestToCenterOfMultiScreen(I)I
    .locals 7

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const v1, 0x7fffffff

    const/4 v2, -0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_4

    invoke-virtual {p0, v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrollCandidatePage(I)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_2

    :cond_0
    invoke-direct {p0, v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildOffset(I)I

    move-result v5

    iget-boolean v6, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v6, :cond_2

    :cond_1
    move v6, v3

    goto :goto_1

    :cond_2
    invoke-direct {p0, v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    :goto_1
    add-int/2addr v5, v6

    sub-int/2addr v5, p1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v5, v1, :cond_3

    move v2, v4

    move v1, v5

    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    return v2
.end method

.method private final getPageNearestToCenterOfScreen(I)I
    .locals 2

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScreenCenter(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageNearestToCenterOfMultiScreen(I)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScreenCenter(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageNearestToCenterOfSingleScreen(I)I

    move-result p0

    :goto_0
    return p0
.end method

.method private final getPageNearestToCenterOfSingleScreen(I)I
    .locals 5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const v1, 0x7fffffff

    const/4 v2, -0x1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    invoke-direct {p0, v3, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getDisplacementFromScreenCenter(II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-ge v4, v1, :cond_0

    move v2, v3

    move v1, v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private final getPageScrolls([IZ)Z
    .locals 13

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getOrientationHandler()Lcom/honeyspace/ui/common/PortraitPagedViewHandler;

    move-result-object v4

    iget-object v5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->insets:Landroid/graphics/Rect;

    invoke-virtual {v4, p0, v5}, Lcom/honeyspace/ui/common/PortraitPagedViewHandler;->getCenterForPage(Landroid/view/View;Landroid/graphics/Rect;)I

    move-result v4

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getOrientationHandler()Lcom/honeyspace/ui/common/PortraitPagedViewHandler;

    move-result-object v5

    iget-object v6, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->insets:Landroid/graphics/Rect;

    invoke-virtual {v5, p0, v6}, Lcom/honeyspace/ui/common/PortraitPagedViewHandler;->getScrollOffsetStart(Landroid/view/View;Landroid/graphics/Rect;)I

    move-result v5

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getBottomScrollOffset()I

    move-result v6

    add-int/2addr v5, v6

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getOrientationHandler()Lcom/honeyspace/ui/common/PortraitPagedViewHandler;

    move-result-object v6

    iget-object v7, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->insets:Landroid/graphics/Rect;

    invoke-virtual {v6, p0, v7}, Lcom/honeyspace/ui/common/PortraitPagedViewHandler;->getScrollOffsetEnd(Landroid/view/View;Landroid/graphics/Rect;)I

    move-result v6

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getBottomScrollOffset()I

    move-result v7

    add-int/2addr v6, v7

    iget-boolean v7, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    const/4 v8, 0x0

    if-eqz v7, :cond_1

    sub-int/2addr v0, v3

    new-instance v7, Lan/a;

    invoke-direct {v7, v0, v8, v2}, Lan/a;-><init>(III)V

    goto :goto_1

    :cond_1
    invoke-static {v8, v0}, Lk9/c;->X0(II)Lan/c;

    move-result-object v7

    :goto_1
    invoke-virtual {v7}, Lan/a;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v5

    :cond_2
    :goto_2
    move-object v7, v0

    check-cast v7, Lan/b;

    iget-boolean v7, v7, Lan/b;->i:Z

    if-eqz v7, :cond_6

    move-object v7, v0

    check-cast v7, Lnm/t;

    invoke-virtual {v7}, Lnm/t;->a()I

    move-result v7

    invoke-direct {p0, v7}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object v9

    if-nez v9, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v10

    const/16 v11, 0x8

    if-eq v10, v11, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getOrientationHandler()Lcom/honeyspace/ui/common/PortraitPagedViewHandler;

    move-result-object v10

    invoke-virtual {v10, v9, v2, v4, p2}, Lcom/honeyspace/ui/common/PortraitPagedViewHandler;->getChildBounds(Landroid/view/View;IIZ)Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;->getPrimaryDimension()I

    move-result v10

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/PortraitPagedViewHandler$ChildBounds;->getChildPrimaryEnd()I

    move-result v9

    iget v11, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minScroll:I

    iget-boolean v12, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v12, :cond_4

    sub-int/2addr v9, v6

    goto :goto_3

    :cond_4
    sub-int v9, v2, v5

    :goto_3
    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    aget v11, p1, v7

    if-eq v11, v9, :cond_5

    aput v9, p1, v7

    move v8, v3

    :cond_5
    int-to-float v9, v10

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildScaleX()F

    move-result v10

    mul-float/2addr v10, v9

    float-to-int v9, v10

    add-int v10, v7, v1

    invoke-virtual {p0, v7, v10}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildGap(II)I

    move-result v7

    add-int/2addr v7, v9

    iget v9, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageSpacing:I

    add-int/2addr v7, v9

    add-int/2addr v2, v7

    goto :goto_2

    :cond_6
    return v8
.end method

.method private final getPageSnapDuration()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getPageSnapAnimationDuration()I

    move-result p0

    return p0
.end method

.method private final getPagingTouchSlop()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pagingTouchSlop$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final getPrimaryDirection(FF)F
    .locals 0

    return p1
.end method

.method private final getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->primaryTouchRecorder$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/TouchPointRecorder;

    return-object p0
.end method

.method private final getScreenCenter(I)I
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPivotX()F

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    int-to-float p1, p1

    int-to-float p0, p0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p0, v2

    sub-float/2addr p0, v1

    div-float/2addr p0, v0

    add-float/2addr p0, p1

    add-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private final getSnapToFinalPage(ZI)I
    .locals 5

    if-eqz p1, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    return p0

    :cond_0
    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    const/4 v0, 0x1

    if-le p1, v0, :cond_6

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    sub-int/2addr p1, v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    mul-int/2addr v2, p2

    add-int/2addr v2, v1

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    const/4 v3, 0x0

    if-nez v1, :cond_1

    const/4 v4, -0x1

    if-eq p2, v4, :cond_3

    :cond_1
    if-ne v1, p1, :cond_2

    if-ne p2, v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v3

    :cond_3
    :goto_0
    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportInfiniteLoop()Z

    move-result p1

    if-eqz p1, :cond_4

    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    goto :goto_1

    :cond_4
    move p2, v3

    goto :goto_2

    :cond_5
    invoke-direct {p0, v2, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->isNeedScrollDeltaWeight(II)Z

    move-result p1

    if-eqz p1, :cond_6

    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    :goto_1
    mul-int/2addr p2, p1

    :cond_6
    :goto_2
    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    const-string v1, "getSnapToFinalPage() currentPage: "

    const-string v2, ", getNextPage(): "

    const-string v3, ", scrollDelta: "

    invoke-static {v1, p1, v2, v0, v3}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportInfiniteLoop()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result p1

    add-int/2addr p1, p2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    rem-int/2addr p1, p0

    xor-int p2, p1, p0

    neg-int v0, p1

    or-int/2addr v0, p1

    and-int/2addr p2, v0

    shr-int/lit8 p2, p2, 0x1f

    and-int/2addr p0, p2

    add-int/2addr p1, p0

    goto :goto_3

    :cond_7
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result p0

    add-int p1, p0, p2

    :goto_3
    return p1
.end method

.method private final getSnapToPageChildOffsetForLooping(II)I
    .locals 6

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportInfiniteLoop()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v0

    float-to-int v1, v0

    :cond_1
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v2

    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    sub-int/2addr v0, v3

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v0

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v0

    :goto_0
    if-nez v0, :cond_3

    return v1

    :cond_3
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    mul-int/2addr v3, v0

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    const/4 v4, 0x2

    if-eqz v0, :cond_4

    move v0, v2

    goto :goto_1

    :cond_4
    move v0, v4

    :goto_1
    if-ne p2, v0, :cond_6

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    iget v5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    sub-int/2addr v0, v5

    if-ne p1, v0, :cond_6

    add-int/2addr p1, v5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    div-int/2addr p1, p2

    mul-int/2addr p1, v3

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz p0, :cond_5

    neg-int p1, p1

    :cond_5
    add-int/2addr v1, p1

    goto :goto_2

    :cond_6
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v0, :cond_7

    move v2, v4

    :cond_7
    if-ne p2, v2, :cond_a

    if-nez p1, :cond_a

    iget p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    sub-int/2addr p1, p2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    div-int v0, p1, p2

    xor-int v2, p1, p2

    if-gez v2, :cond_8

    mul-int/2addr p2, v0

    if-eq p2, p1, :cond_8

    add-int/lit8 v0, v0, -0x1

    :cond_8
    mul-int/2addr v0, v3

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz p0, :cond_9

    neg-int v0, v0

    :cond_9
    add-int/2addr v1, v0

    :cond_a
    :goto_2
    return v1
.end method

.method private final getSupportInfiniteLoop()Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportLoopPage()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    const/4 v0, 0x2

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final getTouchSlop()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchSlop$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final getTranslationToPullPage(I)F
    .locals 4

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v2

    const/4 v3, 0x0

    if-ge p1, v2, :cond_0

    if-gt v0, p1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz v1, :cond_1

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->translatePagesOffset:F

    neg-float p0, p0

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-ge p1, v0, :cond_2

    if-lez v0, :cond_2

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->translatePagesOffset:F

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private final hideHintPages(ZI)V
    .locals 10

    .line 7
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getHintPageWidth()F

    move-result v0

    neg-float v0, v0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getHintPageWidth()F

    move-result v0

    :goto_0
    const/4 v1, 0x1

    if-lez p2, :cond_1

    add-int/lit8 v2, p2, -0x1

    .line 8
    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object v5

    .line 9
    iget-object v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    const/4 v9, 0x0

    aget v2, v2, v9

    int-to-float v2, v2

    add-float v6, v0, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    move v4, p1

    .line 10
    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/ui/common/FastRecyclerView;->animateTranslationPage(ZLandroid/view/View;FFZ)V

    if-le p2, v1, :cond_1

    add-int/lit8 v2, p2, -0x2

    .line 11
    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object v5

    .line 12
    iget-object v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    aget v2, v2, v9

    int-to-float v2, v2

    add-float v6, v0, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    move v4, p1

    .line 13
    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/ui/common/FastRecyclerView;->animateTranslationPage(ZLandroid/view/View;FFZ)V

    .line 14
    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v2

    if-ge p2, v2, :cond_2

    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int/2addr v2, p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 15
    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int/2addr p2, v2

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object v4

    neg-float p2, v0

    .line 16
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    aget v0, v0, v1

    int-to-float v0, v0

    sub-float v5, p2, v0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move v3, p1

    .line 17
    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/ui/common/FastRecyclerView;->animateTranslationPage(ZLandroid/view/View;FFZ)V

    .line 18
    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isTranslatedPages()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 19
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetPulledPages()V

    :cond_3
    return-void
.end method

.method private final infoCompat(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private final initTouchPoint(Landroid/view/MotionEvent;)V
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/TouchPointRecorder;->setFirst(FF)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPointerId:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->totalMotion:F

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->lastMotionRemainder:F

    return-void
.end method

.method private final isNeedScrollDeltaWeight(II)Z
    .locals 0

    if-gt p1, p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->isCandidatePage(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isSignificantMove(FI)Z
    .locals 0

    int-to-float p0, p2

    const p2, 0x3ecccccd    # 0.4f

    mul-float/2addr p0, p2

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isTranslatedPages()Z
    .locals 4

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->translateAllPages:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result p0

    cmpg-float p0, p0, v1

    if-nez p0, :cond_1

    move p0, v2

    goto :goto_1

    :cond_1
    move p0, v3

    :goto_1
    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :cond_3
    :goto_2
    return v2
.end method

.method private static final observePageMoved$lambda$5(Lum/c;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final overScroll(I)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetTransitionEffect()V

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isDragging:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "overScroll() return by isDragging, amount: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->overScrollEndJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->postResetOverScroll()V

    :cond_2
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    sget-object v0, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->getSINE_IN_OUT_70()Landroid/view/animation/PathInterpolator;

    move-result-object v1

    const/high16 v2, 0x41000000    # 8.0f

    div-float v2, p1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->maxOverScroll()F

    move-result v0

    div-float/2addr v1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v1, v0, v1

    const v2, 0x3f75c28f    # 0.96f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {p0, v2}, Landroid/view/View;->setPivotX(F)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    invoke-virtual {p0, v2}, Landroid/view/View;->setPivotY(F)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleY(F)V

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sub-float p1, v0, p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v0, 0x3f333333    # 0.7f

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method private final pageScrollsInitialized()Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageScrolls:[I

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    array-length v0, v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    move v1, p0

    :cond_0
    return v1
.end method

.method private final prepareViewHolder(I)V
    .locals 3

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getViewHolder(I)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->createViewHolder$default(Lcom/honeyspace/ui/common/FastRecyclerView;IZILjava/lang/Object;)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->adapter:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    if-eqz p0, :cond_1

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->bindViewHolder(Landroidx/recyclerview/widget/t2;I)V

    :cond_1
    return-void
.end method

.method private final printScrollPosLog()V
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getTag()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollPosDebug:Ljava/lang/StringBuffer;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Scroll Pos("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") : "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "End"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollPosDebug:Ljava/lang/StringBuffer;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->setLength(I)V

    return-void
.end method

.method private final printTouchPosLog()V
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getTag()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPosDebug:Ljava/lang/StringBuffer;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Touch Pos("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") : "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "End"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPosDebug:Ljava/lang/StringBuffer;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->setLength(I)V

    return-void
.end method

.method private final processDownMotionEvent(Landroid/view/MotionEvent;)V
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/OverScroller;->isFinished()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->cancelTransitionEndCallbackCancellable()V

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->abortScrollerAnimation(Z)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getDvfsManager()Lcom/honeyspace/common/boost/DvfsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/boost/DvfsManager;->boostPageSwipe()V

    :cond_0
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPointerId:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->lastMotionRemainder:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x44

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateTouchPosLog(CLjava/lang/String;)V

    return-void
.end method

.method private final removeViewHolder(IZ)V
    .locals 4

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getViewHolder(I)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    if-eqz v0, :cond_2

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "removeViewHolder removePage: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " currentPage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPageForRemoveView(I)V

    :cond_0
    iget-object p2, v0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v0, "it.itemView"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    iget-object p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->adapter:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    if-eqz p2, :cond_1

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->removePage(I)V

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->postResetOverScroll()V

    :cond_2
    return-void
.end method

.method public static synthetic removeViewHolder$default(Lcom/honeyspace/ui/common/FastRecyclerView;IZILjava/lang/Object;)V
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->removeViewHolder(IZ)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: removeViewHolder"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final resetOverScroll()V
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetTransitionEffect()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->overScroll(I)V

    return-void
.end method

.method private final resetPulledPages()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->translateAllPages:F

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method private final resetTouchState()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->moveVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_2

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->moveVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->moveVelocityTracker:Landroid/view/VelocityTracker;

    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling:Z

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/TouchPointRecorder;->clear()V

    return-void
.end method

.method private final scrollBy(I)V
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->unboundedScroll:I

    add-int/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollToWithOverScroll(I)V

    return-void
.end method

.method private final scrollToWithLooping(I)V
    .locals 8

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v1

    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v0

    :goto_0
    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-super {p0, p1, v2}, Landroid/view/View;->scrollTo(II)V

    return-void

    :cond_1
    iget-boolean v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    iget v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    sub-int/2addr v3, v4

    mul-int/2addr v3, v0

    iget v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->unboundedScroll:I

    sub-int/2addr v3, v4

    goto :goto_1

    :cond_2
    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->unboundedScroll:I

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    mul-int/2addr v4, v0

    div-int v0, v3, v0

    if-ltz v3, :cond_3

    goto :goto_2

    :cond_3
    iget v5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    sub-int/2addr v5, v1

    add-int/2addr v0, v5

    :goto_2
    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    if-ltz v3, :cond_4

    goto :goto_3

    :cond_4
    neg-int v1, v1

    :goto_3
    add-int/2addr v1, v0

    if-ltz v0, :cond_5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    div-int v3, v0, v3

    mul-int/2addr v3, v4

    int-to-float v3, v3

    goto :goto_4

    :cond_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    div-int v5, v0, v3

    xor-int v6, v0, v3

    if-gez v6, :cond_6

    mul-int/2addr v3, v5

    if-eq v3, v0, :cond_6

    add-int/lit8 v5, v5, -0x1

    :cond_6
    mul-int/2addr v5, v4

    int-to-float v3, v5

    :goto_4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    rem-int/2addr v0, v5

    xor-int v6, v0, v5

    neg-int v7, v0

    or-int/2addr v7, v0

    and-int/2addr v6, v7

    shr-int/lit8 v6, v6, 0x1f

    and-int/2addr v5, v6

    add-int/2addr v0, v5

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-boolean v5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v5, :cond_7

    neg-float v3, v3

    :cond_7
    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationX(F)V

    :cond_8
    if-ltz v1, :cond_9

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    div-int v0, v1, v0

    mul-int/2addr v0, v4

    int-to-float v0, v0

    goto :goto_5

    :cond_9
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    div-int v3, v1, v0

    xor-int v5, v1, v0

    if-gez v5, :cond_a

    mul-int/2addr v0, v3

    if-eq v0, v1, :cond_a

    add-int/lit8 v3, v3, -0x1

    :cond_a
    mul-int/2addr v3, v4

    int-to-float v0, v3

    :goto_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    rem-int/2addr v1, v3

    xor-int v4, v1, v3

    neg-int v5, v1

    or-int/2addr v5, v1

    and-int/2addr v4, v5

    shr-int/lit8 v4, v4, 0x1f

    and-int/2addr v3, v4

    add-int/2addr v1, v3

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_c

    iget-boolean v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v3, :cond_b

    neg-float v0, v0

    :cond_b
    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationX(F)V

    :cond_c
    invoke-super {p0, p1, v2}, Landroid/view/View;->scrollTo(II)V

    return-void
.end method

.method private final scrollToWithOverScroll(I)V
    .locals 5

    const-string v0, "scroll distance "

    invoke-static {v0, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->infoCompat(Ljava/lang/String;)V

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->unboundedScroll:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportInfiniteLoop()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollToWithLooping(I)V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->maxScroll:I

    if-le p1, v3, :cond_2

    goto :goto_0

    :cond_1
    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minScroll:I

    if-ge p1, v3, :cond_2

    :goto_0
    move v3, v1

    goto :goto_1

    :cond_2
    move v3, v2

    :goto_1
    if-eqz v0, :cond_3

    iget v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minScroll:I

    if-ge p1, v4, :cond_4

    goto :goto_2

    :cond_3
    iget v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->maxScroll:I

    if-le p1, v4, :cond_4

    goto :goto_2

    :cond_4
    move v1, v2

    :goto_2
    if-eqz v3, :cond_7

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->maxScroll:I

    goto :goto_3

    :cond_5
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minScroll:I

    :goto_3
    invoke-super {p0, v0, v2}, Landroid/view/View;->scrollTo(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAllowOverScroll()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->maxScroll:I

    goto :goto_4

    :cond_6
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minScroll:I

    :goto_4
    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->overScroll(I)V

    goto :goto_7

    :cond_7
    if-eqz v1, :cond_a

    if-eqz v0, :cond_8

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minScroll:I

    goto :goto_5

    :cond_8
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->maxScroll:I

    :goto_5
    invoke-super {p0, v0, v2}, Landroid/view/View;->scrollTo(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAllowOverScroll()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v0, :cond_9

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minScroll:I

    goto :goto_6

    :cond_9
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->maxScroll:I

    :goto_6
    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->overScroll(I)V

    goto :goto_7

    :cond_a
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->cancelOverScrollEndJob()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetOverScroll()V

    invoke-super {p0, p1, v2}, Landroid/view/View;->scrollTo(II)V

    :cond_b
    :goto_7
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateScrollPosLog()V

    return-void
.end method

.method private final setChildLayout(Landroid/view/View;IIIIII)V
    .locals 7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportCoverSyncPage()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p0

    move-object v1, p1

    move v2, p4

    move v3, p2

    move v4, p3

    move v5, p5

    move v6, p7

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/common/FastRecyclerView;->setChildLayoutInMultiCellLayout(Landroid/view/View;IIIII)V

    goto :goto_0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p4

    move v4, p5

    move v5, p6

    move v6, p7

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/common/FastRecyclerView;->setChildLayoutInSingleCellLayout(Landroid/view/View;IIIII)V

    :goto_0
    return-void
.end method

.method private final setExtraTranslationXToScaledChildren(F)V
    .locals 5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isGridState()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->needToResetTranslationX()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    move v0, v1

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-gtz v2, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageSpacing()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v4, v2

    mul-float/2addr v4, p1

    float-to-int p1, v4

    if-eqz v0, :cond_3

    move v2, v1

    goto :goto_1

    :cond_3
    sub-int/2addr v2, p1

    add-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    :goto_2
    if-ge v1, p1, :cond_4

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    int-to-float v3, v2

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationX(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method

.method private final setHintPageTranslation()V
    .locals 8

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    sub-int/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    iget v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int/2addr v3, v4

    iget v5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    add-int/2addr v5, v4

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget-boolean v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v4, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getHintPageWidth()F

    move-result v4

    neg-float v4, v4

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getHintPageWidth()F

    move-result v4

    :goto_0
    if-gt v0, v3, :cond_4

    :goto_1
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_3

    iget v6, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    add-int/lit8 v7, v6, -0x1

    if-ne v0, v7, :cond_1

    iget-object v6, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    aget v6, v6, v2

    int-to-float v6, v6

    add-float/2addr v6, v4

    invoke-virtual {v5, v6}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_2

    :cond_1
    iget v7, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int/2addr v6, v7

    if-ne v0, v6, :cond_2

    neg-float v6, v4

    iget-object v7, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    aget v7, v7, v1

    int-to-float v7, v7

    sub-float/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/view/View;->setTranslationX(F)V

    :cond_3
    :goto_2
    if-eq v0, v3, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method private final setHintPagesExtraWidth()V
    .locals 5

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageExtraGap()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->layoutStyle:Lcom/honeyspace/ui/common/model/LayoutStyle;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/model/LayoutStyle;->isLandscape()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->insets:Landroid/graphics/Rect;

    iget v4, p0, Landroid/graphics/Rect;->left:I

    sub-int v4, v0, v4

    aput v4, v1, v3

    iget p0, p0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v0, p0

    aput v0, v1, v2

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    aput v3, p0, v3

    aput v3, p0, v2

    :goto_0
    return-void
.end method

.method private final setPageScrolls()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageScrolls:[I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->pageScrollsInitialized()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    new-array v0, v0, [I

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-direct {p0, v0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageScrolls([IZ)Z

    move-result v2

    or-int/2addr v1, v2

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageScrolls:[I

    :cond_1
    return v1
.end method

.method private final snapToDestination()V
    .locals 4

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getDestinationPage()I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "snapToDestination() currentPage: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", destinationPage: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageSnapDuration()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(II)V

    return-void
.end method

.method private final snapToPage(III)V
    .locals 3

    .line 6
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "snapToPage() currentPage: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", toPage: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 7
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->firstLayout:Z

    if-eqz v0, :cond_0

    .line 8
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->setCurrentPage(I)V

    return-void

    .line 9
    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->validateNewPage(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    .line 10
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-eq v0, p1, :cond_1

    .line 11
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->clearAppTransition()V

    .line 12
    :cond_1
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateNextPage(I)V

    .line 13
    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCellLayoutAlpha(II)V

    .line 14
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isShowingHintPages:Z

    if-eqz p1, :cond_2

    .line 15
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetPulledPages()V

    .line 16
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->setHintPageTranslation()V

    .line 17
    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object p1

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->unboundedScroll:I

    invoke-virtual {p1, v0, p2, p3}, Lcom/honeyspace/ui/common/util/OverScroller;->startScroll(III)V

    if-nez p3, :cond_3

    .line 18
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->computeScroll()V

    .line 19
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->onEndPageScrolling()V

    .line 20
    :cond_3
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_4

    .line 21
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentCellLayout(I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityMoveOperator()Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    move-result-object p1

    if-eqz p1, :cond_4

    const/4 p3, 0x0

    .line 22
    invoke-static {p1, p3, p2, p3}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->endMoveItem$default(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;ILjava/lang/Object;)V

    .line 23
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result p3

    invoke-virtual {p0, p3}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentCellLayout(I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object p3

    if-eqz p3, :cond_4

    .line 24
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/honeyspace/ui/common/CellLayout;->initAccessibilityMoveOperator(Lcom/honeyspace/ui/common/iconview/IconView;)V

    .line 25
    invoke-virtual {p3}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityMoveOperator()Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->startMoveItem()V

    .line 26
    :cond_4
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateCurrentPage(I)V

    .line 27
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 28
    sget-object p1, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 29
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isTracingNow:Z

    if-nez p1, :cond_5

    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    iget p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    if-eq p1, p3, :cond_5

    .line 30
    iput-boolean p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isTracingNow:Z

    .line 31
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getTag()Ljava/lang/String;

    move-result-object p1

    const-string p2, "[HS] PageSwipe::"

    .line 32
    invoke-static {p2, p1}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 33
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-static {p1, p2}, Landroid/os/Trace;->beginAsyncSection(Ljava/lang/String;I)V

    :cond_5
    const/high16 p1, 0x10000

    .line 34
    invoke-virtual {p0, p1}, Landroid/view/View;->sendAccessibilityEvent(I)V

    return-void
.end method

.method private final snapToPageForLooping(IZZZZZ)V
    .locals 7

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportInfiniteLoop()Z

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "snapToPageForLooping() velocityX: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", isSignificantMove: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", isFling: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", isDeltaXLeft: "

    const-string v6, ", isVelocityXLeft: "

    invoke-static {v4, p3, v5, p4, v6}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v5, ", supportInfiniteLoop: "

    const-string v6, ", currentPage: "

    invoke-static {v4, p5, v5, v0, v6}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v0, ", childCount: "

    const-string v5, ", visibleCount: "

    invoke-static {v4, v1, v0, v2, v5}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    if-nez p4, :cond_0

    if-eqz p3, :cond_1

    :cond_0
    if-eqz p3, :cond_4

    if-nez p5, :cond_4

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportInfiniteLoop()Z

    move-result v2

    if-nez v2, :cond_2

    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-lez v2, :cond_4

    :cond_2
    const/4 p2, -0x1

    invoke-direct {p0, p6, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSnapToFinalPage(ZI)I

    move-result p2

    iget-boolean p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz p3, :cond_3

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    invoke-direct {p0, p2, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPageWithVelocity(III)V

    goto :goto_1

    :cond_4
    if-eqz p2, :cond_5

    if-eqz p4, :cond_5

    if-eqz p3, :cond_6

    :cond_5
    if-eqz p3, :cond_9

    if-eqz p5, :cond_9

    :cond_6
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportInfiniteLoop()Z

    move-result p2

    if-nez p2, :cond_7

    iget p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    iget p4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    sub-int/2addr p3, p4

    if-ge p2, p3, :cond_9

    :cond_7
    invoke-direct {p0, p6, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSnapToFinalPage(ZI)I

    move-result p2

    iget-boolean p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz p3, :cond_8

    move v0, v1

    :cond_8
    invoke-direct {p0, p2, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPageWithVelocity(III)V

    goto :goto_1

    :cond_9
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToDestination()V

    :goto_1
    return-void
.end method

.method private final snapToPageImmediately(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(II)V

    return-void
.end method

.method private final snapToPageWithVelocity(III)V
    .locals 4

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->validateNewPage(I)I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v2

    invoke-direct {p0, v2, p3}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSnapToPageChildOffsetForLooping(II)I

    move-result p3

    add-int/2addr v1, p3

    iget p3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->unboundedScroll:I

    sub-int/2addr v1, p3

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p3

    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minFlingVelocity:I

    if-ge p3, v2, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageSnapDuration()I

    move-result p2

    invoke-direct {p0, p1, v1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(III)V

    return-void

    :cond_0
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result p3

    int-to-float p3, p3

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr p3, v2

    mul-int/lit8 v3, v0, 0x2

    int-to-float v3, v3

    div-float/2addr p3, v3

    invoke-static {v2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    int-to-float v0, v0

    invoke-direct {p0, p3}, Lcom/honeyspace/ui/common/FastRecyclerView;->distanceInfluenceForSnapDuration(F)F

    move-result p3

    mul-float/2addr p3, v0

    add-float/2addr p3, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minSnapVelocity:I

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/16 v0, 0x3e8

    int-to-float v0, v0

    int-to-float p2, p2

    div-float/2addr p3, p2

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p2

    mul-float/2addr p2, v0

    invoke-static {p2}, Ltm/a;->m0(F)I

    move-result p2

    mul-int/lit8 p2, p2, 0x5

    const/16 p3, 0x384

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-direct {p0, p1, v1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(III)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateScrollingInDragState()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->insertNavigatePageEventLog(Z)V

    return-void
.end method

.method private final updateCellLayoutAlpha(II)V
    .locals 6

    .line 4
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isMultiSelectMode:Z

    if-nez v0, :cond_0

    return-void

    .line 5
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 6
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 7
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v2

    const-string v3, "updateCellLayoutAlpha() from: "

    const-string v4, ", to: "

    const-string v5, ", fromIndex: "

    .line 8
    invoke-static {v3, p1, v4, p2, v5}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", toIndex: "

    const-string v3, ", pageCount: "

    .line 9
    invoke-static {p1, v0, p2, v1, v3}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    .line 10
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 11
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 12
    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCellLayoutAlphaInSelectMode(II)V

    return-void
.end method

.method private final updateCellLayoutAlpha(Z)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateCellLayoutAlpha() showAll: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 2
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isMultiSelectMode:Z

    if-nez v0, :cond_0

    return-void

    .line 3
    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCellLayoutAlphaInSelectMode(Z)V

    return-void
.end method

.method private final updateCurrentPageOnLayout()V
    .locals 3

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateCurrentPageOnLayout page="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->setCurrentPage(I)V

    return-void
.end method

.method private final updateMinAndMaxScrollX()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->computeMinScroll()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->minScroll:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->computeMaxScroll()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->maxScroll:I

    return-void
.end method

.method private final updateScrollPosLog()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollPosDebug:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    const/16 v1, 0x1388

    if-le v0, v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollPosDebug:Ljava/lang/StringBuffer;

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->unboundedScroll:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v5, 0x0

    aput-object p0, v4, v5

    const/4 p0, 0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, p0

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string v0, "(%d, %d)-"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "format(format, *args)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method private final updateTouchPosLog(CLjava/lang/String;)V
    .locals 2

    const/16 v0, 0x4d

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPosDebug:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    const/16 v1, 0x1388

    if-le v0, v1, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPosDebug:Ljava/lang/StringBuffer;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/16 p1, 0x2d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    return-void
.end method

.method private final validateNewPage(I)I
    .locals 2

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->ensureWithinScrollBounds(I)I

    move-result p1

    sget-object v0, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p0}, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->boundToRange(III)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final addCallbackOnEndTransitionCancellable(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->onTransitionEndCallbackCancellable:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addEmptyViewHolder(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->bindEmptyViewHolder(I)V

    return-void
.end method

.method public addView(Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updatePageCount(I)V

    return-void
.end method

.method public addView(Landroid/view/View;I)V
    .locals 1

    .line 3
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 4
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updatePageCount(I)V

    .line 5
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-le p2, p1, :cond_0

    const/4 p1, 0x1

    .line 6
    iput-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->needToUpdateScrollerX:Z

    :cond_0
    return-void
.end method

.method public final addView(Landroid/view/View;IZ)V
    .locals 0

    .line 7
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->addView(Landroid/view/View;I)V

    if-eqz p3, :cond_0

    .line 8
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-lt p1, p2, :cond_0

    .line 9
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->setCurrentPage(I)V

    :cond_0
    return-void
.end method

.method public final animatePullingPages(I)V
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isShowingHintPages:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->duringTranslationPageAnim:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lkotlin/jvm/internal/v;

    invoke-direct {v0}, Lkotlin/jvm/internal/v;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pullingPagesAnim:Landroid/animation/ObjectAnimator;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/animation/Animator;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p1, "animatePullingPages() pullingPagesAnim is running"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "animatePullingPages() pageIndex: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getTranslationToPullPage(I)F

    move-result v1

    iput v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->translateAllPages:F

    iget-boolean v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v2, :cond_2

    neg-float v1, v1

    iput v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->translateAllPages:F

    :cond_2
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->translateAllPages:F

    aput v3, v1, v2

    const-string v2, "translationX"

    invoke-static {p0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v2, Lcom/honeyspace/ui/common/FastRecyclerView$animatePullingPages$2$1;

    invoke-direct {v2, p0, v0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$animatePullingPages$2$1;-><init>(Lcom/honeyspace/ui/common/FastRecyclerView;Lkotlin/jvm/internal/v;I)V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->start()V

    const-string p1, "animatePullingPages() start animation"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pullingPagesAnim:Landroid/animation/ObjectAnimator;

    return-void

    :cond_3
    :goto_0
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isShowingHintPages:Z

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->duringTranslationPageAnim:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "animatePullingPages() return by isShowingHintPages: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", isScrolling: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", duringTranslationPageAnim: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final animateReturningPages(I)V
    .locals 2

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isShowingHintPages:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pullingPagesAnim:Landroid/animation/ObjectAnimator;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/animation/Animator;->cancel()V

    :cond_1
    const/4 p1, 0x2

    new-array p1, p1, [F

    const/4 v0, 0x0

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->translateAllPages:F

    aput v1, p1, v0

    const/4 v0, 0x1

    const/4 v1, 0x0

    aput v1, p1, v0

    const-string v0, "translationX"

    invoke-static {p0, v0, p1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pullingPagesAnim:Landroid/animation/ObjectAnimator;

    :cond_2
    :goto_0
    return-void
.end method

.method public announcePageInfo(ZZ)V
    .locals 0

    return-void
.end method

.method public final applyInsets()V
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->insets:Landroid/graphics/Rect;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Insets;->left:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Insets;->top:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Insets;->right:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->insets:Landroid/graphics/Rect;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Insets;->left:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Insets;->top:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Insets;->right:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/graphics/Rect;->set(IIII)V

    :goto_0
    return-void
.end method

.method public final bindEmptyViewHolder(I)V
    .locals 3

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    iget-object v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->adapter:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    if-eqz v2, :cond_2

    if-eq p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    invoke-virtual {p0, v1, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->createViewHolder(IZ)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {v2, p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->bindEmptyViewHolder(Landroidx/recyclerview/widget/t2;I)V

    :cond_2
    return-void
.end method

.method public final cancelOverScrollEndJob()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->overScrollEndJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->overScrollEndJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final cancelScroll()V
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->setCurrentPage(I)V

    return-void
.end method

.method public cancelTransitionEndCallbackCancellable()V
    .locals 1

    const-string v0, "cancelTransitionEndCallbackCancellable"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->onTransitionEndCallbackCancellable:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final changeSyncOnGuideVisibility(I)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/SyncOnGuide;->changeSyncOnGuideVisibility(I)V

    :cond_0
    return-void
.end method

.method public checkPlusCelllayoutHolderAndSendEvent(I)V
    .locals 0

    return-void
.end method

.method public computeScroll()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->computeScrollHelper()Z

    return-void
.end method

.method public createPortraitPagedViewHandler()Lcom/honeyspace/ui/common/PortraitPagedViewHandler;
    .locals 0

    new-instance p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandler;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/PortraitPagedViewHandler;-><init>()V

    return-object p0
.end method

.method public createSyncOnGuide()V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->needToSyncOnGuide(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->createSyncOnGuideView()V

    :cond_1
    return-void
.end method

.method public createViewHolder(IZ)Landroidx/recyclerview/widget/t2;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 5

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleChildrenRange()Lan/c;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v2, v0

    check-cast v2, Lnm/t;

    invoke-virtual {v2}, Lnm/t;->a()I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/view/View;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isValidToDrawChild()Lum/c;

    move-result-object v4

    invoke-interface {v4, v3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getDrawingTime()J

    move-result-wide v2

    invoke-virtual {p0, p1, v1, v2, v3}, Landroid/view/ViewGroup;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    goto :goto_2

    :cond_4
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dispatchTouchEvent() event.action="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->infoCompat(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-gtz v1, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v1

    if-nez v1, :cond_5

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->suppressLayout:Z

    if-nez v1, :cond_5

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, v0

    :goto_1
    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_6

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->processDownMotionEvent(Landroid/view/MotionEvent;)V

    goto :goto_2

    :cond_5
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->suppressLayout:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dispatchTouchEvent() screenManager.isOnStateTransition="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", suppressLayout="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_6
    :goto_2
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final forceFinishScroller()V
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/OverScroller;->abortAnimation()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/util/OverScroller;->forceFinished(Z)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    return-void
.end method

.method public final getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter<",
            "Landroidx/recyclerview/widget/t2;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->adapter:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    return-object p0
.end method

.method public getAllowExtraTranslationX()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->allowExtraTranslationX:Z

    return p0
.end method

.method public getAllowOverScroll()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->allowOverScroll:Z

    return p0
.end method

.method public getAvailableHeightForSyncOnGuide()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->availableHeightForSyncOnGuide:I

    return p0
.end method

.method public getAvailableWidthForSyncOnGuide()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->availableWidthForSyncOnGuide:I

    return p0
.end method

.method public getChildGap(II)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getChildScaleX()F
    .locals 2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v1

    :cond_1
    :goto_0
    return v1
.end method

.method public getCurrentCellLayout(I)Lcom/honeyspace/ui/common/CellLayout;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getCurrentPage()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    return p0
.end method

.method public final getDistanceBetweenChildrenStart()I
    .locals 3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result p0

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    :goto_0
    return v2
.end method

.method public final getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    return-object p0
.end method

.method public getFrViewTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewTag:Ljava/lang/String;

    return-object p0
.end method

.method public final getInsets()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->insets:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getLayoutStyle()Lcom/honeyspace/ui/common/model/LayoutStyle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->layoutStyle:Lcom/honeyspace/ui/common/model/LayoutStyle;

    return-object p0
.end method

.method public final getNextPage()I
    .locals 2

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    :goto_0
    return v0
.end method

.method public final getOverScrollEndJob()Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->overScrollEndJob:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public final getPageCount()I
    .locals 0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    return p0
.end method

.method public final getPageDescription()Ljava/lang/String;
    .locals 6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$string;->default_scroll_format:I

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v2, v5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v2, v4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getPageSpacing()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageSpacing:I

    return p0
.end method

.method public getPageSpacingForSyncOnGuide()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageSpacingForSyncOnGuide:I

    return p0
.end method

.method public final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->saLogging$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method public final getScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-object p0
.end method

.method public final getScrollForPage(I)I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageScrolls:[I

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    array-length v2, v0

    if-ge p1, v2, :cond_2

    if-gez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportCoverSyncPage()Z

    move-result p0

    if-eqz p0, :cond_1

    array-length p0, v0

    add-int/lit8 p0, p0, -0x1

    if-ne p1, p0, :cond_1

    if-lez p1, :cond_1

    add-int/lit8 p1, p1, -0x1

    aget p0, v0, p1

    goto :goto_0

    :cond_1
    aget p0, v0, p1

    :goto_0
    move v1, p0

    :cond_2
    :goto_1
    return v1
.end method

.method public final getScrollablePage(I)I
    .locals 2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrollCandidatePage(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_1

    :cond_1
    add-int/lit8 p0, p1, -0x1

    :goto_1
    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public final getScroller()Lcom/honeyspace/ui/common/util/OverScroller;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->scroller$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/OverScroller;

    return-object p0
.end method

.method public getSupportCoverSyncPage()Z
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getSupportLoopPage()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->supportLoopPage:Z

    return p0
.end method

.method public getSyncOnGuideCountKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuideCountKey:Ljava/lang/String;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewTag()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTopMarginForSyncOnGuide()I
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p0

    return p0
.end method

.method public getViewHolder(I)Landroidx/recyclerview/widget/t2;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getVisibleChildrenRange()Lan/c;
    .locals 7

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v3

    invoke-virtual {v3}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-static {v2, v1}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v5

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_0

    :cond_1
    new-instance p0, Lan/c;

    invoke-direct {p0, v0, v4}, Lan/c;-><init>(II)V

    return-object p0
.end method

.method public final getVisibleCount()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    return p0
.end method

.method public final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {v0, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0
.end method

.method public final hideHintPages(Z)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isShowingHintPages:Z

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->hideHintPages(ZI)V

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    const/4 v0, 0x0

    aput v0, p1, v0

    const/4 v1, 0x1

    .line 4
    aput v0, p1, v1

    .line 5
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pullingPagesAnim:Landroid/animation/ObjectAnimator;

    if-eqz p0, :cond_1

    .line 6
    invoke-virtual {p0}, Landroid/animation/Animator;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/animation/Animator;->cancel()V

    :cond_1
    return-void
.end method

.method public insertNavigatePageEventLog(Z)V
    .locals 0

    return-void
.end method

.method public isCandidatePage(I)Z
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    rem-int/2addr p1, p0

    if-nez p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isCoverSyncedDisplay()Z
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isDragging()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isDragging:Z

    return p0
.end method

.method public isGridState()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final isMultiSelectMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isMultiSelectMode:Z

    return p0
.end method

.method public final isNextPageValid()Z
    .locals 1

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->nextPage:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isPageScrolling()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling:Z

    return p0
.end method

.method public final isRtl()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    return p0
.end method

.method public isScrollCandidatePage(I)Z
    .locals 2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    sub-int/2addr v0, v1

    if-eq p1, v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->isCandidatePage(I)Z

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

.method public final isScrolledInDragState()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolledInDragState:Z

    return p0
.end method

.method public final isScrolling()Z
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageScrolls:[I

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    array-length v2, v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v3

    if-gt v2, v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v2

    aget v0, v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result p0

    if-eq v0, p0, :cond_1

    const/4 p0, 0x1

    move v1, p0

    :cond_1
    :goto_0
    return v1
.end method

.method public final isScrollingForLooping()Z
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageScrolls:[I

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    array-length v2, v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v3

    if-gt v2, v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result p0

    invoke-virtual {v3}, Landroid/view/View;->getTranslationX()F

    move-result v3

    float-to-int v3, v3

    sub-int/2addr p0, v3

    aget v0, v0, v2

    if-eq v0, p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    return v1
.end method

.method public isValidCellLayoutRank()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isValidCellLayoutRank:Lum/c;

    return-object p0
.end method

.method public isValidToDrawChild()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isValidToDrawChild:Lum/c;

    return-object p0
.end method

.method public final isVisibleScreen(I)Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    if-gt v0, p1, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int/2addr v0, p0

    const/4 p0, 0x1

    sub-int/2addr v0, p0

    if-gt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final loadComplete()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->loadComplete()V

    return-void
.end method

.method public needToResetTranslationX()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public needToSyncOnGuide(Landroid/content/Context;)Z
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSyncOnGuideCountKey()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSyncOnGuideCountKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getSyncOnGuideCount(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    const/4 p1, 0x3

    if-ge p0, p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    return v1
.end method

.method public observePageMoved(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 3

    const-string v0, "parentHoney"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getMovePage()Landroidx/lifecycle/LiveData;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/FastRecyclerView$observePageMoved$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/FastRecyclerView$observePageMoved$1;-><init>(Lcom/honeyspace/ui/common/FastRecyclerView;)V

    new-instance p0, Lcom/honeyspace/ui/common/d;

    const/4 v2, 0x0

    invoke-direct {p0, v2, v1}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v0, p1, p0}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 3

    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getLoading()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/FastRecyclerView$onAttachedToWindow$1;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView$onAttachedToWindow$1;-><init>(Lcom/honeyspace/ui/common/FastRecyclerView;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onEndPageScrolling()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->onCurrentPageCallback:Lum/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->onCurrentPageCallback:Lum/a;

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->onTransitionEndCallbackCancellable:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->onTransitionEndCallbackCancellable:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isAddWidgetState()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v0

    const/4 v2, 0x1

    and-int/2addr v0, v2

    const/16 v3, 0x9

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    move v3, v4

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    neg-float v0, v0

    const/16 v3, 0xa

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    move v7, v3

    move v3, v0

    move v0, v7

    :goto_0
    cmpg-float v5, v0, v4

    if-nez v5, :cond_2

    move v6, v2

    goto :goto_1

    :cond_2
    move v6, v1

    :goto_1
    if-eqz v6, :cond_4

    cmpg-float v6, v3, v4

    if-nez v6, :cond_3

    move v6, v2

    goto :goto_2

    :cond_3
    move v6, v1

    :goto_2
    if-nez v6, :cond_9

    :cond_4
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz p1, :cond_5

    if-ltz v5, :cond_6

    cmpg-float p1, v3, v4

    if-gez p1, :cond_7

    goto :goto_3

    :cond_5
    cmpl-float p1, v0, v4

    if-gtz p1, :cond_6

    cmpl-float p1, v3, v4

    if-lez p1, :cond_7

    :cond_6
    :goto_3
    move v1, v2

    :cond_7
    if-eqz v1, :cond_8

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollRight()Z

    goto :goto_4

    :cond_8
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollLeft()Z

    :goto_4
    return v2

    :cond_9
    invoke-super {p0, p1}, Landroid/view/View;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 3

    if-eqz p1, :cond_0

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PAGE_LEFT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->removeAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)Z

    :cond_0
    if-eqz p1, :cond_1

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PAGE_RIGHT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->removeAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)Z

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-nez v0, :cond_2

    if-eqz p1, :cond_7

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PAGE_RIGHT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_0

    :cond_2
    if-ne v0, v1, :cond_7

    if-eqz p1, :cond_7

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PAGE_LEFT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v2

    sub-int/2addr v2, v1

    if-ne v0, v2, :cond_5

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-nez v0, :cond_4

    if-eqz p1, :cond_7

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PAGE_LEFT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_0

    :cond_4
    if-ne v0, v1, :cond_7

    if-eqz p1, :cond_7

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PAGE_RIGHT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_0

    :cond_5
    if-eqz p1, :cond_6

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PAGE_LEFT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_6
    if-eqz p1, :cond_7

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PAGE_RIGHT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_7
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    return-void
.end method

.method public onInterceptHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isMoveMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v0

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onInterceptTouchEvent() event.action="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", x: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->infoCompat(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    if-gtz v1, :cond_2

    const-string p1, "onInterceptTouchEvent() return by childCount 0"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_2
    const/4 v1, 0x1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_3

    move v3, v1

    goto :goto_2

    :cond_3
    move v3, v2

    :goto_2
    if-eqz v3, :cond_4

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->initTouchPoint(Landroid/view/MotionEvent;)V

    :cond_4
    iget-object v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v3

    if-eqz v3, :cond_5

    const-string p1, "onInterceptTouchEvent() return by isOnStateTransition"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_5
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->addMovementForVelocity(Landroid/view/MotionEvent;)V

    const/4 v3, 0x2

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-ne v4, v3, :cond_6

    move v4, v1

    goto :goto_3

    :cond_6
    move v4, v2

    :goto_3
    if-eqz v4, :cond_7

    iget-boolean v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling:Z

    if-eqz v4, :cond_7

    const-string p1, "onInterceptTouchEvent() return by isPageScrolling is true"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_7
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_8
    if-nez v0, :cond_9

    goto :goto_4

    :cond_9
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v3, :cond_b

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPointerId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    return v2

    :cond_a
    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateIsBeingDraggedOnTouchDown(Landroid/view/MotionEvent;)V

    goto :goto_8

    :cond_b
    :goto_4
    if-nez v0, :cond_c

    goto :goto_6

    :cond_c
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v1, :cond_d

    :goto_5
    move v2, v1

    goto :goto_7

    :cond_d
    :goto_6
    if-nez v0, :cond_e

    goto :goto_7

    :cond_e
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v3, 0x3

    if-ne p1, v3, :cond_f

    goto :goto_5

    :cond_f
    :goto_7
    if-eqz v2, :cond_10

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetTouchState()V

    goto :goto_8

    :cond_10
    if-nez v0, :cond_11

    goto :goto_8

    :cond_11
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    :cond_12
    :goto_8
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling:Z

    if-eqz p1, :cond_13

    const-string v0, "onInterceptTouchEvent() by isPageScrolling"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_13
    return p1
.end method

.method public onLayout(ZIIII)V
    .locals 14

    move-object v8, p0

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    invoke-virtual {v0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v10, 0x0

    move v3, v10

    move v11, v3

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v12, 0x1

    if-eqz v0, :cond_1

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v13, v3, 0x1

    if-ltz v3, :cond_0

    move-object v1, v0

    check-cast v1, Landroid/view/View;

    move-object v0, p0

    move v2, v11

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/FastRecyclerView;->setChildLayout(Landroid/view/View;IIIIII)V

    add-int/2addr v11, v12

    move v3, v13

    goto :goto_0

    :cond_0
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->setPageScrolls()Z

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateMinAndMaxScrollX()V

    iget-boolean v1, v8, Lcom/honeyspace/ui/common/FastRecyclerView;->firstLayout:Z

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    iget v2, v8, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-ltz v2, :cond_2

    if-ge v2, v1, :cond_2

    move v1, v12

    goto :goto_1

    :cond_2
    move v1, v10

    :goto_1
    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCurrentPageScroll()V

    iput-boolean v10, v8, Lcom/honeyspace/ui/common/FastRecyclerView;->firstLayout:Z

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/OverScroller;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_4

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCurrentPageOnLayout()V

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAllowExtraTranslationX()Z

    move-result v0

    if-eqz v0, :cond_5

    iget v0, v8, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    if-le v0, v12, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildScaleX()F

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->setExtraTranslationXToScaledChildren(F)V

    :cond_5
    return-void
.end method

.method public onMeasure(II)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {v0, p1}, Landroid/view/View;->getDefaultSize(II)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getSuggestedMinimumHeight()I

    move-result v1

    invoke-static {v1, p2}, Landroid/view/View;->getDefaultSize(II)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setMeasuredDimension(II)V

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->setChildMeasure(II)V

    return-void
.end method

.method public onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onStartPageScrolling()V
    .locals 0

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 13

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v0

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onTouchEvent() event.action="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", x: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->infoCompat(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    if-gtz v1, :cond_2

    const-string v0, "onTouchEvent() return by childCount 0"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v1

    const/4 v7, 0x1

    if-eqz v1, :cond_3

    const-string v0, "onTouchEvent() return by isOnStateTransition"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v7

    :cond_3
    iget-boolean v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->suppressLayout:Z

    if-eqz v1, :cond_4

    const-string v0, "onTouchEvent() return by suppressLayout"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_4
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->addMovementForVelocity(Landroid/view/MotionEvent;)V

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_5
    if-nez v0, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_7

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->processDownMotionEvent(Landroid/view/MotionEvent;)V

    goto/16 :goto_12

    :cond_7
    :goto_2
    const-string v8, ")"

    const-string v9, ", "

    const-string v10, "("

    const/4 v1, 0x0

    if-nez v0, :cond_8

    goto/16 :goto_4

    :cond_8
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_c

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling:Z

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "scroll: motion event> "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " , "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->infoCompat(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/TouchPointRecorder;->getLastX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v0, v3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/TouchPointRecorder;->getLastY()F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->totalMotion:F

    add-float/2addr v3, v0

    iput v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->totalMotion:F

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {v3, v4, v5}, Lcom/honeyspace/ui/common/TouchPointRecorder;->updateLast(FF)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "scroll: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->infoCompat(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x4d

    invoke-direct {p0, v4, v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateTouchPosLog(CLjava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getDvfsManager()Lcom/honeyspace/common/boost/DvfsManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/boost/DvfsManager;->boostPageSwipe()V

    float-to-int v3, v0

    int-to-float v4, v3

    sub-float v4, v0, v4

    iget v5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->lastMotionRemainder:F

    add-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v6, v6, v8

    if-ltz v6, :cond_9

    float-to-int v4, v5

    int-to-float v6, v4

    sub-float/2addr v5, v6

    iput v5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->lastMotionRemainder:F

    add-int/2addr v3, v4

    goto :goto_3

    :cond_9
    iget v5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->lastMotionRemainder:F

    add-float/2addr v5, v4

    iput v5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->lastMotionRemainder:F

    :goto_3
    cmpg-float v0, v0, v1

    if-nez v0, :cond_a

    move v2, v7

    :cond_a
    if-nez v2, :cond_22

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v0

    if-nez v0, :cond_22

    invoke-direct {p0, v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollBy(I)V

    goto/16 :goto_12

    :cond_b
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateIsBeingDraggedOnTouchDown(Landroid/view/MotionEvent;)V

    goto/16 :goto_12

    :cond_c
    :goto_4
    if-nez v0, :cond_d

    goto/16 :goto_e

    :cond_d
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v7, :cond_1a

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_19

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->moveVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getMaximumVelocity()I

    move-result v3

    int-to-float v3, v3

    const/16 v4, 0x3e8

    invoke-virtual {v0, v4, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    :cond_e
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->moveVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_f

    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPointerId:I

    invoke-virtual {v0, v3}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    goto :goto_5

    :cond_f
    move v0, v1

    :goto_5
    iget-object v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->moveVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v3, :cond_10

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v3

    goto :goto_6

    :cond_10
    move v3, v1

    :goto_6
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->flingThresholdVelocity:I

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_11

    move v3, v7

    goto :goto_7

    :cond_11
    move v3, v2

    :goto_7
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/TouchPointRecorder;->getDeltaX()F

    move-result v4

    iget v5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    invoke-direct {p0, v5}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_12

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    goto :goto_8

    :cond_12
    move v5, v2

    :goto_8
    int-to-float v5, v5

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v6

    mul-float/2addr v6, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v5

    float-to-int v6, v6

    invoke-direct {p0, v5, v6}, Lcom/honeyspace/ui/common/FastRecyclerView;->isSignificantMove(FI)Z

    move-result v5

    iget-boolean v6, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isDragging:Z

    if-eqz v6, :cond_13

    iget v6, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPointerId:I

    if-nez v6, :cond_13

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->hideHintPages(Z)V

    :cond_13
    iget-object v6, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->moveVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v6, :cond_14

    invoke-virtual {v6}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v6

    float-to-int v6, v6

    goto :goto_9

    :cond_14
    move v6, v2

    :goto_9
    iget-boolean v11, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v11, :cond_15

    cmpl-float v4, v4, v1

    if-lez v4, :cond_16

    goto :goto_a

    :cond_15
    cmpg-float v4, v4, v1

    if-gez v4, :cond_16

    :goto_a
    move v4, v7

    goto :goto_b

    :cond_16
    move v4, v2

    :goto_b
    if-eqz v11, :cond_17

    cmpl-float v0, v0, v1

    if-lez v0, :cond_18

    goto :goto_c

    :cond_17
    cmpg-float v0, v0, v1

    if-gez v0, :cond_18

    :goto_c
    move v11, v7

    goto :goto_d

    :cond_18
    move v11, v2

    :goto_d
    const/4 v12, 0x0

    move-object v0, p0

    move v1, v6

    move v2, v5

    move v5, v11

    move v6, v12

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPageForLooping(IZZZZZ)V

    :cond_19
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TouchHistory "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x55

    invoke-direct {p0, v1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateTouchPosLog(CLjava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->printTouchPosLog()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetTouchState()V

    goto/16 :goto_12

    :cond_1a
    :goto_e
    if-nez v0, :cond_1b

    goto :goto_f

    :cond_1b
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_22

    :goto_f
    if-nez v0, :cond_1c

    goto :goto_10

    :cond_1c
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_22

    :goto_10
    if-nez v0, :cond_1d

    goto :goto_11

    :cond_1d
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_20

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling:Z

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onTouchEvent(MotionEvent.ACTION_CANCEL) isPageScrolling: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isScrolling: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling:Z

    if-nez v0, :cond_1e

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result v0

    if-eqz v0, :cond_1f

    :cond_1e
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getDestinationPage()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPageImmediately(I)V

    :cond_1f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x43

    invoke-direct {p0, v1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateTouchPosLog(CLjava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->printTouchPosLog()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetTouchState()V

    goto :goto_12

    :cond_20
    :goto_11
    if-nez v0, :cond_21

    goto :goto_12

    :cond_21
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    :cond_22
    :goto_12
    return v7
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .locals 1

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PAGE_LEFT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getId()I

    move-result v0

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollLeft()Z

    goto :goto_0

    :cond_0
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_PAGE_RIGHT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getId()I

    move-result v0

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollRight()Z

    :cond_1
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public postResetOverScroll()V
    .locals 0

    return-void
.end method

.method public final removeObservePageMoved(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 1

    const-string v0, "parentHoney"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getMovePage()Landroidx/lifecycle/LiveData;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public removeView(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->removeView(Landroid/view/View;Z)V

    return-void
.end method

.method public final removeView(Landroid/view/View;Z)V
    .locals 1

    .line 2
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    .line 3
    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->removeViewAt(I)V

    if-eqz p2, :cond_1

    .line 4
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result p2

    if-le p2, p1, :cond_1

    .line 5
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollablePage(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->setCurrentPage(I)V

    :cond_1
    return-void
.end method

.method public removeViewAt(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updatePageCount(I)V

    return-void
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result p2

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-eq p2, v0, :cond_0

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->setCurrentPage(I)V

    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p1

    if-ltz p1, :cond_1

    iget p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-eq p1, p2, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->isInTouchMode()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    :cond_1
    return-void
.end method

.method public final resetScroll()V
    .locals 4

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    invoke-virtual {v0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageScrolls:[I

    if-eqz v0, :cond_2

    array-length v1, v0

    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-gt v1, v2, :cond_1

    array-length v0, v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "resetScroll() pageScrolls.size: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", currentPage: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    aget v1, v0, v2

    const/4 v2, 0x0

    invoke-super {p0, v1, v2}, Landroid/view/View;->scrollTo(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v1

    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    aget v2, v0, v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/util/OverScroller;->setCurrX(I)V

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    aget v0, v0, v1

    iput v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->unboundedScroll:I

    :cond_2
    :goto_1
    return-void
.end method

.method public final resetTransitionEffect()V
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildScaleX()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p0, v0}, Landroid/view/View;->setPivotX(F)V

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    invoke-virtual {p0, v0}, Landroid/view/View;->setPivotY(F)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    return-void
.end method

.method public final scrollLeft()Z
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final scrollRight()Z
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final setAdapter(Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter<",
            "Landroidx/recyclerview/widget/t2;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->adapter:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->dataObserver:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewDataObserver;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->unregisterAdapterDataObserver(Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;)V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    if-eqz p1, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    invoke-direct {p0, v1, v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->removeViewHolder(IZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->adapter:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    if-eqz p1, :cond_3

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->dataObserver:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewDataObserver;

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->registerAdapterDataObserver(Lcom/honeyspace/ui/common/FastRecyclerViewAdapterDataObserver;)V

    :cond_3
    return-void
.end method

.method public setChildLayoutInMultiCellLayout(Landroid/view/View;IIIII)V
    .locals 5

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    iget v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int/lit8 v3, v2, -0x1

    mul-int/2addr v3, v1

    sub-int/2addr v0, v3

    div-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    add-int/2addr v1, p2

    mul-int v2, p3, v0

    add-int/2addr v2, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int v4, p4, v3

    add-int/lit8 v4, v4, -0x1

    div-int/2addr v4, v3

    mul-int/2addr v4, v1

    add-int/2addr v4, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    add-int/2addr v1, p5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p5

    add-int/2addr p5, p2

    add-int/lit8 p3, p3, 0x1

    mul-int/2addr p3, v0

    add-int/2addr p3, p5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    iget p5, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int/2addr p4, p5

    add-int/lit8 p4, p4, -0x1

    div-int/2addr p4, p5

    mul-int/2addr p4, p2

    add-int/2addr p4, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p0

    sub-int/2addr p6, p0

    invoke-virtual {p1, v4, v1, p4, p6}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method public setChildLayoutInSingleCellLayout(Landroid/view/View;IIIII)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    add-int/2addr v1, p3

    mul-int/2addr p2, v0

    add-int/2addr v1, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p3

    add-int/2addr p3, p4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p4

    sub-int/2addr p5, p4

    add-int/2addr p5, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p0

    sub-int/2addr p6, p0

    invoke-virtual {p1, v1, p3, p5, p6}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method public setChildMeasure(II)V
    .locals 1

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    invoke-static {v0, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewGroup;->measureChildren(II)V

    return-void
.end method

.method public final setCurrentPage(I)V
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/OverScroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->abortScrollerAnimation(Z)V

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->validateNewPage(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v0, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setCurrentPage() currentPage: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCurrentPageScroll()V

    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateCurrentPage(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isNextPageValid()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateNextPage(I)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setCurrentPageCallback()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/FastRecyclerView$setCurrentPageCallback$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/FastRecyclerView$setCurrentPageCallback$1;-><init>(Lcom/honeyspace/ui/common/FastRecyclerView;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->onCurrentPageCallback:Lum/a;

    return-void
.end method

.method public final setDragging(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isDragging:Z

    return-void
.end method

.method public final setFrViewModel(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V
    .locals 1

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->frViewModel:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$integer;->config_pageSnapAnimationDuration:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->setPageSnapAnimationDuration(I)V

    return-void
.end method

.method public final setInsets(Landroid/graphics/Rect;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->insets:Landroid/graphics/Rect;

    return-void
.end method

.method public setLayout()V
    .locals 0

    return-void
.end method

.method public final setLayoutStyle(Lcom/honeyspace/ui/common/model/LayoutStyle;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->layoutStyle:Lcom/honeyspace/ui/common/model/LayoutStyle;

    return-void
.end method

.method public final setMultiSelectMode(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isMultiSelectMode:Z

    return-void
.end method

.method public final setOverScrollEndJob(Lkotlinx/coroutines/Job;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->overScrollEndJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setPageSpacing(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageSpacing:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public final setScrolledInDragState(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolledInDragState:Z

    return-void
.end method

.method public setSupportLoopPage(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->supportLoopPage:Z

    return-void
.end method

.method public final setVisibleCount(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    return-void
.end method

.method public final showHintPages(Z)V
    .locals 9

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getHintPageWidth()F

    move-result v0

    neg-float v0, v0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getHintPageWidth()F

    move-result v0

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->setHintPagesExtraWidth()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object v5

    const/4 v6, 0x0

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    const/4 v3, 0x0

    aget v1, v1, v3

    int-to-float v1, v1

    add-float v7, v0, v1

    const/4 v8, 0x1

    move-object v3, p0

    move v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/ui/common/FastRecyclerView;->animateTranslationPage(ZLandroid/view/View;FFZ)V

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v3

    sub-int/2addr v3, v2

    if-ge v1, v3, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int/2addr v1, v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v3

    if-ge v1, v3, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    iget v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->visibleCount:I

    add-int/2addr v1, v3

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageAt(I)Landroid/view/View;

    move-result-object v5

    const/4 v6, 0x0

    neg-float v0, v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->hintPageExtraWidth:[I

    aget v1, v1, v2

    int-to-float v1, v1

    sub-float v7, v0, v1

    const/4 v8, 0x1

    move-object v3, p0

    move v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/ui/common/FastRecyclerView;->animateTranslationPage(ZLandroid/view/View;FFZ)V

    :cond_2
    return-void
.end method

.method public showScrollHintOnDragOver(FLcom/honeyspace/ui/common/CellLayout;)V
    .locals 0

    const-string p0, "cellLayout"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final skipScroll()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPointerId:I

    return-void
.end method

.method public final snapToPage(I)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageSnapDuration()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(II)V

    return-void
.end method

.method public final snapToPage(II)V
    .locals 2

    .line 2
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->validateNewPage(I)I

    move-result p1

    .line 3
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildOffsetForLooping(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 4
    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->unboundedScroll:I

    sub-int/2addr v0, v1

    .line 5
    invoke-direct {p0, p1, v0, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(III)V

    return-void
.end method

.method public snapToPageForRemoveView(I)V
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-eq p1, v0, :cond_1

    :cond_0
    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-ge p1, v0, :cond_2

    :cond_1
    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    add-int/lit8 p1, p1, -0x1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(II)V

    :cond_2
    return-void
.end method

.method public suppressLayout(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->suppressLayout:Z

    return-void
.end method

.method public updateCellLayoutAlphaInSelectMode(II)V
    .locals 0

    .line 1
    return-void
.end method

.method public updateCellLayoutAlphaInSelectMode(Z)V
    .locals 0

    .line 2
    return-void
.end method

.method public final updateCurrentPageScroll()V
    .locals 5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    if-ge v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v0

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollToWithOverScroll(I)V

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->needToUpdateScrollerX:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->pageScrolls:[I

    if-eqz v1, :cond_3

    array-length v3, v1

    iget v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    if-gt v3, v4, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v3

    iget v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->currentPage:I

    aget v1, v1, v4

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/util/OverScroller;->setCurrX(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/OverScroller;->getCurrX()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "set Scroller.currX: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v2, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->needToUpdateScrollerX:Z

    :cond_3
    :goto_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/OverScroller;->getCurrX()I

    move-result v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/OverScroller;->getCurrX()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/ui/common/util/OverScroller;->startScroll(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->forceFinishScroller()V

    return-void
.end method

.method public updateDragPageBackgroundAlpha(II)V
    .locals 0

    return-void
.end method

.method public updateIsBeingDraggedOnTouchDown(Landroid/view/MotionEvent;)V
    .locals 8

    const-string v0, "ev"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchPointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/TouchPointRecorder;->getLastX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/honeyspace/ui/common/TouchPointRecorder;->updateLast(FF)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/TouchPointRecorder;->getDeltaX()F

    move-result v1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryTouchRecorder()Lcom/honeyspace/ui/common/TouchPointRecorder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/TouchPointRecorder;->getDeltaY()F

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPrimaryDirection(FF)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-int v1, v1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getTouchSlop()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPagingTouchSlop()I

    move-result v2

    :cond_1
    iget v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->touchSlopScale:F

    int-to-float v2, v2

    mul-float/2addr v4, v2

    invoke-static {v4}, Ltm/a;->m0(F)I

    move-result v2

    const/4 v4, 0x1

    if-le v1, v2, :cond_2

    move v3, v4

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "("

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0x4d

    invoke-direct {p0, v2, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateTouchPosLog(CLjava/lang/String;)V

    if-eqz v3, :cond_6

    const-string p1, "startScroll"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/16 p1, 0x53

    const-string v2, ""

    invoke-direct {p0, p1, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateTouchPosLog(CLjava/lang/String;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling:Z

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->onStartPageScrolling()V

    invoke-direct {p0, v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCellLayoutAlpha(Z)V

    :cond_3
    iput-boolean v4, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling:Z

    iget p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->totalMotion:F

    int-to-float v1, v1

    add-float/2addr p1, v1

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->totalMotion:F

    const/4 p1, 0x0

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->lastMotionRemainder:F

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getDvfsManager()Lcom/honeyspace/common/boost/DvfsManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/boost/DvfsManager;->boostPageSwipe()V

    sget-object p1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result p1

    if-nez p1, :cond_4

    move-object p1, p0

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_5

    float-to-int v0, v0

    invoke-direct {p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollBy(I)V

    :cond_5
    sget-object p1, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->OPEN_ALL_APPS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p1, v0}, Lcom/honeyspace/common/performance/JankWrapper;->cancel(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    invoke-super {p0, v4}, Landroid/view/ViewGroup;->requestDisallowInterceptTouchEvent(Z)V

    :cond_6
    return-void
.end method

.method public updateScrollingInDragState()V
    .locals 0

    return-void
.end method

.method public final updateSyncOnGuideAfterPagedAdded()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/honeyspace/ui/common/SyncOnGuide;->onNewPageAdded(Landroid/content/Context;Lcom/honeyspace/common/utils/CoverSyncHelper;I)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    :cond_1
    return-void
.end method

.method public final updateSyncOnGuideCount()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->needToSyncOnGuide(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSyncOnGuideCountKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getSyncOnGuideCount(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    add-int/2addr v0, v3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSyncOnGuideCountKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v3, p0, v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->setSyncOnGuideCount(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/SyncOnGuide;->removeViewFromParent()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->syncOnGuide:Lcom/honeyspace/ui/common/SyncOnGuide;

    :cond_1
    :goto_0
    return-void
.end method

.method public final updateViewByChildLayoutScaleChanged(F)V
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildScaleX()F

    move-result v1

    cmpg-float v0, v1, v0

    if-nez v0, :cond_1

    move v2, v3

    :cond_1
    if-nez v2, :cond_2

    iput-boolean v3, p0, Lcom/honeyspace/ui/common/FastRecyclerView;->needToUpdateScrollerX:Z

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildScaleX()F

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "set needToUpdateScrollerX, scale: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", childScaleX: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    return-void
.end method
