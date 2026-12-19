.class public final Lcom/honeyspace/transition/floating/FloatingIconView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.implements Lcom/honeyspace/transition/floating/FloatingView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/floating/FloatingIconView$Companion;,
        Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;
    }
.end annotation


# static fields
.field private static final CAMERA_PACKAGE_NAME:Ljava/lang/String; = "com.sec.android.app.camera"

.field public static final Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

.field private static final LIMIT_SHADOW_SIZE:I = 0x3e8

.field private static final NO_TARGET_HEIGHT_RATIO:F = 0.8f

.field private static final NO_TARGET_ICON_SIZE:F = 150.0f

.field private static final NO_TARGET_WIDTH_RATIO:F = 0.5f

.field public static final SHAPE_PROGRESS_DURATION:F = 0.1f

.field private static adaptiveAnimAllowed:Z

.field private static isHorizontalIcon:Z

.field private static final viewCache$delegate:Lmm/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/d;"
        }
    .end annotation
.end field


# instance fields
.field private final _finalPosition:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private animator:Landroid/animation/Animator;

.field private btvDrawable:Landroid/view/View;

.field private clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

.field private endRunnable:Ljava/lang/Runnable;

.field private fakeAdaptiveAnimAllowed:Z

.field private final finalPosition:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private isAdaptiveAnim:Z

.field private isOpening:Z

.field private isSuspended:Z

.field private final openThemeDataSource$delegate:Lmm/d;

.field private originalIcon:Landroid/view/View;

.field private positionOut:Landroid/graphics/RectF;

