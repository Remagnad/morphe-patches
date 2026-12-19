.class public final Lt1/g;
.super Landroidx/recyclerview/widget/m1;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lt1/g;->a:I

    iput-object p2, p0, Lt1/g;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroidx/recyclerview/widget/m1;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget v0, p0, Lt1/g;->a:I

    iget-object p0, p0, Lt1/g;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lz6/n;

    invoke-virtual {p0}, Lz6/n;->b()V

    return-void

    :pswitch_1
    check-cast p0, Lt1/h;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void

    :goto_0
    check-cast p0, Lo7/b;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b(IILjava/lang/Object;)V
    .locals 2

    iget v0, p0, Lt1/g;->a:I

    iget-object v1, p0, Lt1/g;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v1, Lz6/n;

    invoke-virtual {v1}, Lz6/n;->b()V

    return-void

    :pswitch_1
    check-cast v1, Lt1/h;

    iget-object p0, v1, Lt1/h;->h:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/2addr p0, p1

    invoke-virtual {v1, p0, p2, p3}, Landroidx/recyclerview/widget/k1;->notifyItemRangeChanged(IILjava/lang/Object;)V

    return-void

    :goto_0
    invoke-virtual {p0, p1, p2}, Lt1/g;->g(II)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final c(II)V
    .locals 1

    iget v0, p0, Lt1/g;->a:I

    iget-object p0, p0, Lt1/g;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lz6/n;

    invoke-virtual {p0}, Lz6/n;->b()V

    return-void

    :pswitch_1
    check-cast p0, Lt1/h;

    iget-object v0, p0, Lt1/h;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0, p2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeInserted(II)V

    return-void

    :goto_0
    check-cast p0, Lo7/b;

    iget-object v0, p0, Lo7/b;->h:Landroid/view/View;

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    :cond_0
    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeInserted(II)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final d(II)V
    .locals 3

    iget v0, p0, Lt1/g;->a:I

    iget-object p0, p0, Lt1/g;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lz6/n;

    invoke-virtual {p0}, Lz6/n;->b()V

    return-void

    :pswitch_1
    check-cast p0, Lt1/h;

    iget-object v0, p0, Lt1/h;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p0, Lt1/h;->h:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lk9/c;->X0(II)Lan/c;

    move-result-object v0

    invoke-virtual {v0}, Lan/a;->u()Lan/b;

    move-result-object v0

    :goto_0
    iget-boolean v1, v0, Lan/b;->i:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lnm/t;->a()I

    move-result v1

    add-int v2, p1, v1

    add-int/2addr v1, p2

    invoke-virtual {p0, v2, v1}, Landroidx/recyclerview/widget/k1;->notifyItemMoved(II)V

    goto :goto_0

    :cond_0
    return-void

    :goto_1
    check-cast p0, Lo7/b;

    iget-object v0, p0, Lo7/b;->h:Landroid/view/View;

    if-eqz v0, :cond_1

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, 0x1

    :cond_1
    add-int/lit8 p1, p1, 0x0

    add-int/lit8 p2, p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemMoved(II)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final e(II)V
    .locals 1

    iget v0, p0, Lt1/g;->a:I

    iget-object p0, p0, Lt1/g;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lz6/n;

    invoke-virtual {p0}, Lz6/n;->b()V

    return-void

    :pswitch_1
    check-cast p0, Lt1/h;

    iget-object v0, p0, Lt1/h;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0, p2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeRemoved(II)V

    return-void

    :goto_0
    check-cast p0, Lo7/b;

    iget-object v0, p0, Lo7/b;->h:Landroid/view/View;

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    :cond_0
    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeRemoved(II)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final g(II)V
    .locals 1

    iget v0, p0, Lt1/g;->a:I

    iget-object p0, p0, Lt1/g;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lz6/n;

    invoke-virtual {p0}, Lz6/n;->b()V

    return-void

    :pswitch_1
    check-cast p0, Lt1/h;

    iget-object v0, p0, Lt1/h;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0, p2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeChanged(II)V

    return-void

    :goto_0
    check-cast p0, Lo7/b;

    iget-object v0, p0, Lo7/b;->h:Landroid/view/View;

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    :cond_0
    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeChanged(II)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
