.class public final Lla/d;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;I)V
    .locals 0

    iput p2, p0, Lla/d;->e:I

    iput-object p1, p0, Lla/d;->h:Landroid/view/View;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Canvas;I)V
    .locals 3

    iget v0, p0, Lla/d;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lla/d;->h:Landroid/view/View;

    const-string v2, "canvas"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_0

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    :cond_0
    if-eqz v1, :cond_1

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/IconView;->drawCountBadge(Landroid/graphics/Canvas;I)V

    :cond_1
    return-void

    :pswitch_1
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_2

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    :cond_2
    if-eqz v1, :cond_3

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/IconView;->drawCountBadge(Landroid/graphics/Canvas;I)V

    :cond_3
    return-void

    :pswitch_2
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_4

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    :cond_4
    if-eqz v1, :cond_5

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/IconView;->drawCountBadge(Landroid/graphics/Canvas;I)V

    :cond_5
    return-void

    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_6

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    :cond_6
    if-eqz v1, :cond_7

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/IconView;->drawCountBadge(Landroid/graphics/Canvas;I)V

    :cond_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lla/d;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroid/graphics/Canvas;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lla/d;->a(Landroid/graphics/Canvas;I)V

    return-object v0

    :pswitch_1
    check-cast p1, Landroid/graphics/Canvas;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lla/d;->a(Landroid/graphics/Canvas;I)V

    return-object v0

    :pswitch_2
    check-cast p1, Landroid/graphics/Canvas;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lla/d;->a(Landroid/graphics/Canvas;I)V

    return-object v0

    :goto_0
    check-cast p1, Landroid/graphics/Canvas;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lla/d;->a(Landroid/graphics/Canvas;I)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
