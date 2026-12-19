.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/GestureDetector$OnGestureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->q(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->q(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTouchFilter;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p3

    if-eqz p3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p4

    sub-float/2addr p3, p4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    sub-float/2addr p4, v0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->o(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object v0

    if-eqz v0, :cond_2

    const/high16 v0, 0x41a00000    # 20.0f

    cmpg-float p3, p3, v0

    if-gez p3, :cond_2

    cmpg-float p3, p4, v0

    if-gez p3, :cond_2

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    iget-object p3, p3, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->forceInject(Landroid/view/MotionEvent;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->forceInject(Landroid/view/MotionEvent;)V

    :cond_2
    return v1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->mRequestor:Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;

    invoke-interface {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/ITrayStateRequestor;->getInjector()Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->inject(Landroid/view/MotionEvent;)V

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
