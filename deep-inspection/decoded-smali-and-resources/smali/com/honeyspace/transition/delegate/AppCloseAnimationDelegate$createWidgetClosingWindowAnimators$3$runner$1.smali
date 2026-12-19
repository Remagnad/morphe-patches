.class public final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;
.super Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createWidgetClosingWindowAnimators(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;F)Lcom/honeyspace/transition/anim/RectFSpringAnim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $floatingWidgetAlpha:F

.field final synthetic $fwv:Lcom/honeyspace/transition/floating/FloatingWidgetView;

.field final synthetic $windowToHomeMatrix:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/Matrix;Lcom/honeyspace/transition/floating/FloatingWidgetView;FF)V
    .locals 13

    move-object v0, p0

    move-object/from16 v1, p6

    iput-object v1, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;->$windowToHomeMatrix:Landroid/graphics/Matrix;

    move-object/from16 v1, p7

    iput-object v1, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;->$fwv:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    move/from16 v1, p8

    iput v1, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;->$floatingWidgetAlpha:F

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/16 v11, 0x110

    const/4 v12, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p4

    move/from16 v7, p5

    move/from16 v8, p9

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FFZFILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public static final synthetic access$onUpdate$s-2128235858(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;Landroid/graphics/RectF;F)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->onUpdate(Landroid/graphics/RectF;F)V

    return-void
.end method


# virtual methods
.method public onUpdate(Landroid/graphics/RectF;F)V
    .locals 15

    move-object v7, p0

    const/4 v0, 0x1

    int-to-float v0, v0

    sget-object v1, Lcom/honeyspace/transition/utils/TransitionUtils;->Companion:Lcom/honeyspace/transition/utils/TransitionUtils$Companion;

    const/4 v10, 0x0

    const v11, 0x3f666666    # 0.9f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    sget-object v4, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getEXAGGERATED_EASE()Landroid/view/animation/PathInterpolator;

    move-result-object v14

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    move-object v8, v1

    move/from16 v9, p2

    invoke-virtual/range {v8 .. v14}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapBoundToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result v5

    sub-float v5, v0, v5

    const v10, 0x3e99999a    # 0.3f

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v4}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getEXAGGERATED_EASE()Landroid/view/animation/PathInterpolator;

    move-result-object v14

    move v12, v2

    move v13, v3

    invoke-virtual/range {v8 .. v14}, Lcom/honeyspace/transition/utils/TransitionUtils$Companion;->mapBoundToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result v4

    sget-object v8, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    new-instance v9, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;

    iget-object v1, v7, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;->$windowToHomeMatrix:Landroid/graphics/Matrix;

    iget-object v2, v7, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;->$fwv:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    iget v3, v7, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;->$floatingWidgetAlpha:F

    move-object v0, v9

    move/from16 v6, p2

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;-><init>(Landroid/graphics/Matrix;Lcom/honeyspace/transition/floating/FloatingWidgetView;FFFFLcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {v8, v9, v0, v1, v0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->repeatOnUpdate$default(Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;Lum/c;Lum/c;ILjava/lang/Object;)V

    invoke-static/range {p1 .. p1}, Lgi/k;->j(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    invoke-virtual {v8, v0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->animateToFinalPosition(Landroid/graphics/RectF;)V

    return-void
.end method