.field private sp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    sget-object v0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$viewCache$2;->INSTANCE:Lcom/honeyspace/transition/floating/FloatingIconView$Companion$viewCache$2;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/transition/floating/FloatingIconView;->viewCache$delegate:Lmm/d;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attrs"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 5
    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/transition/floating/FloatingIconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 6
    new-instance v7, Lcom/honeyspace/transition/floating/ClipIconView;

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/transition/floating/ClipIconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V

    iput-object v7, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    .line 7
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->btvDrawable:Landroid/view/View;

    .line 8
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 9
    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 10
    invoke-virtual {p0, v0}, Landroid/view/View;->setWillNotDraw(Z)V

    return-void

    :cond_0
    const-string p0, "clipIconView"

    .line 11
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attrs"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 2
    new-instance p2, Lcom/honeyspace/transition/floating/FloatingIconView$openThemeDataSource$2;

    invoke-direct {p2, p1}, Lcom/honeyspace/transition/floating/FloatingIconView$openThemeDataSource$2;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->openThemeDataSource$delegate:Lmm/d;

    .line 3
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->_finalPosition:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 4
    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->finalPosition:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public static final synthetic access$finish(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/ViewGroup;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/floating/FloatingIconView;->finish(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public static final synthetic access$getAdaptiveAnimAllowed$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/transition/floating/FloatingIconView;->adaptiveAnimAllowed:Z

    return v0
.end method

.method public static final synthetic access$getClipIconView$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Lcom/honeyspace/transition/floating/ClipIconView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    return-object p0
.end method

.method public static final synthetic access$getOriginalIcon$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->originalIcon:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$getSp$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->sp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    return-object p0
.end method

.method public static final synthetic access$getViewCache$delegate$cp()Lmm/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/floating/FloatingIconView;->viewCache$delegate:Lmm/d;

    return-object v0
.end method

.method public static final synthetic access$get_finalPosition$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->_finalPosition:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$isHorizontalIcon$cp()Z
    .locals 1

    sget-boolean v0, Lcom/honeyspace/transition/floating/FloatingIconView;->isHorizontalIcon:Z

    return v0
.end method

.method public static final synthetic access$isSuspended$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isSuspended:Z

    return p0
.end method

.method public static final synthetic access$matchPositionOf(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/View;Landroid/view/View;ZLandroid/graphics/RectF;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/honeyspace/transition/floating/FloatingIconView;->matchPositionOf(Landroid/view/View;Landroid/view/View;ZLandroid/graphics/RectF;I)V

    return-void
.end method

.method public static final synthetic access$recycle(Lcom/honeyspace/transition/floating/FloatingIconView;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingIconView;->recycle()V

    return-void
.end method

.method public static final synthetic access$setAdaptiveAnimAllowed$cp(Z)V
    .locals 0

    sput-boolean p0, Lcom/honeyspace/transition/floating/FloatingIconView;->adaptiveAnimAllowed:Z

    return-void
.end method

.method public static final synthetic access$setFakeAdaptiveAnimAllowed(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/View;Landroid/content/ComponentName;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/floating/FloatingIconView;->setFakeAdaptiveAnimAllowed(Landroid/view/View;Landroid/content/ComponentName;)V

    return-void
.end method

.method public static final synthetic access$setHorizontalIcon$cp(Z)V
    .locals 0

    sput-boolean p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isHorizontalIcon:Z

    return-void
.end method

.method public static final synthetic access$setIcon(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/drawable/Drawable;ILcom/honeyspace/sdk/transition/AnimatableIconView;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/transition/floating/FloatingIconView;->setIcon(Landroid/graphics/drawable/Drawable;ILcom/honeyspace/sdk/transition/AnimatableIconView;)V

    return-void
.end method

.method public static final synthetic access$setIsAdaptiveAnim(Lcom/honeyspace/transition/floating/FloatingIconView;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/floating/FloatingIconView;->setIsAdaptiveAnim(Z)V

    return-void
.end method

.method public static final synthetic access$setOpening$p(Lcom/honeyspace/transition/floating/FloatingIconView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isOpening:Z

    return-void
.end method

.method public static final synthetic access$setOriginalIcon$p(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->originalIcon:Landroid/view/View;

    return-void
.end method

.method public static final synthetic access$setPositionOut$p(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->positionOut:Landroid/graphics/RectF;

    return-void
.end method

.method public static final synthetic access$setSp$p(Lcom/honeyspace/transition/floating/FloatingIconView;Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->sp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    return-void
.end method

.method public static final synthetic access$setSuspended$p(Lcom/honeyspace/transition/floating/FloatingIconView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isSuspended:Z

    return-void
.end method

.method private final finish(Landroid/view/ViewGroup;)V
    .locals 1

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingIconView;->recycle()V

    sget-object p1, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getViewCache()Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object p1

    sget v0, Lcom/honeyspace/transition/R$layout;->floating_icon_view:I

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/transition/utils/ViewCache;->recycleView(ILandroid/view/View;)V

    return-void
.end method

.method private final getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->openThemeDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    return-object p0
.end method

.method private final isFakeAdaptiveExceptionalApp(Landroid/content/ComponentName;)Z
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string p1, "com.sec.android.app.camera"

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final matchPositionOf(Landroid/view/View;Landroid/view/View;ZLandroid/graphics/RectF;I)V
    .locals 6

    sget-object v0, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->access$getLocationBoundsForView(Lcom/honeyspace/transition/floating/FloatingIconView$Companion;Landroid/view/View;Landroid/view/View;ZLandroid/graphics/RectF;I)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p4}, Landroid/graphics/RectF;->width()F

    move-result p2

    invoke-static {p2}, Ltm/a;->m0(F)I

    move-result p2

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p3

    invoke-static {p3}, Ltm/a;->m0(F)I

    move-result p3

    invoke-direct {p1, p2, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p4, p1}, Lcom/honeyspace/transition/floating/FloatingIconView;->updatePosition(Landroid/graphics/RectF;Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    const/4 p3, 0x0

    if-eqz p2, :cond_1

    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    iget p5, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v0, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    const/4 v1, 0x3

    invoke-direct {p4, p5, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->btvDrawable:Landroid/view/View;

    if-eqz p0, :cond_0

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    iget p3, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget p1, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-direct {p2, p3, p1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_0
    const-string p0, "btvDrawable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p3

    :cond_1
    const-string p0, "clipIconView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p3
.end method

.method private final recycle()V
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->positionOut:Landroid/graphics/RectF;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->originalIcon:Landroid/view/View;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isOpening:Z

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->endRunnable:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/honeyspace/transition/floating/ClipIconView;->recycle()V

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->btvDrawable:Landroid/view/View;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v1, v1, v2}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;-><init>(IIZF)V

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->sp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    return-void

    :cond_0
    const-string p0, "btvDrawable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    const-string p0, "clipIconView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method private final setFakeAdaptiveAnimAllowed(Landroid/view/View;Landroid/content/ComponentName;)V
    .locals 1

    sget-boolean v0, Lcom/honeyspace/transition/floating/FloatingIconView;->adaptiveAnimAllowed:Z

    if-eqz v0, :cond_0

    invoke-direct {p0, p2}, Lcom/honeyspace/transition/floating/FloatingIconView;->isFakeAdaptiveExceptionalApp(Landroid/content/ComponentName;)Z

    move-result p2

    if-nez p2, :cond_0

    instance-of p1, p1, Lcom/honeyspace/sdk/transition/FolderView;

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingIconView;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultIconTheme()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->fakeAdaptiveAnimAllowed:Z

    return-void
.end method

.method private final setIcon(Landroid/graphics/drawable/Drawable;ILcom/honeyspace/sdk/transition/AnimatableIconView;)V
    .locals 11

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    const/4 v1, 0x0

    const-string v10, "clipIconView"

    if-eqz v2, :cond_7

    iget-boolean v6, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isOpening:Z

    iget-boolean v7, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isAdaptiveAnim:Z

    iget-boolean v8, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->fakeAdaptiveAnimAllowed:Z

    invoke-interface {p3}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->isSuppliedIcon()Z

    move-result v9

    move-object v3, p1

    move v4, p2

    move-object v5, v0

    invoke-virtual/range {v2 .. v9}, Lcom/honeyspace/transition/floating/ClipIconView;->setIcon(Landroid/graphics/drawable/Drawable;ILandroid/view/ViewGroup$MarginLayoutParams;ZZZZ)V

    iget-boolean p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isAdaptiveAnim:Z

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->fakeAdaptiveAnimAllowed:Z

    if-eqz p1, :cond_2

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->sp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    const-string p2, "sp"

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->getAspectRatio()F

    move-result p1

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->sp:Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape()Z

    move-result p2

    if-eqz p2, :cond_1

    iget p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    int-to-float v2, v2

    mul-float/2addr v2, p1

    float-to-int p1, v2

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    goto :goto_0

    :cond_1
    iget p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    int-to-float v2, v2

    mul-float/2addr v2, p1

    float-to-int p1, v2

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    iget p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object p2, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    if-eqz p2, :cond_3

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    invoke-interface {p3}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->currentDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/floating/FloatingIconView;->setOriginalDrawableBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :cond_3
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    invoke-static {p2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    invoke-static {p2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final setIsAdaptiveAnim(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isAdaptiveAnim:Z

    return-void
.end method

.method private final setOriginalDrawableBackground(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isOpening:Z

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->btvDrawable:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    const-string p0, "btvDrawable"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method private final updatePosition(Landroid/graphics/RectF;Landroid/widget/FrameLayout$LayoutParams;)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->positionOut:Landroid/graphics/RectF;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    :cond_0
    iget v0, p1, Landroid/graphics/RectF;->top:F

    invoke-static {v0}, Ltm/a;->m0(F)I

    move-result v0

    iput v0, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget p1, p1, Landroid/graphics/RectF;->left:F

    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget p1, p2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget v0, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v1, p2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    add-int/2addr v1, p1

    iget p2, p2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    add-int/2addr p2, v0

    invoke-virtual {p0, p1, v0, v1, p2}, Landroid/view/View;->layout(IIII)V

    return-void
.end method


# virtual methods
.method public fastFinish()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->endRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->endRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public final getEndRunnable()Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->endRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method public final getFinalPosition()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->finalPosition:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final isAdaptiveAnim()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isAdaptiveAnim:Z

    return p0
.end method

.method public final isFakeAdaptiveAnimAllowed()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->fakeAdaptiveAnimAllowed:Z

    return p0
.end method

.method public final isSuspended()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->isSuspended:Z

    return p0
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "p0"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    const-string v0, "p0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Landroid/animation/AnimatorSet;

    const-string v1, "clipIconView"

    const/4 v2, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->animator:Landroid/animation/Animator;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/ClipIconView;->endReveal()V

    goto :goto_1

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    iput-object v2, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->animator:Landroid/animation/Animator;

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->endRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    sget-object p1, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_2
    move-object p1, v2

    :goto_0
    if-nez p1, :cond_4

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/ClipIconView;->endReveal()V

    goto :goto_1

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    :goto_1
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "p0"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "p0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->animator:Landroid/animation/Animator;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onGlobalLayout()V
    .locals 0

    return-void
.end method

.method public final setEndRunnable(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->endRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public setPositionOffsetY(F)V
    .locals 0

    return-void
.end method

.method public final update(FLandroid/graphics/RectF;FFFZ)V
    .locals 8

    const-string v0, "rect"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView;->clipIconView:Lcom/honeyspace/transition/floating/ClipIconView;

    if-eqz v1, :cond_0

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move-object v7, p0

    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/transition/floating/ClipIconView;->update(Landroid/graphics/RectF;FFFZLandroid/view/View;)V

    return-void

    :cond_0
    const-string p0, "clipIconView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
