.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$InnerHandler;
.super Landroid/os/Handler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InnerHandler"
.end annotation


# instance fields
.field private final mController:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V
    .locals 1

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$InnerHandler;->mController:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    const-string v0, "TrayState handleMessage "

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$InnerHandler;->mController:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    if-nez v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget p0, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_6

    const/4 v0, 0x2

    if-eq p0, v0, :cond_5

    const/4 v0, 0x3

    if-eq p0, v0, :cond_4

    const/4 v0, 0x4

    if-eq p0, v0, :cond_3

    const/4 v0, 0x5

    if-eq p0, v0, :cond_2

    const/16 v0, 0xa

    if-eq p0, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setImmersiveMode(Z)V

    goto :goto_0

    :cond_2
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    goto :goto_0

    :cond_3
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Landroid/graphics/Rect;

    invoke-static {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->L(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/graphics/Rect;)V

    goto :goto_0

    :cond_4
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->H(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Z)V

    goto :goto_0

    :cond_5
    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->z(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->animExtendWindow()V

    goto :goto_0

    :cond_6
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Landroid/view/WindowManager$LayoutParams;

    invoke-static {v1, p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->J(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method
