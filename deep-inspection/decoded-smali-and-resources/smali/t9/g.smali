.class public final Lt9/g;
.super Lt9/d;
.source "SourceFile"


# instance fields
.field public final h:Ld9/m;

.field public final i:Landroid/content/Context;

.field public final j:Lu9/d;

.field public final k:I


# direct methods
.method public constructor <init>(Ld9/m;)V
    .locals 2

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "binding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lt9/d;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lt9/g;->h:Ld9/m;

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "binding.root.context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lt9/g;->i:Landroid/content/Context;

    new-instance v1, Lu9/d;

    invoke-direct {v1, v0}, Lu9/d;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lt9/g;->j:Lu9/d;

    const/4 v0, 0x3

    iput v0, p0, Lt9/g;->k:I

    iget-object p0, p1, Ld9/m;->j:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/AnimatableRecyclerView;

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    return-void
.end method


# virtual methods
.method public final r(Lt9/a;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 11

    const-string v0, "card"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ly0/d;

    invoke-virtual {p1}, Lt9/a;->a()I

    move-result v1

    iget-object v2, p0, Lt9/g;->i:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "context.resources"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lt9/a;->e()I

    move-result v4

    invoke-direct {v0, v3, v1, v4}, Ly0/d;-><init>(Landroid/content/res/Resources;II)V

    iget-object v7, p0, Lt9/g;->h:Ld9/m;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v7, Ld9/m;->h:Ld9/i;

    invoke-virtual {v1, p1}, Ld9/i;->c(Lt9/a;)V

    iget-object v3, v7, Ld9/m;->i:Ld9/k;

    invoke-virtual {v3, p1}, Ld9/k;->c(Lt9/a;)V

    new-instance v4, Lcom/honeyspace/search/ui/honeypot/presentation/content/card/FlexCardViewHolder$MaxLineFlexboxLayoutManager;

    iget v5, p0, Lt9/g;->k:I

    invoke-direct {v4, v2, v5}, Lcom/honeyspace/search/ui/honeypot/presentation/content/card/FlexCardViewHolder$MaxLineFlexboxLayoutManager;-><init>(Landroid/content/Context;I)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/google/android/flexbox/FlexboxLayoutManager;->h1(I)V

    invoke-virtual {v4}, Lcom/google/android/flexbox/FlexboxLayoutManager;->i1()V

    invoke-virtual {v4}, Lcom/google/android/flexbox/FlexboxLayoutManager;->j1()V

    invoke-virtual {v4, v5}, Lcom/google/android/flexbox/FlexboxLayoutManager;->g1(I)V

    iget-object v6, v7, Ld9/m;->j:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/AnimatableRecyclerView;

    invoke-virtual {v6, v4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    invoke-virtual {v0}, Ly0/d;->b()Landroid/graphics/Rect;

    move-result-object v4

    if-eqz v4, :cond_0

    iget v8, v4, Landroid/graphics/Rect;->left:I

    iget v9, v4, Landroid/graphics/Rect;->top:I

    iget v10, v4, Landroid/graphics/Rect;->right:I

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v6, v8, v9, v10, v4}, Landroid/view/View;->setPadding(IIII)V

    sget-object v4, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-nez v4, :cond_1

    invoke-virtual {v6, v5, v5, v5, v5}, Landroid/view/View;->setPadding(IIII)V

    :cond_1
    invoke-virtual {v0}, Ly0/d;->a()Landroidx/recyclerview/widget/u1;

    move-result-object v0

    :goto_1
    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {v6, v5}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecorationAt(I)V

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v6, v0}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    :cond_3
    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v4, "itemView"

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Ly0/y0;->d(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/ViewKt;->findViewTreeLifecycleOwner(Landroid/view/View;)Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v0, v3, Ld9/k;->e:Landroid/widget/TextView;

    new-instance v4, Lf/o0;

    const/4 v10, 0x1

    move-object v5, v4

    move-object v6, v7

    move-object v7, p0

    move-object v8, p1

    move-object v9, p2

    invoke-direct/range {v5 .. v10}, Lf/o0;-><init>(Ljava/lang/Object;Lt9/d;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    :cond_4
    new-instance v4, Lt9/f;

    move-object v5, v4

    move-object v6, v0

    move-object v8, p0

    move-object v9, p1

    move-object v10, p2

    invoke-direct/range {v5 .. v10}, Lt9/f;-><init>(Landroid/view/View;Ld9/m;Lt9/g;Lt9/a;Lkotlinx/coroutines/CoroutineScope;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :goto_2
    invoke-virtual {p1}, Lt9/a;->g()Ljava/util/List;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type kotlin.collections.List<com.honeyspace.search.ui.honeypot.presentation.content.carditem.CardItem>"

    invoke-static {v0, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lt9/g;->j:Lu9/d;

    invoke-static {v4, v0, p2}, Lu9/d;->b(Lu9/d;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object p2, v3, Ld9/k;->h:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lt9/a;->d()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, v3, Ld9/k;->e:Landroid/widget/TextView;

    const p2, 0x7f060123

    invoke-virtual {v2, p2}, Landroid/content/Context;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, v3, Ld9/k;->e:Landroid/widget/TextView;

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "itemView.context"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lk9/c;->d0(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->semSetButtonShapeEnabled(Z)V

    invoke-virtual {v3}, Landroidx/databinding/ViewDataBinding;->executePendingBindings()V

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->executePendingBindings()V

    return-void
.end method
