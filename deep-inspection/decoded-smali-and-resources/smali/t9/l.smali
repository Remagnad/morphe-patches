.class public final Lt9/l;
.super Lt9/d;
.source "SourceFile"


# instance fields
.field public final h:Ld9/m;

.field public final i:Landroid/content/Context;

.field public final j:Lu9/d;


# direct methods
.method public constructor <init>(Ld9/m;)V
    .locals 2

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "binding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lt9/d;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lt9/l;->h:Ld9/m;

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "binding.root.context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lt9/l;->i:Landroid/content/Context;

    new-instance v1, Lu9/d;

    invoke-direct {v1, v0}, Lu9/d;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lt9/l;->j:Lu9/d;

    iget-object p0, p1, Ld9/m;->j:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/AnimatableRecyclerView;

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    return-void
.end method


# virtual methods
.method public final r(Lt9/a;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 15

    move-object v7, p0

    move-object/from16 v8, p1

    const-string v0, "card"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ly0/d;

    invoke-virtual/range {p1 .. p1}, Lt9/a;->a()I

    move-result v1

    iget-object v2, v7, Lt9/l;->i:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "context.resources"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lt9/a;->e()I

    move-result v5

    invoke-direct {v0, v3, v1, v5}, Ly0/d;-><init>(Landroid/content/res/Resources;II)V

    new-instance v9, Ls9/b;

    invoke-direct {v9}, Ls9/b;-><init>()V

    invoke-virtual {p0}, Lt9/d;->q()Z

    move-result v1

    invoke-virtual {v9, v1}, Ls9/b;->f(Z)V

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lt9/a;->e()I

    move-result v2

    invoke-virtual {v9, v2, v1}, Ls9/b;->g(ILandroid/content/res/Resources;)V

    iget-object v2, v7, Lt9/l;->h:Ld9/m;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v10, v2, Ld9/m;->h:Ld9/i;

    invoke-virtual {v10, v8}, Ld9/i;->c(Lt9/a;)V

    iget-object v11, v2, Ld9/m;->i:Ld9/k;

    invoke-virtual {v11, v8}, Ld9/k;->c(Lt9/a;)V

    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual/range {p1 .. p1}, Lt9/a;->e()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lt9/a;->a()I

    move-result v4

    const/4 v5, 0x2

    const/4 v12, 0x0

    if-ne v4, v5, :cond_0

    move v4, v12

    goto :goto_0

    :cond_0
    const/4 v4, 0x1

    :goto_0
    invoke-direct {v1, v3, v4, v12}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(IIZ)V

    iget v3, v8, Lt9/a;->f:I

    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, v8, Lt9/a;->d:Ljava/util/List;

    const/16 v6, 0xa

    invoke-static {v5, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lu9/c;

    iget v6, v6, Lu9/c;->a:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    new-instance v5, Lt9/j;

    invoke-direct {v5, v4, v3}, Lt9/j;-><init>(Ljava/util/ArrayList;I)V

    iput-object v5, v1, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget-object v3, v2, Ld9/m;->j:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/AnimatableRecyclerView;

    invoke-virtual {v3, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getRecycledViewPool()Landroidx/recyclerview/widget/e2;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/recyclerview/widget/e2;->a()V

    invoke-virtual {v0}, Ly0/d;->b()Landroid/graphics/Rect;

    move-result-object v1

    if-eqz v1, :cond_2

    iget v4, v1, Landroid/graphics/Rect;->left:I

    iget v5, v1, Landroid/graphics/Rect;->top:I

    iget v6, v1, Landroid/graphics/Rect;->right:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v3, v4, v5, v6, v1}, Landroid/view/View;->setPadding(IIII)V

    sget-object v1, Lmm/n;->a:Lmm/n;

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    if-nez v1, :cond_3

    invoke-virtual {v3, v12, v12, v12, v12}, Landroid/view/View;->setPadding(IIII)V

    :cond_3
    invoke-virtual {v0}, Ly0/d;->a()Landroidx/recyclerview/widget/u1;

    move-result-object v0

    :goto_3
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {v3, v12}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecorationAt(I)V

    goto :goto_3

    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {v3, v0}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    :cond_5
    iget-object v13, v7, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v0, "itemView"

    invoke-static {v13, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v13}, Ly0/y0;->d(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, v7, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Landroidx/lifecycle/ViewKt;->findViewTreeLifecycleOwner(Landroid/view/View;)Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v6, v10, Ld9/i;->e:Landroid/widget/RelativeLayout;

    new-instance v13, Lf/o0;

    const/4 v5, 0x2

    move-object v0, v13

    move-object/from16 v1, p1

    move-object v2, p0

    move-object/from16 v3, p2

    move-object v4, v9

    invoke-direct/range {v0 .. v5}, Lf/o0;-><init>(Ljava/lang/Object;Lt9/d;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v6, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    :cond_6
    new-instance v14, Lt9/k;

    move-object v0, v14

    move-object v1, v13

    move-object v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object v6, v9

    invoke-direct/range {v0 .. v6}, Lt9/k;-><init>(Landroid/view/View;Ld9/m;Lt9/l;Lt9/a;Lkotlinx/coroutines/CoroutineScope;Ls9/b;)V

    invoke-virtual {v13, v14}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :goto_4
    invoke-virtual/range {p1 .. p1}, Lt9/a;->c()Lum/c;

    move-result-object v0

    if-eqz v0, :cond_7

    new-instance v1, Lt9/h;

    invoke-direct {v1, v12, v0}, Lt9/h;-><init>(ILum/c;)V

    iget-object v0, v11, Ld9/k;->e:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7
    invoke-virtual/range {p1 .. p1}, Lt9/a;->f()Ljava/util/List;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.collections.List<com.honeyspace.search.ui.honeypot.presentation.content.carditem.CardItem>"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v7, Lt9/l;->j:Lu9/d;

    move-object/from16 v2, p2

    invoke-virtual {v1, v0, v2, v9, v12}, Lu9/d;->a(Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Ls9/b;Z)V

    iget-object v0, v11, Ld9/k;->j:Landroid/widget/LinearLayout;

    new-instance v1, Lt9/i;

    invoke-direct {v1, v12, v8, p0}, Lt9/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v0, v11, Ld9/k;->e:Landroid/widget/TextView;

    iget-object v1, v7, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "itemView.context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lk9/c;->d0(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->semSetButtonShapeEnabled(Z)V

    iget-object v0, v10, Ld9/i;->h:Landroid/widget/TextView;

    iget-object v1, v7, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lk9/c;->d0(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->semSetButtonShapeEnabled(Z)V

    iget-object v0, v10, Ld9/i;->h:Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p1}, Lt9/l;->s(Lt9/a;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, v11, Ld9/k;->h:Landroid/widget/ImageView;

    invoke-virtual/range {p1 .. p1}, Lt9/a;->d()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v11}, Landroidx/databinding/ViewDataBinding;->executePendingBindings()V

    invoke-virtual {v10}, Landroidx/databinding/ViewDataBinding;->executePendingBindings()V

    return-void
.end method

.method public final s(Lt9/a;)Ljava/lang/String;
    .locals 2

    iget-object v0, p1, Lt9/a;->a:Ljava/lang/String;

    const-string v1, "SUGGESTED_APPS"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "AppTask"

    iget-object v1, p1, Lt9/a;->a:Ljava/lang/String;

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lt9/a;->c:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lt9/l;->i:Landroid/content/Context;

    const v1, 0x7f13005f

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "{\n            context.ge\u2026pps_card_title)\n        }"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0, p1}, Lt9/l;->t(Lt9/a;)Ljava/lang/String;

    move-result-object p0

    const-string p1, " "

    invoke-static {v0, p1, p0}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final t(Lt9/a;)Ljava/lang/String;
    .locals 0

    iget-boolean p1, p1, Lt9/a;->B:Z

    iget-object p0, p0, Lt9/l;->i:Landroid/content/Context;

    if-eqz p1, :cond_0

    const p1, 0x7f130242

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "{\n            context.ge\u2026ion_show_fewer)\n        }"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const p1, 0x7f130243

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "{\n            context.ge\u2026itle_show_more)\n        }"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    return-object p0
.end method
