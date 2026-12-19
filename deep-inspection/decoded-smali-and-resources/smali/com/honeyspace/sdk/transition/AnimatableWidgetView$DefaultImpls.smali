.class public final Lcom/honeyspace/sdk/transition/AnimatableWidgetView$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/transition/AnimatableWidgetView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method private static accumulateViewsWithId(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;ILjava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/transition/AnimatableWidgetView;",
            "Landroid/view/View;",
            "I",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, p2, :cond_0

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p1

    invoke-virtual {p1}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {p0, v0, p2, p3}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView$DefaultImpls;->accumulateViewsWithId(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;ILjava/util/ArrayList;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static findBackground(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;)Landroid/view/View;
    .locals 5

    const-string v0, "null cannot be cast to non-null type android.view.View"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Landroid/view/View;

    const/high16 v1, 0x1020000

    invoke-static {p0, v0, v1}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView$DefaultImpls;->findViewsWithId(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {p0}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;->isStackedWidget()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0

    :cond_0
    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "this.getChildAt(0)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView$DefaultImpls;->findUndefinedBackground(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method private static findUndefinedBackground(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;)Landroid/view/View;
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {p0, p1}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView$DefaultImpls;->isViewVisible(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    :cond_1
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    invoke-virtual {v0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-static {p0, v2}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView$DefaultImpls;->findUndefinedBackground(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    if-eqz v1, :cond_3

    return-object p1

    :cond_3
    move-object v1, v2

    goto :goto_0

    :cond_4
    return-object v1
.end method

.method private static findViewsWithId(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/transition/AnimatableWidgetView;",
            "Landroid/view/View;",
            "I)",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0, p1, p2, v0}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView$DefaultImpls;->accumulateViewsWithId(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;ILjava/util/ArrayList;)V

    return-object v0
.end method

.method private static isViewVisible(Lcom/honeyspace/sdk/transition/AnimatableWidgetView;Landroid/view/View;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->willNotDraw()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method
