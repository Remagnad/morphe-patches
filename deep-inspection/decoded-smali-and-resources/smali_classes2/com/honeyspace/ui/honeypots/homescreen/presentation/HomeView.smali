.class public final Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/drag/DragAnimationOperator;
.implements Lcom/honeyspace/ui/common/ScreenView;
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final synthetic s:I


# instance fields
.field public accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public contextPopupMenu:Lxb/a;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public deXModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Ljava/lang/String;

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final h:Ljava/util/ArrayList;

.field public honeyPotScope:Lkotlinx/coroutines/CoroutineScope;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public i:Lcom/honeyspace/ui/common/touch/TouchController;

.field public j:Lcom/honeyspace/sdk/HoneyScreen;

.field public k:Landroid/view/GestureDetector;

.field public l:Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper;

.field public locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public m:Lum/c;

.field public n:Landroid/animation/AnimatorSet;

.field public navigationModeSource:Lcom/honeyspace/sdk/NavigationModeSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final o:Landroid/graphics/PointF;

.field public final p:Ljava/util/ArrayList;

.field public pageOverlayMover:Lvb/h;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public pageReorder:Lcom/honeyspace/ui/common/pagereorder/PageReorder;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public q:Z

.field public quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public r:Lum/c;

.field public resizableFrameHolder:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public sPayHandler:Lcom/honeyspace/ui/common/SPayHandler;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public saLogging:Lcom/honeyspace/common/log/SALogging;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "HomeView"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->e:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->h:Ljava/util/ArrayList;

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->o:Landroid/graphics/PointF;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->p:Ljava/util/ArrayList;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->q:Z

    return-void
.end method

