.class public abstract Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final ANIMATION_EXTEND_DAMPING_RATIO:F = 0.7f

.field private static final ANIMATION_OVER_DRAG_DAMPING_RATIO:F = 0.57f

.field private static final ANIMATION_OVER_DRAG_STIFFNESS:F = 250.0f

.field protected static final ANIMATION_TYPE_COLLAPSE:I = 0x2

.field protected static final ANIMATION_TYPE_EXPAND:I = 0x1

.field protected static final ANIMATION_TYPE_NONE:I = 0x0

.field private static final BOOSTING_TIMEOUT:I = 0x1f4

.field protected static CONST_TOUCH_SIZE_TRIGGER:I = 0x0

.field protected static CONST_WINDOW_SIZE_EXTENDS:I = 0x0

.field protected static CONST_WINDOW_SIZE_TRIGGER:I = 0x0

.field private static final EDGE_BOOSTER_HINT:I = 0x1388

.field private static final EDGE_BOOSTER_TAG:Ljava/lang/String; = "Edge.EDGE_BOOSTER"

.field private static final ONE_UI_VERSION_5_1_1_SEM_PLATFORM_INT:I = 0x224d4

.field protected static final OPEN_CLOSE_ANIMATION_DURATION_MS:I = 0x14a

.field private static final TAG:Ljava/lang/String; = "Edge.AbstractTrayState"


# instance fields
.field private mAnimationType:I

.field private mCollapseAnim:Landroid/animation/ValueAnimator;

.field protected final mContext:Landroid/content/Context;

.field private mCpuBooster:Lcom/samsung/android/os/SemDvfsManager;

.field private mExtendAnim:Landroidx/dynamicanimation/animation/q;

.field private mIsCollapseAnimCanceled:Z

.field private mIsOverAlphaValue:Z

.field protected mPrevBlurBasePosition:Landroid/graphics/PointF;

