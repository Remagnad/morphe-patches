.class public final Lcom/honeyspace/ui/common/ViewDrawingMonitor;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnDrawListener;


# instance fields
.field private callback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private drawn:Z

.field private view:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/ui/common/ViewDrawingMonitor;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->unRegister$lambda$0(Lcom/honeyspace/ui/common/ViewDrawingMonitor;)V

    return-void
.end method

.method private static final unRegister$lambda$0(Lcom/honeyspace/ui/common/ViewDrawingMonitor;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->view:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->view:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final isRunning()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->callback:Lum/a;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onDraw()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->drawn:Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->callback:Lum/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->callback:Lum/a;

    return-void
.end method

.method public final register(Landroid/view/View;Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "function"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->callback:Lum/a;

    if-nez v0, :cond_1

    iput-object p1, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->view:Landroid/view/View;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->drawn:Z

    iput-object p2, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->callback:Lum/a;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_0
    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "register: callback is existed."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final unRegister()V
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->drawn:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->callback:Lum/a;

    iget-object v0, p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->view:Landroid/view/View;

    if-eqz v0, :cond_0

    if-eqz v0, :cond_0

    new-instance v1, Landroidx/activity/b;

    const/16 v2, 0x1b

    invoke-direct {v1, v2, p0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
