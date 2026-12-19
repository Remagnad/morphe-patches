.class public final Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Landroid/view/View$OnLongClickListener;
.implements Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;
.implements Lcom/honeyspace/ui/common/ScrollableHomeItem;
.implements Lcom/honeyspace/ui/common/widget/SpannableView;
.implements Lcom/honeyspace/ui/common/Scrollable;
.implements Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;
.implements Lcom/honeyspace/sdk/transition/AnimatableWidgetView;


# instance fields
.field public final e:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final h:Ljava/lang/String;

.field public final i:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;

.field public j:I

.field public k:I

.field public final l:Z

.field public final m:I

.field public final n:Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;

.field public final o:I

.field public p:Landroid/graphics/PointF;

.field public q:F

.field public r:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

.field public final s:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    sget-object p2, Lcom/honeyspace/ui/common/ScreenManagerUtil;->INSTANCE:Lcom/honeyspace/ui/common/ScreenManagerUtil;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/ScreenManagerUtil;->getScreenManager(Landroid/content/Context;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    const-string p2, "StackedWidgetContainer"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->h:Ljava/lang/String;

    iput-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->i:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->getContainerId()I

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->j:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->getContainerId()I

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->k:I

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->l:Z

    iput p2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->m:I

    new-instance p2, Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;

    invoke-direct {p2, p0, p0}, Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;-><init>(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->n:Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->o:I

    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->p:Landroid/graphics/PointF;

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->q:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$dimen;->enforced_rounded_corner_max_radius:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->s:F

    return-void
.end method

.method public static a(Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_3

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    instance-of v2, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_2
    move-object v0, v1

    :goto_1
    instance-of p0, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz p0, :cond_3

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    :cond_3
    return-object v1
.end method

.method private final getWidgetResizeScale()F
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->getWidgetSizeUtil()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWidgetResizeResult(II)Lcom/honeyspace/ui/common/widget/ResizeResult;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getScaleToResize()F

    move-result p0

    goto :goto_0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_0
    return p0
.end method


# virtual methods
.method public final b(Landroid/view/MotionEvent;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->p:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    float-to-double v0, v0

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->p:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-int v0, v0

    int-to-float v0, v0

    iget v1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->o:I

    int-to-float v1, v1

    iget v2, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->q:F

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->n:Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;->cancelLongPress()V

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->p:Landroid/graphics/PointF;

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->p:Landroid/graphics/PointF;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->getWidgetResizeScale()F

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->q:F

    :cond_2
    :goto_0
    return-void
.end method

.method public final beginDeferringUpdates()V
    .locals 0

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->a(Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->beginDeferringUpdates()V

    :cond_0
    return-void
.end method

.method public final cancelLongPress()V
    .locals 0

    invoke-super {p0}, Landroid/view/View;->cancelLongPress()V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->n:Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;->cancelLongPress()V

    return-void
.end method

.method public final cancelScroll()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/Scrollable$DefaultImpls;->cancelScroll(Lcom/honeyspace/ui/common/Scrollable;)V

    return-void
.end method

.method public final endDeferringUpdates()V
    .locals 0

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->a(Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->endDeferringUpdates()V

    :cond_0
    return-void
.end method

.method public final findBackground()Landroid/view/View;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView$DefaultImpls;->findBackground(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getCenterPosition()Landroid/graphics/Point;
    .locals 2

    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public getContainerId()I
    .locals 0

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-eqz p0, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public getContainerItemId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->j:I

    return p0
.end method

.method public getDropTargetType()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->m:I

    return p0
.end method

.method public getEnforcedCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->s:F

    return p0
.end method

.method public getItemId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->k:I

    return p0
.end method

.method public getMaxSpanX()I
    .locals 4

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    iget-object p0, p0, Lbd/c;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-eqz p0, :cond_6

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcd/e;

    iget-object v2, v2, Lcd/e;->b:Landroid/view/View;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v3, :cond_1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 p0, 0x0

    goto :goto_3

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getMaxSpanX()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getMaxSpanX()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-lez v3, :cond_4

    move-object v1, v2

    goto :goto_2

    :cond_5
    move-object p0, v1

    :goto_3
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    move v0, p0

    :cond_6
    return v0
.end method

.method public getMaxSpanY()I
    .locals 4

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    iget-object p0, p0, Lbd/c;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-eqz p0, :cond_6

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcd/e;

    iget-object v2, v2, Lcd/e;->b:Landroid/view/View;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v3, :cond_1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 p0, 0x0

    goto :goto_3

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getMaxSpanY()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getMaxSpanY()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-lez v3, :cond_4

    move-object v1, v2

    goto :goto_2

    :cond_5
    move-object p0, v1

    :goto_3
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    move v0, p0

    :cond_6
    return v0
.end method

.method public getMinSpanX()I
    .locals 4

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    iget-object p0, p0, Lbd/c;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-eqz p0, :cond_6

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcd/e;

    iget-object v2, v2, Lcd/e;->b:Landroid/view/View;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v3, :cond_1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 p0, 0x0

    goto :goto_3

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getMinSpanX()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getMinSpanX()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_4

    move-object v1, v2

    goto :goto_2

    :cond_5
    move-object p0, v1

    :goto_3
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    move v0, p0

    :cond_6
    return v0
.end method

.method public getMinSpanY()I
    .locals 4

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    iget-object p0, p0, Lbd/c;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-eqz p0, :cond_6

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcd/e;

    iget-object v2, v2, Lcd/e;->b:Landroid/view/View;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v3, :cond_1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 p0, 0x0

    goto :goto_3

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getMinSpanY()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getMinSpanY()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_4

    move-object v1, v2

    goto :goto_2

    :cond_5
    move-object p0, v1

    :goto_3
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    move v0, p0

    :cond_6
    return v0
.end method

.method public final getOutlineBitmap(I)Landroid/graphics/Bitmap;
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v1, "createBitmap(measuredWid\u2026 Bitmap.Config.ARGB_8888)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/honeyspace/ui/common/R$dimen;->app_widget_drag_preview_radius:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {v1, p1, v2, p0, v0}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createWidgetDragOutline(IIFLandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getRequestedSizeOutlineBitmap(III)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider$DefaultImpls;->getRequestedSizeOutlineBitmap(Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;III)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public getScaleToResize()F
    .locals 0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method public getSmartSuggestionWidgetIds()Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_2

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_2

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    invoke-static {v1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    sget-object v2, Ljc/c0;->m:Ljc/c0;

    invoke-static {v1, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v1

    new-instance v2, Lcn/f;

    invoke-direct {v2, v1}, Lcn/f;-><init>(Lcn/g;)V

    :goto_1
    invoke-virtual {v2}, Lcn/f;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v2}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getSmartSuggestionWidgetIds()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_2
    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->h:Ljava/lang/String;

    return-object p0
.end method

.method public getView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->i:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;

    return-object p0
.end method

.method public final getWidgetSizeUtil()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->r:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "widgetSizeUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final hasEnforcedCornerRadius()Z
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->getClipToOutline()Z

    move-result p0

    return p0
.end method

.method public final hideIndicator()V
    .locals 0

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->d()V

    :cond_0
    return-void
.end method

.method public final isChildItemScrolling()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/Scrollable$DefaultImpls;->isChildItemScrolling(Lcom/honeyspace/ui/common/Scrollable;)Z

    move-result p0

    return p0
.end method

.method public final isCurrentWidgetVerticallyScrollable()Z
    .locals 0

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->a(Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->isScrollable()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isDropAcceptable()Z
    .locals 1

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lbd/c;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->j()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final isHorizontallyResizable(I)Z
    .locals 4

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    iget-object p0, p0, Lbd/c;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-eqz p0, :cond_6

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcd/e;

    iget-object v2, v2, Lcd/e;->b:Landroid/view/View;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v3, :cond_1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->isHorizontallyResizable(I)Z

    move-result v1

    xor-int/2addr v1, v2

    if-eqz v1, :cond_4

    move v0, v2

    :cond_5
    :goto_2
    xor-int/2addr v0, v2

    :cond_6
    return v0
.end method

.method public final isScrolling()Z
    .locals 3

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrollingForLooping()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move p0, v0

    goto :goto_1

    :cond_1
    :goto_0
    move p0, v2

    :goto_1
    if-ne p0, v2, :cond_2

    move v0, v2

    :cond_2
    return v0
.end method

.method public final isStackedWidget()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->l:Z

    return p0
.end method

.method public final isVerticallyResizable(I)Z
    .locals 4

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    iget-object p0, p0, Lbd/c;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-eqz p0, :cond_6

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcd/e;

    iget-object v2, v2, Lcd/e;->b:Landroid/view/View;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v3, :cond_1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->isVerticallyResizable(I)Z

    move-result v1

    xor-int/2addr v1, v2

    if-eqz v1, :cond_4

    move v0, v2

    :cond_5
    :goto_2
    xor-int/2addr v0, v2

    :cond_6
    return v0
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    const-string v0, "ev"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->cancelLongPress()V

    const/4 p0, 0x1

    return p0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->n:Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;->onTouchEvent(Landroid/view/MotionEvent;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->b(Landroid/view/MotionEvent;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;->hasPerformedLongPress()Z

    move-result p0

    return p0
.end method

.method public final onLongClick(Landroid/view/View;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    const-string v0, "ev"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->e:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->cancelLongPress()V

    return v1

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->n:Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;->onTouchEvent(Landroid/view/MotionEvent;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->b(Landroid/view/MotionEvent;)V

    return v1
.end method

.method public final reinflateChildrenWidgets()V
    .locals 9

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_5

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lfd/b;

    iget-object v0, p0, Lfd/b;->m:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "childItems[index]"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcd/e;

    iget-object v4, p0, Lfd/b;->l:Lcd/g;

    if-eqz v4, :cond_4

    iget-object v5, p0, Lfd/b;->o:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    if-lt v2, v6, :cond_0

    move-object v5, v7

    goto :goto_1

    :cond_0
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lfd/a;

    :goto_1
    if-eqz v5, :cond_4

    iget-object v6, v3, Lcd/e;->b:Landroid/view/View;

    instance-of v8, v6, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v8, :cond_1

    check-cast v6, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    goto :goto_2

    :cond_1
    move-object v6, v7

    :goto_2
    if-eqz v6, :cond_2

    invoke-virtual {v6}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v6

    goto :goto_3

    :cond_2
    move-object v6, v7

    :goto_3
    instance-of v8, v6, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    if-eqz v8, :cond_3

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    :cond_3
    invoke-virtual {p0, v3, v4, v5, v7}, Lfd/b;->a(Lcd/e;Lcd/g;Lfd/a;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public setContainerItemId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->j:I

    return-void
.end method

.method public setItemId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->k:I

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->n:Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-super {p0, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public final setUpChildrenWidgetsForWallpaperPreview()V
    .locals 2

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_2

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lfd/b;

    iget-object p0, p0, Lfd/b;->m:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcd/e;

    iget-object v0, v0, Lcd/e;->b:Landroid/view/View;

    instance-of v1, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setUpForWallpaperPreview()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final setWidgetSizeUtil(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->r:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    return-void
.end method

.method public final showAndHideIndicator()V
    .locals 0

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->e()V

    :cond_0
    return-void
.end method

.method public final showIndicator()V
    .locals 3

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCurrentPageScroll()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->s:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->t:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateIndicatorAlpha(F)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->g()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->h()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->k:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->f()V

    :cond_1
    return-void
.end method

.method public final skipScroll()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/Scrollable$DefaultImpls;->skipScroll(Lcom/honeyspace/ui/common/Scrollable;)V

    return-void
.end method

.method public final updateWidgetSize(IILum/g;)V
    .locals 6

    const-string v0, "resize"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lbd/c;

    if-eqz p0, :cond_7

    iget-object v0, p0, Lbd/c;->j:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-eqz v0, :cond_4

    iget v1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    const-string v2, "id="

    const-string v3, " updateWidgetSize spanX="

    const-string v4, " spanY="

    invoke-static {v2, v1, v3, p1, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iput p1, v1, Lcd/g;->b:I

    :goto_0
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    iput p2, v1, Lcd/g;->c:I

    :goto_1
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcd/e;

    iget-object v3, v3, Lcd/e;->a:Lcd/f;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcd/f;

    iput p1, v2, Lcd/f;->j:I

    iput p2, v2, Lcd/f;->k:I

    iget v2, v2, Lcd/f;->h:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->e:Landroid/content/Context;

    invoke-interface {p3, v2, v5, v3, v4}, Lum/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_3
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x()V

    :cond_4
    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p3

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter"

    invoke-static {p3, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Lfd/b;

    iget-object v0, p3, Lfd/b;->i:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-virtual {v0, p1, p2}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWidgetResizeResult(II)Lcom/honeyspace/ui/common/widget/ResizeResult;

    move-result-object p1

    iget-object p2, p3, Lfd/b;->m:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5
    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcd/e;

    iget-object v0, v0, Lcd/e;->b:Landroid/view/View;

    instance-of v1, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v1, :cond_5

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getWidth()I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getHeight()I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setResizeScaleResult(Lcom/honeyspace/ui/common/widget/ResizeResult;)V

    invoke-virtual {p3, v0}, Lfd/b;->g(Landroid/view/View;)V

    goto :goto_4

    :cond_6
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(II)V

    :cond_7
    return-void
.end method
