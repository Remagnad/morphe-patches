.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->lambda$initHandlerDragView$0()V

    return-void
.end method

.method private synthetic lambda$initHandlerDragView$0()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lbl/c;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lbl/c;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lbl/c;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lbl/c;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->B(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Lbl/c;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getDragContainer()Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->f(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    move-result-object p0

    return-object p0
.end method

.method public getEdgeArea()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->g(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I

    move-result p0

    return p0
.end method

.method public getHanderDragView()Lbl/c;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lbl/c;

    move-result-object p0

    return-object p0
.end method

.method public getIndexView()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->j(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object p0

    return-object p0
.end method

.method public getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object p0

    return-object p0
.end method

.method public getOutTouchView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->l(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getPanelContainerController()Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->m(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object p0

    return-object p0
.end method

.method public getPanelDescriptionContainer()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->n(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0
.end method

.method public getPrevState()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->o(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I

    move-result p0

    return p0
.end method

.method public getSettingButton()Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->r(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object p0

    return-object p0
.end method

.method public getTriggerContainer()Lel/b;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->x(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lel/b;

    move-result-object p0

    return-object p0
.end method

.method public getTriggerLayout()Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->y(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/ui/view/TriggerView;

    move-result-object p0

    return-object p0
.end method

.method public getTriggerPosition()F
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->s(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)F

    move-result p0

    return p0
.end method

.method public getTriggerSize()F
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->t(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)F

    move-result p0

    return p0
.end method

.method public getTriggerTransparency()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->u(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I

    move-result p0

    return p0
.end method

.method public getWindow()Landroid/view/Window;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->A(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/view/Window;

    move-result-object p0

    return-object p0
.end method

.method public getWindowManager()Landroid/view/WindowManager;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->A(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    return-object p0
.end method

.method public getWindowParam()Landroid/view/WindowManager$LayoutParams;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->A(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method public initHandlerDragView()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lbl/c;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    new-instance v1, Lbl/c;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lbl/c;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->B(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Lbl/c;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lbl/c;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lbl/c;

    move-result-object v0

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/e;

    invoke-direct {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/e;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;)V

    invoke-virtual {v0, v1}, Lbl/c;->setOnHandlerDragViewChanged(Lbl/b;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->x(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lel/b;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->i(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lbl/c;

    move-result-object p0

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public putInputRect(Landroid/graphics/Rect;I)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    int-to-long p1, p2

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public requestTrayState(I)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/os/Handler;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public requestUpdateWindowParam(Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->updateWindowParam(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public setCocktailBarWindowType(I)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public setDeadzoneHoleData(Landroid/os/Bundle;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object p0

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public setForegroundServiceStart(Z)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$BgInnerHandler;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public setMarginSettingView()Z
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    invoke-virtual {v0}, Lwk/i;->h()Lcl/d;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->r(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->g(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->setDefaultMargin(I)V

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->q(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-boolean v1, v0, Lcl/d;->n:Z

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->r(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->g(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->setDefaultMargin(I)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->r(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    move-result-object v1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->g(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)I

    move-result p0

    invoke-virtual {v1, p0, v0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->c(ILcl/d;)V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public updateDescription()V
    .locals 1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$9;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    invoke-virtual {v0}, Lwk/i;->h()Lcl/d;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->R(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Lcl/d;)V

    return-void
.end method
