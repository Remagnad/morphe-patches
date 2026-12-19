.class public Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "Edge.PanelContainerController"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mGestureDetector:Lzk/g;

.field private mOnUpdateListener:Lwk/h;

.field private mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static bridge synthetic a(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static bridge synthetic b(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    return-object p0
.end method

.method private createCocktailBarGestureDetector()V
    .locals 3

    new-instance v0, Lzk/g;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;

    invoke-direct {v2, p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;-><init>(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)V

    invoke-direct {v0, v1, v2}, Lzk/g;-><init>(Landroid/content/Context;Lzk/f;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mGestureDetector:Lzk/g;

    return-void
.end method

.method private getCocktailBarPanelManager()Lwk/i;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object p0

    return-object p0
.end method

.method private getCocktailBarPanelVisibilityManager()Lwk/j;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p0

    return-object p0
.end method

.method private getSwipeDetector(Landroid/view/MotionEvent;)I
    .locals 6

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->getCurrentPanelView()Lcl/d;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mGestureDetector:Lzk/g;

    invoke-static {}, Lk9/a;->J()I

    move-result v2

    invoke-virtual {v0}, Lcl/d;->getPanelWidth()I

    move-result v0

    iget-object v3, p0, Lzk/g;->e:Landroid/view/GestureDetector;

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    invoke-virtual {v3, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_1

    iput-boolean v4, p0, Lzk/g;->i:Z

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    const-string v5, "Edge.CocktailBarGestureDetector"

    if-eqz v3, :cond_4

    const/4 v0, -0x1

    if-eq v3, v4, :cond_3

    const/4 v2, 0x2

    if-eq v3, v2, :cond_2

    const/4 v2, 0x3

    if-eq v3, v2, :cond_3

    const/4 v2, 0x6

    if-eq v3, v2, :cond_3

    goto/16 :goto_3

    :cond_2
    iget v2, p0, Lzk/g;->j:I

    if-eq v2, v0, :cond_8

    iget-object v0, p0, Lzk/g;->g:Lzk/c;

    iget v1, v0, Lzk/c;->k:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lzk/b;->b(FF)V

    goto :goto_1

    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lzk/b;->b(FF)V

    :goto_1
    iget-object p0, p0, Lzk/g;->c:Lw0/h;

    invoke-virtual {p0, p1}, Lw0/h;->h(Landroid/view/MotionEvent;)I

    move-result v1

    goto :goto_3

    :cond_3
    const-string v2, "swipeDetector ACTION_UP/POINTER_UP/CANCEL"

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v2, p0, Lzk/g;->j:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    if-ne v2, v3, :cond_8

    iput v0, p0, Lzk/g;->j:I

    iget-object p0, p0, Lzk/g;->c:Lw0/h;

    invoke-virtual {p0, p1}, Lw0/h;->i(Landroid/view/MotionEvent;)I

    move-result v1

    goto :goto_3

    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iput v3, p0, Lzk/g;->j:I

    if-eqz v2, :cond_6

    const/4 v3, 0x0

    if-eq v2, v4, :cond_5

    goto :goto_2

    :cond_5
    new-instance v4, Lzk/c;

    invoke-direct {v4, p0, v3}, Lzk/c;-><init>(Lzk/g;Ljava/lang/Object;)V

    move-object v3, v4

    goto :goto_2

    :cond_6
    new-instance v3, Lzk/c;

    invoke-direct {v3, p0}, Lzk/c;-><init>(Lzk/g;)V

    :goto_2
    iput-object v3, p0, Lzk/g;->g:Lzk/c;

    iput v0, p0, Lzk/g;->a:I

    const-string v0, "swipeDetector ACTION_DOWN event : position"

    invoke-static {v0, v2, v5}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lzk/g;->g:Lzk/c;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lzk/c;->i(Landroid/view/MotionEvent;)V

    :cond_7
    iput-boolean v1, p0, Lzk/g;->i:Z

    new-instance p1, Lzk/d;

    invoke-direct {p1, p0}, Lzk/d;-><init>(Lzk/g;)V

    iput-object p1, p0, Lzk/g;->c:Lw0/h;

    iput v1, p0, Lzk/g;->b:I

    :cond_8
    :goto_3
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method private initOnUpdateListener()V
    .locals 1

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;

    invoke-direct {v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;-><init>(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mOnUpdateListener:Lwk/h;

    return-void
.end method

.method private setPanelManagerUpdateListener()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mOnUpdateListener:Lwk/h;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->initOnUpdateListener()V

    :cond_0
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getCocktailBarPanelManager()Lwk/i;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mOnUpdateListener:Lwk/h;

    iput-object p0, v0, Lwk/i;->e:Lwk/h;

    return-void
.end method

.method private updatePanelContainerWidth()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v1

    invoke-virtual {v1}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public cancelGestureDetecting()V
    .locals 3

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mGestureDetector:Lzk/g;

    if-eqz p0, :cond_0

    iget v0, p0, Lzk/g;->b:I

    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "cancelGestureDetecting: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lzk/g;->b:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Edge.CocktailBarGestureDetector"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput v1, p0, Lzk/g;->b:I

    iget-object p0, p0, Lzk/g;->f:Lzk/f;

    invoke-interface {p0}, Lzk/f;->OnRevolvingCanceled()V

    :cond_0
    return-void
.end method

.method public detectGesture(Landroid/view/MotionEvent;)Z
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mGestureDetector:Lzk/g;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getSwipeDetector(Landroid/view/MotionEvent;)I

    move-result p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_3

    const/4 v0, 0x2

    const-string v2, "detectRevolveGesture : true gesture="

    const-string v3, "Edge.PanelContainerController"

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x6

    if-eq p0, v0, :cond_1

    const/4 v0, 0x7

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-eq p0, v0, :cond_1

    const/16 v0, 0xa

    if-eq p0, v0, :cond_1

    const-string p1, "detectRevolveGesture : false gesture="

    invoke-static {p1, p0, v3}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    return v1

    :cond_1
    invoke-static {v2, p0, v3}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    return p1

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->setIsRevolved(Z)V

    return p1

    :cond_3
    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->setIsRevolved(Z)V

    return p1

    :cond_4
    :goto_0
    return v1
.end method

.method public getPanelContainer()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    return-object p0
.end method

.method public initAdapter()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getCocktailBarPanelManager()Lwk/i;

    move-result-object v1

    iget-object v1, v1, Lwk/i;->d:Ldl/c;

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->setAdapter(Ldl/c;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->updateActivatePanelView()V

    return-void
.end method

.method public initContainers(Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->updatePanelContainerWidth()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->createCocktailBarGestureDetector()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->setPanelManagerUpdateListener()V

    return-void
.end method

.method public onConfigurationChanged()V
    .locals 0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->initAdapter()V

    return-void
.end method

.method public onDestroy()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->i:Lal/b;

    invoke-virtual {v2}, Lal/b;->b()V

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->h:Ldl/a;

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v2

    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->h:Ldl/a;

    iget-object v2, v2, Lwk/j;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iput-object v1, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->h:Ldl/a;

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mOnUpdateListener:Lwk/h;

    if-eqz v0, :cond_1

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mOnUpdateListener:Lwk/h;

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getCocktailBarPanelManager()Lwk/i;

    move-result-object p0

    iput-object v1, p0, Lwk/i;->e:Lwk/h;

    :cond_1
    return-void
.end method

.method public removeAllPanelView()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_0
    return-void
.end method

.method public updateActivatePanelView()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->mPanelContainer:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->getCurrentPanelView()Lcl/d;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->getCocktailBarPanelVisibilityManager()Lwk/j;

    move-result-object p0

    invoke-virtual {p0, v0}, Lwk/j;->h(Lcl/d;)V

    :cond_0
    return-void
.end method
