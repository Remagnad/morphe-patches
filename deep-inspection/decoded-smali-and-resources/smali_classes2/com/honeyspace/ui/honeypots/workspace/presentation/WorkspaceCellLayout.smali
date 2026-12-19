.class public final Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;
.super Lcom/honeyspace/ui/common/CellLayout;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;
.implements Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;


# static fields
.field public static final synthetic I:I


# instance fields
.field public A:Lcom/honeyspace/ui/common/drag/DragInfo;

.field public B:Landroid/animation/ObjectAnimator;

.field public final C:Lmm/j;

.field public D:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

.field public E:Lof/w;

.field public F:Z

.field public final G:Lmm/j;

.field public H:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

.field public final e:Ljava/lang/String;

.field public h:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

.field public i:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

.field public j:Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

.field public final k:Lmm/j;

.field public final l:Lmm/j;

.field public final m:Lmm/j;

.field public final n:Lmm/j;

.field public final o:Lmm/j;

.field public p:Landroid/graphics/Point;

.field public q:Lof/x0;

.field public final r:Lmm/j;

.field public s:Landroid/graphics/Point;

.field public t:Landroid/graphics/Point;

.field public u:Lkotlinx/coroutines/Job;

.field public v:I

.field public w:Lkotlinx/coroutines/Job;

.field public x:Lcom/honeyspace/ui/common/iconview/IconView;

.field public y:Lkotlinx/coroutines/Job;

