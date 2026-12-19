.class public final Lu9/q;
.super Lu9/h;
.source "SourceFile"


# instance fields
.field public final j:Ld9/p0;


# direct methods
.method public constructor <init>(Ld9/p0;)V
    .locals 0

    invoke-direct {p0, p1}, Lu9/h;-><init>(Landroidx/databinding/ViewDataBinding;)V

    iput-object p1, p0, Lu9/q;->j:Ld9/p0;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "ListOneLineImageLargeCardItemViewHolder"

    return-object p0
.end method

.method public final q()Landroidx/databinding/ViewDataBinding;
    .locals 0

    iget-object p0, p0, Lu9/q;->j:Ld9/p0;

    return-object p0
.end method

.method public final r()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lu9/q;->j:Ld9/p0;

    iget-object p0, p0, Ld9/p0;->e:Landroid/widget/ImageView;

    return-object p0
.end method

.method public final u(Lu9/c;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 7

    const-string v0, "cardItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x10

    const-string v1, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams"

    const/4 v2, 0x0

    iget-object v3, p0, Lu9/q;->j:Ld9/p0;

    iget-object v4, p1, Lu9/c;->n:Landroid/net/Uri;

    if-eqz v4, :cond_1

    iget-object p1, p1, Lu9/c;->t:Ls9/h0;

    if-eqz p1, :cond_0

    iget-object v5, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "this.itemView.context"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v5, v4}, Ls9/h0;->a(Landroid/content/Context;Landroid/net/Uri;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v4, Lu9/p;

    invoke-direct {v4, p0, v2}, Lu9/p;-><init>(Lu9/q;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {p0, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    iget-object p0, v3, Ld9/p0;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p1, p0

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    goto :goto_0

    :cond_1
    move-object p0, v2

    :goto_0
    if-nez p0, :cond_2

    iget-object p0, v3, Ld9/p0;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object p1, v3, Ld9/p0;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object p0, v3, Ld9/p0;->j:Landroid/widget/ImageView;

    invoke-virtual {p0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    return-void
.end method

.method public final v(Lu9/c;)V
    .locals 1

    const-string v0, "cardItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lu9/q;->j:Ld9/p0;

    invoke-virtual {p0, p1}, Ld9/p0;->c(Lu9/c;)V

    return-void
.end method

.method public final w(Ljava/lang/String;)V
    .locals 1

    iget-object p0, p0, Lu9/q;->j:Ld9/p0;

    iget-object v0, p0, Ld9/p0;->h:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, p1}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->setContrastWord(Ljava/lang/String;)V

    iget-object p0, p0, Ld9/p0;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->setContrastWord(Ljava/lang/String;)V

    return-void
.end method
