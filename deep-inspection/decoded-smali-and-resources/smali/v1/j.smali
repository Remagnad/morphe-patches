.class public Lv1/j;
.super Lv1/m;
.source "SourceFile"

# interfaces
.implements Lv1/l;


# instance fields
.field public final i:Lcom/facebook/shimmer/ShimmerFrameLayout;

.field public final j:Landroid/widget/ImageView;

.field public final k:Landroid/widget/ImageView;

.field public final l:Landroid/widget/TextView;

.field public final m:Lmm/j;

.field public n:Lv1/g;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lv1/m;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0500

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "view.findViewById(R.id.shimmerFrameLayout)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/facebook/shimmer/ShimmerFrameLayout;

    iput-object v0, p0, Lv1/j;->i:Lcom/facebook/shimmer/ShimmerFrameLayout;

    const v0, 0x7f0a028e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lv1/j;->j:Landroid/widget/ImageView;

    const v0, 0x7f0a056b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lv1/j;->k:Landroid/widget/ImageView;

    const v0, 0x7f0a0603

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v0, Landroid/widget/TextView;

    invoke-static {v0}, Lk9/c;->q0(Landroid/widget/TextView;)V

    iput-object v0, p0, Lv1/j;->l:Landroid/widget/TextView;

    new-instance v0, Lv1/i;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lv1/i;-><init>(Landroid/view/View;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lv1/j;->m:Lmm/j;

    return-void
.end method


# virtual methods
.method public final i()Lkotlinx/coroutines/DisposableHandle;
    .locals 3

    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0100a5

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iget-object v1, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->clearAnimation()V

    iget-object v1, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    new-instance v1, Lv1/h;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0, p0}, Lv1/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method

.method public r(Lp2/h;)V
    .locals 7

    const-string v0, "data"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    instance-of v1, p1, Lp2/c;

    iget-object v2, p0, Lv1/j;->l:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    move-object v3, p1

    check-cast v3, Lp2/c;

    invoke-virtual {v3}, Lp2/c;->f()Ln2/c;

    move-result-object v4

    iget-object v5, p0, Lv1/j;->j:Landroid/widget/ImageView;

    invoke-virtual {v5, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lp2/c;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    iget-object v4, v3, Lp2/c;->b:Ll2/b;

    iget-object v6, p0, Lv1/j;->i:Lcom/facebook/shimmer/ShimmerFrameLayout;

    invoke-static {v5, v4, v6}, Lk9/a;->e0(Landroid/widget/ImageView;Ll2/b;Lcom/facebook/shimmer/ShimmerFrameLayout;)Lv1/h;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    iget-object v4, p0, Lv1/j;->k:Landroid/widget/ImageView;

    invoke-virtual {v3}, Lp2/c;->k()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3}, Lp2/c;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    iget-object v3, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "accessibility"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Landroid/view/accessibility/AccessibilityManager;

    if-eqz v4, :cond_2

    check-cast v3, Landroid/view/accessibility/AccessibilityManager;

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    iget-object v3, p0, Lv1/m;->e:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_3
    if-eqz v1, :cond_4

    move-object v1, p1

    check-cast v1, Lp2/c;

    iget-object v1, v1, Lp2/c;->g:Landroidx/picker/features/observable/ObservableProperty;

    new-instance v2, Landroidx/compose/ui/platform/e;

    const/4 v3, 0x4

    invoke-direct {v2, v3, p0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroidx/picker/features/observable/ObservableProperty;->bind(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    new-instance v1, Lv1/g;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lv1/g;-><init>(Ljava/util/ArrayList;I)V

    iput-object v1, p0, Lv1/j;->n:Lv1/g;

    invoke-super {p0, p1}, Lv1/m;->r(Lp2/h;)V

    return-void
.end method

.method public s()V
    .locals 2

    invoke-super {p0}, Lv1/m;->s()V

    iget-object v0, p0, Lv1/j;->n:Lv1/g;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lv1/g;->dispose()V

    :cond_0
    iget-object v0, p0, Lv1/j;->j:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lv1/j;->k:Landroid/widget/ImageView;

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
