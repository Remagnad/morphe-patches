.class public final Lqk/k;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lqk/n;


# direct methods
.method public synthetic constructor <init>(Lqk/n;I)V
    .locals 0

    iput p2, p0, Lqk/k;->e:I

    iput-object p1, p0, Lqk/k;->h:Lqk/n;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, Lmm/n;->a:Lmm/n;

    const/4 v1, 0x0

    iget v2, p0, Lqk/k;->e:I

    const-string v3, "binding"

    iget-object p0, p0, Lqk/k;->h:Lqk/n;

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/Integer;

    iget-object p0, p0, Lqk/n;->i:Lok/c;

    if-eqz p0, :cond_0

    new-instance v1, Lie/c0;

    const/4 v2, 0x7

    iget-object p0, p0, Lok/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {v1, v2, p0, p1}, Lie/c0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-object v0

    :cond_0
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    const-string v2, "searchMode"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v2, "fromRecentHeader"

    const-string v4, "null cannot be cast to non-null type com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentAdapter"

    const/4 v5, 0x0

    if-eqz p1, :cond_5

    iget-object p1, p0, Lqk/n;->j:Lqk/c;

    if-eqz p1, :cond_4

    iget-object v2, p1, Lqk/c;->n:Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentSearchView;

    const/4 v6, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {v2, v5}, Landroidx/appcompat/widget/SearchView;->setIconified(Z)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setFocusable(I)V

    invoke-virtual {v2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    iget v7, v7, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    if-ne v7, v6, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->requestFocusFromTouch()Z

    :cond_1
    iget-object p1, p1, Lqk/c;->o:Landroid/widget/EditText;

    if-eqz p1, :cond_2

    const-string v2, ""

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    iget-object p1, p0, Lqk/n;->i:Lok/c;

    if-eqz p1, :cond_3

    iget-object p1, p1, Lok/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p1

    invoke-static {p1, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lqk/b;

    iput-boolean v6, p1, Lqk/b;->y:Z

    invoke-virtual {p1}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    goto :goto_1

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    iget-object p1, p0, Lqk/n;->i:Lok/c;

    if-eqz p1, :cond_9

    iget-object p1, p1, Lok/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p1

    invoke-static {p1, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lqk/b;

    iput-boolean v5, p1, Lqk/b;->y:Z

    invoke-virtual {p1}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    iget-object p1, p0, Lqk/n;->j:Lqk/c;

    if-eqz p1, :cond_8

    iget-object p1, p1, Lqk/c;->n:Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentSearchView;

    if-eqz p1, :cond_6

    sget-object v2, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v4, p1}, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->hideKeyboard(Landroid/content/Context;Landroid/view/View;)V

    :cond_6
    :goto_1
    iget-object p0, p0, Lqk/n;->i:Lok/c;

    if-eqz p0, :cond_7

    iget-object p0, p0, Lok/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v5}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    return-object v0

    :cond_7
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
