.class public final Lqd/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, Lqd/g;->e:I

    iput-object p1, p0, Lqd/g;->h:Landroid/view/View;

    iput-object p2, p0, Lqd/g;->i:Ljava/lang/Object;

    iput-object p3, p0, Lqd/g;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 5

    iget v0, p0, Lqd/g;->e:I

    iget-object v1, p0, Lqd/g;->j:Ljava/lang/Object;

    iget-object v2, p0, Lqd/g;->i:Ljava/lang/Object;

    iget-object v3, p0, Lqd/g;->h:Landroid/view/View;

    const-string v4, "view"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p0, -0x1

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    check-cast v1, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getContainerHeight()I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getContainerPaddingStart()I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getContainerPaddingEnd()I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getContainerPaddingBottom()I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    const/16 p0, 0x50

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    return-void

    :goto_0
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    check-cast v2, Lol/d;

    iget-object p0, v2, Lol/d;->k:Lhc/a;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lhc/a;->a(Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    iget p0, p0, Lqd/g;->e:I

    const-string v0, "view"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
