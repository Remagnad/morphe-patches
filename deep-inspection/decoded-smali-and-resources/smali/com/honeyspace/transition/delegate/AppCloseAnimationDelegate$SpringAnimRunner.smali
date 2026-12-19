.class public Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SpringAnimRunner"
.end annotation


# instance fields
.field private final appTargets:[Landroid/view/RemoteAnimationTarget;

.field private final cornerRadius:F

.field private final currentRect:Landroid/graphics/Rect;

.field private final endRadius:F

.field private final isMultiPair:Z

.field private final isTranslucent:Z

.field private final isWidget:Z

.field private final matrix:Landroid/graphics/Matrix;

.field private final nonApps:[Landroid/view/RemoteAnimationTarget;

.field private startScale:F

.field private final surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

.field private targetHideProgress:F

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

.field private final tmpPos:Landroid/graphics/Point;

.field private final tmpRect:Landroid/graphics/Rect;

.field private final windowTargetBounds:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FFZF)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "[",
            "Landroid/view/RemoteAnimationTarget;",
            "[",
            "Landroid/view/RemoteAnimationTarget;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            "FFZF)V"
        }
    .end annotation

    const-string v0, "rootView"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetRect"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "availableWindowBounds"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->appTargets:[Landroid/view/RemoteAnimationTarget;

    .line 3
    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->nonApps:[Landroid/view/RemoteAnimationTarget;

    .line 4
    iput p7, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->cornerRadius:F

    .line 5
    iput-boolean p9, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->isWidget:Z

    .line 6
    iput p10, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->targetHideProgress:F

    .line 7
    new-instance p4, Landroid/graphics/Matrix;

    invoke-direct {p4}, Landroid/graphics/Matrix;-><init>()V

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->matrix:Landroid/graphics/Matrix;

    .line 8
    new-instance p4, Landroid/graphics/Point;

    invoke-direct {p4}, Landroid/graphics/Point;-><init>()V

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpPos:Landroid/graphics/Point;

    .line 9
    new-instance p4, Landroid/graphics/Rect;

    invoke-direct {p4}, Landroid/graphics/Rect;-><init>()V

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->currentRect:Landroid/graphics/Rect;

    .line 10
    new-instance p4, Landroid/graphics/Rect;

    invoke-direct {p4}, Landroid/graphics/Rect;-><init>()V

    iput-object p4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->windowTargetBounds:Landroid/graphics/Rect;

    .line 11
    new-instance p7, Landroid/graphics/Rect;

    invoke-direct {p7}, Landroid/graphics/Rect;-><init>()V

    iput-object p7, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpRect:Landroid/graphics/Rect;

    if-eqz p9, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p7, 0x3f800000    # 1.0f

    .line 12
    invoke-virtual {p5}, Landroid/graphics/RectF;->width()F

    move-result p5

    invoke-static {p7, p5}, Ljava/lang/Float;->max(FF)F

    move-result p5

    const/high16 p7, 0x40000000    # 2.0f

    div-float p8, p5, p7

    :goto_0
    iput p8, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->endRadius:F

    .line 13
    new-instance p5, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-direct {p5, p2}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    iput-object p5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    .line 14
    invoke-static {p1, p3, p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->access$createMatrix(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;[Landroid/view/RemoteAnimationTarget;Landroid/view/View;)Lmm/f;

    move-result-object p1

    invoke-virtual {p1}, Lmm/f;->a()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Matrix;

    .line 15
    invoke-virtual {p1, p6}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 16
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 17
    invoke-virtual {p6, p1}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 18
    invoke-virtual {p4, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    const/4 p1, 0x0

    const/4 p2, 0x1

    if-eqz p3, :cond_4

    .line 19
    array-length p4, p3

    move p5, p1

    :goto_1
    if-ge p5, p4, :cond_3

    aget-object p6, p3, p5

    .line 20
    iget p7, p6, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne p7, p2, :cond_1

    move p7, p2

    goto :goto_2

    :cond_1
    move p7, p1

    :goto_2
    if-eqz p7, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 p5, p5, 0x1

    goto :goto_1

    :cond_3
    const/4 p6, 0x0

    :goto_3
    if-eqz p6, :cond_4

    iget-boolean p3, p6, Landroid/view/RemoteAnimationTarget;->isTranslucent:Z

    goto :goto_4

    :cond_4
    move p3, p1

    .line 21
    :goto_4
    iput-boolean p3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->isTranslucent:Z

    .line 22
    iget-object p3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->appTargets:[Landroid/view/RemoteAnimationTarget;

    if-eqz p3, :cond_7

    .line 23
    array-length p4, p3

    move p5, p1

    move p6, p5

    :goto_5
    if-ge p5, p4, :cond_8

    aget-object p7, p3, p5

    .line 24
    iget p7, p7, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne p7, p2, :cond_5

    move p7, p2

    goto :goto_6

    :cond_5
    move p7, p1

    :goto_6
    if-eqz p7, :cond_6

    add-int/lit8 p6, p6, 0x1

    :cond_6
    add-int/lit8 p5, p5, 0x1

    goto :goto_5

    :cond_7
    move p6, p1

    :cond_8
    if-le p6, p2, :cond_9

    move p1, p2

    :cond_9
    iput-boolean p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->isMultiPair:Z

    if-eqz p1, :cond_a

    const p1, 0x3f59999a    # 0.85f

    .line 25
    iput p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->targetHideProgress:F

    :cond_a
    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FFZFILkotlin/jvm/internal/f;)V
    .locals 15

    move/from16 v0, p11

    and-int/lit8 v1, v0, 0x10

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 26
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-direct {v1, v2, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 27
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move-object v10, v3

    goto :goto_0

    :cond_0
    move-object/from16 v10, p6

    :goto_0
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    move v12, v1

    goto :goto_1

    :cond_1
    move/from16 v12, p8

    :goto_1
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_2

    move v13, v2

    goto :goto_2

    :cond_2
    move/from16 v13, p9

    :goto_2
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_3

    const v0, 0x3f59999a    # 0.85f

    move v14, v0

    goto :goto_3

    :cond_3
    move/from16 v14, p10

    :goto_3
    move-object v4, p0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move/from16 v11, p7

    .line 28
    invoke-direct/range {v4 .. v14}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FFZF)V

    return-void
.end method

.method private final getWindowAlpha(F)F
    .locals 7

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->targetHideProgress:F

    const p0, 0x3e4ccccd    # 0.2f

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_0
    cmpl-float p0, p1, v3

    if-ltz p0, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    sget-object p0, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getACCEL_4()Landroid/view/animation/Interpolator;

    move-result-object v6

    const v2, 0x3e4ccccd    # 0.2f

    move v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result p0

    :goto_0
    return p0
.end method

.method private final getWindowAlphaForWidget(F)F
    .locals 7

    const/4 p0, 0x1

    int-to-float p0, p0

    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v2, 0x0

    const v3, 0x3f4ccccd    # 0.8f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    sget-object v1, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getACCEL_1_5()Landroid/view/animation/Interpolator;

    move-result-object v6

    move v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapBoundToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result p1

    sub-float/2addr p0, p1

    return p0
.end method

.method private final needHorizontalCrop(I)Z
    .locals 0

    const/16 p0, 0x10

    if-eq p1, p0, :cond_0

    const/16 p0, 0x40

    if-eq p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final needVerticalCrop(I)Z
    .locals 0

    const/16 p0, 0x8

    if-eq p1, p0, :cond_0

    const/16 p0, 0x20

    if-eq p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final getCornerRadius(F)F
    .locals 2

    sget-object v0, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    iget v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->cornerRadius:F

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->endRadius:F

    invoke-virtual {v0, p1, v1, p0}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapRange(FFF)F

    move-result p0

    return p0
.end method

.method public onCancel()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener$DefaultImpls;->onCancel(Lcom/honeyspace/transition/anim/RectFSpringAnim$OnUpdateListener;)V

    return-void
.end method

.method public onUpdate(Landroid/graphics/RectF;F)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v3}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->appTargets:[Landroid/view/RemoteAnimationTarget;

    if-nez v4, :cond_0

    return-void

    :cond_0
    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    const/4 v6, 0x0

    if-ltz v4, :cond_d

    :goto_0
    add-int/lit8 v7, v4, -0x1

    iget-object v8, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->appTargets:[Landroid/view/RemoteAnimationTarget;

    aget-object v4, v8, v4

    iget-object v8, v4, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v9, "target.leash"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v8

    iget-object v9, v4, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    if-eqz v9, :cond_1

    iget-object v9, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpPos:Landroid/graphics/Point;

    iget-object v10, v4, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    iget v10, v10, Landroid/graphics/Rect;->left:I

    iget-object v11, v4, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    iget v11, v11, Landroid/graphics/Rect;->top:I

    invoke-virtual {v9, v10, v11}, Landroid/graphics/Point;->set(II)V

    goto :goto_1

    :cond_1
    iget-object v9, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpPos:Landroid/graphics/Point;

    iget-object v10, v4, Landroid/view/RemoteAnimationTarget;->position:Landroid/graphics/Point;

    iget v10, v10, Landroid/graphics/Point;->x:I

    iget-object v11, v4, Landroid/view/RemoteAnimationTarget;->position:Landroid/graphics/Point;

    iget v11, v11, Landroid/graphics/Point;->y:I

    invoke-virtual {v9, v10, v11}, Landroid/graphics/Point;->set(II)V

    :goto_1
    iget v9, v4, Landroid/view/RemoteAnimationTarget;->mode:I

    const/4 v10, 0x1

    const/high16 v11, 0x3f800000    # 1.0f

    if-ne v9, v10, :cond_a

    invoke-static/range {p1 .. p1}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v9, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->currentRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v9}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iget-object v12, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->windowTargetBounds:Landroid/graphics/Rect;

    invoke-virtual {v12}, Landroid/graphics/Rect;->height()I

    move-result v13

    invoke-virtual {v12}, Landroid/graphics/Rect;->width()I

    move-result v14

    if-le v13, v14, :cond_4

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v13

    invoke-virtual {v12}, Landroid/graphics/Rect;->width()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v13, v14

    invoke-static {v11, v13}, Ljava/lang/Float;->min(FF)F

    move-result v13

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v14

    div-float/2addr v14, v13

    float-to-int v14, v14

    invoke-virtual {v12}, Landroid/graphics/Rect;->height()I

    move-result v15

    sub-int/2addr v15, v14

    iget-object v14, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpRect:Landroid/graphics/Rect;

    iget-object v5, v4, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-virtual {v14, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    iget-boolean v5, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->isMultiPair:Z

    if-eqz v5, :cond_3

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-virtual {v12}, Landroid/graphics/Rect;->height()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v5, v12

    invoke-static {v11, v5}, Ljava/lang/Float;->min(FF)F

    move-result v5

    iget-object v11, v4, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v11}, Landroid/app/WindowConfiguration;->getStagePosition()I

    move-result v11

    const/16 v12, 0x40

    and-int/2addr v11, v12

    if-ne v11, v12, :cond_2

    iget v11, v9, Landroid/graphics/RectF;->bottom:F

    iget-object v4, v4, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v5

    sub-float/2addr v11, v4

    iput v11, v9, Landroid/graphics/RectF;->top:F

    goto :goto_2

    :cond_2
    iget v11, v9, Landroid/graphics/RectF;->top:F

    iget-object v4, v4, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v5

    add-float/2addr v4, v11

    iput v4, v9, Landroid/graphics/RectF;->bottom:F

    :goto_2
    div-int/lit8 v15, v15, 0x2

    :cond_3
    iget-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpRect:Landroid/graphics/Rect;

    iget v5, v4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v5, v15

    iput v5, v4, Landroid/graphics/Rect;->bottom:I

    goto :goto_4

    :cond_4
    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-virtual {v12}, Landroid/graphics/Rect;->height()I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v5, v13

    invoke-static {v11, v5}, Ljava/lang/Float;->min(FF)F

    move-result v13

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float/2addr v5, v13

    float-to-int v5, v5

    invoke-virtual {v12}, Landroid/graphics/Rect;->width()I

    move-result v11

    sub-int/2addr v11, v5

    iget-object v5, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpRect:Landroid/graphics/Rect;

    iget-object v12, v4, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-virtual {v5, v12}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    iget-boolean v5, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->isMultiPair:Z

    if-eqz v5, :cond_6

    iget-object v5, v4, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v5}, Landroid/app/WindowConfiguration;->getStagePosition()I

    move-result v5

    const/16 v12, 0x20

    and-int/2addr v5, v12

    if-ne v5, v12, :cond_5

    iget v5, v9, Landroid/graphics/RectF;->right:F

    iget-object v4, v4, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v13

    sub-float/2addr v5, v4

    iput v5, v9, Landroid/graphics/RectF;->left:F

    goto :goto_3

    :cond_5
    iget v5, v9, Landroid/graphics/RectF;->left:F

    iget-object v4, v4, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v13

    add-float/2addr v4, v5

    iput v4, v9, Landroid/graphics/RectF;->right:F

    :goto_3
    div-int/lit8 v11, v11, 0x2

    :cond_6
    iget-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpRect:Landroid/graphics/Rect;

    iget v5, v4, Landroid/graphics/Rect;->right:I

    sub-int/2addr v5, v11

    iput v5, v4, Landroid/graphics/Rect;->right:I

    :goto_4
    iget v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->startScale:F

    cmpg-float v5, v4, v6

    if-nez v5, :cond_7

    goto :goto_5

    :cond_7
    const/4 v10, 0x0

    :goto_5
    if-eqz v10, :cond_8

    move v4, v13

    :cond_8
    iput v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->startScale:F

    sget-object v5, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const v10, 0x3f8ccccd    # 1.1f

    invoke-virtual {v5, v2, v4, v10}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapRange(FFF)F

    move-result v4

    invoke-virtual {v0, v2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->getCornerRadius(F)F

    move-result v5

    div-float/2addr v13, v4

    div-float/2addr v5, v13

    iget-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->matrix:Landroid/graphics/Matrix;

    iget-object v10, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpRect:Landroid/graphics/Rect;

    new-instance v11, Landroid/graphics/RectF;

    invoke-direct {v11, v10}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    sget-object v10, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v4, v11, v9, v10}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    iget-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v8, v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v4

    iget-object v8, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpRect:Landroid/graphics/Rect;

    invoke-virtual {v4, v8}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v4

    iget-boolean v8, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->isWidget:Z

    if-eqz v8, :cond_9

    invoke-direct {v0, v2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->getWindowAlphaForWidget(F)F

    move-result v8

    goto :goto_6

    :cond_9
    invoke-direct {v0, v2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->getWindowAlpha(F)F

    move-result v8

    :goto_6
    invoke-virtual {v4, v8}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    goto :goto_7

    :cond_a
    iget v4, v4, Landroid/view/RemoteAnimationTarget;->mode:I

    if-nez v4, :cond_b

    iget-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->matrix:Landroid/graphics/Matrix;

    iget-object v5, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->tmpPos:Landroid/graphics/Point;

    iget v9, v5, Landroid/graphics/Point;->x:I

    int-to-float v9, v9

    iget v5, v5, Landroid/graphics/Point;->y:I

    int-to-float v5, v5

    invoke-virtual {v4, v9, v5}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget-object v4, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v8, v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v4

    invoke-virtual {v4, v11}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :cond_b
    :goto_7
    if-gez v7, :cond_c

    goto :goto_8

    :cond_c
    move v4, v7

    goto/16 :goto_0

    :cond_d
    :goto_8
    iget-object v1, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->nonApps:[Landroid/view/RemoteAnimationTarget;

    if-eqz v1, :cond_e

    array-length v2, v1

    const/4 v5, 0x0

    :goto_9
    if-ge v5, v2, :cond_e

    aget-object v4, v1, v5

    iget-object v4, v4, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v7, "it.leash"

    invoke-static {v4, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v4

    invoke-virtual {v4, v6}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    :cond_e
    iget-object v0, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->surfaceApplier:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    invoke-virtual {v0, v3}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;->scheduleApply(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    return-void
.end method
