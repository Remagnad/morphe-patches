.class public final Lla/k;
.super Landroid/view/View$DragShadowBuilder;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/view/View;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p3, p0, Lla/k;->a:I

    iput-object p1, p0, Lla/k;->b:Landroid/view/View;

    iput-object p2, p0, Lla/k;->c:Ljava/lang/Object;

    invoke-direct {p0, p1}, Landroid/view/View$DragShadowBuilder;-><init>(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;Lhj/c0;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lla/k;->a:I

    .line 2
    iput-object p1, p0, Lla/k;->b:Landroid/view/View;

    iput-object p2, p0, Lla/k;->c:Ljava/lang/Object;

    .line 3
    invoke-direct {p0, p1}, Landroid/view/View$DragShadowBuilder;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final onDrawShadow(Landroid/graphics/Canvas;)V
    .locals 4

    iget v0, p0, Lla/k;->a:I

    iget-object v1, p0, Lla/k;->b:Landroid/view/View;

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    const-string v3, "canvas"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void

    :pswitch_1
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    return-void

    :pswitch_2
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_2
    return-void

    :goto_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lla/k;->c:Ljava/lang/Object;

    check-cast p0, Lhj/c0;

    iget-object v0, p0, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->j()F

    move-result v0

    iget-object v1, p0, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->j()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object p0, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->getIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 7

    iget v0, p0, Lla/k;->a:I

    iget-object v1, p0, Lla/k;->c:Ljava/lang/Object;

    const-string v2, "shadowTouchPoint"

    const-string v3, "shadowSize"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lic/x;

    iget-object p0, v1, Lic/x;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->J:I

    invoke-virtual {p1, p0, p0}, Landroid/graphics/Point;->set(II)V

    iget-object p0, v1, Lic/x;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->J:I

    div-int/lit8 p0, p0, 0x2

    invoke-virtual {p2, p0, p0}, Landroid/graphics/Point;->set(II)V

    return-void

    :pswitch_1
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lfb/b;

    iget-object p0, v1, Lfb/b;->h:Lhb/i0;

    iget-object p0, p0, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p0

    invoke-virtual {p1, p0, p0}, Landroid/graphics/Point;->set(II)V

    div-int/lit8 p0, p0, 0x2

    invoke-virtual {p2, p0, p0}, Landroid/graphics/Point;->set(II)V

    :cond_0
    return-void

    :pswitch_2
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lla/l;

    iget-object p0, v1, Lla/l;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lha/q;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lha/q;->r:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p0

    invoke-virtual {p1, p0, p0}, Landroid/graphics/Point;->set(II)V

    div-int/lit8 p0, p0, 0x2

    invoke-virtual {p2, p0, p0}, Landroid/graphics/Point;->set(II)V

    :cond_1
    return-void

    :goto_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lla/k;->b:Landroid/view/View;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->getIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v0

    if-eqz v0, :cond_4

    check-cast v1, Lhj/c0;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->getLastTouchPoint()Landroid/graphics/Point;

    move-result-object v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    int-to-float v4, v3

    iget-object v5, v1, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v5}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->j()F

    move-result v5

    mul-float/2addr v5, v4

    float-to-int v4, v5

    invoke-virtual {p1, v4, v4}, Landroid/graphics/Point;->set(II)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/ui/common/iconview/IconView;->Companion:Lcom/honeyspace/ui/common/iconview/IconView$Companion;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    iget-object v6, v1, Lhj/c0;->e:Landroid/content/Context;

    invoke-virtual {v0, v6, v5, p0, p1}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getIconCenterPosition(Landroid/content/Context;IILcom/honeyspace/sdk/source/entity/IconStyle;)Landroid/graphics/Point;

    move-result-object p0

    iget p1, v2, Landroid/graphics/Point;->x:I

    iget v0, p0, Landroid/graphics/Point;->x:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v0, v3

    sub-int/2addr p1, v0

    iget v0, v2, Landroid/graphics/Point;->y:I

    iget p0, p0, Landroid/graphics/Point;->y:I

    sub-int/2addr p0, v3

    sub-int/2addr v0, p0

    if-ltz p1, :cond_3

    if-gez v0, :cond_2

    goto :goto_1

    :cond_2
    int-to-float p0, p1

    iget-object p1, v1, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->j()F

    move-result v1

    mul-float/2addr v1, p0

    float-to-int p0, v1

    int-to-float v0, v0

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->j()F

    move-result p1

    mul-float/2addr p1, v0

    float-to-int p1, p1

    invoke-virtual {p2, p0, p1}, Landroid/graphics/Point;->set(II)V

    goto :goto_2

    :cond_3
    :goto_1
    div-int/lit8 v4, v4, 0x2

    invoke-virtual {p2, v4, v4}, Landroid/graphics/Point;->set(II)V

    :cond_4
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