.method public static a(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Landroid/view/View;Landroid/graphics/PointF;ZLcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;FFLandroid/graphics/PointF;Landroid/graphics/PointF;Landroid/animation/ValueAnimator;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$dragView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$startTargetPoint"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$parent"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$targetCenterPointF"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDragLocationPointF()Landroid/graphics/PointF;

    move-result-object p0

    instance-of v0, p1, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v0, :cond_1

    iget p7, p0, Landroid/graphics/PointF;->x:F

    iget p8, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr p7, p8

    invoke-virtual {p9}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p8

    mul-float/2addr p8, p7

    if-eqz p3, :cond_0

    invoke-virtual {p4}, Landroid/view/View;->getWidth()I

    move-result p3

    int-to-float p3, p3

    add-float/2addr p5, p8

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p4

    int-to-float p4, p4

    add-float/2addr p5, p4

    sub-float/2addr p3, p5

    neg-float p3, p3

    goto :goto_0

    :cond_0
    add-float p3, p5, p8

    :goto_0
    invoke-virtual {p1, p3}, Landroid/view/View;->setTranslationX(F)V

    iget p0, p0, Landroid/graphics/PointF;->y:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    sub-float/2addr p0, p2

    invoke-virtual {p9}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p2

    mul-float/2addr p2, p0

    add-float/2addr p2, p6

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_2

    :cond_1
    if-eqz p7, :cond_2

    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v0, p7, Landroid/graphics/PointF;->x:F

    add-float/2addr p2, v0

    iput p2, p0, Landroid/graphics/PointF;->x:F

    iget p2, p0, Landroid/graphics/PointF;->y:F

    iget p7, p7, Landroid/graphics/PointF;->y:F

    add-float/2addr p2, p7

    iput p2, p0, Landroid/graphics/PointF;->y:F

    :cond_2
    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget p7, p8, Landroid/graphics/PointF;->x:F

    sub-float/2addr p2, p7

    sub-float/2addr p2, p5

    invoke-virtual {p9}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p7

    mul-float/2addr p7, p2

    if-eqz p3, :cond_3

    invoke-virtual {p4}, Landroid/view/View;->getWidth()I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p5, p7

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p3

    int-to-float p3, p3

    add-float/2addr p5, p3

    sub-float/2addr p2, p5

    neg-float p2, p2

    goto :goto_1

    :cond_3
    add-float p2, p5, p7

    :goto_1
    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationX(F)V

    iget p0, p0, Landroid/graphics/PointF;->y:F

    iget p2, p8, Landroid/graphics/PointF;->y:F

    sub-float/2addr p0, p2

    sub-float/2addr p0, p6

    invoke-virtual {p9}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p2

    mul-float/2addr p2, p0

    add-float/2addr p2, p6

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    :goto_2
    return-void
.end method

.method public static b(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragVIProvider;Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Landroid/graphics/PointF;ZLcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Landroid/graphics/PointF;Landroid/animation/ValueAnimator;)V
    .locals 2

    const-string v0, "$dragView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$dragScale"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$targetCenterPointF"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$parent"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragVIProvider;->getFromValueF()F

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragVIProvider;->getFromValueF()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragVIProvider;->getToValueF()F

    move-result p1

    sub-float/2addr v1, p1

    invoke-virtual {p7}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr p1, v1

    sub-float/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleY(F)V

    invoke-direct {p2}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDragLocationPointF()Landroid/graphics/PointF;

    move-result-object p1

    if-eqz p6, :cond_0

    iget p2, p1, Landroid/graphics/PointF;->x:F

    iget p7, p6, Landroid/graphics/PointF;->x:F

    add-float/2addr p2, p7

    iput p2, p1, Landroid/graphics/PointF;->x:F

    iget p2, p1, Landroid/graphics/PointF;->y:F

    iget p6, p6, Landroid/graphics/PointF;->y:F

    add-float/2addr p2, p6

    iput p2, p1, Landroid/graphics/PointF;->y:F

    :cond_0
    iget p2, p1, Landroid/graphics/PointF;->x:F

    iget p6, p3, Landroid/graphics/PointF;->x:F

    sub-float/2addr p2, p6

    if-eqz p4, :cond_1

    invoke-virtual {p5}, Landroid/view/View;->getWidth()I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p5

    int-to-float p5, p5

    add-float/2addr p5, p2

    sub-float/2addr p4, p5

    neg-float p2, p4

    :cond_1
    invoke-virtual {p0, p2}, Landroid/view/View;->setTranslationX(F)V

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget p2, p3, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, p2

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public static final synthetic c(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    return-void
.end method

.method private final getDragLocationPointF()Landroid/graphics/PointF;
    .locals 2

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object p0

    iget p0, p0, Landroid/graphics/PointF;->y:F

    invoke-direct {v0, v1, p0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method


# virtual methods
.method public final d(Z)V
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->h:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lzb/l;

    if-eqz v2, :cond_0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const/4 v0, 0x1

    xor-int/2addr p1, v0

    if-eqz p1, :cond_6

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lzb/l;

    if-eqz v2, :cond_2

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lzb/l;

    invoke-virtual {p0}, Lzb/l;->a()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lzb/l;->b()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    iget-object p0, p0, Lzb/l;->u:Lvb/d;

    if-eqz p0, :cond_5

    invoke-interface {p0, v0}, Lvb/d;->e(Z)V

    goto :goto_2

    :cond_5
    const-string p0, "minusOnePageMover"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_6
    :goto_2
    return-void
.end method

.method public final dispatchDragEvent(Landroid/view/DragEvent;)Z
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchDragEvent(Landroid/view/DragEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getQuickOptionUtil()Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->handleKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object p0

    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-static {p0, v0, p1, v0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->clearResizeFrameIfExists$default(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Ljava/lang/String;ILjava/lang/Object;)V

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    sget-object v2, Lcom/honeyspace/ui/common/util/MotionEventUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/MotionEventUtils;

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/util/MotionEventUtils;->isSPenButtonPressed(Landroid/view/MotionEvent;)Z

    move-result v2

    if-ne v2, v0, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_1

    const-string p1, "dispatchTouchEvent return SPen button pressed"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->isDragAnimRunning()Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/PointF;->set(FF)V

    :cond_2
    const-string v2, "honeyScreen"

    const/4 v3, 0x0

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v4

    and-int/lit16 v4, v4, 0x3002

    const/16 v5, 0x1002

    if-ne v4, v5, :cond_7

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v4

    if-ne v4, v0, :cond_7

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v4, :cond_7

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v4, :cond_3

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/HomeScreen$Transition;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Transition;

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_1

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_4
    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->m:Lum/c;

    if-eqz v4, :cond_5

    new-instance v5, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-interface {v4, v5}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_2

    :cond_5
    const-string p0, "isTapVacantCell"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_6
    :goto_2
    move v4, v0

    goto :goto_3

    :cond_7
    move v4, v1

    :goto_3
    if-eqz v4, :cond_e

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz v4, :cond_c

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getDOUBLE_TAP_TO_SLEEP()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eqz v4, :cond_c

    :goto_4
    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v4, :cond_b

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v4, :cond_9

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/HomeScreen$Transition;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Transition;

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_5

    :cond_9
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_a
    :goto_5
    move v4, v0

    goto :goto_6

    :cond_b
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_c
    move v4, v1

    :goto_6
    if-eqz v4, :cond_e

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->k:Landroid/view/GestureDetector;

    if-eqz v4, :cond_d

    invoke-virtual {v4, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v4

    if-eqz v4, :cond_e

    move v4, v0

    goto :goto_7

    :cond_d
    const-string p0, "gestureDetector"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_e
    move v4, v1

    :goto_7
    if-ne v4, v0, :cond_f

    move v4, v0

    goto :goto_8

    :cond_f
    move v4, v1

    :goto_8
    if-eqz v4, :cond_10

    const-string p1, "dispatchTouchEvent return by double tap"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v0

    :cond_10
    if-eqz p1, :cond_11

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-nez v4, :cond_11

    move v4, v0

    goto :goto_9

    :cond_11
    move v4, v1

    :goto_9
    if-eqz v4, :cond_12

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    if-eqz v4, :cond_12

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getLocatedAppBouncing()Lcom/honeyspace/ui/common/LocatedAppBouncing;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/LocatedAppBouncing;->resetLocatedApp()V

    :cond_12
    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    if-eqz v4, :cond_15

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getQuickOptionUtil()Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v4, p1, v1, v5, v3}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->handleTouchEvent$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Landroid/view/MotionEvent;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->isWidgetResizeShowing()Z

    move-result v2

    if-eqz v2, :cond_14

    if-eqz p1, :cond_13

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-ne v2, v0, :cond_13

    goto :goto_a

    :cond_13
    move v0, v1

    :goto_a
    if-nez v0, :cond_14

    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    goto :goto_b

    :cond_14
    const-string p1, "dispatchTouchEvent return by quick option touch"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_b
    return v1

    :cond_15
    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v4, :cond_18

    if-eqz v4, :cond_17

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_16

    goto :goto_c

    :cond_16
    move v0, v1

    :goto_c
    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getContextPopupMenu()Lxb/a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "event"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, v0, Lxb/a;->j:Landroid/view/MotionEvent;

    goto :goto_d

    :cond_17
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_18
    :goto_d
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final e(Landroid/view/View;Landroid/graphics/PointF;Lcom/honeyspace/ui/common/drag/DragVIProvider;Landroid/graphics/PointF;)Landroid/animation/ValueAnimator;
    .locals 12

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/drag/DragVIProvider;->getDuration()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/drag/DragVIProvider;->getInterpolator()Landroid/view/animation/PathInterpolator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    move v8, v2

    new-instance v1, Lra/d;

    const/4 v11, 0x1

    move-object v3, v1

    move-object v4, p1

    move-object v5, p3

    move-object v6, p0

    move-object v7, p2

    move-object v9, p0

    move-object/from16 v10, p4

    invoke-direct/range {v3 .. v11}, Lra/d;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragVIProvider;Landroid/widget/FrameLayout;Landroid/graphics/PointF;ZLandroid/widget/FrameLayout;Landroid/graphics/PointF;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final f()V
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->h:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lzb/l;

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lzb/l;

    if-eqz v2, :cond_2

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lzb/l;

    iget-object p0, p0, Lzb/l;->u:Lvb/d;

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lvb/d;->onDestroy()V

    goto :goto_2

    :cond_4
    const-string p0, "minusOnePageMover"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_5
    :goto_2
    return-void
.end method

.method public final finish()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->n:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_0
    return-void
.end method

.method public final g()V
    .locals 11

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "display"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.hardware.display.DisplayManager"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0}, Landroid/hardware/display/DisplayManager;->semCheckScreenSharingSupported()I

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Landroid/hardware/display/DisplayManager;->semGetWifiDisplayStatus()Landroid/hardware/display/SemWifiDisplayStatus;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/hardware/display/SemWifiDisplayStatus;->getActiveDisplayState()I

    move-result v1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-ne v1, v2, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    if-eqz v1, :cond_4

    invoke-virtual {v0}, Landroid/hardware/display/DisplayManager;->semGetWifiDisplayStatus()Landroid/hardware/display/SemWifiDisplayStatus;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/hardware/display/SemWifiDisplayStatus;->getConnectedState()I

    move-result v0

    if-nez v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v3

    :goto_2
    if-ne v0, v2, :cond_3

    goto :goto_3

    :cond_3
    move v2, v3

    :goto_3
    if-eqz v2, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDeXModeHelper()Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->getCurrentMode()Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$DUAL;

    if-nez v0, :cond_4

    const-string v0, "show black screen with double tap"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.android.smartmirroring.controller.SHOW_BLACK_SCREEN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_4

    :cond_4
    const-string v0, "go to sleep with double tap"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->l:Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper;->goToSleep()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string p0, "context"

    invoke-static {v2, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "101"

    const-string v4, "1047"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :goto_4
    return-void

    :cond_5
    const-string p0, "powerManagerWrapper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "accessibilityUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getContextPopupMenu()Lxb/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->contextPopupMenu:Lxb/a;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "contextPopupMenu"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getDeXModeHelper()Lcom/honeyspace/common/utils/ClassicDexModeHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->deXModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "deXModeHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getDefaultDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "defaultDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getDownTouchRawPos()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->o:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "globalSettingsDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeyPotScope:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyPotScope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyScreenManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeySharedData"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneyWindowController()Lcom/honeyspace/sdk/HoneyWindowController;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyWindowController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getLocatedAppBouncing()Lcom/honeyspace/ui/common/LocatedAppBouncing;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "locatedAppBouncing"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getNavigationModeSource()Lcom/honeyspace/sdk/NavigationModeSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->navigationModeSource:Lcom/honeyspace/sdk/NavigationModeSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "navigationModeSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getNavigationSizeSource()Lcom/honeyspace/common/utils/NavigationSizeSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "navigationSizeSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getPageOverlayMover()Lvb/h;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->pageOverlayMover:Lvb/h;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "pageOverlayMover"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getPageReorder()Lcom/honeyspace/ui/common/pagereorder/PageReorder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->pageReorder:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "pageReorder"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "preferenceDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getQuickOptionUtil()Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "quickOptionUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->resizableFrameHolder:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "resizableFrameHolder"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSPayHandler()Lcom/honeyspace/ui/common/SPayHandler;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->sPayHandler:Lcom/honeyspace/ui/common/SPayHandler;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "sPayHandler"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getShowWidgetList()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->r:Lum/c;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "showWidgetList"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final h()V
    .locals 5

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->h:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lzb/l;

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    const/4 v1, 0x1

    xor-int/2addr p0, v1

    if-eqz p0, :cond_4

    const/4 p0, 0x0

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lzb/l;

    iget-object v3, v2, Lzb/l;->y:Ljava/lang/String;

    const-string v4, "com.google.android.googlequicksearchbox"

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Lzb/l;->a()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move v1, p0

    :goto_1
    if-eqz v1, :cond_4

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lzb/l;

    iget-object p0, p0, Lzb/l;->u:Lvb/d;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Lvb/d;->f()V

    goto :goto_2

    :cond_3
    const-string p0, "minusOnePageMover"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_4
    :goto_2
    return-void
.end method

.method public final i()V
    .locals 11

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->h:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lzb/l;

    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lzb/l;

    if-eqz v2, :cond_2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lzb/l;

    invoke-virtual {p0}, Lzb/l;->a()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lzb/l;->b()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lzb/l;->j:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    iget-object v0, p0, Lzb/l;->u:Lvb/d;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lvb/d;->c()V

    iget-object v0, p0, Lzb/l;->C:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/common/log/SALogging;

    iget-object v2, p0, Lzb/l;->e:Landroid/content/Context;

    const-string v3, "101"

    const-string v4, "1062"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_2

    :cond_5
    const-string p0, "minusOnePageMover"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_6
    :goto_2
    return-void
.end method

.method public final isDragAnimRunning()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->n:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isHomeScreenView()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final isHotSeatPotView()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/ScreenView$DefaultImpls;->isHotSeatPotView(Lcom/honeyspace/ui/common/ScreenView;)Z

    move-result p0

    return p0
.end method

.method public final isWorkspacePotView()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/ScreenView$DefaultImpls;->isWorkspacePotView(Lcom/honeyspace/ui/common/ScreenView;)Z

    move-result p0

    return p0
.end method

.method public final onAttachedToWindow()V
    .locals 4

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->h:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lzb/l;

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lzb/l;

    if-eqz v2, :cond_2

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lzb/l;

    iget-object p0, p0, Lzb/l;->u:Lvb/d;

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lvb/d;->onAttachedToWindow()V

    goto :goto_2

    :cond_4
    const-string p0, "minusOnePageMover"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_5
    :goto_2
    return-void
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    sget-object v2, Lcom/honeyspace/ui/common/util/MotionEventUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/MotionEventUtils;

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/util/MotionEventUtils;->isSPenButtonPressed(Landroid/view/MotionEvent;)Z

    move-result v2

    if-ne v2, v1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-eqz v2, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->i:Lcom/honeyspace/ui/common/touch/TouchController;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "findControllerToHandleTouch ev = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->resizableFrameHolder:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    const-string v4, "founded touch controller : "

    if-eqz v3, :cond_4

    sget-object v3, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->isWidgetResizeShowing()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->getWidgetResizeFrameTouchController()Lcom/honeyspace/ui/common/touch/TouchController;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {v3, p1}, Lcom/honeyspace/ui/common/touch/TouchController;->onControllerInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    goto :goto_1

    :cond_2
    move v3, v0

    :goto_1
    if-eqz v3, :cond_3

    move v3, v1

    goto :goto_2

    :cond_3
    move v3, v0

    :goto_2
    if-eqz v3, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->getWidgetResizeFrameTouchController()Lcom/honeyspace/ui/common/touch/TouchController;

    move-result-object v2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->h:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/touch/TouchController;

    invoke-interface {v5, p1}, Lcom/honeyspace/ui/common/touch/TouchController;->onControllerInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v6

    if-eqz v6, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v2, v5

    :cond_6
    :goto_3
    iput-object v2, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->i:Lcom/honeyspace/ui/common/touch/TouchController;

    if-eqz v2, :cond_7

    move p1, v1

    goto :goto_4

    :cond_7
    move p1, v0

    :goto_4
    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq p0, p1, :cond_9

    :cond_8
    move v0, v1

    :cond_9
    return v0
.end method

.method public final onLayout(ZIIII)V
    .locals 9

    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v8, Lxb/f;

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lxb/f;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;ZIIII)V

    const-string p0, "HomeView onLayout"

    invoke-virtual {v0, p0, v8}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->i:Lcom/honeyspace/ui/common/touch/TouchController;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onTouch event = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", Touch controller: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->i:Lcom/honeyspace/ui/common/touch/TouchController;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/honeyspace/ui/common/touch/TouchController;->onControllerTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    :goto_1
    return p0
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->q:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->p:Ljava/util/ArrayList;

    goto :goto_0

    :cond_0
    sget-object v0, Lnm/o;->e:Lnm/o;

    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemGestureExclusionRects(Ljava/util/List;)V

    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    return-void
.end method

.method public final setAccessibilityUtils(Lcom/honeyspace/common/utils/AccessibilityUtils;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-void
.end method

.method public final setContextPopupMenu(Lxb/a;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->contextPopupMenu:Lxb/a;

    return-void
.end method

.method public final setDeXModeHelper(Lcom/honeyspace/common/utils/ClassicDexModeHelper;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->deXModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    return-void
.end method

.method public final setDefaultDispatcher(Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-void
.end method

.method public final setDisallowBackGesture(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->q:Z

    return-void
.end method

.method public final setGlobalSettingsDataSource(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-void
.end method

.method public final setHoneyPotScope(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeyPotScope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public final setHoneyScreenManager(Lcom/honeyspace/sdk/HoneyScreenManager;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-void
.end method

.method public final setHoneySharedData(Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    return-void
.end method

.method public final setHoneyWindowController(Lcom/honeyspace/sdk/HoneyWindowController;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    return-void
.end method

.method public final setLocatedAppBouncing(Lcom/honeyspace/ui/common/LocatedAppBouncing;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    return-void
.end method

.method public final setNavigationModeSource(Lcom/honeyspace/sdk/NavigationModeSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->navigationModeSource:Lcom/honeyspace/sdk/NavigationModeSource;

    return-void
.end method

.method public final setNavigationSizeSource(Lcom/honeyspace/common/utils/NavigationSizeSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    return-void
.end method

.method public final setPageOverlayMover(Lvb/h;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->pageOverlayMover:Lvb/h;

    return-void
.end method

.method public final setPageReorder(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->pageReorder:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    return-void
.end method

.method public final setPreferenceDataSource(Lcom/honeyspace/sdk/source/PreferenceDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-void
.end method

.method public final setQuickOptionUtil(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    return-void
.end method

.method public final setResizableFrameHolder(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->resizableFrameHolder:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    return-void
.end method

.method public final setSPayHandler(Lcom/honeyspace/ui/common/SPayHandler;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->sPayHandler:Lcom/honeyspace/ui/common/SPayHandler;

    return-void
.end method

.method public final setSaLogging(Lcom/honeyspace/common/log/SALogging;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->saLogging:Lcom/honeyspace/common/log/SALogging;

    return-void
.end method

.method public final setShowWidgetList(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->r:Lum/c;

    return-void
.end method

.method public final startDrag(Ljava/util/ArrayList;FLum/a;)V
    .locals 22

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p3

    const-string v0, "dragItems"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "updateDragAndDrop"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 v14, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_0

    :cond_1
    move-object v0, v14

    :goto_0
    const/4 v15, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getMultiSelectMode()Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v0

    if-ne v0, v15, :cond_2

    move v0, v15

    goto :goto_1

    :cond_2
    move v0, v13

    :goto_1
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v15, :cond_3

    if-nez v0, :cond_3

    move/from16 v16, v15

    goto :goto_2

    :cond_3
    move/from16 v16, v13

    :goto_2
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    const/4 v2, 0x0

    const/4 v9, 0x2

    invoke-static {v1, v0, v2, v9, v14}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->getShadowPosition$default(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;FFILjava/lang/Object;)Ljava/util/List;

    move-result-object v8

    new-instance v7, Landroid/animation/AnimatorSet;

    invoke-direct {v7}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-static/range {p1 .. p1}, Lnm/m;->Q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    move v0, v13

    :goto_4
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v18, v0, 0x1

    if-ltz v0, :cond_d

    move-object v6, v1

    check-cast v6, Landroid/view/View;

    new-array v1, v9, [I

    invoke-virtual {v6, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v5, Landroid/graphics/PointF;

    invoke-direct {v5}, Landroid/graphics/PointF;-><init>()V

    instance-of v2, v6, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;

    if-eqz v2, :cond_6

    move-object v2, v6

    check-cast v2, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;

    invoke-interface {v2}, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;->getCenterPosition()Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3, v2}, Landroid/graphics/PointF;-><init>(Landroid/graphics/Point;)V

    goto :goto_5

    :cond_6
    new-instance v3, Landroid/graphics/PointF;

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v14, v4

    invoke-direct {v3, v2, v14}, Landroid/graphics/PointF;-><init>(FF)V

    :goto_5
    iget v2, v3, Landroid/graphics/PointF;->x:F

    iput v2, v5, Landroid/graphics/PointF;->x:F

    iget v2, v3, Landroid/graphics/PointF;->y:F

    iput v2, v5, Landroid/graphics/PointF;->y:F

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v15

    sub-int/2addr v2, v0

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v2, :cond_7

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    move-object v14, v0

    goto :goto_6

    :cond_7
    const/4 v14, 0x0

    :goto_6
    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    move/from16 v4, p2

    invoke-virtual {v6, v4}, Landroid/view/View;->setElevation(F)V

    invoke-virtual {v10, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    instance-of v0, v6, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_8

    move-object v0, v6

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_7

    :cond_8
    const/4 v0, 0x0

    :goto_7
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->onStartDragAnimation()V

    :cond_9
    new-array v0, v9, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    sget-object v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->getDuration()J

    move-result-wide v9

    invoke-virtual {v3, v9, v10}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragTransition;->getInterpolator()Landroid/view/animation/PathInterpolator;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    aget v0, v1, v13

    int-to-float v9, v0

    aget v0, v1, v15

    int-to-float v10, v0

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDragLocationPointF()Landroid/graphics/PointF;

    move-result-object v20

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    if-ne v0, v15, :cond_a

    move/from16 v21, v15

    goto :goto_8

    :cond_a
    move/from16 v21, v13

    :goto_8
    new-instance v2, Lxb/c;

    move-object v0, v2

    move-object/from16 v1, p0

    move-object v13, v2

    move-object v2, v6

    move-object v15, v3

    move-object/from16 v3, v20

    move/from16 v4, v21

    move-object/from16 v20, v5

    move-object/from16 v5, p0

    move-object v11, v6

    move v6, v9

    move-object v9, v7

    move v7, v10

    move-object v10, v8

    move-object v8, v14

    move-object/from16 v21, v10

    const/16 v19, 0x2

    move-object v10, v9

    move-object/from16 v9, v20

    invoke-direct/range {v0 .. v9}, Lxb/c;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Landroid/view/View;Landroid/graphics/PointF;ZLcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;FFLandroid/graphics/PointF;Landroid/graphics/PointF;)V

    invoke-virtual {v15, v13}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object v0, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleDown;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleDown;

    move-object/from16 v2, v20

    invoke-virtual {v1, v11, v2, v0, v14}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->e(Landroid/view/View;Landroid/graphics/PointF;Lcom/honeyspace/ui/common/drag/DragVIProvider;Landroid/graphics/PointF;)Landroid/animation/ValueAnimator;

    move-result-object v0

    sget-object v3, Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragVIProvider$DragScaleUp;

    invoke-virtual {v1, v11, v2, v3, v14}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->e(Landroid/view/View;Landroid/graphics/PointF;Lcom/honeyspace/ui/common/drag/DragVIProvider;Landroid/graphics/PointF;)Landroid/animation/ValueAnimator;

    move-result-object v2

    instance-of v3, v11, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-nez v3, :cond_c

    if-eqz v16, :cond_b

    goto :goto_9

    :cond_b
    invoke-virtual {v10, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->getStartDelay()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Landroid/animation/AnimatorSet$Builder;->after(J)Landroid/animation/AnimatorSet$Builder;

    move-result-object v3

    invoke-virtual {v3, v15}, Landroid/animation/AnimatorSet$Builder;->after(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {v10, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet$Builder;->after(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_a

    :cond_c
    :goto_9
    invoke-virtual {v10, v15}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :goto_a
    move-object/from16 v11, p1

    move-object v7, v10

    move/from16 v0, v18

    move/from16 v9, v19

    move-object/from16 v8, v21

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    move-object v10, v1

    goto/16 :goto_4

    :cond_d
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_e
    move-object v1, v10

    move-object v10, v7

    new-instance v0, Lr8/h;

    const/4 v2, 0x3

    move-object/from16 v3, p1

    invoke-direct {v0, v1, v12, v2, v3}, Lr8/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v10, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v10}, Landroid/animation/AnimatorSet;->start()V

    iput-object v10, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->n:Landroid/animation/AnimatorSet;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - visibility:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", alpha:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
