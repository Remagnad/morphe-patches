.class public final synthetic Lbi/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lbi/f;->e:I

    iput-object p2, p0, Lbi/f;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    iget p1, p0, Lbi/f;->e:I

    const-string p6, "this$0"

    iget-object p0, p0, Lbi/f;->h:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;

    sget p1, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->v:I

    invoke-static {p0, p6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->u:I

    sub-int/2addr p5, p3

    if-eq p1, p5, :cond_3

    iput p5, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->u:I

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->settingUtils:Lpi/k;

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "baseContext"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f0701cd

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Lpi/k;->a(IZ)I

    move-result p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    if-ne p2, p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    iget p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->u:I

    if-ge p1, p2, :cond_1

    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, -0x1

    :goto_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->m:Lcom/honeyspace/sdk/Honey;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    const/4 p3, -0x2

    iput p3, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_2
    const-string p0, "settingUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_3
    :goto_2
    return-void

    :goto_3
    check-cast p0, Lqk/n;

    invoke-static {p0, p6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, p0, Lqk/n;->n:I

    sub-int/2addr p4, p2

    if-eq p1, p4, :cond_4

    iput p4, p0, Lqk/n;->n:I

    invoke-virtual {p0}, Lqk/n;->b()Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    move-result-object p1

    iget p2, p0, Lqk/n;->n:I

    invoke-virtual {p0}, Lqk/n;->a()I

    move-result p0

    invoke-virtual {p1, p2, p0}, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->o(II)V

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
