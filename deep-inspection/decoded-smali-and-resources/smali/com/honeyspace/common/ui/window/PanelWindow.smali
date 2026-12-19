.class public abstract Lcom/honeyspace/common/ui/window/PanelWindow;
.super Landroid/view/ContextThemeWrapper;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/LifecycleOwner;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/ui/window/PanelWindow$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/ui/window/PanelWindow$Companion;

.field public static final DEFAULT_FLAG:I = 0x40028

.field public static final DEFAULT_FORMAT:I = -0x3

.field public static final DEFAULT_GRAVITY:I = 0x800055

.field public static final DEFAULT_HEIGHT:I = -0x2

.field public static final DEFAULT_TYPE:I = 0x7d8

.field public static final DEFAULT_WIDTH:I = -0x2

.field public static final REPOSITION_DURATION:J = 0xfaL


# instance fields
.field private final _viewModelStore:Landroidx/lifecycle/ViewModelStore;

.field private configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

.field private contentView:Landroid/view/View;

.field private final context:Landroid/content/Context;

.field private final defaultGravity:Z

.field private extras:Landroid/os/Bundle;

.field private final flags:I

.field private final height:I

.field private final layoutParams:Landroid/view/WindowManager$LayoutParams;

.field private final lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

.field private name:Ljava/lang/String;

.field private final outsideTouchDismiss:Z

.field public outsideTouchHandler:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final panelWindowConfigCallback:Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;

.field public rootView:Landroid/view/ViewGroup;

.field private final stateChangeListener:Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;

.field private final width:I

.field private final windowManager$delegate:Lmm/d;

