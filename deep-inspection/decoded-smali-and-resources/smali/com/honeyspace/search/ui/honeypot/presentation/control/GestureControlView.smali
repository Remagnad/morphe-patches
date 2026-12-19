.class public final Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Ly3/c;

.field public i:Ly9/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const-string p2, "GestureControlView"

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->e:Ljava/lang/String;

    new-instance p2, Ly3/c;

    invoke-direct {p2, p1}, Ly3/c;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->h:Ly3/c;

    return-void
.end method


# virtual methods
.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    const-string v0, "ev"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->semGetDisplayId()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->h:Ly3/c;

    invoke-virtual {v0}, Ly3/c;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->e:Ljava/lang/String;

    const-string v1, "onOutsideTouch"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->i:Ly9/a;

    if-eqz v0, :cond_1

    iget-object v0, v0, Ly9/a;->n:Ltl/d;

    if-eqz v0, :cond_1

    iget-object v0, v0, Ltl/d;->a:Lcom/sec/android/app/launcher/search/dex/SearchService;

    iget-object v1, v0, Lcom/sec/android/app/launcher/search/dex/SearchService;->k:Ljava/lang/String;

    const-string v2, "hideService"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Lcom/sec/android/app/launcher/search/dex/SearchService;->stopUiSupportService()V

    :cond_1
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->i:Ly9/a;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Ly9/a;->a(Landroid/view/MotionEvent;)Z

    move-result v0

    if-ne v0, v2, :cond_3

    move v1, v2

    :cond_3
    if-eqz v1, :cond_4

    goto :goto_0

    :cond_4
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    :goto_0
    return v2
.end method

.method public final getGestureController()Ly9/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->i:Ly9/a;

    return-object p0
.end method

.method public final onDetachedFromWindow()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->i:Ly9/a;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    iput-object v1, v0, Ly9/a;->n:Ltl/d;

    :goto_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method public final setGestureController(Ly9/a;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->i:Ly9/a;

    return-void
.end method
