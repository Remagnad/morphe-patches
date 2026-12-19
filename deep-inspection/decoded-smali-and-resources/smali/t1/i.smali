.class public final Lt1/i;
.super Lt1/c;
.source "SourceFile"


# instance fields
.field public final q:Lfe/g;

.field public final r:I

.field public final s:Lan/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/picker/features/composable/ComposableStrategy;)V
    .locals 0

    invoke-direct {p0, p1}, Lt1/c;-><init>(Landroid/content/Context;)V

    new-instance p1, Lfe/g;

    invoke-direct {p1, p2}, Lfe/g;-><init>(Landroidx/picker/features/composable/ComposableStrategy;)V

    iput-object p1, p0, Lt1/i;->q:Lfe/g;

    iget-object p1, p1, Lfe/g;->j:Ljava/lang/Object;

    move-object p2, p1

    check-cast p2, Lan/c;

    iput-object p2, p0, Lt1/i;->s:Lan/c;

    check-cast p1, Lan/c;

    iget p1, p1, Lan/a;->h:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lt1/i;->r:I

    return-void
.end method


# virtual methods
.method public final getItemViewType(I)I
    .locals 10

    iget-object v0, p0, Lt1/c;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lp2/h;

    iget-object v0, p0, Lt1/i;->q:Lfe/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "viewData"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v1, Landroidx/picker/features/composable/ComposableStrategy;

    invoke-interface {v1, p1}, Landroidx/picker/features/composable/ComposableStrategy;->selectComposableType(Lp2/h;)Le2/g;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v0, v0, Lfe/g;->i:Ljava/lang/Object;

    check-cast v0, Le2/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v0, Le2/c;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto/16 :goto_2

    :cond_0
    const/4 v3, 0x4

    new-array v3, v3, [Lmm/f;

    invoke-interface {v1}, Le2/g;->a()Le2/e;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Lmm/f;

    invoke-direct {v7, v4, v6}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v7, v3, v5

    invoke-interface {v1}, Le2/g;->c()Le2/e;

    move-result-object v4

    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-instance v8, Lmm/f;

    invoke-direct {v8, v4, v7}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v8, v3, v6

    invoke-interface {v1}, Le2/g;->d()Le2/e;

    move-result-object v4

    const/4 v7, 0x2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v9, Lmm/f;

    invoke-direct {v9, v4, v8}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v9, v3, v7

    invoke-interface {v1}, Le2/g;->b()Le2/e;

    move-result-object v4

    const/4 v7, 0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v9, Lmm/f;

    invoke-direct {v9, v4, v8}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v9, v3, v7

    invoke-static {v3}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v5

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lmm/f;

    iget-object v8, v7, Lmm/f;->e:Ljava/lang/Object;

    check-cast v8, Le2/e;

    iget-object v7, v7, Lmm/f;->h:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    if-eqz v8, :cond_1

    iget-object v9, v0, Le2/c;->b:[Ljava/util/List;

    aget-object v9, v9, v7

    invoke-interface {v9, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v8

    add-int/2addr v8, v6

    if-nez v8, :cond_2

    move v7, v5

    goto :goto_1

    :cond_2
    iget-object v9, v0, Le2/c;->e:[Lan/c;

    aget-object v7, v9, v7

    iget v7, v7, Lan/a;->e:I

    shl-int v7, v8, v7

    :goto_1
    or-int/2addr v4, v7

    goto :goto_0

    :cond_3
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v4

    :goto_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_3

    :cond_4
    const/4 v0, 0x0

    :goto_3
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_5
    instance-of p1, p1, Lp2/f;

    if-eqz p1, :cond_6

    iget p0, p0, Lt1/i;->r:I

    return p0

    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Not Implemented"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 5

    iget-object v0, p0, Lt1/i;->s:Lan/c;

    invoke-virtual {v0, p2}, Lan/c;->v(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lt1/i;->q:Lfe/g;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "parent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d0119

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p2}, Lfe/g;->a(I)Le2/g;

    move-result-object v0

    invoke-interface {v0}, Le2/g;->a()Le2/e;

    move-result-object v1

    if-eqz v1, :cond_0

    sget-object v0, Le2/d;->i:Le2/d;

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Le2/g;->c()Le2/e;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v0, Le2/d;->h:Le2/d;

    goto :goto_0

    :cond_1
    sget-object v0, Le2/d;->j:Le2/d;

    :goto_0
    const-string v1, "itemView"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-instance v3, Landroidx/compose/ui/platform/e;

    const/4 v4, 0x7

    invoke-direct {v3, v4, v1}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    iget v0, v0, Le2/d;->e:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroidx/compose/ui/platform/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroidx/compose/ui/platform/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    const v4, 0x7f07056e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/compose/ui/platform/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v3, v1}, Landroidx/compose/ui/platform/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p1, v0, v2, v4, v1}, Landroid/view/View;->setPaddingRelative(IIII)V

    invoke-virtual {p0, p2}, Lfe/g;->a(I)Le2/g;

    move-result-object p0

    new-instance p2, Lv1/b;

    invoke-direct {p2, p1, p0}, Lv1/b;-><init>(Landroid/view/View;Le2/g;)V

    goto :goto_1

    :cond_2
    iget p0, p0, Lt1/i;->r:I

    if-ne p2, p0, :cond_3

    new-instance p2, Lv1/k;

    const p0, 0x7f0d0128

    invoke-static {p1, p0}, Lt1/c;->c(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p0

    invoke-direct {p2, p0}, Lv1/k;-><init>(Landroid/view/View;)V

    :goto_1
    return-object p2

    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Not Implemented"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
