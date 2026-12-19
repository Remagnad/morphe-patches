.class public final Lcom/honeyspace/common/ui/window/PanelWindowKt;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "HoneySpacePanelWindow"


# direct methods
.method public static synthetic a(Lum/a;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/common/ui/window/PanelWindowKt;->setOutSideTouchListener$lambda$0(Lum/a;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$setOutSideTouchListener(Landroid/view/View;Lum/a;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/common/ui/window/PanelWindowKt;->setOutSideTouchListener(Landroid/view/View;Lum/a;)V

    return-void
.end method

.method private static final setOutSideTouchListener(Landroid/view/View;Lum/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    new-instance v0, Landroidx/picker/features/composable/widget/b;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p1}, Landroidx/picker/features/composable/widget/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static final setOutSideTouchListener$lambda$0(Lum/a;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    const-string v0, "$listener"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    if-eq p2, v0, :cond_0

    const/4 p1, 0x4

    if-eq p2, p1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :goto_0
    return v0
.end method
