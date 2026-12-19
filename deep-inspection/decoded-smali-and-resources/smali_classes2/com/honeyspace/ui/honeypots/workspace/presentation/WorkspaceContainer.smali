.class public final Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/ScreenView;
.implements Landroid/view/View$OnDragListener;


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public h:Lcom/honeyspace/sdk/NavigationModeSource;

.field public i:Z

.field public final j:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Lie/a1;

    const/16 v0, 0x10

    invoke-direct {p2, p1, v0}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->j:Lmm/j;

    return-void
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->j:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method


# virtual methods
.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/sdk/PopupFolderMode;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v2, :cond_0

    move v3, v2

    :cond_0
    if-eqz v3, :cond_5

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R1:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_2

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a0()Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isActiveTouchEvent()Z

    move-result v1

    if-eqz v1, :cond_6

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a0()Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->handleTouchEvent(Landroid/view/MotionEvent;)V

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a0()Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedPageReordering()Z

    move-result v0

    if-nez v0, :cond_5

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_3

    move v0, v2

    goto :goto_0

    :cond_3
    move v0, v3

    :goto_0
    if-nez v0, :cond_5

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_4

    move v0, v2

    goto :goto_1

    :cond_4
    move v0, v3

    :goto_1
    if-eqz v0, :cond_6

    :cond_5
    :goto_2
    move v3, v2

    :cond_6
    if-eqz v3, :cond_7

    return v2

    :cond_7
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_8
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getDescendantFocusability()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Select;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_2

    invoke-super {p0}, Landroid/view/ViewGroup;->getDescendantFocusability()I

    move-result p0

    return p0

    :cond_2
    const/high16 p0, 0x60000

    return p0

    :cond_3
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final isHomeScreenView()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/ScreenView$DefaultImpls;->isHomeScreenView(Lcom/honeyspace/ui/common/ScreenView;)Z

    move-result p0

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

    const/4 p0, 0x1

    return p0
.end method

.method public final onAttachedToWindow()V
    .locals 0

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    return-void
.end method

.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 5

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v2, :cond_6

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const-string v2, "viewModel"

    if-eqz v0, :cond_5

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O1:Lpf/t1;

    invoke-virtual {v0}, Lpf/t1;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eqz v0, :cond_4

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P1:Lpf/s1;

    invoke-virtual {v0}, Lpf/s1;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_b

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p0, p2, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->isInterestingData(Landroid/view/DragEvent;Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v1

    goto/16 :goto_b

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_6
    :goto_1
    const/4 p1, 0x2

    if-nez v0, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, p1, :cond_8

    goto :goto_3

    :cond_8
    :goto_2
    if-nez v0, :cond_9

    goto :goto_4

    :cond_9
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_a

    :goto_3
    move v3, v2

    goto :goto_5

    :cond_a
    :goto_4
    move v3, v1

    :goto_5
    if-eqz v3, :cond_b

    goto :goto_6

    :cond_b
    if-nez v0, :cond_c

    goto :goto_7

    :cond_c
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x5

    if-ne v3, v4, :cond_d

    :goto_6
    move v3, v2

    goto :goto_8

    :cond_d
    :goto_7
    move v3, v1

    :goto_8
    if-eqz v3, :cond_e

    goto :goto_a

    :cond_e
    if-nez v0, :cond_f

    goto :goto_9

    :cond_f
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x6

    if-ne v0, v3, :cond_10

    goto :goto_a

    :cond_10
    :goto_9
    move v2, v1

    :goto_a
    if-eqz v2, :cond_11

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    sget-object v2, Ljc/c0;->K:Ljc/c0;

    invoke-static {v0, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v0

    invoke-static {v0}, Lcn/m;->D0(Lcn/g;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    if-eqz v0, :cond_11

    new-array p1, p1, [I

    invoke-virtual {p0, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {v0, p2, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->m(Landroid/view/DragEvent;[I)Z

    move-result v1

    :cond_11
    :goto_b
    return v1
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->h:Lcom/honeyspace/sdk/NavigationModeSource;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/NavigationModeSource;->getMode()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    sget-object v4, Lcom/honeyspace/sdk/NaviMode;->S_GESTURE:Lcom/honeyspace/sdk/NaviMode;

    if-ne v0, v4, :cond_8

    goto :goto_0

    :cond_0
    const-string p0, "navigationModeSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_2
    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getGestureActionInsets()Landroid/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Insets;->left:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getGestureActionInsets()Landroid/graphics/Insets;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Insets;->right:I

    sub-int/2addr v1, v4

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    :cond_4
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "context"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->supportTouchDownInGestureActionArea(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    move v0, v2

    goto :goto_1

    :cond_5
    move v0, v3

    :goto_1
    iput-boolean v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->i:Z

    goto :goto_3

    :cond_6
    :goto_2
    if-nez v1, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_8

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;->i:Z

    if-eqz v0, :cond_8

    move v3, v2

    :cond_8
    :goto_3
    if-eqz v3, :cond_9

    return v2

    :cond_9
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_a
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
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