.field protected windowPosition:Landroid/graphics/Point;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/ui/window/PanelWindow$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/ui/window/PanelWindow$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/ui/window/PanelWindow;->Companion:Lcom/honeyspace/common/ui/window/PanelWindow$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIIZZLandroid/view/WindowManager$LayoutParams;Z)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "layoutParams"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p6, :cond_0

    const p6, 0x1030128

    goto :goto_0

    :cond_0
    const p6, 0x103012b

    .line 6
    :goto_0
    invoke-direct {p0, p1, p6}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 7
    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->context:Landroid/content/Context;

    .line 8
    iput p2, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->width:I

    .line 9
    iput p3, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->height:I

    .line 10
    iput p4, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->flags:I

    .line 11
    iput-boolean p5, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->defaultGravity:Z

    .line 12
    iput-object p7, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    .line 13
    iput-boolean p8, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->outsideTouchDismiss:Z

    .line 14
    new-instance p1, Landroidx/lifecycle/ViewModelStore;

    invoke-direct {p1}, Landroidx/lifecycle/ViewModelStore;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->_viewModelStore:Landroidx/lifecycle/ViewModelStore;

    const-string p1, "Anonymous"

    .line 15
    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->name:Ljava/lang/String;

    .line 16
    new-instance p1, Lcom/honeyspace/common/ui/window/PanelWindow$windowManager$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/ui/window/PanelWindow$windowManager$2;-><init>(Lcom/honeyspace/common/ui/window/PanelWindow;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->windowManager$delegate:Lmm/d;

    .line 17
    new-instance p1, Landroidx/lifecycle/LifecycleRegistry;

    invoke-direct {p1, p0}, Landroidx/lifecycle/LifecycleRegistry;-><init>(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    .line 18
    new-instance p1, Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;-><init>(Lcom/honeyspace/common/ui/window/PanelWindow;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->panelWindowConfigCallback:Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;

    .line 19
    new-instance p1, Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;-><init>(Lcom/honeyspace/common/ui/window/PanelWindow;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->stateChangeListener:Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;IIIZZLandroid/view/WindowManager$LayoutParams;ZILkotlin/jvm/internal/f;)V
    .locals 10

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x2

    const/4 v2, -0x2

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, p2

    :goto_0
    and-int/lit8 v3, v0, 0x4

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v2, p3

    :goto_1
    and-int/lit8 v3, v0, 0x8

    if-eqz v3, :cond_2

    const v3, 0x40028

    goto :goto_2

    :cond_2
    move v3, p4

    :goto_2
    and-int/lit8 v4, v0, 0x10

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    move v4, v5

    goto :goto_3

    :cond_3
    move v4, p5

    :goto_3
    and-int/lit8 v6, v0, 0x20

    const/4 v7, 0x1

    if-eqz v6, :cond_4

    .line 1
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v6, v6, 0x30

    const/16 v8, 0x20

    if-ne v6, v8, :cond_5

    move v5, v7

    goto :goto_4

    :cond_4
    move/from16 v5, p6

    :cond_5
    :goto_4
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_6

    .line 2
    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    const/16 v8, 0x7d8

    const/4 v9, -0x3

    move-object p2, v6

    move p3, v1

    move p4, v2

    move p5, v8

    move/from16 p6, v3

    move/from16 p7, v9

    invoke-direct/range {p2 .. p7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 3
    invoke-virtual {v6, v7}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsIgnoringVisibility(Z)V

    if-eqz v4, :cond_7

    const v8, 0x800055

    .line 4
    iput v8, v6, Landroid/view/WindowManager$LayoutParams;->gravity:I

    goto :goto_5

    :cond_6
    move-object/from16 v6, p7

    :cond_7
    :goto_5
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_8

    goto :goto_6

    :cond_8
    move/from16 v7, p8

    :goto_6
    move-object p2, p0

    move-object p3, p1

    move p4, v1

    move p5, v2

    move/from16 p6, v3

    move/from16 p7, v4

    move/from16 p8, v5

    move-object/from16 p9, v6

    move/from16 p10, v7

    .line 5
    invoke-direct/range {p2 .. p10}, Lcom/honeyspace/common/ui/window/PanelWindow;-><init>(Landroid/content/Context;IIIZZLandroid/view/WindowManager$LayoutParams;Z)V

    return-void
.end method

.method public static synthetic a(Landroid/view/WindowManager$LayoutParams;Landroid/graphics/Point;Landroid/graphics/Point;Lcom/honeyspace/common/ui/window/PanelWindow;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/ui/window/PanelWindow;->animateToNewPosition$lambda$1(Landroid/view/WindowManager$LayoutParams;Landroid/graphics/Point;Landroid/graphics/Point;Lcom/honeyspace/common/ui/window/PanelWindow;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static final synthetic access$getConfigChecker$p(Lcom/honeyspace/common/ui/window/PanelWindow;)Lcom/honeyspace/common/utils/ConfigChecker;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

    return-object p0
.end method

.method public static final synthetic access$getPanelWindowConfigCallback$p(Lcom/honeyspace/common/ui/window/PanelWindow;)Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->panelWindowConfigCallback:Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;

    return-object p0
.end method

.method public static final synthetic access$getStateChangeListener$p(Lcom/honeyspace/common/ui/window/PanelWindow;)Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->stateChangeListener:Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;

    return-object p0
.end method

.method public static final synthetic access$setLifecycle(Lcom/honeyspace/common/ui/window/PanelWindow;Landroidx/lifecycle/Lifecycle$Event;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->setLifecycle(Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method

.method private final animateToNewPosition()V
    .locals 8

    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getWindowPosition()Landroid/graphics/Point;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    new-instance v3, Landroid/graphics/Point;

    iget v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v4, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-direct {v3, v0, v4}, Landroid/graphics/Point;-><init>(II)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "animateToNewPosition - from "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " to "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "HoneySpacePanelWindow"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x40

    invoke-virtual {v1, v0}, Landroid/view/WindowManager$LayoutParams;->semAddPrivateFlags(I)V

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v6

    const-wide/16 v4, 0xfa

    invoke-virtual {v6, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v7, Lcom/honeyspace/common/ui/window/a;

    const/4 v5, 0x0

    move-object v0, v7

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/common/ui/window/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v6, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lcom/honeyspace/common/ui/window/PanelWindow$animateToNewPosition$$inlined$doOnEnd$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/common/ui/window/PanelWindow$animateToNewPosition$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/common/ui/window/PanelWindow;)V

    invoke-virtual {v6, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static final animateToNewPosition$lambda$1(Landroid/view/WindowManager$LayoutParams;Landroid/graphics/Point;Landroid/graphics/Point;Lcom/honeyspace/common/ui/window/PanelWindow;Landroid/animation/ValueAnimator;)V
    .locals 3

    const-string v0, "$params"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$prevPosition"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$currPosition"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "animation"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget v2, p2, Landroid/graphics/Point;->x:I

    sub-int/2addr v2, v1

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {v2}, Ltm/a;->m0(F)I

    move-result v2

    add-int/2addr v2, v1

    iput v2, p0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget p2, p2, Landroid/graphics/Point;->y:I

    sub-int/2addr p2, p1

    int-to-float p2, p2

    mul-float/2addr p2, v0

    invoke-static {p2}, Ltm/a;->m0(F)I

    move-result p2

    add-int/2addr p2, p1

    iput p2, p0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {p3}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p3}, Lcom/honeyspace/common/ui/window/PanelWindow;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-virtual {p3}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object p2

    invoke-interface {p1, p2, p0}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->cancel()V

    :goto_0
    return-void
.end method

.method private final detachChild()V
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    return-void
.end method

.method private final getWindowManager()Landroid/view/WindowManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->windowManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    return-object p0
.end method

.method private final setLifecycle(Landroidx/lifecycle/Lifecycle$Event;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method


# virtual methods
.method public final attach()V
    .locals 3

    const-string v0, "HoneySpacePanelWindow"

    const-string v1, "PanelWindow Attached"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    iget-boolean v0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->outsideTouchDismiss:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/common/ui/window/PanelWindow$attach$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/common/ui/window/PanelWindow$attach$1;-><init>(Lcom/honeyspace/common/ui/window/PanelWindow;)V

    invoke-static {v0, v1}, Lcom/honeyspace/common/ui/window/PanelWindowKt;->access$setOutSideTouchListener(Landroid/view/View;Lum/a;)V

    :cond_0
    sget-object v0, Landroidx/lifecycle/Lifecycle$Event;->ON_RESUME:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->setLifecycle(Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method

.method public create()V
    .locals 3

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/honeyspace/common/R$layout;->panel_main:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/honeyspace/common/R$id;->container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "from(this)\n            .\u2026dViewById(R.id.container)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->setRootView(Landroid/view/ViewGroup;)V

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->stateChangeListener:Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->panelWindowConfigCallback:Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;

    invoke-virtual {p0, v0}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    sget-object v0, Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->setLifecycle(Landroidx/lifecycle/Lifecycle$Event;)V

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->onCreate(Landroid/view/ViewGroup;)V

    new-instance v0, Lcom/honeyspace/common/utils/ConfigChecker;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    const-string v2, "resources.configuration"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/ConfigChecker;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

    return-void
.end method

.method public destroy()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {v0}, Landroidx/lifecycle/LifecycleRegistry;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->DESTROYED:Landroidx/lifecycle/Lifecycle$State;

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;-><init>(Lcom/honeyspace/common/ui/window/PanelWindow;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public detach()V
    .locals 5

    const-string v0, "PanelWindow Detached"

    const-string v1, "HoneySpacePanelWindow"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v2, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "rootView destroyed - "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    :try_start_0
    invoke-direct {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-static {v0}, Lk9/c;->S0(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sget-object v0, Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->setLifecycle(Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getExtras()Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->extras:Landroid/os/Bundle;

    return-object p0
.end method

.method public getLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method public getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    return-object p0
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final getOutsideTouchHandler()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->outsideTouchHandler:Lum/a;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "outsideTouchHandler"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getRootView()Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->rootView:Landroid/view/ViewGroup;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "rootView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getWindowPosition()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->windowPosition:Landroid/graphics/Point;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "windowPosition"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public hide()V
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Landroidx/lifecycle/Lifecycle$Event;->ON_START:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->setLifecycle(Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    const-string p0, "newConfig"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onCreate(Landroid/view/ViewGroup;)V
    .locals 0

    const-string p0, "root"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public onWindowAttached()V
    .locals 0

    return-void
.end method

.method public onWindowDetached()V
    .locals 0

    return-void
.end method

.method public final recreate()V
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->onCreate(Landroid/view/ViewGroup;)V

    invoke-direct {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->animateToNewPosition()V

    :cond_0
    return-void
.end method

.method public final setContentView(Landroid/view/View;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->contentView:Landroid/view/View;

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->contentView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    const-string p0, "contentView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final setExtras(Landroid/os/Bundle;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->extras:Landroid/os/Bundle;

    return-void
.end method

.method public final setName(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->name:Ljava/lang/String;

    return-void
.end method

.method public final setOutsideTouchHandler(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->outsideTouchHandler:Lum/a;

    return-void
.end method

.method public final setRootView(Landroid/view/ViewGroup;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->rootView:Landroid/view/ViewGroup;

    return-void
.end method

.method public setWindowPosition(Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->windowPosition:Landroid/graphics/Point;

    return-void
.end method

.method public show()V
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    sget-object v0, Landroidx/lifecycle/Lifecycle$Event;->ON_RESUME:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->setLifecycle(Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method

.method public final updatePosition()V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
