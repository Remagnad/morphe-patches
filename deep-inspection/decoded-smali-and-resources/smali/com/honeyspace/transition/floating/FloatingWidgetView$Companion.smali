.class public final Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/floating/FloatingWidgetView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$getDescendantCoordRelativeToAncestor(Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;Landroid/view/View;Landroid/view/View;[FZ)F
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->getDescendantCoordRelativeToAncestor(Landroid/view/View;Landroid/view/View;[FZ)F

    move-result p0

    return p0
.end method

.method public static final synthetic access$getViewCache(Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;)Lcom/honeyspace/transition/utils/ViewCache;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->getViewCache()Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object p0

    return-object p0
.end method

.method private final getDescendantCoordRelativeToAncestor(Landroid/view/View;Landroid/view/View;[FZ)F
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    move-object v1, p1

    :goto_0
    if-eq v1, p2, :cond_3

    if-eqz v1, :cond_3

    if-eq v1, p1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getScrollX()I

    move-result v2

    int-to-float v2, v2

    neg-float v2, v2

    invoke-virtual {v1}, Landroid/view/View;->getScrollY()I

    move-result v3

    int-to-float v3, v3

    neg-float v3, v3

    invoke-direct {p0, p3, v2, v3}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->offsetPoints([FFF)V

    :cond_0
    if-nez p4, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v2, p3}, Landroid/graphics/Matrix;->mapPoints([F)V

    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, p3, v2, v3}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->offsetPoints([FFF)V

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v2

    mul-float/2addr v0, v2

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.View"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    goto :goto_0

    :cond_3
    invoke-static {v1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    const/high16 v0, -0x40800000    # -1.0f

    :goto_1
    return v0
.end method

.method private final getViewCache()Lcom/honeyspace/transition/utils/ViewCache;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->access$getViewCache$delegate$cp()Lmm/d;

    move-result-object p0

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/utils/ViewCache;

    return-object p0
.end method

.method private final offsetPoints([FFF)V
    .locals 2

    const/4 p0, 0x0

    :goto_0
    array-length v0, p1

    if-ge p0, v0, :cond_0

    aget v0, p1, p0

    add-float/2addr v0, p2

    aput v0, p1, p0

    add-int/lit8 v0, p0, 0x1

    aget v1, p1, v0

    add-float/2addr v1, p3

    aput v1, p1, v0

    add-int/lit8 p0, p0, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final getDefaultBackgroundColor(Landroid/content/Context;Landroid/view/RemoteAnimationTarget;)I
    .locals 0

    if-eqz p2, :cond_0

    iget-object p0, p2, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    if-eqz p0, :cond_0

    iget-object p0, p2, Landroid/view/RemoteAnimationTarget;->taskInfo:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    invoke-virtual {p0}, Landroid/app/ActivityManager$TaskDescription;->getBackgroundColor()I

    move-result p0

    goto :goto_0

    :cond_0
    const/high16 p0, -0x10000

    :goto_0
    return p0
.end method

.method public final getFloatingWidgetView(Landroid/view/View;Landroid/graphics/RectF;Landroid/view/View;Landroid/util/Size;FZI)Lcom/honeyspace/transition/floating/FloatingWidgetView;
    .locals 19

    move-object/from16 v0, p3

    const-string v1, "originalView"

    move-object/from16 v10, p1

    invoke-static {v10, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "widgetBackgroundPosition"

    move-object/from16 v11, p2

    invoke-static {v11, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "screen"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "windowSize"

    move-object/from16 v6, p4

    invoke-static {v6, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->getViewCache()Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object v12

    sget v13, Lcom/honeyspace/transition/R$layout;->floating_widget_view:I

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "originalView.context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v14

    const/16 v16, 0x0

    const/16 v17, 0x8

    const/16 v18, 0x0

    move-object v15, v0

    invoke-static/range {v12 .. v18}, Lcom/honeyspace/transition/utils/ViewCache;->getView$default(Lcom/honeyspace/transition/utils/ViewCache;ILandroid/content/Context;Landroid/view/ViewGroup;ZILjava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/transition/floating/FloatingWidgetView;

    invoke-static {v1}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->access$recycle(Lcom/honeyspace/transition/floating/FloatingWidgetView;)V

    move-object v2, v1

    move-object v3, v0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-static/range {v2 .. v9}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->access$init(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/view/ViewGroup;Landroid/view/View;Landroid/graphics/RectF;Landroid/util/Size;FZI)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v12, 0x0

    new-instance v13, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;

    const/4 v7, 0x0

    move-object v2, v13

    move-object v3, v1

    move-object/from16 v4, p2

    move-object/from16 v5, p1

    move-object v6, v0

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;-><init>(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/graphics/RectF;Landroid/view/View;Landroid/view/ViewGroup;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    const/4 v2, 0x0

    move-object/from16 p0, v8

    move-object/from16 p1, v9

    move-object/from16 p2, v12

    move-object/from16 p3, v13

    move/from16 p4, v0

    move-object/from16 p5, v2

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v1
.end method
