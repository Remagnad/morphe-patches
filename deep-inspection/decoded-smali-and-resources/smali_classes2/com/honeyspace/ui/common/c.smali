.class public final synthetic Lcom/honeyspace/ui/common/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/h;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Landroid/view/View;I)V
    .locals 0

    .line 1
    iput p3, p0, Lcom/honeyspace/ui/common/c;->e:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/c;->i:Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/ui/common/c;->h:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/widget/ImageView;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p3, p0, Lcom/honeyspace/ui/common/c;->e:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/c;->h:Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/ui/common/c;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 6

    iget-object v1, p0, Lcom/honeyspace/ui/common/c;->h:Landroid/view/View;

    iget v0, p0, Lcom/honeyspace/ui/common/c;->e:I

    const/4 v2, 0x0

    const-string v3, "$dropView"

    iget-object p0, p0, Lcom/honeyspace/ui/common/c;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    const-string p1, "$targetView"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    return-void

    :pswitch_1
    check-cast p0, Lum/a;

    sget p1, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->j:I

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$onEndCallBack"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_2
    move-object v0, p0

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/CellLayout;->b(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void

    :goto_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    sget p1, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->q:I

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    iput-boolean v2, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->k:Z

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->p:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