.field public z:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "WorkspaceCellLayout"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->e:Ljava/lang/String;

    new-instance p1, Lof/h0;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lof/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->k:Lmm/j;

    new-instance p1, Lof/h0;

    const/4 v0, 0x4

    invoke-direct {p1, p0, v0}, Lof/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->l:Lmm/j;

    new-instance p1, Lof/h0;

    const/4 v0, 0x7

    invoke-direct {p1, p0, v0}, Lof/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->m:Lmm/j;

    new-instance p1, Lof/h0;

    const/4 v0, 0x3

    invoke-direct {p1, p0, v0}, Lof/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->n:Lmm/j;

    new-instance p1, Lof/h0;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Lof/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->o:Lmm/j;

    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, p2, p2}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p:Landroid/graphics/Point;

    new-instance p1, Lof/h0;

    const/4 v1, 0x2

    invoke-direct {p1, p0, v1}, Lof/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->r:Lmm/j;

    new-instance p1, Landroid/graphics/Point;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    new-instance p1, Lof/h0;

    const/4 v1, 0x6

    invoke-direct {p1, p0, v1}, Lof/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->C:Lmm/j;

    new-instance p1, Lof/h0;

    const/4 v1, 0x5

    invoke-direct {p1, p0, v1}, Lof/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->G:Lmm/j;

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    new-instance p1, Le2/a;

    const/16 v1, 0x19

    invoke-direct {p1, v1, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lyd/a;

    invoke-direct {p1, p0, v0}, Lyd/a;-><init>(Lcom/honeyspace/common/log/LogTag;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    new-instance p1, Ljc/q1;

    const/16 p2, 0xb

    invoke-direct {p1, p2, p0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->setOnDropViewToCellFinished(Lum/c;)V

    return-void
.end method

.method public static c(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q1:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public static d(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O1:Lpf/t1;

    invoke-virtual {v0}, Lpf/t1;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "skip goToHomeScreen except when in PageEdit"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageReorder()Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedSpringAnimation()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "skip goToHomeScreen when reorder"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L1:Z

    if-eqz v0, :cond_2

    const-string v0, "skip goToHomeScreen when stateChanging"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R1:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public static final synthetic e(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lkf/k;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getBinding()Lkf/k;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic f(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lcom/honeyspace/ui/common/entity/HoneyPot;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getParentHoney()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic g(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lof/a0;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getStackedWidgetCreateModeBackgroundHolder()Lof/a0;

    move-result-object p0

    return-object p0
.end method

.method private final getBinding()Lkf/k;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkf/k;

    return-object p0
.end method

.method private final getClipDataHelper()Lcom/honeyspace/ui/common/drag/ClipDataHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->o:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    return-object p0
.end method

.method private final getDragOperation()Lof/x0;
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->q:Lof/x0;

    if-nez v0, :cond_0

    new-instance v0, Lof/x0;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lof/x0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageId()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v3

    const-string v4, "dragOperation has not been initialized, pageIndex = "

    const-string v5, ", pageId = "

    const-string v6, ", visible? "

    invoke-static {v4, v1, v5, v2, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method private final getFrvModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->r:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    return-object p0
.end method

.method private final getPageId()I
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result p0

    return p0
.end method

.method private final getPageReorder()Lcom/honeyspace/ui/common/pagereorder/PageReorder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->n:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    return-object p0
.end method

.method private final getParentHoney()Lcom/honeyspace/ui/common/entity/HoneyPot;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    return-object p0
.end method

.method private final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->G:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method private final getStackedWidgetCreateModeBackgroundHolder()Lof/a0;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->C:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lof/a0;

    return-object p0
.end method

.method private final getStackedWidgetMaximumToastJob()Lkotlinx/coroutines/Job;
    .locals 6

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lof/n0;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lof/n0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->m:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    return-object p0
.end method

.method public static final synthetic h(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p0

    return-object p0
.end method

.method public static final i(Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p0, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t(Landroid/graphics/Point;)Llf/i0;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Llf/i0;->getId()I

    move-result p0

    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->I(IZ)V

    :cond_1
    return-void
.end method

.method public static final j(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/List;)V
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    instance-of v2, v0, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const-string v6, "null cannot be cast to non-null type com.honeyspace.sdk.transition.SearchableView"

    if-eqz v2, :cond_0

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v0

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v2

    invoke-static {v2, v0, v1, v3, v4}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILjava/util/List;ZZ)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T1:Lpf/n;

    invoke-interface {v1, v0, v5}, Lpf/n;->l(Llf/i0;Lum/a;)V

    goto/16 :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const-string v7, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v2, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    invoke-static {v8, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v8

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/4 v13, 0x0

    move v9, v2

    move v10, v7

    invoke-virtual/range {v8 .. v13}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v9

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v10, "dragItemList"

    invoke-static {v1, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lpf/m0;

    invoke-direct {v14, v8, v9, v1, v5}, Lpf/m0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILjava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-object/from16 v8, p0

    invoke-virtual {v8, v2, v7}, Lcom/honeyspace/ui/common/CellLayout;->getFolderChildAt(II)Lcom/honeyspace/ui/common/iconview/FolderIconView;

    move-result-object v9

    if-eqz v9, :cond_1

    const/4 v5, 0x4

    invoke-virtual {v9, v5}, Landroid/view/View;->setVisibility(I)V

    move-object v5, v9

    :cond_1
    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v6

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v9

    const/4 v13, 0x1

    const/4 v12, 0x1

    const/4 v11, 0x1

    invoke-static {v9, v6, v1, v4, v4}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILjava/util/List;ZZ)V

    invoke-virtual {v5, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v8

    move v9, v2

    move v10, v7

    invoke-virtual/range {v8 .. v13}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    new-instance v0, Lka/s;

    const/4 v1, 0x3

    invoke-direct {v0, v5, v1}, Lka/s;-><init>(Lcom/honeyspace/ui/common/iconview/FolderIconView;I)V

    invoke-virtual {v5, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public static v(Llf/i0;Lcom/honeyspace/sdk/source/entity/BaseItem;)Z
    .locals 2

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v0, :cond_0

    new-instance v0, Landroid/graphics/Point;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanX()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanY()I

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v0, :cond_1

    new-instance v0, Landroid/graphics/Point;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Llf/i0;->getSpanX()I

    move-result p1

    iget v1, v0, Landroid/graphics/Point;->x:I

    if-ne p1, v1, :cond_2

    invoke-virtual {p0}, Llf/i0;->getSpanY()I

    move-result p0

    iget p1, v0, Landroid/graphics/Point;->y:I

    if-ne p0, p1, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method


# virtual methods
.method public final A(Lcom/honeyspace/ui/common/drag/DragItem;Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;)V
    .locals 17

    move-object/from16 v9, p0

    move-object/from16 v0, p3

    invoke-virtual/range {p0 .. p2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->u(Lcom/honeyspace/ui/common/drag/DragItem;Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v10, 0x2

    if-eqz v1, :cond_9

    invoke-interface/range {p2 .. p2}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getView()Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v4

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v6

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v1

    invoke-direct {v3, v4, v5, v6, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const v4, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v4

    int-to-float v5, v10

    div-float/2addr v1, v5

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    div-float/2addr v6, v5

    iget v4, v0, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerX()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v1

    cmpl-float v4, v4, v5

    const/4 v5, 0x1

    if-ltz v4, :cond_0

    iget v4, v0, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerX()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v1

    cmpg-float v1, v4, v7

    if-gtz v1, :cond_0

    iget v1, v0, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v6

    cmpl-float v1, v1, v4

    if-ltz v1, :cond_0

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v6

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    move v0, v5

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_9

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->o()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H()V

    iget v0, v9, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    if-eq v0, v10, :cond_6

    const-string v0, "show StackedWidgetBg"

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getStackedWidgetCreateModeBackgroundHolder()Lof/a0;

    move-result-object v0

    invoke-interface/range {p2 .. p2}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "targetView"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lof/a0;->c:Landroid/view/View;

    iget-object v3, v0, Lof/a0;->d:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lof/y;

    iget-object v7, v6, Lof/y;->a:Landroid/view/View;

    invoke-static {v7, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    :goto_1
    if-eqz v6, :cond_3

    invoke-virtual {v6}, Lof/y;->b()V

    goto :goto_2

    :cond_3
    new-instance v4, Lof/y;

    new-instance v6, Lof/z;

    invoke-direct {v6, v2, v0}, Lof/z;-><init>(ILjava/lang/Object;)V

    iget-object v2, v0, Lof/a0;->a:Landroid/content/res/Resources;

    iget-object v7, v0, Lof/a0;->b:Lum/a;

    invoke-direct {v4, v1, v2, v7, v6}, Lof/y;-><init>(Landroid/view/View;Landroid/content/res/Resources;Lum/a;Lof/z;)V

    invoke-virtual {v3, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Lof/y;->b()V

    :goto_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lof/y;

    iget-object v4, v4, Lof/y;->a:Landroid/view/View;

    iget-object v6, v0, Lof/a0;->c:Landroid/view/View;

    invoke-static {v4, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v5

    if-eqz v4, :cond_4

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lof/y;

    invoke-virtual {v1}, Lof/y;->a()V

    goto :goto_4

    :cond_6
    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->y:Lkotlinx/coroutines/Job;

    if-nez v0, :cond_8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-nez v0, :cond_8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_8

    invoke-interface/range {p2 .. p2}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getDropTargetType()I

    move-result v0

    if-nez v0, :cond_7

    const-wide/16 v0, 0x7d0

    goto :goto_5

    :cond_7
    const-wide/16 v0, 0x320

    :goto_5
    move-wide v1, v0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v6

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lof/m0;

    const/4 v8, 0x0

    move-object v0, v14

    move-object/from16 v3, p0

    move-object/from16 v4, p2

    move-object/from16 v7, p4

    invoke-direct/range {v0 .. v8}, Lof/m0;-><init>(JLcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/ui/common/drag/DragType;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, v9, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->y:Lkotlinx/coroutines/Job;

    :cond_8
    move v2, v10

    goto :goto_6

    :cond_9
    iget v0, v9, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    if-ne v0, v10, :cond_a

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getStackedWidgetCreateModeBackgroundHolder()Lof/a0;

    move-result-object v0

    invoke-virtual {v0}, Lof/a0;->a()V

    :cond_a
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p()V

    :goto_6
    iput v2, v9, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    return-void
.end method

.method public final B(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/common/drag/DragItem;)V
    .locals 3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p2

    const-string v0, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem"

    invoke-static {p2, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {p2, p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setFolderTargetView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    new-instance v1, Lof/o0;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0}, Lof/o0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t1:Lum/e;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P0(Lcom/honeyspace/sdk/source/entity/PendingItem;)V

    invoke-virtual {p0, p1, v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->q(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x:Lcom/honeyspace/ui/common/iconview/IconView;

    return-void
.end method

.method public final C(Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 8

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "widgetItem"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "onWidgetDropOntoWidgetDropTarget"

    invoke-static {v0, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getDropTargetType()I

    move-result p0

    const/4 v1, 0x0

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez p0, :cond_4

    instance-of p0, p1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz p0, :cond_4

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Llf/i0;

    instance-of v6, v5, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    if-eqz v6, :cond_1

    check-cast v5, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getAppWidgetId()I

    move-result v5

    move-object v6, p1

    check-cast v6, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v6}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v6

    if-ne v5, v6, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    move v5, v3

    :goto_0
    if-eqz v5, :cond_0

    move-object v1, v2

    :cond_2
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_9

    const-string p0, "create StackedWidget with Drag & Drop"

    invoke-static {v0, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object p0

    invoke-virtual {p0, v3}, Lpf/k;->d(Z)V

    instance-of p0, p3, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz p0, :cond_3

    move-object p0, p3

    check-cast p0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->y(Landroid/content/ComponentName;Landroid/os/UserHandle;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setWidgetId(I)V

    invoke-virtual {v0, p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m0(Lcom/honeyspace/sdk/source/entity/PendingItem;I)Z

    move-result p1

    if-eqz p1, :cond_3

    iput-object p0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p1:Llf/i0;

    goto/16 :goto_2

    :cond_3
    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->F(Llf/i0;)V

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result p0

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v2

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v1, p0

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I(IIILandroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;ZLcom/honeyspace/ui/common/drag/DragType;)V

    goto :goto_2

    :cond_4
    invoke-interface {p1}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getDropTargetType()I

    move-result p0

    if-ne p0, v4, :cond_9

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Llf/i0;

    invoke-virtual {v5}, Llf/i0;->getId()I

    move-result v5

    invoke-interface {p1}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getContainerId()I

    move-result v6

    if-ne v5, v6, :cond_6

    move v5, v4

    goto :goto_1

    :cond_6
    move v5, v3

    :goto_1
    if-eqz v5, :cond_5

    move-object v1, v2

    :cond_7
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_9

    instance-of p0, p3, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz p0, :cond_8

    move-object p0, p3

    check-cast p0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->y(Landroid/content/ComponentName;Landroid/os/UserHandle;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setWidgetId(I)V

    invoke-virtual {v0, p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m0(Lcom/honeyspace/sdk/source/entity/PendingItem;I)Z

    move-result p1

    if-eqz p1, :cond_8

    iput-object p0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p1:Llf/i0;

    goto :goto_2

    :cond_8
    invoke-virtual {v1}, Llf/i0;->c()I

    move-result p0

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v2

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v1, p0

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I(IIILandroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;ZLcom/honeyspace/ui/common/drag/DragType;)V

    :cond_9
    :goto_2
    return-void
.end method

.method public final D(Landroid/view/View;Llf/x;)V
    .locals 7

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v0, "context"

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    iget v0, p2, Llf/x;->d:I

    iget v3, p2, Llf/x;->e:I

    iget v4, p2, Llf/x;->f:I

    iget p2, p2, Llf/x;->g:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " min span is larger than current span, spanX : "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", spanY : "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", minSpanX : "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", minSpanY : "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    return-void
.end method

.method public final E(Landroid/view/View;)V
    .locals 4

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getParentHoney()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v3}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    invoke-static {v3, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    check-cast v1, Lcom/honeyspace/sdk/Honey;

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getParentHoney()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object p0

    const/4 p1, 0x0

    const/4 v0, 0x2

    invoke-static {p0, v1, p1, v0, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method public final F(Llf/x;I)Z
    .locals 13

    iget-object v9, p1, Llf/x;->c:Landroid/graphics/Point;

    const/4 v10, 0x1

    const/4 v11, 0x2

    const/4 v12, 0x0

    if-ne p2, v11, :cond_0

    move v0, v10

    goto :goto_0

    :cond_0
    move v0, v12

    :goto_0
    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setIsBounceNeeded(Z)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    invoke-static {v0, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_e

    new-instance v0, Landroid/graphics/Rect;

    iget v2, v9, Landroid/graphics/Point;->x:I

    iget v3, v9, Landroid/graphics/Point;->y:I

    iget v4, p1, Llf/x;->d:I

    add-int/2addr v4, v2

    iget v5, p1, Llf/x;->e:I

    add-int/2addr v5, v3

    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v3

    invoke-virtual {v2, v0, v3, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t0(Landroid/graphics/Rect;II)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "reorder swap"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getDragOperation()Lof/x0;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v2

    invoke-virtual {v0, v2}, Lof/x0;->h(I)V

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getDragOperation()Lof/x0;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v2, p1, Llf/x;->c:Landroid/graphics/Point;

    iget v3, v2, Landroid/graphics/Point;->x:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget v4, p1, Llf/x;->d:I

    iget v5, p1, Llf/x;->e:I

    invoke-virtual {v0, v3, v2, v4, v5}, Lof/x0;->d(IIII)Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    iget v4, p1, Llf/x;->a:I

    sub-int/2addr v4, v3

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    iget v5, p1, Llf/x;->b:I

    sub-int/2addr v5, v3

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Rect;->offset(II)V

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iget-object v3, v0, Lof/x0;->j:Ljava/util/ArrayList;

    iget-object v4, v0, Lof/x0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v4, p1, v2, v3, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->V(Llf/x;Landroid/graphics/Rect;Ljava/util/ArrayList;I)Z

    invoke-virtual {v0, v2, p1, p2}, Lof/x0;->j(Landroid/graphics/Rect;Llf/x;I)V

    new-instance v2, Lof/w0;

    invoke-direct {v2}, Lof/w0;-><init>()V

    iget-object v3, v0, Lof/x0;->r:[I

    invoke-virtual {v0, p1, v3, v2, v1}, Lof/x0;->g(Llf/x;[ILof/w0;I)Lof/w0;

    iget-boolean v0, v2, Lof/w0;->d:Z

    if-eqz v0, :cond_2

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iget-object v3, v2, Lof/w0;->a:Landroid/util/ArrayMap;

    iget v5, p1, Llf/x;->h:I

    invoke-virtual {v4, v3, v0, v5}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->d0(Landroid/util/ArrayMap;Landroid/util/ArrayMap;I)V

    invoke-virtual {v4, v0, v5, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D0(Landroid/util/ArrayMap;II)V

    :cond_2
    iget-boolean v0, v2, Lof/w0;->d:Z

    goto :goto_1

    :cond_3
    move v0, v12

    :goto_1
    if-eqz v0, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "reorder success targetCell="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->r()V

    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2, v9}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    goto/16 :goto_5

    :cond_4
    const-string v0, "reorder fail"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    new-array v1, v11, [I

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v2

    iget v3, v9, Landroid/graphics/Point;->x:I

    iget v4, v9, Landroid/graphics/Point;->y:I

    iget v5, p1, Llf/x;->d:I

    iget v6, p1, Llf/x;->e:I

    const/4 v8, 0x0

    move-object v7, v9

    invoke-virtual/range {v0 .. v8}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q([IIIIIILandroid/graphics/Point;Z)Z

    move-result v0

    if-nez v0, :cond_b

    const/4 v0, 0x3

    if-eq p2, v0, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result p2

    const/16 v0, 0xff

    if-ne p2, v0, :cond_5

    goto/16 :goto_4

    :cond_5
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->B:Landroid/animation/ObjectAnimator;

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    instance-of v0, p2, Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    check-cast p2, Landroid/graphics/drawable/LayerDrawable;

    goto :goto_2

    :cond_7
    move-object p2, v1

    :goto_2
    if-eqz p2, :cond_a

    new-instance v0, Landroid/graphics/LightingColorFilter;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0603d0

    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-direct {v0, v2, v12}, Landroid/graphics/LightingColorFilter;-><init>(II)V

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/LayerDrawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    const v0, 0x7f0a03af

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v2, v0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v2, :cond_8

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_3

    :cond_8
    move-object v0, v1

    :goto_3
    if-eqz v0, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0603d1

    invoke-virtual {v2, v3, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    invoke-virtual {v0, v10, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0700ef

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    sub-int v1, v0, v1

    invoke-static {v12, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    rsub-int/lit8 v1, v1, 0x0

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    sub-int v2, v0, v2

    invoke-static {v12, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    rsub-int/lit8 v2, v2, 0x0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    sub-int v4, v0, v4

    invoke-static {v12, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    iget-object v5, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    sub-int/2addr v0, v5

    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr v0, v3

    invoke-virtual {p2, v1, v2, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object v0, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/LauncherAnimUtils;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;->getDRAWABLE_ALPHA()Landroid/util/IntProperty;

    move-result-object v0

    new-array v1, v11, [I

    fill-array-data v1, :array_0

    invoke-static {p2, v0, v1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object p2

    const-wide/16 v0, 0xc8

    invoke-virtual {p2, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    invoke-virtual {p2}, Landroid/animation/ObjectAnimator;->start()V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->B:Landroid/animation/ObjectAnimator;

    :cond_b
    :goto_4
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p2

    iget-object v0, p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m1:Llf/i0;

    if-nez v0, :cond_c

    new-instance p2, Landroid/graphics/Point;

    const/4 v1, -0x1

    invoke-direct {p2, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_5

    :cond_c
    const/4 v1, -0x1

    new-instance v0, Landroid/graphics/Point;

    iget-object v2, p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m1:Llf/i0;

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v2

    iget-object p2, p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m1:Llf/i0;

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result p2

    invoke-direct {v0, v2, p2}, Landroid/graphics/Point;-><init>(II)V

    move-object p2, v0

    :goto_5
    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    goto :goto_6

    :cond_d
    const-string p2, "reorder revert"

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->r()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H()V

    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2, v9}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    :goto_6
    iget p2, v9, Landroid/graphics/Point;->x:I

    iget v0, v9, Landroid/graphics/Point;->y:I

    iget v2, p1, Llf/x;->d:I

    iget v3, p1, Llf/x;->e:I

    invoke-virtual {p0, p2, v0, v2, v3}, Lcom/honeyspace/ui/common/CellLayout;->isOccupied(IIII)Z

    move-result p2

    if-nez p2, :cond_e

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    iget v0, p1, Llf/x;->d:I

    iget p1, p1, Llf/x;->e:I

    invoke-virtual {p0, v0, p1, p2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->k(IILandroid/graphics/Point;)V

    :cond_e
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    invoke-static {v1, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result p0

    xor-int/2addr p0, v10

    return p0

    :array_0
    .array-data 4
        0x0
        0xff
    .end array-data
.end method

.method public final G()V
    .locals 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "getChildAt(index)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v3, v2, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v3, :cond_0

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->isRunningBounceAnimation()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->stopBounceAnimation()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final H()V
    .locals 12

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Llf/i0;

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Llf/i0;

    invoke-virtual {v9}, Llf/i0;->getId()I

    move-result v10

    invoke-virtual {v4}, Llf/i0;->getId()I

    move-result v11

    if-ne v10, v11, :cond_3

    invoke-virtual {v9}, Llf/i0;->d()I

    move-result v10

    invoke-virtual {v4}, Llf/i0;->d()I

    move-result v11

    if-ne v10, v11, :cond_2

    invoke-virtual {v9}, Llf/i0;->e()I

    move-result v10

    invoke-virtual {v4}, Llf/i0;->e()I

    move-result v11

    if-ne v10, v11, :cond_2

    invoke-virtual {v9}, Llf/i0;->c()I

    move-result v9

    invoke-virtual {v4}, Llf/i0;->c()I

    move-result v10

    if-eq v9, v10, :cond_3

    :cond_2
    move v9, v5

    goto :goto_1

    :cond_3
    move v9, v8

    :goto_1
    if-eqz v9, :cond_1

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    :goto_2
    check-cast v7, Llf/i0;

    if-eqz v7, :cond_0

    iput-boolean v8, v7, Llf/i0;->i:Z

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    invoke-virtual {v2}, Landroidx/databinding/ObservableArrayList;->clear()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v5

    if-eqz v0, :cond_6

    invoke-virtual {v2, v1}, Landroidx/databinding/ObservableArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v2}, Landroidx/databinding/ObservableArrayList;->clear()V

    :cond_6
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getDragOperation()Lof/x0;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lof/x0;->h(I)V

    :cond_7
    return-void
.end method

.method public final I(IZ)V
    .locals 7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result v0

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    const-string p1, "showResizableFrame - ignored by scroll"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Llf/i0;

    instance-of v6, v5, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Llf/i0;->getId()I

    move-result v5

    if-ne v5, p1, :cond_3

    move v5, v2

    goto :goto_1

    :cond_3
    move v5, v1

    :goto_1
    if-eqz v5, :cond_2

    goto :goto_2

    :cond_4
    move-object v3, v4

    :goto_2
    check-cast v3, Llf/i0;

    if-nez v3, :cond_5

    const-string p1, "showResizableFrame - Item is not found"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithId(I)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_6

    const-string p1, "showResizableFrame - targetView is not found"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_6
    instance-of v0, p1, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-nez v0, :cond_7

    const-string p1, "The view to drop is not widget view thus cancel showing resize frame"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_7
    iput-object v4, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->s:Landroid/graphics/Point;

    new-instance v0, Lof/x0;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lof/x0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->q:Lof/x0;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->D:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-nez v0, :cond_8

    sget-object v0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->D:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    :cond_8
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n1:Llf/i0;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object v0

    check-cast p1, Lcom/honeyspace/ui/common/widget/SpannableView;

    invoke-virtual {v0, p1, p0, p0}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->showResizeFrame(Lcom/honeyspace/ui/common/widget/SpannableView;Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->isResizable()Z

    move-result p1

    if-eqz p2, :cond_9

    if-nez p1, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object p0

    invoke-static {p0, v4, v2, v4}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->clearResizeFrameIfExists$default(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Ljava/lang/String;ILjava/lang/Object;)V

    :cond_9
    return-void
.end method

.method public final J(I)V
    .locals 5

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Llf/i0;

    instance-of v4, v3, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Llf/i0;->getWidgetId()I

    move-result v3

    if-ne p1, v3, :cond_1

    move v3, v2

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_0

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Llf/i0;->getId()I

    move-result p1

    invoke-virtual {p0, p1, v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->I(IZ)V

    :cond_3
    return-void
.end method

.method public final K(I)V
    .locals 4

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Llf/i0;

    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Llf/i0;->getId()I

    move-result v2

    if-ne v2, p1, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_0

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    check-cast v1, Llf/i0;

    if-nez v1, :cond_3

    const-string p1, "showWidgetFocusOutline - Item is not found"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_3
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithId(I)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_4

    const-string p1, "showWidgetFocusOutline - targetView is not found"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_4
    instance-of v0, p1, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-nez v0, :cond_5

    const-string p1, "The view to drop is not widget view thus cancel showing resize frame"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getWidgetFocusOutlineHolder()Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    move-result-object v0

    check-cast p1, Lcom/honeyspace/ui/common/widget/SpannableView;

    invoke-virtual {v0, p1, p0}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;->showWidgetFocusOutline(Lcom/honeyspace/ui/common/widget/SpannableView;Lcom/honeyspace/ui/common/CellLayout;)V

    return-void
.end method

.method public final L()V
    .locals 8

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v4, :cond_0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.domain.model.WorkspaceItem"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v2

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lof/g0;

    invoke-virtual {v3}, Llf/i0;->d()I

    move-result v6

    invoke-virtual {v3}, Llf/i0;->e()I

    move-result v3

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v7

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v2

    invoke-direct {v5, v6, v3, v7, v2}, Lof/g0;-><init>(IIII)V

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    sget-object v2, Ljc/c0;->H:Ljc/c0;

    invoke-static {v1, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v1

    new-instance v2, Lcn/f;

    invoke-direct {v2, v1}, Lcn/f;-><init>(Lcn/g;)V

    :cond_3
    :goto_2
    invoke-virtual {v2}, Lcn/f;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v2}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/SpannableView;

    instance-of v3, v1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz v3, :cond_4

    move-object v3, v1

    check-cast v3, Lcom/honeyspace/sdk/transition/SearchableView;

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    if-eqz v3, :cond_3

    invoke-interface {v3}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lof/g0;

    if-eqz v3, :cond_3

    new-instance v4, Lof/r0;

    invoke-direct {v4, p0, v1, v3}, Lof/r0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/widget/SpannableView;Lof/g0;)V

    iget v5, v3, Lof/g0;->c:I

    iget v3, v3, Lof/g0;->d:I

    invoke-interface {v1, v5, v3, v4}, Lcom/honeyspace/ui/common/widget/SpannableView;->updateWidgetSize(IILum/g;)V

    goto :goto_2

    :cond_5
    return-void
.end method

.method public final M()V
    .locals 8

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v4, :cond_0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.domain.model.WorkspaceItem"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v2

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lof/g0;

    invoke-virtual {v3}, Llf/i0;->d()I

    move-result v6

    invoke-virtual {v3}, Llf/i0;->e()I

    move-result v3

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v7

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v2

    invoke-direct {v5, v6, v3, v7, v2}, Lof/g0;-><init>(IIII)V

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    sget-object v2, Ljc/c0;->I:Ljc/c0;

    invoke-static {v1, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v1

    new-instance v2, Lcn/f;

    invoke-direct {v2, v1}, Lcn/f;-><init>(Lcn/g;)V

    :cond_3
    :goto_2
    invoke-virtual {v2}, Lcn/f;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v2}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/SpannableView;

    instance-of v3, v1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz v3, :cond_4

    move-object v3, v1

    check-cast v3, Lcom/honeyspace/sdk/transition/SearchableView;

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    if-eqz v3, :cond_3

    invoke-interface {v3}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lof/g0;

    if-eqz v3, :cond_3

    new-instance v4, Lof/s0;

    invoke-direct {v4, p0, v1, v3}, Lof/s0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/widget/SpannableView;Lof/g0;)V

    iget v5, v3, Lof/g0;->c:I

    iget v3, v3, Lof/g0;->d:I

    invoke-interface {v1, v5, v3, v4}, Lcom/honeyspace/ui/common/widget/SpannableView;->updateWidgetSize(IILum/g;)V

    goto :goto_2

    :cond_5
    return-void
.end method

.method public final addItem(Landroid/view/View;IIII)V
    .locals 6

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super/range {p0 .. p5}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;IIII)V

    iget-boolean p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->F:Z

    if-nez p2, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    goto/16 :goto_0

    :cond_1
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p2

    const/4 p3, 0x0

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p2

    iget-object p4, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-static {p4}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p4}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v1

    instance-of p3, p2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz p3, :cond_2

    if-eqz v1, :cond_2

    instance-of p3, p1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz p3, :cond_2

    check-cast p2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result p2

    move-object p3, p1

    check-cast p3, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {p3}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result p4

    if-ne p2, p4, :cond_2

    invoke-virtual {p3}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result p2

    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "startPendingWidgetDropAnimationIfNeeded - widgetId: "

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p2, 0x4

    invoke-virtual {p3, p2}, Landroid/view/View;->setVisibility(I)V

    new-instance p2, Lof/w;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p3

    iget p3, p3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I1:F

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p4

    iget p4, p4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J1:F

    invoke-direct {v4, p3, p4}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v5, Lof/p0;

    invoke-direct {v5, p1, p0}, Lof/p0;-><init>(Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V

    move-object v0, p2

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lof/w;-><init>(Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Landroid/view/View;Landroid/graphics/PointF;Lof/p0;)V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->E:Lof/w;

    const-string p0, "startAnimation"

    invoke-static {p2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Landroidx/dynamicanimation/animation/q;

    new-instance p1, Landroidx/dynamicanimation/animation/p;

    invoke-direct {p1}, Landroidx/dynamicanimation/animation/p;-><init>()V

    invoke-direct {p0, p1}, Landroidx/dynamicanimation/animation/q;-><init>(Landroidx/dynamicanimation/animation/p;)V

    new-instance p1, Landroidx/dynamicanimation/animation/r;

    invoke-direct {p1}, Landroidx/dynamicanimation/animation/r;-><init>()V

    const/high16 p3, 0x43480000    # 200.0f

    invoke-virtual {p1, p3}, Landroidx/dynamicanimation/animation/r;->b(F)V

    const p3, 0x3f47ae14    # 0.78f

    invoke-virtual {p1, p3}, Landroidx/dynamicanimation/animation/r;->a(F)V

    iput-object p1, p0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const p1, 0x3b03126f    # 0.002f

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/k;->e(F)V

    new-instance p1, Lof/u;

    invoke-direct {p1, p2}, Lof/u;-><init>(Lof/w;)V

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/k;->b(Landroidx/dynamicanimation/animation/i;)V

    new-instance p1, Lne/d;

    const/4 p3, 0x2

    invoke-direct {p1, p3, p2}, Lne/d;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/k;->g(F)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroidx/dynamicanimation/animation/q;->k(F)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final calculateCellSize(II)V
    .locals 5

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz v0, :cond_0

    iget-object v1, v0, Llf/s;->o:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/b;

    invoke-virtual {v2}, Llf/b;->f()I

    move-result v2

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/b;

    invoke-virtual {v3}, Llf/b;->c()I

    move-result v3

    add-int/2addr v3, v2

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/b;

    invoke-virtual {v2}, Llf/b;->d()I

    move-result v2

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/b;

    invoke-virtual {v1}, Llf/b;->e()I

    move-result v1

    add-int/2addr v1, v2

    iget-object v2, v0, Llf/s;->m:Llf/r;

    invoke-virtual {v2}, Llf/r;->R()Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->x:I

    sub-int/2addr v4, v1

    invoke-virtual {p0, v4}, Lcom/honeyspace/ui/common/CellLayout;->setCellLayoutWidth(I)V

    invoke-virtual {v2}, Llf/r;->R()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v3

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/CellLayout;->setCellLayoutHeight(I)V

    iget-object v0, v0, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconPadding()Landroid/graphics/Point;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p:Landroid/graphics/Point;

    sget-object v0, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->setCellLayoutWidth(I)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/CellLayout;->setCellLayoutHeight(I)V

    new-instance p1, Landroid/graphics/Point;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p:Landroid/graphics/Point;

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellLayoutWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p2

    div-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->setCellWidth(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellLayoutHeight()I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result p2

    div-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->setCellHeight(I)V

    return-void
.end method

.method public final createLayoutParams(Landroid/view/View;IIII)Lcom/honeyspace/ui/common/CellLayout$LayoutParams;
    .locals 18

    move-object/from16 v0, p1

    const-string v1, "view"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v1, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    new-instance v5, Landroid/graphics/Point;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v2

    invoke-direct {v5, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getWidgetSizeUtil()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object v1

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j0()Landroid/graphics/Point;

    move-result-object v2

    if-nez v2, :cond_0

    new-instance v2, Landroid/graphics/Point;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellLayoutWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellLayoutHeight()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    :cond_0
    move-object v4, v2

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    instance-of v6, v2, Landroid/app/Application;

    move/from16 v2, p4

    move/from16 v3, p5

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWidgetSizePx(IILandroid/graphics/Point;Landroid/graphics/Point;Z)Landroid/util/Size;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getWidgetSizeUtil()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object v2

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v6

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j0()Landroid/graphics/Point;

    move-result-object v1

    if-nez v1, :cond_1

    new-instance v1, Landroid/graphics/Point;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellLayoutWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellLayoutHeight()I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    :cond_1
    move-object v7, v1

    move/from16 v3, p4

    move/from16 v4, p5

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->calculateWidgetSize(IIIILandroid/graphics/Point;)Lcom/honeyspace/ui/common/widget/ResizeResult;

    move-result-object v13

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createLpForHostView - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p0

    invoke-static {v2, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setResizeScaleResult(Lcom/honeyspace/ui/common/widget/ResizeResult;)V

    new-instance v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x60

    const/16 v17, 0x0

    move-object v8, v0

    move/from16 v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    invoke-direct/range {v8 .. v17}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;-><init>(IIIILcom/honeyspace/ui/common/widget/ResizeResult;Landroid/graphics/Rect;ZILkotlin/jvm/internal/f;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setup(IIIZ)V

    return-object v0

    :cond_2
    move-object/from16 v2, p0

    invoke-super/range {p0 .. p5}, Lcom/honeyspace/ui/common/CellLayout;->createLayoutParams(Landroid/view/View;IIII)Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public final focusSearch(Landroid/view/View;I)Landroid/view/View;
    .locals 1

    const-string v0, "clearWidgetFocusOutline"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getWidgetFocusOutlineHolder()Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;->clearWidgetFocusOutlineIfExists()V

    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getPageIndex()I
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    if-eqz v1, :cond_0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->i:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "resizableFrameHolder"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final getWidgetFocusOutlineHolder()Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->j:Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "widgetFocusOutlineHolder"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWidgetSizeUtil()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->h:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "widgetSizeUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final initAccessibilityMoveOperator(Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 8

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v5

    if-eqz v5, :cond_1

    new-instance v0, Lof/f0;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v3

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v6

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->getSharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object v7, v1

    move-object v1, v0

    move-object v2, p1

    move-object v4, p0

    invoke-direct/range {v1 .. v7}, Lof/f0;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/HoneySharedData;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setAccessibilityMoveOperator(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;)V

    :cond_1
    return-void
.end method

.method public final k(IILandroid/graphics/Point;)V
    .locals 11

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    iget v1, p3, Landroid/graphics/Point;->x:I

    sub-int/2addr v0, v1

    sub-int/2addr v0, p1

    goto :goto_0

    :cond_0
    iget v0, p3, Landroid/graphics/Point;->x:I

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Landroid/graphics/Point;

    iget p3, p3, Landroid/graphics/Point;->y:I

    invoke-direct {v3, v0, p3}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v5

    const/4 v8, 0x0

    const/16 v9, 0x40

    const/4 v10, 0x0

    move v6, p1

    move v7, p2

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->checkAndUpdateDragOutlinePosition$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;Landroid/content/Context;Landroid/graphics/Point;IIIIZILjava/lang/Object;)V

    return-void
.end method

.method public final l()V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of v0, p0, Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/graphics/drawable/LayerDrawable;

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_2

    invoke-virtual {p0, v1}, Landroid/graphics/drawable/LayerDrawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    const v0, 0x7f0a03af

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of v0, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_1

    :cond_1
    move-object p0, v1

    :goto_1
    if-eqz p0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(ILandroid/content/res/ColorStateList;)V

    :cond_2
    return-void
.end method

.method public final m()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x:Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "clearFolderBg "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/IconView;->setFolderBackground(ZLum/a;)V

    iput-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x:Lcom/honeyspace/ui/common/iconview/IconView;

    :cond_0
    return-void
.end method

.method public final n()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->w:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->w:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final o()V
    .locals 3

    const-string v0, "clearReorderJob"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->u:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->u:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 0

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->z(Landroid/view/DragEvent;[I)Z

    move-result p0

    return p0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getStackedWidgetCreateModeBackgroundHolder()Lof/a0;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lof/a0;->d:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    const/16 v3, 0xff

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lof/y;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v11, v1, Lof/y;->g:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    int-to-float v3, v3

    iget v4, v1, Lof/y;->j:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    sget-object v4, Lcom/honeyspace/transition/utils/GraphicsUtils;->INSTANCE:Lcom/honeyspace/transition/utils/GraphicsUtils;

    iget v5, v1, Lof/y;->h:I

    invoke-virtual {v4, v5, v3}, Lcom/honeyspace/transition/utils/GraphicsUtils;->getColorAlphaBound(II)I

    move-result v3

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v1, Lof/y;->a:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3}, Landroid/view/View;->getScaleX()F

    move-result v6

    mul-float/2addr v6, v5

    div-float/2addr v6, v2

    add-float/2addr v6, v4

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3}, Landroid/view/View;->getScaleY()F

    move-result v7

    mul-float/2addr v7, v5

    div-float/2addr v7, v2

    add-float/2addr v7, v4

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/view/View;->getScaleX()F

    move-result v5

    mul-float/2addr v5, v4

    iget v4, v1, Lof/y;->i:F

    mul-float/2addr v5, v4

    div-float/2addr v5, v2

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/view/View;->getScaleY()F

    move-result v3

    mul-float/2addr v3, v4

    iget v4, v1, Lof/y;->i:F

    mul-float/2addr v3, v4

    div-float/2addr v3, v2

    sub-float v2, v6, v5

    sub-float v8, v7, v3

    add-float v9, v6, v5

    add-float/2addr v3, v7

    iget-object v1, v1, Lof/y;->b:Landroid/content/res/Resources;

    const v4, 0x7f070b8a

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v10, v1

    move-object v4, p1

    move v5, v2

    move v6, v8

    move v7, v9

    move v8, v3

    move v9, v10

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    :cond_0
    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->onDraw(Landroid/graphics/Canvas;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->E:Lof/w;

    if-eqz p0, :cond_2

    iget-object v0, p0, Lof/w;->h:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p1, "update - widgetBitmap is recycled"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lof/w;->m:Landroid/graphics/Paint;

    int-to-float v3, v3

    iget-object p0, p0, Lof/w;->n:Lof/v;

    iget v4, p0, Lof/v;->e:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iget v4, p0, Lof/v;->a:F

    iget v5, p0, Lof/v;->b:F

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget v4, p0, Lof/v;->c:F

    iget p0, p0, Lof/v;->d:F

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v2

    invoke-virtual {v3, v4, p0, v5, v6}, Landroid/graphics/Matrix;->preScale(FFFF)Z

    invoke-virtual {p1, v0, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O1:Lpf/t1;

    invoke-virtual {v0}, Lpf/t1;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O1:Lpf/t1;

    invoke-virtual {v0}, Lpf/t1;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getFrvModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->isPageCenterOnScreen(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L1:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    move-object v0, p1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageReorder()Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type android.view.View"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->setupReorderingPage(Landroid/view/View;Landroid/view/MotionEvent;)V

    :cond_2
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final onWidgetResizableFrameClosed()V
    .locals 1

    const-string v0, "onWidgetResizableFrameClosed"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->G()V

    return-void
.end method

.method public final onWidgetResizeReordered(Landroid/graphics/Point;Landroid/graphics/Point;IZ)Z
    .locals 11

    const-string v0, "cell"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellSpan"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onWidgetResizeReordered - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p4, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p4

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v3

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4, v3, p1, p2, p3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R0(ILandroid/graphics/Point;Landroid/graphics/Point;I)V

    new-instance p1, Lf3/c;

    const/4 p2, 0x5

    invoke-direct {p1, p3, p2}, Lf3/c;-><init>(II)V

    new-instance p2, Ljc/r1;

    invoke-direct {p2, p3, v0, p4}, Ljc/r1;-><init>(IILjava/lang/Object;)V

    sget-object p3, Lf9/y1;->J:Lf9/y1;

    iget-object v0, p4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-static {v0, p1, p2, p3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L(Landroidx/databinding/ObservableArrayList;Lum/c;Lum/c;Lum/a;)V

    invoke-virtual {p4}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W0()V

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/CellLayout;->setIsBounceNeeded(Z)V

    goto/16 :goto_2

    :cond_0
    new-instance p4, Llf/x;

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget v7, p2, Landroid/graphics/Point;->x:I

    iget v8, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v9

    const/16 v10, 0x163

    move-object v3, p4

    move-object v6, p1

    invoke-direct/range {v3 .. v10}, Llf/x;-><init>(IILandroid/graphics/Point;IIII)V

    iget-object p1, p4, Llf/x;->c:Landroid/graphics/Point;

    const-string p2, "start widget resize reorder"

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/CellLayout;->setIsBounceNeeded(Z)V

    new-instance p2, Landroid/graphics/Rect;

    iget v3, p1, Landroid/graphics/Point;->x:I

    iget v4, p1, Landroid/graphics/Point;->y:I

    iget v5, p4, Llf/x;->d:I

    add-int/2addr v5, v3

    iget v6, p4, Llf/x;->e:I

    add-int/2addr v6, v4

    invoke-direct {p2, v3, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v4

    invoke-virtual {v3, p2, v4, p3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t0(Landroid/graphics/Rect;II)Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p2, "widget resize collides"

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getDragOperation()Lof/x0;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v2

    invoke-virtual {p2, v2}, Lof/x0;->h(I)V

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getDragOperation()Lof/x0;

    move-result-object p2

    if-eqz p2, :cond_3

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iget-object v3, p2, Lof/x0;->j:Ljava/util/ArrayList;

    iget-object v4, p2, Lof/x0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v4, p4, v2, v3, p3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->V(Llf/x;Landroid/graphics/Rect;Ljava/util/ArrayList;I)Z

    invoke-virtual {p2, v2, p4, v0}, Lof/x0;->j(Landroid/graphics/Rect;Llf/x;I)V

    new-instance v0, Lof/w0;

    invoke-direct {v0}, Lof/w0;-><init>()V

    iget-object v2, p2, Lof/x0;->r:[I

    invoke-virtual {p2, p4, v2, v0, p3}, Lof/x0;->g(Llf/x;[ILof/w0;I)Lof/w0;

    iget-boolean p2, v0, Lof/w0;->d:Z

    if-eqz p2, :cond_2

    iget-object p2, p4, Llf/x;->c:Landroid/graphics/Point;

    new-instance v2, Landroid/graphics/Point;

    iget v3, p4, Llf/x;->d:I

    iget v5, p4, Llf/x;->e:I

    invoke-direct {v2, v3, v5}, Landroid/graphics/Point;-><init>(II)V

    iget v3, p4, Llf/x;->h:I

    invoke-virtual {v4, v3, p2, v2, p3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R0(ILandroid/graphics/Point;Landroid/graphics/Point;I)V

    new-instance p2, Landroid/util/ArrayMap;

    invoke-direct {p2}, Landroid/util/ArrayMap;-><init>()V

    iget-object v2, v0, Lof/w0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2, p2, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->d0(Landroid/util/ArrayMap;Landroid/util/ArrayMap;I)V

    invoke-virtual {v4, p2, v3, p3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D0(Landroid/util/ArrayMap;II)V

    :cond_2
    iget-boolean p2, v0, Lof/w0;->d:Z

    goto :goto_0

    :cond_3
    move p2, v1

    :goto_0
    if-eqz p2, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v2

    iget-object p0, p4, Llf/x;->c:Landroid/graphics/Point;

    iget v3, p0, Landroid/graphics/Point;->x:I

    iget v4, p0, Landroid/graphics/Point;->y:I

    iget v5, p4, Llf/x;->d:I

    iget v6, p4, Llf/x;->e:I

    const/4 v7, 0x1

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    const/4 p0, -0x1

    invoke-static {p0, p0, p1}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result p0

    xor-int/lit8 v1, p0, 0x1

    goto :goto_1

    :cond_4
    const-string p1, "reorder after widget resize fail"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v0

    new-instance v1, Landroid/graphics/Point;

    iget v3, p4, Llf/x;->d:I

    iget p4, p4, Llf/x;->e:I

    invoke-direct {v1, v3, p4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p2, v0, p1, v1, p3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R0(ILandroid/graphics/Point;Landroid/graphics/Point;I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H()V

    const-string p1, "widget resized with no collision"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move v1, v2

    :goto_1
    move v2, v1

    :goto_2
    return v2
.end method

.method public final p()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->y:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->y:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final q(Lcom/honeyspace/ui/common/iconview/IconView;Z)V
    .locals 13

    if-eqz p2, :cond_0

    iget v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    :cond_0
    if-nez p2, :cond_2

    iget v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    if-nez v0, :cond_2

    :cond_1
    return-void

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    if-eqz p2, :cond_3

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x:Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->m()V

    :cond_3
    if-eqz p1, :cond_4

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "context"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x2

    const/4 v9, 0x0

    invoke-static {v0, v8, v9, v6, v1}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColoredBg$default(Lcom/honeyspace/ui/common/model/FolderStyle;Landroid/content/Context;IILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v10

    invoke-virtual {v0, v9}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColor(I)I

    move-result v9

    const/4 v0, 0x0

    const/16 v11, 0x20

    const/4 v12, 0x0

    move v6, v7

    move-object v7, v8

    move v8, v10

    move v10, v0

    invoke-static/range {v4 .. v12}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->createBackgroundBitmap$default(Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;Landroid/content/Context;ILandroid/graphics/Bitmap;ZIZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v2, p2}, Lcom/honeyspace/ui/common/iconview/IconView;->setFolderBackground(Landroid/graphics/drawable/Drawable;Z)V

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "drawFolderBg "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p2, :cond_5

    goto :goto_0

    :cond_5
    move-object p1, v1

    :goto_0
    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x:Lcom/honeyspace/ui/common/iconview/IconView;

    return-void

    :cond_6
    const-string p0, "folderStyle"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final r()V
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->B:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/LauncherAnimUtils;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;->getDRAWABLE_ALPHA()Landroid/util/IntProperty;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [I

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    const/4 v3, 0x1

    aput v4, v2, v3

    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-instance v1, Landroidx/appcompat/widget/e;

    const/16 v2, 0xd

    invoke-direct {v1, v2, p0}, Landroidx/appcompat/widget/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->B:Landroid/animation/ObjectAnimator;

    return-void
.end method

.method public final s(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v2, 0x1

    if-ge p3, v2, :cond_0

    move p3, v2

    :cond_0
    invoke-static {p1, p3}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object p3

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {p3, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v2

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p0, p3, p2, v2, v1}, Lcom/honeyspace/ui/common/CellLayout;->createDropView(Landroid/graphics/drawable/Drawable;Landroid/view/DragEvent;I[I)Landroid/widget/ImageView;

    move-result-object p3

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    const-string v4, "rootView"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-static {v3, p3, v4}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public setPageIndex(I)V
    .locals 0

    return-void
.end method

.method public final setResizableFrameHolder(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->i:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    return-void
.end method

.method public final setWidgetFocusOutlineHolder(Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->j:Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    return-void
.end method

.method public final setWidgetSizeUtil(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->h:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    return-void
.end method

.method public final t(Landroid/graphics/Point;)Llf/i0;
    .locals 5

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U(I)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Llf/i0;

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v2

    iget v3, p1, Landroid/graphics/Point;->x:I

    if-gt v2, v3, :cond_1

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v2

    invoke-virtual {v1}, Llf/i0;->getSpanX()I

    move-result v4

    add-int/2addr v4, v2

    if-ge v3, v4, :cond_1

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v2

    iget v3, p1, Landroid/graphics/Point;->y:I

    if-gt v2, v3, :cond_1

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v2

    invoke-virtual {v1}, Llf/i0;->getSpanY()I

    move-result v1

    add-int/2addr v1, v2

    if-ge v3, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    check-cast v0, Llf/i0;

    return-object v0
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

.method public final u(Lcom/honeyspace/ui/common/drag/DragItem;Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;)Z
    .locals 3

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string p1, "isAbleToCreateStackedWidget: false, Same widget"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanX()I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanY()I

    move-result p1

    goto :goto_0

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    if-eqz v0, :cond_2

    check-cast p1, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v0

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result p1

    goto :goto_0

    :cond_2
    move p1, v2

    move v0, p1

    :goto_0
    if-gt v0, v2, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "isAbleToCreateStackedWidget: can\'t create stacked widget. spanX="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_3
    invoke-interface {p2}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string p2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {p0, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result p2

    if-ne p2, v0, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result p0

    if-ne p0, p1, :cond_4

    move v1, v2

    :cond_4
    return v1
.end method

.method public final w(IILcom/honeyspace/ui/common/drag/DragInfo;)Llf/x;
    .locals 25

    new-instance v8, Llf/x;

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v6

    const/16 v7, 0x178

    move-object v0, v8

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-direct/range {v0 .. v7}, Llf/x;-><init>(IILandroid/graphics/Point;IIII)V

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    const-string v5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.SpannableItem"

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    invoke-static {v2, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v6

    invoke-static {v6, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v5

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v6

    const-string v7, "null cannot be cast to non-null type com.honeyspace.ui.common.widget.HoneyAppWidgetHostView"

    invoke-static {v6, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getMinSpanX()I

    move-result v6

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v9

    invoke-static {v9, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getMinSpanY()I

    move-result v7

    iput v2, v8, Llf/x;->d:I

    iput v5, v8, Llf/x;->e:I

    iput v6, v8, Llf/x;->f:I

    iput v7, v8, Llf/x;->g:I

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    invoke-static {v2, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v6

    invoke-static {v6, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v5

    iput v2, v8, Llf/x;->d:I

    iput v5, v8, Llf/x;->e:I

    iput v2, v8, Llf/x;->f:I

    iput v5, v8, Llf/x;->g:I

    :goto_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getPoint()Landroid/graphics/Point;

    move-result-object v0

    if-eqz v0, :cond_5

    iput-object v0, v8, Llf/x;->i:Landroid/graphics/Point;

    goto :goto_3

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    instance-of v5, v2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v5, :cond_2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v2

    if-nez v2, :cond_2

    move v2, v4

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    if-eqz v2, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    const-string v5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem"

    invoke-static {v2, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanX()I

    move-result v5

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanY()I

    move-result v2

    iput v5, v8, Llf/x;->d:I

    iput v2, v8, Llf/x;->e:I

    iput v5, v8, Llf/x;->f:I

    iput v2, v8, Llf/x;->g:I

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getPoint()Landroid/graphics/Point;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getPoint()Landroid/graphics/Point;

    move-result-object v0

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v5

    div-int/2addr v5, v3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    div-int/2addr v0, v3

    invoke-direct {v2, v5, v0}, Landroid/graphics/Point;-><init>(II)V

    move-object v0, v2

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    :goto_2
    iput-object v0, v8, Llf/x;->i:Landroid/graphics/Point;

    :cond_5
    :goto_3
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getDragOperation()Lof/x0;

    move-result-object v0

    if-eqz v0, :cond_17

    iget-object v2, v0, Lof/x0;->l:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v5

    iget v6, v0, Lof/x0;->n:I

    iget v7, v0, Lof/x0;->m:I

    if-eqz v5, :cond_6

    mul-int v5, v7, v6

    move v9, v1

    :goto_4
    if-ge v9, v5, :cond_6

    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v2, v10}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_6
    iget-object v5, v8, Llf/x;->i:Landroid/graphics/Point;

    const/high16 v9, 0x40000000    # 2.0f

    iget-object v10, v0, Lof/x0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz v5, :cond_8

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v11

    iget v12, v8, Llf/x;->d:I

    mul-int/2addr v11, v12

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v12

    div-int/2addr v12, v3

    sub-int/2addr v11, v12

    goto :goto_5

    :cond_7
    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v11

    div-int/2addr v11, v3

    :goto_5
    iget v5, v5, Landroid/graphics/Point;->x:I

    sub-int/2addr v5, v11

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_6

    :cond_8
    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v5

    iget v11, v8, Llf/x;->d:I

    sub-int/2addr v11, v4

    mul-int/2addr v11, v5

    int-to-float v5, v11

    div-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    :goto_6
    iget-object v11, v8, Llf/x;->i:Landroid/graphics/Point;

    if-eqz v11, :cond_9

    iget v9, v11, Landroid/graphics/Point;->y:I

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v10

    div-int/2addr v10, v3

    sub-int/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    goto :goto_7

    :cond_9
    invoke-virtual {v10}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v10

    iget v11, v8, Llf/x;->e:I

    sub-int/2addr v11, v4

    mul-int/2addr v11, v10

    int-to-float v10, v11

    div-float/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    :goto_7
    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    iget v10, v8, Llf/x;->a:I

    sub-int/2addr v10, v5

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v5

    iget v9, v8, Llf/x;->b:I

    sub-int/2addr v9, v5

    new-array v5, v3, [I

    new-instance v11, Landroid/graphics/Rect;

    const/4 v12, -0x1

    invoke-direct {v11, v12, v12, v12, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v13, Ljava/util/Stack;

    invoke-direct {v13}, Ljava/util/Stack;-><init>()V

    iget v14, v8, Llf/x;->f:I

    if-lez v14, :cond_b

    iget v14, v8, Llf/x;->g:I

    if-lez v14, :cond_b

    iget v14, v8, Llf/x;->d:I

    if-lez v14, :cond_b

    iget v14, v8, Llf/x;->e:I

    if-gtz v14, :cond_a

    goto :goto_8

    :cond_a
    move v14, v1

    goto :goto_9

    :cond_b
    :goto_8
    move v14, v4

    :goto_9
    if-eqz v14, :cond_c

    new-instance v0, Landroid/graphics/Point;

    aget v1, v5, v1

    aget v2, v5, v4

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    goto/16 :goto_f

    :cond_c
    iget v14, v8, Llf/x;->d:I

    iget v15, v8, Llf/x;->e:I

    sub-int/2addr v15, v4

    sub-int/2addr v6, v15

    move v15, v1

    const-wide v16, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :goto_a
    if-ge v15, v6, :cond_13

    add-int/lit8 v18, v14, -0x1

    sub-int v12, v7, v18

    :goto_b
    if-ge v1, v12, :cond_12

    move/from16 v18, v6

    new-array v6, v3, [I

    invoke-virtual {v0, v1, v15, v4, v4}, Lof/x0;->d(IIII)Landroid/graphics/Rect;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Rect;->centerX()I

    move-result v20

    const/16 v21, 0x0

    aput v20, v6, v21

    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Rect;->centerY()I

    move-result v19

    aput v19, v6, v4

    invoke-virtual {v2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v3, v19

    check-cast v3, Landroid/graphics/Rect;

    add-int/lit8 v4, v1, -0x1

    move-object/from16 v21, v0

    add-int/lit8 v0, v15, -0x1

    invoke-virtual {v3, v1, v15, v4, v0}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {v13}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Rect;

    invoke-virtual {v4, v3}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v4

    if-eqz v4, :cond_d

    const/4 v0, 0x1

    goto :goto_c

    :cond_e
    const/4 v0, 0x0

    :goto_c
    invoke-virtual {v13, v3}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x0

    aget v22, v6, v4

    sub-int v4, v22, v10

    move/from16 v23, v7

    move-object/from16 v22, v8

    int-to-double v7, v4

    const/4 v4, 0x1

    aget v6, v6, v4

    sub-int/2addr v6, v9

    move/from16 v24, v9

    move v4, v10

    int-to-double v9, v6

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    cmpg-double v8, v6, v16

    if-gtz v8, :cond_f

    if-eqz v0, :cond_10

    :cond_f
    invoke-virtual {v3, v11}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_10
    const/4 v0, 0x0

    aput v1, v5, v0

    const/4 v0, 0x1

    aput v15, v5, v0

    invoke-virtual {v11, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    move-wide/from16 v16, v6

    :cond_11
    add-int/lit8 v1, v1, 0x1

    move v10, v4

    move/from16 v6, v18

    move-object/from16 v0, v21

    move-object/from16 v8, v22

    move/from16 v7, v23

    move/from16 v9, v24

    const/4 v3, 0x2

    const/4 v4, 0x1

    goto/16 :goto_b

    :cond_12
    move-object/from16 v21, v0

    move/from16 v18, v6

    move/from16 v23, v7

    move-object/from16 v22, v8

    move/from16 v24, v9

    move v4, v10

    add-int/lit8 v15, v15, 0x1

    const/4 v1, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v12, -0x1

    goto/16 :goto_a

    :cond_13
    move-object/from16 v22, v8

    const-wide v0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double v0, v16, v0

    if-nez v0, :cond_14

    const/16 v21, 0x1

    goto :goto_d

    :cond_14
    const/16 v21, 0x0

    :goto_d
    if-eqz v21, :cond_15

    const/4 v0, -0x1

    const/4 v1, 0x0

    aput v0, v5, v1

    const/4 v3, 0x1

    aput v0, v5, v3

    goto :goto_e

    :cond_15
    const/4 v1, 0x0

    const/4 v3, 0x1

    :goto_e
    invoke-virtual {v13}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    invoke-virtual {v13}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    :cond_16
    new-instance v0, Landroid/graphics/Point;

    aget v2, v5, v1

    aget v4, v5, v3

    invoke-direct {v0, v2, v4}, Landroid/graphics/Point;-><init>(II)V

    move-object/from16 v2, v22

    iput-object v0, v2, Llf/x;->c:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    aget v1, v5, v1

    aget v3, v5, v3

    invoke-direct {v0, v1, v3}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_10

    :cond_17
    :goto_f
    move-object v2, v8

    :goto_10
    return-object v2
.end method

.method public final x(IILandroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Z)V
    .locals 25

    move-object/from16 v6, p0

    move/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "view"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "item"

    move-object/from16 v4, p4

    invoke-static {v4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p5, :cond_0

    invoke-static/range {p3 .. p3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    :cond_0
    new-instance v3, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v5, Lcom/honeyspace/ui/common/drag/DragItem;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x1c

    const/4 v14, 0x0

    move-object v7, v5

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    invoke-direct/range {v7 .. v14}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-static {v5}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    if-eqz p5, :cond_1

    new-instance v4, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v10, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sget-object v11, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x1c

    const/16 v16, 0x0

    move-object v9, v4

    invoke-direct/range {v9 .. v16}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    goto :goto_0

    :cond_1
    new-instance v4, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v18, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sget-object v19, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1c

    const/16 v24, 0x0

    move-object/from16 v17, v4

    invoke-direct/range {v17 .. v24}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    move-object v9, v4

    :goto_0
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0xc

    const/4 v13, 0x0

    move-object v7, v3

    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v6, v0, v1, v3}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->w(IILcom/honeyspace/ui/common/drag/DragInfo;)Llf/x;

    move-result-object v4

    instance-of v5, v2, Lcom/honeyspace/ui/common/widget/SpannableView;

    const/4 v14, 0x0

    const/4 v15, 0x1

    if-eqz v5, :cond_4

    iget v5, v4, Llf/x;->d:I

    iget v7, v4, Llf/x;->f:I

    if-lt v5, v7, :cond_3

    iget v5, v4, Llf/x;->e:I

    iget v7, v4, Llf/x;->g:I

    if-ge v5, v7, :cond_2

    goto :goto_1

    :cond_2
    move v5, v14

    goto :goto_2

    :cond_3
    :goto_1
    move v5, v15

    :goto_2
    if-eqz v5, :cond_4

    invoke-virtual {v6, v2, v4}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->D(Landroid/view/View;Llf/x;)V

    :cond_4
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v2

    iget-object v5, v4, Llf/x;->i:Landroid/graphics/Point;

    iput-object v5, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K1:Landroid/graphics/Point;

    const/4 v2, 0x3

    invoke-virtual {v6, v4, v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->F(Llf/x;I)Z

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v8

    iget-object v9, v6, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    new-instance v11, Lmm/f;

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-direct {v11, v0, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v12, v4, Llf/x;->c:Landroid/graphics/Point;

    const/4 v13, 0x0

    move-object v10, v3

    invoke-virtual/range {v7 .. v13}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J(ILandroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragInfo;Lmm/f;Landroid/graphics/Point;Z)Z

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_5
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    if-ne v3, v4, :cond_7

    move v3, v15

    goto :goto_4

    :cond_7
    move v3, v14

    :goto_4
    if-eqz v3, :cond_6

    goto :goto_5

    :cond_8
    const/4 v2, 0x0

    :goto_5
    check-cast v2, Llf/i0;

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_5

    instance-of v0, v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v0, :cond_9

    move-object v0, v1

    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setContainerItemId(I)V

    :cond_9
    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v3

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v4

    invoke-virtual {v2}, Llf/i0;->getSpanX()I

    move-result v5

    invoke-virtual {v2}, Llf/i0;->getSpanY()I

    move-result v8

    move-object/from16 v0, p0

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v8

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->addItem(Landroid/view/View;IIII)V

    goto :goto_3

    :cond_a
    return-void
.end method

.method public final y(Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/DragEvent;Landroid/graphics/Point;)V
    .locals 11

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getClipDataHelper()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v5, :cond_1

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v2

    if-ne v0, v2, :cond_3

    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    if-eqz v0, :cond_4

    return-void

    :cond_4
    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result p2

    invoke-virtual {p1, v0, p2}, Lcom/honeyspace/ui/common/iconview/IconView;->isDrawBgBounds(FF)Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Llf/i0;

    invoke-virtual {v5}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    if-ne v6, v0, :cond_6

    invoke-virtual {v5}, Llf/i0;->d()I

    move-result v6

    iget v7, p3, Landroid/graphics/Point;->x:I

    if-ne v6, v7, :cond_6

    invoke-virtual {v5}, Llf/i0;->e()I

    move-result v5

    iget v6, p3, Landroid/graphics/Point;->y:I

    if-ne v5, v6, :cond_6

    move v5, v2

    goto :goto_3

    :cond_6
    move v5, v1

    :goto_3
    if-eqz v5, :cond_5

    goto :goto_4

    :cond_7
    move-object v3, v4

    :goto_4
    check-cast v3, Llf/i0;

    if-eqz v3, :cond_a

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p2

    instance-of p2, p2, Lcom/honeyspace/sdk/PopupFolderMode;

    if-nez p2, :cond_a

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->o()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H()V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->w:Lkotlinx/coroutines/Job;

    if-nez p2, :cond_8

    instance-of p2, p1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz p2, :cond_8

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lof/k0;

    invoke-direct {v8, p1, p0, v4}, Lof/k0;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->w:Lkotlinx/coroutines/Job;

    :cond_8
    invoke-virtual {p0, p1, v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->q(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result p1

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->foderingChecked()V

    :cond_9
    move v1, v2

    goto :goto_5

    :cond_a
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->n()V

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0, p1, v1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->q(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    :goto_5
    iput v1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    return-void
.end method

.method public final z(Landroid/view/DragEvent;[I)Z
    .locals 29

    move-object/from16 v7, p0

    move-object/from16 v6, p1

    const/4 v8, 0x0

    if-eqz v6, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v8

    :goto_0
    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v1, 0x5

    const/4 v2, -0x1

    if-nez v0, :cond_1

    goto/16 :goto_8

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v10, :cond_f

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O1:Lpf/t1;

    invoke-virtual {v0}, Lpf/t1;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_6e

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P1:Lpf/s1;

    invoke-virtual {v0}, Lpf/s1;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_38

    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getClipDataHelper()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v0

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0, v6, v3}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->isInterestingData(Landroid/view/DragEvent;Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v0

    if-eqz v0, :cond_6e

    iput-boolean v10, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->F:Z

    iput-object v8, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->s:Landroid/graphics/Point;

    new-instance v0, Lof/x0;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v3

    invoke-direct {v0, v7, v3}, Lof/x0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    iput-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->q:Lof/x0;

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->D:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-nez v0, :cond_3

    sget-object v0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v0, v7}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v0

    iput-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->D:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    :cond_3
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v2, v2}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    instance-of v3, v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v3, :cond_4

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    goto :goto_1

    :cond_4
    move-object v0, v8

    :goto_1
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v4

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v5

    invoke-virtual {v4, v3, v5}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i0(II)Llf/i0;

    move-result-object v3

    iget-object v4, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->D:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-nez v4, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v11

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v12

    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v12

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v13

    invoke-virtual {v11, v12, v13}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->i0(II)Llf/i0;

    move-result-object v11

    if-eqz v11, :cond_5

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-static {v5}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_2

    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    const/16 v5, 0xa

    if-ltz v4, :cond_b

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v11

    int-to-float v11, v11

    cmpg-float v4, v4, v11

    if-gtz v4, :cond_b

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-static {v11, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_9
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_a

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/source/entity/BaseItem;

    instance-of v12, v12, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v12, :cond_9

    move v9, v10

    :cond_a
    :goto_4
    iput-boolean v9, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P:Z

    :cond_b
    if-eqz v3, :cond_e

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput v2, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l1:I

    iput-object v8, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m1:Llf/i0;

    iget-object v2, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k1:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v10

    if-eqz v2, :cond_c

    goto :goto_7

    :cond_c
    invoke-virtual {v3}, Llf/i0;->getId()I

    move-result v2

    iput v2, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l1:I

    invoke-virtual {v3}, Llf/i0;->a()Llf/i0;

    move-result-object v2

    iput-object v2, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m1:Llf/i0;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v0, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_d
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/BaseItem;

    new-instance v3, Lma/k;

    invoke-direct {v3, v2, v1}, Lma/k;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;I)V

    new-instance v2, Lpf/v0;

    const/16 v5, 0x9

    invoke-direct {v2, v4, v5}, Lpf/v0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    sget-object v5, Lf9/y1;->J:Lf9/y1;

    iget-object v8, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-static {v8, v3, v2, v5}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->L(Landroidx/databinding/ObservableArrayList;Lum/c;Lum/c;Lum/a;)V

    goto :goto_6

    :cond_e
    :goto_7
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getClipDataHelper()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v0

    iput-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v0

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ACTION_DRAG_STARTED, pageIndex = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", pageId = "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_c

    :cond_f
    :goto_8
    const-string v3, "IsShowDropTargetBar"

    const-string v11, "context"

    if-nez v0, :cond_10

    goto/16 :goto_d

    :cond_10
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v1, :cond_1a

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ACTION_DRAG_ENTERED "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v12

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v14

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v15

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v16

    new-instance v1, Lof/j0;

    invoke-direct {v1, v9, v7}, Lof/j0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    instance-of v4, v2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    const-string v5, "context.resources"

    if-eqz v4, :cond_12

    new-instance v2, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v19, 0x0

    const/16 v20, 0x1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanX()I

    move-result v21

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanY()I

    move-result v22

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz v0, :cond_11

    iget-object v0, v0, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    :cond_11
    move-object/from16 v23, v8

    const/16 v24, 0x0

    const/16 v25, 0x1

    const/16 v26, 0x42

    const/16 v27, 0x0

    move-object/from16 v17, v2

    move-object/from16 v18, v4

    invoke-direct/range {v17 .. v27}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;-><init>(Landroid/content/res/Resources;Lcom/honeyspace/sdk/source/entity/IconStyle;ZIILjava/lang/Integer;IZILkotlin/jvm/internal/f;)V

    goto :goto_9

    :cond_12
    instance-of v2, v2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v2, :cond_14

    new-instance v2, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v19, 0x0

    const/16 v20, 0x1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.SpannableItem"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v21

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v22

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz v0, :cond_13

    iget-object v0, v0, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    :cond_13
    move-object/from16 v23, v8

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0xc2

    const/16 v27, 0x0

    move-object/from16 v17, v2

    move-object/from16 v18, v4

    invoke-direct/range {v17 .. v27}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;-><init>(Landroid/content/res/Resources;Lcom/honeyspace/sdk/source/entity/IconStyle;ZIILjava/lang/Integer;IZILkotlin/jvm/internal/f;)V

    :goto_9
    move-object/from16 v18, v2

    goto :goto_b

    :cond_14
    new-instance v0, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz v4, :cond_15

    iget-object v4, v4, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object/from16 v19, v4

    goto :goto_a

    :cond_15
    move-object/from16 v19, v8

    :goto_a
    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz v4, :cond_16

    iget-object v4, v4, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v4, :cond_16

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    :cond_16
    move-object/from16 v23, v8

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0xdc

    const/16 v27, 0x0

    move-object/from16 v17, v0

    move-object/from16 v18, v2

    invoke-direct/range {v17 .. v27}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;-><init>(Landroid/content/res/Resources;Lcom/honeyspace/sdk/source/entity/IconStyle;ZIILjava/lang/Integer;IZILkotlin/jvm/internal/f;)V

    move-object/from16 v18, v0

    :goto_b
    const/16 v19, 0x0

    const/16 v20, 0x40

    const/16 v21, 0x0

    move-object/from16 v17, v1

    invoke-static/range {v12 .. v21}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->createDragOutline$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;Landroid/content/Context;Landroid/view/View;IILum/a;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;ZILjava/lang/Object;)V

    :cond_17
    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_19

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->WIDGETLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    sget-object v1, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    sget-object v1, Lcom/honeyspace/ui/common/drag/OtherType;->QUICK_OPTION:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    :cond_18
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v0, v3}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_19
    :goto_c
    move v9, v10

    goto/16 :goto_38

    :cond_1a
    :goto_d
    const/4 v12, 0x2

    if-nez v0, :cond_1b

    goto/16 :goto_15

    :cond_1b
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v12, :cond_31

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/PopupFolderMode;

    if-eqz v0, :cond_1c

    return v10

    :cond_1c
    iget-object v11, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v11, :cond_63

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v7, v0, v1, v11}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->w(IILcom/honeyspace/ui/common/drag/DragInfo;)Llf/x;

    move-result-object v4

    iget-object v13, v4, Llf/x;->c:Landroid/graphics/Point;

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->s:Landroid/graphics/Point;

    invoke-static {v0, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-nez v0, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v0

    if-eqz v0, :cond_1d

    new-instance v1, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v3

    invoke-direct {v1, v0, v7, v3}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iput-object v1, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    :cond_1d
    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v0, :cond_1e

    invoke-virtual {v0, v13}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->enterNewCell(Landroid/graphics/Point;)V

    :cond_1e
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->o()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v0

    invoke-static {v0, v9, v10, v8}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideCurrentOutline$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;ZILjava/lang/Object;)V

    iget v0, v13, Landroid/graphics/Point;->x:I

    iget v1, v13, Landroid/graphics/Point;->y:I

    iget v3, v4, Llf/x;->d:I

    iget v5, v4, Llf/x;->e:I

    invoke-virtual {v7, v0, v1, v3, v5}, Lcom/honeyspace/ui/common/CellLayout;->isOccupied(IIII)Z

    move-result v0

    if-nez v0, :cond_1f

    iget v0, v4, Llf/x;->d:I

    iget v1, v4, Llf/x;->e:I

    invoke-virtual {v7, v0, v1, v13}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->k(IILandroid/graphics/Point;)V

    :cond_1f
    iget v0, v13, Landroid/graphics/Point;->x:I

    if-eq v0, v2, :cond_29

    iget v0, v13, Landroid/graphics/Point;->y:I

    if-eq v0, v2, :cond_29

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v14

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->u:Lkotlinx/coroutines/Job;

    if-nez v0, :cond_20

    const-wide/16 v1, 0xc8

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    new-instance v18, Lof/l0;

    const/4 v5, 0x0

    move-object/from16 v0, v18

    move-object/from16 v3, p0

    invoke-direct/range {v0 .. v5}, Lof/l0;-><init>(JLcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Llf/x;Lkotlin/coroutines/Continuation;)V

    const/16 v19, 0x3

    const/16 v20, 0x0

    invoke-static/range {v15 .. v20}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->u:Lkotlinx/coroutines/Job;

    :cond_20
    invoke-virtual {v11}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    instance-of v1, v14, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-nez v1, :cond_24

    instance-of v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v1, :cond_21

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v2

    if-nez v2, :cond_21

    goto :goto_e

    :cond_21
    instance-of v2, v14, Lcom/honeyspace/ui/common/iconview/IconView;

    if-nez v2, :cond_22

    if-nez v1, :cond_22

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/EmptyItem;

    if-eqz v0, :cond_29

    :cond_22
    iget v0, v13, Landroid/graphics/Point;->x:I

    iget v1, v13, Landroid/graphics/Point;->y:I

    invoke-virtual {v7, v0, v1}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v1, :cond_23

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v7, v0, v6, v13}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->y(Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/DragEvent;Landroid/graphics/Point;)V

    goto/16 :goto_11

    :cond_23
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->n()V

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v7, v0, v9}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->q(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    iput v9, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    goto/16 :goto_11

    :cond_24
    :goto_e
    invoke-virtual {v7, v13}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t(Landroid/graphics/Point;)Llf/i0;

    move-result-object v1

    iget v2, v13, Landroid/graphics/Point;->x:I

    iget v3, v13, Landroid/graphics/Point;->y:I

    invoke-virtual {v7, v2, v3}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

    if-eqz v3, :cond_26

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

    invoke-interface {v4}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->isDropAcceptable()Z

    move-result v5

    if-eqz v5, :cond_26

    new-instance v5, Landroid/graphics/Point;

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v15

    float-to-int v15, v15

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v8

    float-to-int v8, v8

    invoke-direct {v5, v15, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragItem;->getPoint()Landroid/graphics/Point;

    move-result-object v8

    if-eqz v8, :cond_25

    if-eqz v14, :cond_25

    iget v15, v5, Landroid/graphics/Point;->x:I

    invoke-virtual {v14}, Landroid/view/View;->getWidth()I

    move-result v17

    div-int/lit8 v17, v17, 0x2

    iget v10, v8, Landroid/graphics/Point;->x:I

    sub-int v17, v17, v10

    add-int v10, v17, v15

    iput v10, v5, Landroid/graphics/Point;->x:I

    iget v10, v5, Landroid/graphics/Point;->y:I

    invoke-virtual {v14}, Landroid/view/View;->getHeight()I

    move-result v14

    div-int/2addr v14, v12

    iget v8, v8, Landroid/graphics/Point;->y:I

    sub-int/2addr v14, v8

    add-int/2addr v14, v10

    iput v14, v5, Landroid/graphics/Point;->y:I

    :cond_25
    invoke-virtual {v11}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v10

    invoke-virtual {v7, v8, v4, v5, v10}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A(Lcom/honeyspace/ui/common/drag/DragItem;Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;)V

    goto :goto_f

    :cond_26
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p()V

    iget v4, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    if-ne v4, v12, :cond_27

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getStackedWidgetCreateModeBackgroundHolder()Lof/a0;

    move-result-object v4

    invoke-virtual {v4}, Lof/a0;->a()V

    :cond_27
    iput v9, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    :goto_f
    if-eqz v3, :cond_29

    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

    invoke-interface {v2}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->isDropAcceptable()Z

    move-result v2

    if-nez v2, :cond_29

    invoke-static {v1, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v(Llf/i0;Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v0

    if-eqz v0, :cond_29

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->z:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_28

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_28

    const/4 v0, 0x1

    goto :goto_10

    :cond_28
    move v0, v9

    :goto_10
    if-nez v0, :cond_29

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getStackedWidgetMaximumToastJob()Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->z:Lkotlinx/coroutines/Job;

    :cond_29
    :goto_11
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_2c

    iget v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    if-eqz v0, :cond_2b

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2a

    goto :goto_12

    :cond_2a
    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v0, :cond_2c

    const/4 v2, 0x0

    invoke-static {v0, v1, v9, v12, v2}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announce$default(Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;IZILjava/lang/Object;)V

    goto :goto_12

    :cond_2b
    const/4 v2, 0x0

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v0, :cond_2c

    invoke-static {v0, v9, v9, v12, v2}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announce$default(Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;IZILjava/lang/Object;)V

    :cond_2c
    :goto_12
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v13}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    iput-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->s:Landroid/graphics/Point;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    if-ltz v1, :cond_2d

    if-gt v1, v0, :cond_2d

    const/4 v0, 0x1

    goto :goto_13

    :cond_2d
    move v0, v9

    :goto_13
    if-eqz v0, :cond_63

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    instance-of v2, v0, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-nez v2, :cond_2f

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v2, :cond_2e

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v1

    if-nez v1, :cond_2e

    goto :goto_14

    :cond_2e
    const/4 v0, 0x0

    invoke-static {v7, v6, v0, v12, v0}, Lcom/honeyspace/ui/common/CellLayout;->pullNextPage$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/DragEvent;Landroid/graphics/Point;ILjava/lang/Object;)Lmm/n;

    goto/16 :goto_31

    :cond_2f
    :goto_14
    new-instance v1, Landroid/graphics/Point;

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getPoint()Landroid/graphics/Point;

    move-result-object v2

    if-eqz v2, :cond_30

    if-eqz v0, :cond_30

    iget v3, v1, Landroid/graphics/Point;->x:I

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v4

    div-int/2addr v4, v12

    iget v5, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v4, v5

    add-int/2addr v4, v3

    iput v4, v1, Landroid/graphics/Point;->x:I

    iget v3, v1, Landroid/graphics/Point;->y:I

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    div-int/2addr v0, v12

    iget v2, v2, Landroid/graphics/Point;->y:I

    sub-int/2addr v0, v2

    add-int/2addr v0, v3

    iput v0, v1, Landroid/graphics/Point;->y:I

    :cond_30
    invoke-virtual {v7, v6, v1}, Lcom/honeyspace/ui/common/CellLayout;->pullNextPage(Landroid/view/DragEvent;Landroid/graphics/Point;)Lmm/n;

    goto/16 :goto_31

    :cond_31
    :goto_15
    const/4 v1, 0x4

    if-nez v0, :cond_32

    goto/16 :goto_2d

    :cond_32
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_5e

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ACTION_DROP "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getClipDataHelper()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v0

    iput-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->o()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->n()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->r()V

    iget-object v8, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v8, :cond_5b

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    iget v3, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    if-eqz v3, :cond_43

    const/4 v4, 0x1

    if-eq v3, v4, :cond_37

    if-eq v3, v12, :cond_33

    goto/16 :goto_1e

    :cond_33
    const-string v1, "DRAG_MODE_CREATE_STACKED_WIDGET"

    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getStackedWidgetCreateModeBackgroundHolder()Lof/a0;

    move-result-object v1

    invoke-virtual {v1}, Lof/a0;->a()V

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v7, v1, v2}, Lcom/honeyspace/ui/common/CellLayout;->findCellCoordinate(II)Landroid/graphics/Point;

    move-result-object v1

    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-virtual {v7, v2, v1}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_42

    instance-of v2, v1, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

    if-eqz v2, :cond_42

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-nez v2, :cond_34

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v2, :cond_42

    :cond_34
    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

    invoke-virtual {v7, v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->u(Lcom/honeyspace/ui/common/drag/DragItem;Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;)Z

    move-result v2

    if-nez v2, :cond_35

    goto/16 :goto_1e

    :cond_35
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_42

    sget-object v3, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v3

    if-eqz v3, :cond_36

    invoke-interface {v3}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    :cond_36
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-virtual {v7, v1, v2, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->C(Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    goto/16 :goto_1e

    :cond_37
    const-string v2, "DRAG_MODE_FOLDER_RING"

    invoke-static {v7, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v7, v2, v3}, Lcom/honeyspace/ui/common/CellLayout;->findCellCoordinate(II)Landroid/graphics/Point;

    move-result-object v2

    iget v3, v2, Landroid/graphics/Point;->x:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-virtual {v7, v3, v2}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_41

    instance-of v3, v2, Lcom/honeyspace/ui/common/iconview/IconView;

    if-nez v3, :cond_38

    goto/16 :goto_1d

    :cond_38
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v3, :cond_3f

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v10

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/ui/common/drag/OtherType;->QUICK_OPTION:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/ui/common/drag/OtherType;)Z

    move-result v2

    if-nez v2, :cond_3a

    sget-object v2, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/ui/common/drag/OtherType;)Z

    move-result v2

    if-nez v2, :cond_3a

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v2

    if-nez v2, :cond_3a

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->WIDGETLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v2

    if-nez v2, :cond_3a

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result v2

    if-nez v2, :cond_3a

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v0

    if-eqz v0, :cond_39

    goto :goto_16

    :cond_39
    move v0, v9

    goto :goto_17

    :cond_3a
    :goto_16
    const/4 v0, 0x1

    :goto_17
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_40

    sget-object v2, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getMaxCountInPreview()I

    move-result v2

    instance-of v3, v4, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    const-string v12, "104"

    const-string v13, "103"

    const-string v5, " dragItemList="

    if-eqz v3, :cond_3c

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier"

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->getDrawIconCount()I

    move-result v1

    sub-int/2addr v2, v1

    invoke-virtual {v7, v10, v6, v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->s(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;

    move-result-object v3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dropToExistFolder targetView="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconDropAnim(Ljava/util/List;)Landroid/animation/ValueAnimator;

    move-result-object v6

    invoke-interface {v4}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v2

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    invoke-static {v1, v2, v10, v9, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILjava/util/List;ZZ)V

    new-instance v14, Lic/h;

    const/4 v5, 0x1

    move-object v0, v14

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lic/h;-><init>(Lcom/honeyspace/common/log/LogTag;ILjava/util/List;Lcom/honeyspace/ui/common/iconview/IconView;I)V

    invoke-virtual {v6, v14}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->start()V

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_3b

    move-object/from16 v21, v12

    goto :goto_18

    :cond_3b
    move-object/from16 v21, v13

    :goto_18
    const-string v22, "1057"

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v19

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x38

    const/16 v28, 0x0

    move-object/from16 v20, v0

    invoke-static/range {v19 .. v28}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto/16 :goto_1b

    :cond_3c
    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v7, v10, v6, v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->s(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;

    move-result-object v3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "dropToCreateFolder targetView="

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const-string v5, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v2, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v6

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-static {v2, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v14

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v19

    const/16 v22, 0x1

    const/16 v23, 0x1

    const/16 v24, 0x0

    move/from16 v20, v6

    move/from16 v21, v14

    invoke-virtual/range {v19 .. v24}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v2

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v5

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v19

    const/16 v20, 0x0

    const/16 v21, 0x0

    new-instance v15, Lpf/m0;

    const/4 v9, 0x0

    invoke-direct {v15, v2, v5, v10, v9}, Lpf/m0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILjava/util/List;Lkotlin/coroutines/Continuation;)V

    const/16 v23, 0x3

    const/16 v24, 0x0

    move-object/from16 v22, v15

    invoke-static/range {v19 .. v24}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v4, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconDropAnim(Ljava/util/List;)Landroid/animation/ValueAnimator;

    move-result-object v9

    invoke-virtual {v7, v6, v14}, Lcom/honeyspace/ui/common/CellLayout;->getFolderChildAt(II)Lcom/honeyspace/ui/common/iconview/FolderIconView;

    move-result-object v2

    if-eqz v2, :cond_3d

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_19

    :cond_3d
    const/4 v2, 0x0

    :goto_19
    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.transition.SearchableView"

    invoke-static {v2, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v1

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v5

    const/4 v15, 0x1

    invoke-static {v5, v1, v10, v15, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->v(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILjava/util/List;ZZ)V

    new-instance v15, Landroidx/recyclerview/widget/n;

    move-object v0, v15

    move-object/from16 v1, p0

    move v5, v6

    move v6, v14

    invoke-direct/range {v0 .. v6}, Landroidx/recyclerview/widget/n;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/iconview/FolderIconView;Ljava/util/ArrayList;Lcom/honeyspace/ui/common/iconview/IconView;II)V

    invoke-virtual {v9, v15}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v9}, Landroid/animation/ValueAnimator;->start()V

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_3e

    move-object/from16 v21, v12

    goto :goto_1a

    :cond_3e
    move-object/from16 v21, v13

    :goto_1a
    const-string v22, "1056"

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v19

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x38

    const/16 v28, 0x0

    move-object/from16 v20, v0

    invoke-static/range {v19 .. v28}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :goto_1b
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->G()V

    goto :goto_1c

    :cond_3f
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v1, :cond_40

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v7, v2, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->B(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/common/drag/DragItem;)V

    :cond_40
    :goto_1c
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v8, v1}, Lpf/k;->b(Lcom/honeyspace/ui/common/drag/DragInfo;Z)V

    :cond_41
    :goto_1d
    const/4 v0, 0x0

    iput-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x:Lcom/honeyspace/ui/common/iconview/IconView;

    :cond_42
    :goto_1e
    const/4 v0, 0x1

    goto/16 :goto_2a

    :cond_43
    const-string v1, "DRAG_MODE_NONE"

    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v1

    if-eqz v1, :cond_49

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v19

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result v1

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageId()I

    move-result v4

    if-eq v1, v4, :cond_44

    const/4 v1, 0x1

    goto :goto_1f

    :cond_44
    const/4 v1, 0x0

    :goto_1f
    const-string v4, "baseItem"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v4, v3, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    if-eqz v4, :cond_45

    const/4 v4, 0x1

    goto :goto_20

    :cond_45
    instance-of v4, v3, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;

    :goto_20
    if-eqz v4, :cond_46

    const-string v3, "1028"

    :goto_21
    move-object/from16 v21, v3

    goto :goto_22

    :cond_46
    instance-of v3, v3, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v3, :cond_47

    const-string v3, "1029"

    goto :goto_21

    :cond_47
    const-string v3, "1027"

    goto :goto_21

    :goto_22
    const-string v20, "101"

    const-wide/16 v22, 0x0

    if-eqz v1, :cond_48

    const-string v1, "1"

    goto :goto_23

    :cond_48
    const-string v1, "2"

    :goto_23
    move-object/from16 v24, v1

    const/16 v25, 0x0

    const/16 v26, 0x14

    invoke-static/range {v19 .. v26}, Lpf/k;->e(Lpf/k;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/LinkedHashMap;I)V

    :cond_49
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v0

    iget-object v1, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v1, :cond_52

    new-array v3, v12, [I

    if-eqz p2, :cond_4a

    new-array v4, v12, [I

    invoke-virtual {v7, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v9, 0x0

    aget v10, v4, v9

    aget v11, p2, v9

    sub-int/2addr v10, v11

    aput v10, v3, v9

    const/4 v10, 0x1

    aget v4, v4, v10

    aget v11, p2, v10

    sub-int/2addr v4, v11

    aput v4, v3, v10

    goto :goto_24

    :cond_4a
    const/4 v9, 0x0

    :goto_24
    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v4

    float-to-int v4, v4

    aget v10, v3, v9

    sub-int/2addr v4, v10

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v10

    invoke-static {v4, v10}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v4, v9}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v6

    float-to-int v6, v6

    const/4 v10, 0x1

    aget v3, v3, v10

    sub-int/2addr v6, v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v7, v4, v3, v1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->w(IILcom/honeyspace/ui/common/drag/DragInfo;)Llf/x;

    move-result-object v6

    instance-of v9, v0, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v9, :cond_4d

    iget v9, v6, Llf/x;->d:I

    iget v10, v6, Llf/x;->f:I

    if-lt v9, v10, :cond_4c

    iget v9, v6, Llf/x;->e:I

    iget v10, v6, Llf/x;->g:I

    if-ge v9, v10, :cond_4b

    goto :goto_25

    :cond_4b
    const/4 v9, 0x0

    goto :goto_26

    :cond_4c
    :goto_25
    const/4 v9, 0x1

    :goto_26
    if-eqz v9, :cond_4d

    invoke-virtual {v7, v0, v6}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->D(Landroid/view/View;Llf/x;)V

    :cond_4d
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v9

    iget-object v10, v6, Llf/x;->i:Landroid/graphics/Point;

    iput-object v10, v9, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K1:Landroid/graphics/Point;

    iget-object v9, v6, Llf/x;->c:Landroid/graphics/Point;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v10

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v10

    if-ne v10, v2, :cond_4e

    const/16 v25, 0x1

    goto :goto_27

    :cond_4e
    const/16 v25, 0x0

    :goto_27
    if-eqz v25, :cond_4f

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v2, v10, v11}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l0(IZ)I

    move-result v2

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Listed pageId : "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " into repository due to new page drop"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static/range {p0 .. p0}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v10

    check-cast v10, Lkf/k;

    if-eqz v10, :cond_4f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    check-cast v10, Lkf/l;

    iput-object v2, v10, Lkf/k;->m:Ljava/lang/Integer;

    :cond_4f
    if-nez v0, :cond_50

    goto :goto_28

    :cond_50
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_28
    invoke-virtual {v7, v6, v5}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->F(Llf/x;I)Z

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "ACTION_DROP targetCell = "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", reorderResult = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v19

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getPageIndex()I

    move-result v20

    iget-object v2, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    new-instance v5, Lmm/f;

    int-to-float v4, v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    int-to-float v3, v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-direct {v5, v4, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v21, v2

    move-object/from16 v22, v1

    move-object/from16 v23, v5

    move-object/from16 v24, v9

    invoke-virtual/range {v19 .. v25}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J(ILandroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragInfo;Lmm/f;Landroid/graphics/Point;Z)Z

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->G()V

    if-nez v0, :cond_51

    if-eqz v1, :cond_52

    :cond_51
    const/4 v0, 0x1

    goto :goto_29

    :cond_52
    const/4 v0, 0x0

    :goto_29
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/sdk/PopupFolderMode;

    if-eqz v1, :cond_53

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lof/i0;

    const/4 v1, 0x0

    invoke-direct {v12, v7, v1}, Lof/i0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_53
    :goto_2a
    if-nez v0, :cond_55

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_54

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_54

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->STACKEDWIDGET:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    :cond_54
    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragInfo;->getCancelCallback()Lum/c;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_55
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_56
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_57

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v2, :cond_56

    move-object/from16 v16, v1

    goto :goto_2b

    :cond_57
    const/16 v16, 0x0

    :goto_2b
    check-cast v16, Lcom/honeyspace/ui/common/drag/DragItem;

    if-eqz v16, :cond_58

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w0()Lkotlinx/coroutines/Job;

    :cond_58
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_59

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDropCallback()Lum/e;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;

    invoke-interface {v0, v1, v8}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_59
    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->D:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-eqz v0, :cond_5a

    invoke-interface {v0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    :cond_5a
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T1:Lpf/n;

    sget-object v1, Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;

    invoke-interface {v0, v1, v8}, Lpf/n;->b(Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    :cond_5b
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v0, :cond_5c

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    :cond_5c
    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_5d

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5d

    const/4 v0, 0x1

    goto :goto_2c

    :cond_5d
    const/4 v0, 0x0

    :goto_2c
    if-eqz v0, :cond_63

    const/4 v9, 0x0

    goto/16 :goto_38

    :cond_5e
    :goto_2d
    if-nez v0, :cond_5f

    goto :goto_32

    :cond_5f
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x6

    if-ne v4, v5, :cond_64

    const-string v0, "ACTION_DRAG_EXITED"

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_61

    if-eq v0, v12, :cond_60

    goto :goto_2e

    :cond_60
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p()V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getStackedWidgetCreateModeBackgroundHolder()Lof/a0;

    move-result-object v0

    invoke-virtual {v0}, Lof/a0;->a()V

    :goto_2e
    const/4 v1, 0x0

    goto :goto_2f

    :cond_61
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->n()V

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x:Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 v1, 0x0

    invoke-virtual {v7, v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->q(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    :goto_2f
    iput v1, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->r()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->o()V

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->z:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_62

    const/4 v1, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_30

    :cond_62
    const/4 v3, 0x0

    :goto_30
    iput-object v3, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->z:Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->clearDragOutline()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H()V

    iput-object v3, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->s:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v2, v2}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->t:Landroid/graphics/Point;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_63

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v0, :cond_63

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    :cond_63
    :goto_31
    const/4 v9, 0x1

    goto/16 :goto_38

    :cond_64
    :goto_32
    if-nez v0, :cond_65

    goto/16 :goto_37

    :cond_65
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_6d

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getResult()Z

    move-result v0

    iget-object v2, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ACTION_DRAG_ENDED "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", dragInfo="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->F:Z

    const/4 v2, 0x0

    invoke-static {v7, v1, v0, v12, v2}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    invoke-virtual {v7, v0}, Lcom/honeyspace/ui/common/CellLayout;->setIsBounceNeeded(Z)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->m()V

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->A:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_6b

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->n()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->p()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->o()V

    iget-object v1, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->z:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_66

    const/4 v4, 0x1

    invoke-static {v1, v2, v4, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_66
    iput-object v2, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->z:Lkotlinx/coroutines/Job;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getClipDataHelper()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clearDragInfo()V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getClipDataHelper()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clearDragItem(Lcom/honeyspace/sdk/HoneyType;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->clearDragOutline()V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1, v3}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const/4 v1, 0x0

    iput v1, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->v:I

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getResult()Z

    move-result v3

    if-eqz v3, :cond_67

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k1:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_6b

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->z0()V

    goto :goto_35

    :cond_67
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k1:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    if-eqz v3, :cond_6a

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getCancelCallback()Lum/c;

    move-result-object v3

    invoke-interface {v3, v2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v5

    if-eqz v5, :cond_68

    invoke-virtual {v5}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    goto :goto_33

    :cond_68
    move v5, v1

    :goto_33
    int-to-float v5, v5

    sub-float/2addr v3, v5

    iput v3, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I1:F

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v5

    if-eqz v5, :cond_69

    invoke-virtual {v5}, Landroid/view/View;->getPaddingTop()I

    move-result v9

    goto :goto_34

    :cond_69
    move v9, v1

    :goto_34
    int-to-float v1, v9

    sub-float/2addr v3, v1

    iput v3, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J1:F

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T1:Lpf/n;

    sget-object v2, Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;

    invoke-interface {v1, v2, v0}, Lpf/n;->b(Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    :cond_6a
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H()V

    goto :goto_36

    :cond_6b
    :goto_35
    const/4 v4, 0x1

    :goto_36
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->H:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v0, :cond_6c

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    :cond_6c
    move v9, v4

    goto :goto_38

    :cond_6d
    :goto_37
    const/4 v1, 0x0

    move v9, v1

    :cond_6e
    :goto_38
    return v9
.end method
