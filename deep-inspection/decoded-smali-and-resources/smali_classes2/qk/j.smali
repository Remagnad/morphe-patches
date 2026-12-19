.class public final Lqk/j;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lqk/n;


# direct methods
.method public constructor <init>(Lqk/n;)V
    .locals 0

    iput-object p1, p0, Lqk/j;->a:Lqk/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/t2;ILandroid/view/KeyEvent;)Z
    .locals 12

    const-string v0, "event"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    return v0

    :cond_0
    iget-object p0, p0, Lqk/j;->a:Lqk/n;

    iget-object p3, p0, Lqk/n;->i:Lok/c;

    const/4 v1, 0x0

    const-string v2, "binding"

    if-eqz p3, :cond_11

    iget-object p3, p3, Lok/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p3, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p1

    iget-object p3, p0, Lqk/n;->i:Lok/c;

    if-eqz p3, :cond_10

    iget-object p3, p3, Lok/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p3

    const-string v3, "null cannot be cast to non-null type com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentAdapter"

    invoke-static {p3, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Lqk/b;

    const/4 v3, -0x1

    const/4 v4, 0x1

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    add-int/lit8 v5, p1, 0x1

    goto :goto_0

    :pswitch_1
    add-int/lit8 v5, p1, -0x1

    goto :goto_0

    :pswitch_2
    iget v5, p3, Lqk/b;->z:I

    add-int/2addr v5, p1

    goto :goto_0

    :pswitch_3
    iget v5, p3, Lqk/b;->z:I

    sub-int v5, p1, v5

    :goto_0
    if-ltz v5, :cond_b

    invoke-virtual {p3}, Lqk/b;->getItemCount()I

    move-result v6

    if-lt v5, v6, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-virtual {p3, p1}, Lqk/b;->getItemViewType(I)I

    move-result p1

    invoke-virtual {p3, v5}, Lqk/b;->getItemViewType(I)I

    move-result v6

    invoke-virtual {p3, v6}, Lqk/b;->f(I)I

    move-result v7

    sub-int v8, v5, v7

    const/4 v9, 0x4

    const/4 v10, 0x2

    if-eq v6, v4, :cond_4

    if-eq v6, v10, :cond_4

    if-eq v6, v9, :cond_3

    const/4 v11, 0x7

    if-eq v6, v11, :cond_2

    iget-object v11, p3, Lqk/b;->t:Ljava/util/List;

    goto :goto_1

    :cond_2
    iget-object v11, p3, Lqk/b;->v:Ljava/util/List;

    goto :goto_1

    :cond_3
    iget-object v11, p3, Lqk/b;->r:Ljava/util/List;

    goto :goto_1

    :cond_4
    iget-object v11, p3, Lqk/b;->p:Ljava/util/List;

    :goto_1
    if-ne p1, v6, :cond_6

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v6

    if-ge v8, v6, :cond_5

    move v3, v5

    goto :goto_2

    :cond_5
    const/16 v5, 0x14

    if-ne p2, v5, :cond_6

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result p1

    add-int/2addr p1, v7

    add-int/2addr v3, p1

    goto :goto_2

    :cond_6
    packed-switch p2, :pswitch_data_1

    goto :goto_2

    :pswitch_4
    if-eq p1, v4, :cond_8

    if-eq p1, v10, :cond_8

    if-eq p1, v9, :cond_7

    goto :goto_2

    :cond_7
    iget-object p1, p3, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p3, p1}, Lqk/b;->e(Ljava/util/List;)I

    move-result p1

    iget-object p2, p3, Lqk/b;->r:Ljava/util/List;

    invoke-virtual {p3, p2}, Lqk/b;->e(Ljava/util/List;)I

    move-result p2

    add-int/2addr p2, p1

    add-int/lit8 v3, p2, 0x3

    goto :goto_2

    :cond_8
    iget-object p1, p3, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p3, p1}, Lqk/b;->e(Ljava/util/List;)I

    move-result p1

    add-int/lit8 v3, p1, 0x2

    goto :goto_2

    :pswitch_5
    if-eq p1, v9, :cond_a

    const/4 p2, 0x6

    if-eq p1, p2, :cond_9

    goto :goto_2

    :cond_9
    iget-object p1, p3, Lqk/b;->p:Ljava/util/List;

    invoke-virtual {p3, p1}, Lqk/b;->e(Ljava/util/List;)I

    move-result p1

    iget-object p2, p3, Lqk/b;->r:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/2addr p2, p1

    add-int/lit8 v3, p2, 0x1

    goto :goto_2

    :cond_a
    iget-object p1, p3, Lqk/b;->p:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    :cond_b
    :goto_2
    if-lez v3, :cond_f

    iget-object p1, p0, Lqk/n;->i:Lok/c;

    if-eqz p1, :cond_e

    iget-object p1, p1, Lok/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    iget-object p0, p0, Lqk/n;->i:Lok/c;

    if-eqz p0, :cond_d

    iget-object p0, p0, Lok/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v3}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    if-eqz p0, :cond_c

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_c
    return v4

    :cond_d
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_e
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_f
    return v0

    :cond_10
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_11
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_4
    .end packed-switch
.end method
