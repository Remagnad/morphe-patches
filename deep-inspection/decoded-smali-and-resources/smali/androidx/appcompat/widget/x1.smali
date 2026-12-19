.class public final Landroidx/appcompat/widget/x1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Landroidx/appcompat/widget/x1;->e:I

    iput-object p2, p0, Landroidx/appcompat/widget/x1;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lvc/d;)V
    .locals 2

    const/4 v0, 0x3

    iput v0, p0, Landroidx/appcompat/widget/x1;->e:I

    const-string v0, "context"

    .line 2
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lwc/a;

    invoke-direct {v1, p2}, Lwc/a;-><init>(Lvc/d;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Landroidx/appcompat/widget/x1;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    iget v0, p0, Landroidx/appcompat/widget/x1;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object p0, p0, Landroidx/appcompat/widget/x1;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "event"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/GestureDetector;

    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :pswitch_0
    return v2

    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_1

    const/4 p2, 0x4

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    check-cast p0, Landroidx/appcompat/widget/v4;

    invoke-virtual {p0}, Landroidx/appcompat/widget/v4;->c()V

    goto :goto_0

    :cond_1
    check-cast p0, Landroidx/appcompat/widget/v4;

    invoke-virtual {p0}, Landroidx/appcompat/widget/v4;->c()V

    move v1, v2

    :goto_0
    return v1

    :pswitch_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    if-nez p1, :cond_2

    move-object v3, p0

    check-cast v3, Landroidx/appcompat/widget/y1;

    iget-object v4, v3, Landroidx/appcompat/widget/y1;->D:Landroidx/appcompat/widget/b0;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v4

    if-eqz v4, :cond_2

    if-ltz v0, :cond_2

    iget-object v4, v3, Landroidx/appcompat/widget/y1;->D:Landroidx/appcompat/widget/b0;

    invoke-virtual {v4}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v5

    if-ge v0, v5, :cond_2

    if-ltz p2, :cond_2

    invoke-virtual {v4}, Landroid/widget/PopupWindow;->getHeight()I

    move-result v0

    if-ge p2, v0, :cond_2

    iget-object p0, v3, Landroidx/appcompat/widget/y1;->z:Landroid/os/Handler;

    iget-object p1, v3, Landroidx/appcompat/widget/y1;->v:Landroidx/appcompat/widget/r1;

    const-wide/16 v2, 0xfa

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_2
    if-ne p1, v2, :cond_3

    check-cast p0, Landroidx/appcompat/widget/y1;

    iget-object p1, p0, Landroidx/appcompat/widget/y1;->z:Landroid/os/Handler;

    iget-object p0, p0, Landroidx/appcompat/widget/y1;->v:Landroidx/appcompat/widget/r1;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_3
    :goto_1
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
