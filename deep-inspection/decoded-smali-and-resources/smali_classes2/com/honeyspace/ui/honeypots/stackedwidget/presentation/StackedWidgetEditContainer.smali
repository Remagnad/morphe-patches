.class public final Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lfd/l;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "StackedWidgetEditContainer"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getOnOutSideTouchListener()Lfd/l;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;->h:Lfd/l;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;->h:Lfd/l;

    if-eqz p0, :cond_0

    check-cast p0, Lfd/m;

    iget-object p0, p0, Lfd/m;->a:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return v0
.end method

.method public final setOnOutSideTouchListener(Lfd/l;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;->h:Lfd/l;

    return-void
.end method
