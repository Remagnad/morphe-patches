.class public final synthetic Lhc/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhc/h0;

.field public final synthetic i:Lfc/i;


# direct methods
.method public synthetic constructor <init>(Lhc/h0;Lfc/i;I)V
    .locals 0

    iput p3, p0, Lhc/l;->e:I

    iput-object p1, p0, Lhc/l;->h:Lhc/h0;

    iput-object p2, p0, Lhc/l;->i:Lfc/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 12

    iget v1, p0, Lhc/l;->e:I

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v9, 0x1

    const/4 v4, 0x2

    const-string v7, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    iget-object v5, p0, Lhc/l;->i:Lfc/i;

    const-string v8, "$item"

    iget-object v10, p0, Lhc/l;->h:Lhc/h0;

    const-string v0, "this$0"

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    iget-object v1, v10, Lhc/h0;->G:Lic/w;

    if-eqz v0, :cond_5

    const-string v8, "view"

    if-eq v0, v9, :cond_4

    if-eq v0, v4, :cond_1

    if-eq v0, v2, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {v1}, Lic/w;->b()V

    goto/16 :goto_2

    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-virtual {v1, v0, v2}, Lic/w;->a(FF)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v0, v2, v4}, Lcom/honeyspace/ui/common/iconview/IconView;->isOutOfArea(FF)Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_2
    iget-object v0, v1, Lic/w;->j:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v0

    goto :goto_0

    :cond_3
    move v0, v3

    :goto_0
    if-eqz v0, :cond_7

    invoke-static {p1, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-virtual {v5}, Lfc/i;->c()I

    move-result v1

    invoke-virtual {v10, p1, v0, v1}, Lhc/h0;->m(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;I)V

    goto :goto_1

    :cond_4
    iget-boolean v0, v1, Lic/w;->m:Z

    invoke-virtual {v1}, Lic/w;->b()V

    if-eqz v0, :cond_7

    iget-object v0, v10, Lhc/h0;->i:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-static {p1, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v10, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    move-object v1, v5

    move-object v2, p1

    move v5, v7

    move v6, v8

    move v7, v10

    move-object v8, v11

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->showForIcon$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZILjava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v0

    if-ne v0, v4, :cond_6

    iput-boolean v9, v1, Lic/w;->m:Z

    :goto_1
    move v3, v9

    goto :goto_2

    :cond_6
    invoke-static {p1, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v0, v2, v4}, Lcom/honeyspace/ui/common/iconview/IconView;->isOutOfArea(FF)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {v1, p1, p2}, Lic/w;->c(Landroid/view/View;Landroid/view/MotionEvent;)V

    :cond_7
    :goto_2
    return v3

    :goto_3
    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_9

    if-eq v0, v9, :cond_8

    if-eq v0, v2, :cond_8

    goto :goto_4

    :cond_8
    const/4 v0, 0x0

    iput-object v0, v10, Lhc/h0;->E:Landroid/graphics/PointF;

    goto :goto_4

    :cond_9
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v0

    if-ne v0, v4, :cond_a

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-virtual {v5}, Lfc/i;->c()I

    move-result v4

    const/4 v8, 0x1

    move-object v0, v10

    move-object v1, p1

    move-object v3, v5

    move v5, v8

    invoke-virtual/range {v0 .. v5}, Lhc/h0;->n(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;Lfc/i;IZ)Z

    :cond_a
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, v10, Lhc/h0;->E:Landroid/graphics/PointF;

    invoke-static {p1, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/IconView;->isOutOfArea(FF)Z

    move-result v3

    :goto_4
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
