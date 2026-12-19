.class public final Lu9/o;
.super Lu9/h;
.source "SourceFile"


# static fields
.field public static final synthetic l:I


# instance fields
.field public final j:Ld9/l0;

.field public k:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Ld9/l0;)V
    .locals 0

    invoke-direct {p0, p1}, Lu9/h;-><init>(Landroidx/databinding/ViewDataBinding;)V

    iput-object p1, p0, Lu9/o;->j:Ld9/l0;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "ListCardItemViewHolder"

    return-object p0
.end method

.method public final q()Landroidx/databinding/ViewDataBinding;
    .locals 0

    iget-object p0, p0, Lu9/o;->j:Ld9/l0;

    return-object p0
.end method

.method public final r()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lu9/o;->j:Ld9/l0;

    iget-object p0, p0, Ld9/l0;->h:Landroid/widget/ImageView;

    return-object p0
.end method

.method public final s()V
    .locals 2

    iget-object p0, p0, Lu9/o;->k:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final u(Lu9/c;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 7

    const-string v0, "cardItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lu9/c;->B:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwh/b;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0, p1}, Lu9/o;->y(Lwh/b;Lu9/c;)V

    :cond_0
    iget-object v0, p1, Lu9/c;->C:Lum/a;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_1
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lu9/m;

    const/4 v0, 0x0

    invoke-direct {v4, p1, p0, v0}, Lu9/m;-><init>(Lu9/c;Lu9/o;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, p0, Lu9/o;->k:Lkotlinx/coroutines/Job;

    iget-object v1, p1, Lu9/c;->B:Lkotlinx/coroutines/flow/StateFlow;

    iget-object v2, p0, Lu9/o;->j:Ld9/l0;

    if-nez v1, :cond_2

    iget-object v1, v2, Ld9/l0;->e:Landroid/widget/FrameLayout;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v2, Ld9/l0;->i:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v2, Ld9/l0;->e:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_2
    iget-object v1, p1, Lu9/c;->n:Landroid/net/Uri;

    if-eqz v1, :cond_5

    iget-object v3, p1, Lu9/c;->t:Ls9/h0;

    if-eqz v3, :cond_3

    iget-object v4, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "this.itemView.context"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4, v1}, Ls9/h0;->a(Landroid/content/Context;Landroid/net/Uri;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-eqz v1, :cond_3

    new-instance v3, Lu9/n;

    invoke-direct {v3, p0, v0}, Lu9/n;-><init>(Lu9/o;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-static {v1, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_3
    iget-object p1, p1, Lu9/c;->e:Ljava/lang/String;

    if-eqz p1, :cond_4

    iget-object p1, v2, Ld9/l0;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p2, 0x7f060088

    invoke-virtual {p0, p2, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_4
    move-object p0, v0

    :goto_0
    if-nez p0, :cond_6

    :cond_5
    iget-object p0, v2, Ld9/l0;->n:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_6
    return-void
.end method

.method public final v(Lu9/c;)V
    .locals 1

    const-string v0, "cardItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lu9/o;->j:Ld9/l0;

    invoke-virtual {p0, p1}, Ld9/l0;->c(Lu9/c;)V

    return-void
.end method

.method public final w(Ljava/lang/String;)V
    .locals 1

    iget-object p0, p0, Lu9/o;->j:Ld9/l0;

    iget-object v0, p0, Ld9/l0;->k:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, p1}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->setContrastWord(Ljava/lang/String;)V

    iget-object v0, p0, Ld9/l0;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, p1}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->setContrastWord(Ljava/lang/String;)V

    iget-object p0, p0, Ld9/l0;->o:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->setContrastWord(Ljava/lang/String;)V

    return-void
.end method

.method public final y(Lwh/b;Lu9/c;)V
    .locals 3

    const/16 v0, 0x8

    const/4 v1, 0x0

    iget-object p0, p0, Lu9/o;->j:Ld9/l0;

    if-nez p1, :cond_0

    iget-object p1, p0, Ld9/l0;->e:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Ld9/l0;->i:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_0
    iget-object v2, p0, Ld9/l0;->e:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Ld9/l0;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Ld9/l0;->e:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_0
    iget-object p0, p2, Lu9/c;->d:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lwh/b;->setTitleText(Ljava/lang/String;)V

    iget-object p0, p2, Lu9/c;->e:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lwh/b;->setSubText(Ljava/lang/String;)V

    iget-object p0, p2, Lu9/c;->j:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lwh/b;->setHighlightKeyword(Ljava/lang/String;)V

    :goto_1
    return-void
.end method