.field protected final mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mAnimationType:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCpuBooster:Lcom/samsung/android/os/SemDvfsManager;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object p0

    invoke-virtual {p0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f070ba6

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    sput p2, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_WINDOW_SIZE_TRIGGER:I

    sget-boolean p2, Lxj/a;->l:Z

    if-nez p2, :cond_0

    sget-boolean p2, Lxj/a;->m:Z

    if-eqz p2, :cond_1

    :cond_0
    invoke-static {p1}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070ba5

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    sput p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_TOUCH_SIZE_TRIGGER:I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070ba4

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    sput p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_TOUCH_SIZE_TRIGGER:I

    :goto_0
    sget p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_TOUCH_SIZE_TRIGGER:I

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f070b9a

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    sput p1, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_TOUCH_SIZE_TRIGGER:I

    invoke-static {p0}, Lhk/j;->c(Landroid/content/Context;)I

    move-result p0

    sput p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_WINDOW_SIZE_EXTENDS:I

    return-void
.end method

.method public static synthetic a(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->lambda$animExtendWindow$2(Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void
.end method

.method public static synthetic b(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;ILandroid/view/View;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->lambda$animCollapseWindow$0(ILandroid/view/View;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic c(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;ILandroid/view/View;Landroidx/dynamicanimation/animation/k;Ljava/lang/Float;Ljava/lang/Float;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->lambda$animExtendWindow$1(ILandroid/view/View;Landroidx/dynamicanimation/animation/k;Ljava/lang/Float;Ljava/lang/Float;)V

    return-void
.end method

.method public static bridge synthetic d(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mIsCollapseAnimCanceled:Z

    return p0
.end method

.method public static bridge synthetic e(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mAnimationType:I

    return-void
.end method

.method private extendWindowWithoutAnim()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateBlurBackground(Z)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setTranslationAnimValue(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setAlphaAnimValue(F)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestTrayState(I)V

    return-void
.end method

.method public static bridge synthetic f(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCollapseAnim:Landroid/animation/ValueAnimator;

    return-void
.end method

.method public static bridge synthetic g(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mIsCollapseAnimCanceled:Z

    return-void
.end method

.method private getCollapsePosition()I
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getTranslationX()I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getTranslationX()I

    move-result p0

    neg-int p0, p0

    return p0
.end method

.method private getExtendDampingRatio(F)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->isOverDrag(F)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, 0x3f11eb85    # 0.57f

    goto :goto_0

    :cond_0
    const p0, 0x3f333333    # 0.7f

    :goto_0
    return p0
.end method

.method private getExtendStiffness(F)F
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->isOverDrag(F)Z

    move-result p0

    if-eqz p0, :cond_0

    const/high16 p0, 0x437a0000    # 250.0f

    goto :goto_0

    :cond_0
    const/high16 p0, 0x43480000    # 200.0f

    :goto_0
    return p0
.end method

.method public static bridge synthetic h(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setAlphaAnimValue(F)V

    return-void
.end method

.method public static bridge synthetic i(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setTranslationAnimValue(F)V

    return-void
.end method

.method private isOverDrag(F)Z
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    cmpg-float v0, p1, v1

    if-ltz v0, :cond_2

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result p0

    if-nez p0, :cond_1

    cmpl-float p0, p1, v1

    if-lez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :cond_2
    :goto_0
    return v2
.end method

.method private synthetic lambda$animCollapseWindow$0(ILandroid/view/View;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    invoke-direct {p0, p3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setTranslationAnimValue(F)V

    int-to-float p1, p1

    invoke-virtual {p2}, Landroid/view/View;->getTranslationX()F

    move-result p2

    sub-float p2, p1, p2

    div-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setAlphaAnimValue(F)V

    return-void
.end method

.method private synthetic lambda$animExtendWindow$1(ILandroid/view/View;Landroidx/dynamicanimation/animation/k;Ljava/lang/Float;Ljava/lang/Float;)V
    .locals 0

    invoke-virtual {p4}, Ljava/lang/Float;->floatValue()F

    move-result p3

    invoke-direct {p0, p3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setTranslationAnimValue(F)V

    int-to-float p1, p1

    invoke-virtual {p2}, Landroid/view/View;->getTranslationX()F

    move-result p2

    sub-float p2, p1, p2

    div-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setAlphaAnimValue(F)V

    return-void
.end method

.method private lambda$animExtendWindow$2(Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 2

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mExtendAnim:Landroidx/dynamicanimation/animation/q;

    const/4 p1, 0x0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mAnimationType:I

    const/4 p3, 0x1

    if-nez p2, :cond_0

    const/4 p2, 0x0

    invoke-direct {p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setTranslationAnimValue(F)V

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->setAlphaAnimValue(F)V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p2, p3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestTrayState(I)V

    :cond_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->releaseCpuBooster()V

    sget-boolean p2, Lxj/a;->y:Z

    if-eqz p2, :cond_2

    invoke-static {}, Lk9/c;->R()Ldk/a;

    move-result-object p2

    invoke-static {}, Lk9/c;->R()Ldk/a;

    move-result-object p4

    iget v0, p4, Ldk/a;->e:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const-string v0, "SEC_CUJ_EDGE_OPEN_PANEL"

    invoke-virtual {p4, v0, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getIntStaticValue(Ljava/lang/String;I)I

    move-result v0

    iput v0, p4, Ldk/a;->e:I

    :cond_1
    iget p4, p4, Ldk/a;->e:I

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-array v0, p3, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, p1

    const-string v1, "getInstance"

    invoke-virtual {p2, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeStaticMethod(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    new-array p3, p3, [Ljava/lang/Object;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    aput-object p4, p3, p1

    const-string p1, "end"

    invoke-virtual {p2, v1, p1, v0, p3}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    sget-boolean p1, Lxj/a;->x:Z

    if-eqz p1, :cond_3

    const-string p1, "[HS] OpenEdgePanel"

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-static {p1, p0}, Landroid/os/Trace;->endAsyncSection(Ljava/lang/String;I)V

    :cond_3
    return-void
.end method

.method private releaseCpuBooster()V
    .locals 2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCpuBooster:Lcom/samsung/android/os/SemDvfsManager;

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/samsung/android/os/SemDvfsManager;->release()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "Edge.AbstractTrayState"

    const-string v1, "CpuBooster release is failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private setAlphaAnimValue(F)V
    .locals 2

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mIsOverAlphaValue:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mIsOverAlphaValue:Z

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelDescriptionContainer()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateBlurAlpha(F)V

    return-void
.end method

.method private setTranslationAnimValue(F)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationX(F)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationX(F)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method


# virtual methods
.method public acquireCpuBooster()V
    .locals 3

    const-string v0, "runCPUBooster"

    const-string v1, "Edge.AbstractTrayState"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCpuBooster:Lcom/samsung/android/os/SemDvfsManager;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    const-string v2, "Edge.EDGE_BOOSTER"

    invoke-static {v0, v2}, Lcom/samsung/android/os/SemDvfsManager;->createInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/samsung/android/os/SemDvfsManager;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCpuBooster:Lcom/samsung/android/os/SemDvfsManager;

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCpuBooster:Lcom/samsung/android/os/SemDvfsManager;

    if-eqz v0, :cond_1

    const/16 v2, 0x1388

    invoke-virtual {v0, v2}, Lcom/samsung/android/os/SemDvfsManager;->checkHintSupported(I)Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCpuBooster:Lcom/samsung/android/os/SemDvfsManager;

    invoke-virtual {v0, v2}, Lcom/samsung/android/os/SemDvfsManager;->setHint(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCpuBooster:Lcom/samsung/android/os/SemDvfsManager;

    const/16 v0, 0x1f4

    invoke-virtual {p0, v0}, Lcom/samsung/android/os/SemDvfsManager;->acquire(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "sCpuBooster acquire is failed"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public actOutTouch()V
    .locals 1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->isOnTransit()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v0

    iget-boolean v0, v0, Lwk/j;->a:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animCollapseWindow()V

    goto :goto_1

    :cond_1
    :goto_0
    const-string p0, "Edge.AbstractTrayState"

    const-string v0, "actOutTouch: block while on transit"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public animCollapseWindow()V
    .locals 1

    const/16 v0, 0x14a

    .line 1
    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animCollapseWindow(I)V

    return-void
.end method

.method public animCollapseWindow(I)V
    .locals 8

    .line 2
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->cancelAnim()V

    .line 3
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getCollapsePosition()I

    move-result v0

    .line 4
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v1

    .line 5
    invoke-virtual {v1}, Landroid/view/View;->getTranslationX()F

    move-result v2

    int-to-float v3, v0

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x40a00000    # 5.0f

    cmpg-float v2, v2, v4

    const/4 v4, 0x1

    if-gez v2, :cond_0

    move p1, v4

    .line 6
    :cond_0
    new-instance v2, Landroid/graphics/PointF;

    invoke-virtual {v1}, Landroid/view/View;->getTranslationX()F

    move-result v5

    .line 7
    invoke-virtual {v1}, Landroid/view/View;->getTranslationY()F

    move-result v6

    invoke-direct {v2, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mPrevBlurBasePosition:Landroid/graphics/PointF;

    const/4 v2, 0x2

    new-array v5, v2, [F

    .line 8
    invoke-virtual {v1}, Landroid/view/View;->getTranslationX()F

    move-result v6

    const/4 v7, 0x0

    aput v6, v5, v7

    aput v3, v5, v4

    invoke-static {v5}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCollapseAnim:Landroid/animation/ValueAnimator;

    .line 9
    iput-boolean v7, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mIsCollapseAnimCanceled:Z

    .line 10
    iput-boolean v7, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mIsOverAlphaValue:Z

    .line 11
    new-instance v5, Lxd/z0;

    invoke-direct {v5, p0, v0, v1}, Lxd/z0;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;ILcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;)V

    invoke-virtual {v3, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 12
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCollapseAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;

    invoke-direct {v3, p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState$1;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;I)V

    invoke-virtual {v1, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 13
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelDescriptionContainer()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 14
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCollapseAnim:Landroid/animation/ValueAnimator;

    int-to-long v5, p1

    invoke-virtual {v0, v5, v6}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 15
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCollapseAnim:Landroid/animation/ValueAnimator;

    sget-object v0, Lhk/u;->a:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 16
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCollapseAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 17
    iput v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mAnimationType:I

    .line 18
    sput-boolean v7, Lhk/j;->c:Z

    .line 19
    sput-boolean v4, Lhk/j;->b:Z

    return-void
.end method

.method public animExtendWindow()V
    .locals 8

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "remove_animations"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->extendWindowWithoutAnim()V

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->acquireCpuBooster()V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->cancelAnim()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getCollapsePosition()I

    move-result v0

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v3

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTranslationX()F

    move-result v4

    new-instance v5, Landroid/graphics/PointF;

    invoke-virtual {v3}, Landroid/view/View;->getTranslationY()F

    move-result v6

    invoke-direct {v5, v4, v6}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v5, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mPrevBlurBasePosition:Landroid/graphics/PointF;

    new-instance v5, Landroidx/dynamicanimation/animation/q;

    new-instance v6, Landroidx/dynamicanimation/animation/p;

    invoke-direct {v6, v4}, Landroidx/dynamicanimation/animation/p;-><init>(F)V

    invoke-direct {v5, v6}, Landroidx/dynamicanimation/animation/q;-><init>(Landroidx/dynamicanimation/animation/p;)V

    new-instance v6, Landroidx/dynamicanimation/animation/r;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Landroidx/dynamicanimation/animation/r;-><init>(F)V

    invoke-direct {p0, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getExtendStiffness(F)F

    move-result v7

    invoke-virtual {v6, v7}, Landroidx/dynamicanimation/animation/r;->b(F)V

    invoke-direct {p0, v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getExtendDampingRatio(F)F

    move-result v4

    invoke-virtual {v6, v4}, Landroidx/dynamicanimation/animation/r;->a(F)V

    iput-object v6, v5, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    iput-object v5, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mExtendAnim:Landroidx/dynamicanimation/animation/q;

    iput-boolean v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mIsOverAlphaValue:Z

    new-instance v4, Lgk/b;

    new-instance v6, Lcom/samsung/app/honeyspace/edge/controller/traystate/a;

    invoke-direct {v6, p0, v0, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/a;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;ILcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;)V

    invoke-direct {v4, v6}, Lgk/b;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/a;)V

    invoke-virtual {v5, v4}, Landroidx/dynamicanimation/animation/k;->b(Landroidx/dynamicanimation/animation/i;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mExtendAnim:Landroidx/dynamicanimation/animation/q;

    new-instance v4, Lcom/samsung/app/honeyspace/edge/controller/traystate/b;

    invoke-direct {v4, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/b;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;)V

    invoke-virtual {v0, v4}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mExtendAnim:Landroidx/dynamicanimation/animation/q;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/q;->i()V

    sget-boolean v0, Lxj/a;->y:Z

    if-eqz v0, :cond_3

    invoke-static {}, Lk9/c;->R()Ldk/a;

    move-result-object v0

    invoke-static {}, Lk9/c;->R()Ldk/a;

    move-result-object v4

    iget v5, v4, Ldk/a;->e:I

    const/4 v6, -0x1

    if-ne v5, v6, :cond_2

    const-string v5, "SEC_CUJ_EDGE_OPEN_PANEL"

    invoke-virtual {v4, v5, v6}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getIntStaticValue(Ljava/lang/String;I)I

    move-result v5

    iput v5, v4, Ldk/a;->e:I

    :cond_2
    iget v4, v4, Ldk/a;->e:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Landroid/view/View;

    aput-object v7, v6, v2

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v1

    const-string v7, "getInstance"

    invoke-virtual {v0, v7}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeStaticMethod(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v5, v1

    const-string v3, "begin"

    invoke-virtual {v0, v7, v3, v6, v5}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    sget-boolean v0, Lxj/a;->x:Z

    if-eqz v0, :cond_4

    const-string v0, "[HS] OpenEdgePanel"

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-static {v0, v3}, Landroid/os/Trace;->beginAsyncSection(Ljava/lang/String;I)V

    :cond_4
    iput v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mAnimationType:I

    sput-boolean v1, Lhk/j;->c:Z

    sput-boolean v2, Lhk/j;->b:Z

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateBlurBackground(Z)V

    return-void
.end method

.method public cancelAnim()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mExtendAnim:Landroidx/dynamicanimation/animation/q;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/k;->c()V

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCollapseAnim:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    return-void
.end method

.method public abstract dispatchTouch(Landroid/view/MotionEvent;)Z
.end method

.method public getAnimationType()I
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mExtendAnim:Landroidx/dynamicanimation/animation/q;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCollapseAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mAnimationType:I

    return p0
.end method

.method public getTranslationX()I
    .locals 1

    sget v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_WINDOW_SIZE_EXTENDS:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lhk/j;->g(Landroid/content/Context;)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public abstract getUiState()I
.end method

.method public isOnTransit()Z
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mExtendAnim:Landroidx/dynamicanimation/animation/q;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Landroidx/dynamicanimation/animation/k;->f:Z

    if-nez v0, :cond_1

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCollapseAnim:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public notifyPanelVisibilityChanged(I)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p0

    invoke-virtual {p0, p1}, Lwk/j;->f(I)V

    return-void
.end method

.method public onCloseTray()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onEnterState()V
    .locals 0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->resetAnim()V

    return-void
.end method

.method public abstract onExitState()V
.end method

.method public abstract onUpdateVisible()V
.end method

.method public requestSystemKeyEvent(IZ)V
    .locals 2

    new-instance v0, Landroid/content/ComponentName;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    const-class v1, Lcom/samsung/app/honeyspace/edge/CocktailBarService;

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p1, v0, p2}, Lhi/a;->A0(ILandroid/content/ComponentName;Z)V

    return-void
.end method

.method public resetAnim()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mExtendAnim:Landroidx/dynamicanimation/animation/q;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/q;->l()V

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mCollapseAnim:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->end()V

    :cond_1
    return-void
.end method

.method public setCollapseWindow()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getCollapsePosition()I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setTranslationX(F)V

    return-void
.end method

.method public setExclusionRect(IIII)V
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, p1, p2, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemGestureExclusionRects(Ljava/util/List;)V

    return-void
.end method
