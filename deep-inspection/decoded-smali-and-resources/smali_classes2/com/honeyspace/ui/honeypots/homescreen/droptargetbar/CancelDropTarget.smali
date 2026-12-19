.class public final Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;
.super Landroid/widget/TextView;
.source "SourceFile"


# static fields
.field public static final synthetic q:I


# instance fields
.field public e:Z

.field public h:Z

.field public i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;

.field public j:Ltb/b;

.field public k:Z

.field public l:Landroid/graphics/drawable/Drawable;

.field public final m:Lmm/j;

.field public final n:Lmm/j;

.field public final o:Z

.field public p:Lum/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p2, 0x12

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->m:Lmm/j;

    const/16 p2, 0x11

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->n:Lmm/j;

    sget-object p1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    move v0, p2

    :cond_0
    iput-boolean v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->o:Z

    return-void
.end method

.method public static a(Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;Landroid/view/View;FF)V
    .locals 9

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$dropView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result v1

    iget-boolean v2, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->o:Z

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v0, v3

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    neg-float v0, p2

    neg-float v3, v1

    sget-object v4, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v5

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v5

    const/4 v8, 0x0

    invoke-static {v5, v6, v7, v8}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e()Z

    move-result v4

    if-eqz v4, :cond_2

    mul-float/2addr v0, p3

    add-float/2addr v0, p2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    mul-float/2addr p2, p3

    add-float/2addr p2, v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    mul-float/2addr v0, p3

    sub-float/2addr p2, v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->left:I

    int-to-float p0, p0

    mul-float/2addr p0, p3

    add-float/2addr p0, p2

    invoke-virtual {p1, p0}, Landroid/view/View;->setX(F)V

    mul-float/2addr v3, p3

    add-float/2addr v3, v1

    invoke-virtual {p1, v3}, Landroid/view/View;->setY(F)V

    goto/16 :goto_2

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Point;->x:I

    const v6, 0x7f0900ad

    invoke-virtual {v4, v6, v5, v7}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v4

    float-to-int v4, v4

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    sub-int/2addr v2, v4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->l:Landroid/graphics/drawable/Drawable;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    sub-int v4, v2, p0

    :cond_3
    int-to-float p0, v4

    add-float/2addr v0, p0

    mul-float/2addr v0, p3

    add-float/2addr v0, p2

    invoke-virtual {p1, v0}, Landroid/view/View;->setX(F)V

    mul-float/2addr v3, p3

    add-float/2addr v3, v1

    invoke-virtual {p1, v3}, Landroid/view/View;->setY(F)V

    goto :goto_2

    :cond_4
    :goto_1
    mul-float/2addr v0, p3

    add-float/2addr v0, p2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    mul-float/2addr p2, p3

    add-float/2addr p2, v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    mul-float/2addr v0, p3

    sub-float/2addr p2, v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->left:I

    int-to-float v0, v0

    mul-float/2addr v0, p3

    add-float/2addr v0, p2

    invoke-virtual {p1, v0}, Landroid/view/View;->setX(F)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f07019c

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object p0

    iget v6, p0, Landroid/graphics/Rect;->top:I

    :cond_5
    add-int/2addr p2, v6

    mul-float/2addr v3, p3

    add-float/2addr v3, v1

    int-to-float p0, p2

    mul-float/2addr p0, p3

    add-float/2addr p0, v3

    invoke-virtual {p1, p0}, Landroid/view/View;->setY(F)V

    :goto_2
    const p0, 0x3f666666    # 0.9f

    mul-float/2addr p3, p0

    const/high16 p0, 0x3f800000    # 1.0f

    sub-float/2addr p0, p3

    invoke-virtual {p1, p0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

.method private final getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->n:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    return-object p0
.end method

.method private final getNormalTextSize()F
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0701a1

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    return p0
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->m:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method private final setDrawable(I)V
    .locals 8

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f07019e

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Point;->x:I

    const v4, 0x7f0900a5

    invoke-virtual {v1, v4, v3, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    :goto_0
    float-to-int v1, v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v0

    invoke-static {v0, v3, v2, v4}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e()Z

    move-result v0

    if-nez v0, :cond_1

    div-int/lit8 v1, v1, 0x2

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->l:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->l:Landroid/graphics/drawable/Drawable;

    instance-of v5, v0, Landroid/graphics/drawable/BitmapDrawable;

    const-string v6, "d.bitmap"

    if-eqz v5, :cond_2

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    instance-of v5, v0, Lcom/samsung/android/graphics/spr/SemPathRenderingDrawable;

    if-eqz v5, :cond_3

    check-cast v0, Lcom/samsung/android/graphics/spr/SemPathRenderingDrawable;

    invoke-virtual {v0}, Lcom/samsung/android/graphics/spr/SemPathRenderingDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    instance-of v5, v0, Landroid/graphics/drawable/VectorDrawable;

    if-eqz v5, :cond_4

    check-cast v0, Landroid/graphics/drawable/VectorDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/VectorDrawable;->getIntrinsicWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/drawable/VectorDrawable;->getIntrinsicHeight()I

    move-result v5

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    const-string v5, "createBitmap(\n          \u2026GB_8888\n                )"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v5}, Landroid/graphics/Canvas;->getWidth()I

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/Canvas;->getHeight()I

    move-result v7

    invoke-virtual {v0, v3, v3, v6, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/VectorDrawable;->draw(Landroid/graphics/Canvas;)V

    move-object v0, v4

    :goto_1
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v0, v3}, Landroid/graphics/Bitmap;->setDensity(I)V

    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {v0, v1, v1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {v4, p1, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    :cond_4
    iput-object v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->l:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method public final b(Z)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->j:Ltb/b;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    new-instance v1, Landroidx/recyclerview/widget/a0;

    invoke-direct {v1, p1, v0}, Landroidx/recyclerview/widget/a0;-><init>(ZLtb/b;)V

    if-eqz p1, :cond_0

    const p1, 0x7f020003

    goto :goto_0

    :cond_0
    const p1, 0x7f020002

    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p0, v0}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    const-wide/16 v0, 0xe9

    invoke-virtual {p0, v0, v1}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    invoke-virtual {p0}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method public final c()V
    .locals 7

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v1, 0x85

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    sget-object v1, Lcom/honeyspace/ui/common/util/DisplayCutoutUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/DisplayCutoutUtils;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/honeyspace/ui/common/util/DisplayCutoutUtils;->needToShiftLayout(Landroid/content/Context;Z)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v1

    const/4 v4, 0x0

    invoke-static {v1, v3, v2, v4}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->resetPivot()V

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->l:Landroid/graphics/drawable/Drawable;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    invoke-virtual {p0, v1}, Landroid/view/View;->setPivotX(F)V

    :goto_1
    const/4 v1, 0x2

    new-array v4, v1, [Landroid/animation/Animator;

    new-array v5, v1, [F

    fill-array-data v5, :array_0

    const-string v6, "scaleX"

    invoke-static {p0, v6, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    aput-object v5, v4, v3

    new-array v1, v1, [F

    fill-array-data v1, :array_1

    const-string v3, "scaleY"

    invoke-static {p0, v3, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    aput-object p0, v4, v2

    invoke-virtual {v0, v4}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final d(Z)V
    .locals 8

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v1, 0x85

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f99999a    # 1.2f

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz p1, :cond_1

    move v1, v2

    :cond_1
    sget-object p1, Lcom/honeyspace/ui/common/util/DisplayCutoutUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/DisplayCutoutUtils;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v4, "context"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e()Z

    move-result v4

    invoke-virtual {p1, v2, v4}, Lcom/honeyspace/ui/common/util/DisplayCutoutUtils;->needToShiftLayout(Landroid/content/Context;Z)Z

    move-result p1

    const/4 v2, 0x1

    const/4 v4, 0x0

    if-nez p1, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object p1

    const/4 v5, 0x0

    invoke-static {p1, v4, v2, v5}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e()Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->resetPivot()V

    goto :goto_3

    :cond_3
    :goto_1
    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->o:Z

    const/high16 v5, 0x40000000    # 2.0f

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->l:Landroid/graphics/drawable/Drawable;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v5

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iget-object v6, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->l:Landroid/graphics/drawable/Drawable;

    invoke-static {v6}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    sub-float/2addr p1, v6

    :goto_2
    invoke-virtual {p0, p1}, Landroid/view/View;->setPivotX(F)V

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v5

    invoke-virtual {p0, p1}, Landroid/view/View;->setPivotY(F)V

    :goto_3
    const/4 p1, 0x2

    new-array v5, p1, [Landroid/animation/Animator;

    new-array v6, p1, [F

    aput v3, v6, v4

    aput v1, v6, v2

    const-string v7, "scaleX"

    invoke-static {p0, v7, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    aput-object v6, v5, v4

    new-array p1, p1, [F

    aput v3, p1, v4

    aput v1, p1, v2

    const-string v1, "scaleY"

    invoke-static {p0, v1, p1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    aput-object p0, v5, v2

    invoke-virtual {v0, v5}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public final e()Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result p0

    return p0
.end method

.method public final f(Landroid/view/DragEvent;)V
    .locals 6

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->k:Z

    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-direct {v2, v3, p1}, Landroid/graphics/Point;-><init>(II)V

    instance-of p1, v0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz p1, :cond_1

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    goto :goto_0

    :cond_1
    instance-of v3, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v3, :cond_2

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    goto :goto_0

    :cond_2
    move v3, v1

    :goto_0
    new-instance v4, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    if-eqz p1, :cond_4

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_3

    const/4 v0, 0x7

    invoke-static {p1, v1, v1, v0}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v5

    :cond_3
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_1

    :cond_4
    instance-of p1, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz p1, :cond_6

    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0, v1}, Landroid/appwidget/AppWidgetProviderInfo;->loadPreviewImage(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    :cond_5
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_6
    :goto_1
    iget p1, v2, Landroid/graphics/Point;->x:I

    div-int/lit8 v0, v3, 0x2

    sub-int/2addr p1, v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Insets;->left:I

    sub-int/2addr p1, v5

    int-to-float p1, p1

    invoke-virtual {v4, p1}, Landroid/view/View;->setX(F)V

    iget p1, v2, Landroid/graphics/Point;->y:I

    sub-int/2addr p1, v0

    int-to-float p1, p1

    invoke-virtual {v4, p1}, Landroid/view/View;->setY(F)V

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;

    if-eqz p1, :cond_7

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-direct {v0, v3, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v4, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const-string v0, "layoutParams"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/high16 v2, -0x80000000

    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-virtual {v4, v0, p1}, Landroid/view/View;->measure(II)V

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;

    if-eqz p1, :cond_8

    new-instance p1, Landroidx/dynamicanimation/animation/q;

    new-instance v0, Landroidx/dynamicanimation/animation/p;

    invoke-direct {v0}, Landroidx/dynamicanimation/animation/p;-><init>()V

    invoke-direct {p1, v0}, Landroidx/dynamicanimation/animation/q;-><init>(Landroidx/dynamicanimation/animation/p;)V

    invoke-virtual {v4}, Landroid/view/View;->getX()F

    move-result v0

    new-instance v2, Ltb/a;

    invoke-direct {v2, p0, v4, v0}, Ltb/a;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;Landroid/widget/ImageView;F)V

    invoke-virtual {p1, v2}, Landroidx/dynamicanimation/animation/k;->b(Landroidx/dynamicanimation/animation/i;)V

    new-instance v0, Lcom/honeyspace/ui/common/c;

    const/4 v2, 0x3

    invoke-direct {v0, v4, p0, v2}, Lcom/honeyspace/ui/common/c;-><init>(Landroid/widget/ImageView;Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    new-instance v0, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v0}, Landroidx/dynamicanimation/animation/r;-><init>()V

    const/high16 v2, 0x43480000    # 200.0f

    invoke-virtual {v0, v2}, Landroidx/dynamicanimation/animation/r;->b(F)V

    const v2, 0x3f47ae14    # 0.78f

    invoke-virtual {v0, v2}, Landroidx/dynamicanimation/animation/r;->a(F)V

    iput-object v0, p1, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const v0, 0x3b03126f    # 0.002f

    invoke-virtual {p1, v0}, Landroidx/dynamicanimation/animation/k;->e(F)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/dynamicanimation/animation/k;->g(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroidx/dynamicanimation/animation/q;->k(F)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->b(Z)V

    :cond_8
    :goto_2
    return-void
.end method

.method public final g(I)V
    .locals 7

    const v0, 0x7f130074

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(I)V

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    const/16 v2, 0x11

    const/4 v3, 0x0

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v0

    invoke-static {v0, v4, v1, v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->x:I

    const v5, 0x7f0900ac

    invoke-virtual {v0, v5, v2, v1}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Point;->x:I

    const v6, 0x7f0900ad

    invoke-virtual {v2, v6, v5, v1}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    float-to-int v1, v1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->x:I

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr v2, v0

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setWidth(I)V

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setHeight(I)V

    invoke-virtual {p0, v1, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    const p1, 0x800013

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_1

    :cond_2
    :goto_0
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setGravity(I)V

    :goto_1
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->l:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->j:Ltb/b;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    invoke-virtual {p1, p0}, Ltb/b;->b(I)V

    :cond_3
    return-void
.end method

.method public final getCancelActive()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e:Z

    return p0
.end method

.method public final getCancelVisible()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->h:Z

    return p0
.end method

.method public final getOnHidden()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->p:Lum/a;

    return-object p0
.end method

.method public final h()V
    .locals 6

    sget-object v0, Lcom/honeyspace/ui/common/util/DisplayCutoutUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/DisplayCutoutUtils;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/util/DisplayCutoutUtils;->needToShiftLayout(Landroid/content/Context;Z)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getDeviceStatusSource()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getNormalTextSize()F

    move-result v0

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f07019f

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->fontScale:F

    div-float/2addr v0, v3

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v5, v3, v4

    if-lez v5, :cond_2

    move v3, v4

    :cond_2
    mul-float/2addr v0, v3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v4

    const v5, 0x7f0900a9

    invoke-virtual {v3, v5, v4, v1}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    cmpl-float v3, v0, v1

    if-lez v3, :cond_3

    move v0, v1

    :cond_3
    invoke-virtual {p0, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method public final onFinishInflate()V
    .locals 3

    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const v0, 0x7f080187

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->setDrawable(I)V

    return-void
.end method

.method public final setCancelActive(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->e:Z

    return-void
.end method

.method public final setCancelVisible(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->h:Z

    return-void
.end method

.method public final setDropTargetBar(Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;)V
    .locals 1

    const-string v0, "cancelDropTargetBar"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;

    return-void
.end method

.method public final setOnHidden(Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->p:Lum/a;

    return-void
.end method
