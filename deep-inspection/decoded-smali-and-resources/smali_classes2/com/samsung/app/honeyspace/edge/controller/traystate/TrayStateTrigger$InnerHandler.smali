.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$InnerHandler;
.super Landroid/os/Handler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InnerHandler"
.end annotation


# instance fields
.field private final mTrayState:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V
    .locals 1

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$InnerHandler;->mTrayState:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 9

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$InnerHandler;->mTrayState:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget p0, p1, Landroid/os/Message;->what:I

    if-eqz p0, :cond_8

    const/4 v1, 0x1

    if-eq p0, v1, :cond_7

    const/4 p1, 0x2

    if-eq p0, p1, :cond_6

    const/4 p1, 0x3

    if-eq p0, p1, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->n(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_3

    :cond_2
    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object p0

    if-nez p0, :cond_3

    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->initHandlerDragView()V

    :cond_3
    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getHanderDragView()Lbl/c;

    move-result-object p0

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->p(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->x:I

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->p(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget-object v2, p0, Lbl/c;->k:Landroid/content/Context;

    invoke-static {v2}, Lk9/c;->F(Landroid/content/Context;)I

    move-result v2

    iput v2, p0, Lbl/c;->m:I

    iget-object v2, p0, Lbl/c;->k:Landroid/content/Context;

    invoke-static {v2}, Lk9/c;->L(Landroid/content/Context;)F

    move-result v3

    invoke-static {v2, v3}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v2

    iput v2, p0, Lbl/c;->n:I

    iget-object v2, p0, Lbl/c;->k:Landroid/content/Context;

    invoke-static {v2}, Lk9/c;->M(Landroid/content/Context;)F

    move-result v3

    invoke-static {v2, v3}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v2

    iput v2, p0, Lbl/c;->o:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lbl/c;->e:J

    const-string v2, "Edge.HandlerDragView"

    const-string v3, "long press handle show"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v3, p0, Lbl/c;->i:Z

    if-eqz v3, :cond_4

    const-string p0, "already show"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lk9/c;->F(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x0

    if-ne v2, v1, :cond_5

    new-instance v2, Lbl/d;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4, v1}, Lbl/d;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lbl/c;->h:Lbl/d;

    goto :goto_0

    :cond_5
    new-instance v2, Lbl/d;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4, v3}, Lbl/d;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lbl/c;->h:Lbl/d;

    :goto_0
    iget-object v2, p0, Lbl/c;->h:Lbl/d;

    iget-object v4, p0, Lbl/c;->p:Lr6/c;

    iput-object v4, v2, Lbl/a;->o:Lr6/c;

    iget v4, v2, Lbl/d;->p:I

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x7f0a025c

    const v7, 0x7f0a025d

    iget-object v8, v2, Lbl/a;->a:Landroid/content/Context;

    packed-switch v4, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    invoke-static {v8}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v8, 0x7f0d0079

    invoke-virtual {v4, v8, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    iput-object v4, v2, Lbl/a;->b:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RelativeLayout;

    iput-object v4, v2, Lbl/a;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, v2, Lbl/a;->d:Landroid/view/View;

    invoke-virtual {v2}, Lbl/a;->b()V

    iget-object v2, v2, Lbl/a;->b:Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/view/View;->setAlpha(F)V

    goto :goto_2

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    invoke-static {v8}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v8, 0x7f0d007a

    invoke-virtual {v4, v8, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    iput-object v4, v2, Lbl/a;->b:Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RelativeLayout;

    iput-object v4, v2, Lbl/a;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, v2, Lbl/a;->d:Landroid/view/View;

    invoke-virtual {v2}, Lbl/a;->b()V

    iget-object v2, v2, Lbl/a;->b:Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/view/View;->setAlpha(F)V

    :goto_2
    iget-object v2, p0, Lbl/c;->h:Lbl/d;

    iget-object v4, v2, Lbl/a;->f:Landroid/graphics/Point;

    iput p1, v4, Landroid/graphics/Point;->x:I

    iput v0, v4, Landroid/graphics/Point;->y:I

    iget-object p1, v2, Lbl/a;->a:Landroid/content/Context;

    invoke-static {p1}, Lhk/y;->c(Landroid/content/Context;)I

    move-result p1

    iget v0, v2, Lbl/a;->i:I

    sub-int/2addr p1, v0

    iput p1, v2, Lbl/a;->j:I

    iput-boolean v1, p0, Lbl/c;->i:Z

    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    iput-boolean v1, p0, Lbl/c;->j:Z

    goto :goto_3

    :cond_6
    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->s(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V

    goto :goto_3

    :cond_7
    iget p0, p1, Landroid/os/Message;->arg1:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v0, p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->r(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;IZ)V

    goto :goto_3

    :cond_8
    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->t(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V

    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
