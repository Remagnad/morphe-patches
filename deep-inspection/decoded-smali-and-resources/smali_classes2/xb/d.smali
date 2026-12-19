.class public final synthetic Lxb/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnContextClickListener;


# instance fields
.field public final synthetic a:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

.field public final synthetic b:Lum/c;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Lxb/g0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxb/d;->a:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    iput-object p2, p0, Lxb/d;->b:Lum/c;

    return-void
.end method


# virtual methods
.method public final onContextClick(Landroid/view/View;)Z
    .locals 5

    sget p1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->s:I

    iget-object p1, p0, Lxb/d;->a:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lxb/d;->b:Lum/c;

    const-string v0, "$isTapVacantCell"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    const/4 v1, 0x0

    const-string v2, "honeyScreen"

    if-eqz v0, :cond_8

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    if-nez v0, :cond_7

    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v0, :cond_6

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/OpenFolderMode;

    if-nez v0, :cond_7

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-interface {p0, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getContextPopupMenu()Lxb/a;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getShowWidgetList()Lum/c;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "showWidgetList"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lxb/a;->i:Landroidx/appcompat/widget/f2;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroidx/appcompat/widget/f2;->a()V

    :cond_0
    iput-object v0, p0, Lxb/a;->k:Lum/c;

    new-instance v0, Landroid/view/ContextThemeWrapper;

    iget-object v2, p0, Lxb/a;->e:Landroid/content/Context;

    const v3, 0x7f140389

    invoke-direct {v0, v2, v3}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    new-instance v2, Landroidx/appcompat/widget/f2;

    const/4 v3, 0x0

    invoke-direct {v2, v0, p1, v3}, Landroidx/appcompat/widget/f2;-><init>(Landroid/view/ContextThemeWrapper;Landroid/view/View;I)V

    iput-object v2, p0, Lxb/a;->i:Landroidx/appcompat/widget/f2;

    new-instance p1, Lj/k;

    invoke-direct {p1, v0}, Lj/k;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lxb/a;->i:Landroidx/appcompat/widget/f2;

    const-string v2, "contextPopupMenu"

    if-eqz v0, :cond_5

    iget-object v0, v0, Landroidx/appcompat/widget/f2;->a:Lk/l;

    const v4, 0x7f0f0002

    invoke-virtual {p1, v4, v0}, Lj/k;->inflate(ILandroid/view/Menu;)V

    iget-object p1, p0, Lxb/a;->i:Landroidx/appcompat/widget/f2;

    if-eqz p1, :cond_4

    iget-object v0, p0, Lxb/a;->l:Ln0/f;

    iput-object v0, p1, Landroidx/appcompat/widget/f2;->d:Landroidx/appcompat/widget/e2;

    iget-object v0, p0, Lxb/a;->j:Landroid/view/MotionEvent;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    iget-object v4, p0, Lxb/a;->j:Landroid/view/MotionEvent;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    :cond_2
    invoke-virtual {p1, v0, v3}, Landroidx/appcompat/widget/f2;->c(II)V

    iget-object p0, p0, Lxb/a;->i:Landroidx/appcompat/widget/f2;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroidx/appcompat/widget/f2;->d()V

    goto :goto_1

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_8
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
