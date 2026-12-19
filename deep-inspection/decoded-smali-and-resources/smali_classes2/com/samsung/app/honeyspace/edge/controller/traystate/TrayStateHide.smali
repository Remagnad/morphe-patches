.class public Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateHide;
.super Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;-><init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;)V

    return-void
.end method

.method private getTriggerSizeOfPixel()I
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getTriggerSize()F

    move-result p0

    invoke-static {v0, p0}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method


# virtual methods
.method public dispatchTouch(Landroid/view/MotionEvent;)Z
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_1

    :cond_0
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->setAction(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->inject(Landroid/view/MotionEvent;)V

    :cond_1
    return v1
.end method

.method public getUiState()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method public onEnterState()V
    .locals 3

    const/4 v0, 0x1

    sput-boolean v0, Lhk/j;->b:Z

    const/4 v1, 0x0

    sput-boolean v1, Lhk/j;->c:Z

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->notifyPanelVisibilityChanged(I)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateHide;->onUpdateVisible()V

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v2, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setCocktailBarWindowType(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setForegroundServiceStart(Z)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v1, p0, v1, v1}, Ltm/a;->B(ILandroid/content/Context;II)Landroid/os/Bundle;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->setDeadzoneHoleData(Landroid/os/Bundle;)V

    return-void
.end method

.method public onExitState()V
    .locals 1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onUpdateVisible()V
    .locals 6

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->putInputRect(Landroid/graphics/Rect;I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getEdgeArea()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getTranslationX()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->getTranslationX()I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationX(F)V

    :goto_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getWindowParam()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    sget v4, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->CONST_WINDOW_SIZE_TRIGGER:I

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateHide;->getTriggerSizeOfPixel()I

    move-result v5

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v5, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    iget v4, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/2addr v1, v4

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v1, 0x0

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    const/4 v4, -0x1

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->screenOrientation:I

    invoke-interface {v0, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->requestUpdateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateBlurAlpha(F)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->updateBlurBackground(Z)V

    return-void
.end method
