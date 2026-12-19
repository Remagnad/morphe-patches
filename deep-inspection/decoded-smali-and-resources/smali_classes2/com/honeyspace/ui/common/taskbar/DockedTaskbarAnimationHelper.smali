.class public final Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation


# instance fields
.field private final combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field private configChanging:Z

.field private itemWidth:I

.field private navBar:Landroid/view/ViewGroup;

.field private taskBar:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "combinedDexInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    return-void
.end method


# virtual methods
.method public final disableLayoutTransition()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object p0

    if-eqz p0, :cond_4

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/animation/LayoutTransition;->disableTransitionType(I)V

    :cond_4
    return-void
.end method

.method public final enableLayoutTransition()V
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->configChanging:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->enableTransitionType(I)V

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->enableTransitionType(I)V

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->enableTransitionType(I)V

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    if-eqz v0, :cond_4

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->enableTransitionType(I)V

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v0

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/animation/LayoutTransition;->enableTransitionType(I)V

    :cond_5
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    if-eqz v0, :cond_6

    new-instance v1, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper$enableLayoutTransition$$inlined$doOnNextLayout$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper$enableLayoutTransition$$inlined$doOnNextLayout$1;-><init>(Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_6
    return-void
.end method

.method public final getConfigChanging()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->configChanging:Z

    return p0
.end method

.method public final getItemWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->itemWidth:I

    return p0
.end method

.method public final getNavBar()Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->navBar:Landroid/view/ViewGroup;

    return-object p0
.end method

.method public final getTaskBar()Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    return-object p0
.end method

.method public final isAnimationAvailable()Z
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->navBar:Landroid/view/ViewGroup;

    if-eqz v2, :cond_3

    iget v2, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->itemWidth:I

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x2

    new-array v3, v2, [I

    invoke-virtual {v0, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    new-array v0, v2, [I

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->navBar:Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    :cond_1
    aget v2, v3, v1

    aget v0, v0, v1

    if-ge v2, v0, :cond_2

    sub-int/2addr v0, v2

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    sub-int/2addr v0, v2

    goto :goto_0

    :cond_2
    sub-int/2addr v2, v0

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->navBar:Landroid/view/ViewGroup;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    sub-int v0, v2, v0

    :goto_0
    iget p0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->itemWidth:I

    if-le v0, p0, :cond_3

    const/4 v1, 0x1

    :cond_3
    :goto_1
    return v1
.end method

.method public final release()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->navBar:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    iput v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->itemWidth:I

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->configChanging:Z

    return-void
.end method

.method public final setConfigChanging(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->configChanging:Z

    return-void
.end method

.method public final setItemWidth(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->itemWidth:I

    return-void
.end method

.method public final setNavBar(Landroid/view/ViewGroup;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->navBar:Landroid/view/ViewGroup;

    return-void
.end method

.method public final setTaskBar(Landroid/view/ViewGroup;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    return-void
.end method

.method public final setUp(Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .locals 1

    const-string v0, "taskBar"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navBar"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->taskBar:Landroid/view/ViewGroup;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->navBar:Landroid/view/ViewGroup;

    const/4 p1, 0x0

    iput p1, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->itemWidth:I

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->configChanging:Z

    return-void
.end method
