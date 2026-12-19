.class public final Lv1/b;
.super Lv1/m;
.source "SourceFile"

# interfaces
.implements Lv1/l;


# static fields
.field public static final synthetic k:I


# instance fields
.field public final i:Le2/g;

.field public final j:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/view/View;Le2/g;)V
    .locals 7

    invoke-direct {p0, p1}, Lv1/m;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lv1/b;->i:Le2/g;

    const v0, 0x7f0a02c9

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v0, Landroid/view/ViewStub;

    const v1, 0x7f0a0290

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Landroid/view/ViewStub;

    const v2, 0x7f0a0605

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v2, Landroid/view/ViewStub;

    const v3, 0x7f0a0665

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast p1, Landroid/view/ViewStub;

    const/4 v3, 0x4

    new-array v3, v3, [Lmm/f;

    invoke-interface {p2}, Le2/g;->a()Le2/e;

    move-result-object v4

    new-instance v5, Lmm/f;

    invoke-direct {v5, v4, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x0

    aput-object v5, v3, v0

    invoke-interface {p2}, Le2/g;->b()Le2/e;

    move-result-object v4

    new-instance v5, Lmm/f;

    invoke-direct {v5, v4, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x1

    aput-object v5, v3, p1

    invoke-interface {p2}, Le2/g;->d()Le2/e;

    move-result-object v4

    new-instance v5, Lmm/f;

    invoke-direct {v5, v4, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x2

    aput-object v5, v3, v2

    invoke-interface {p2}, Le2/g;->c()Le2/e;

    move-result-object p2

    new-instance v2, Lmm/f;

    invoke-direct {v2, p2, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p2, 0x3

    aput-object v2, v3, p2

    invoke-static {v3}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmm/f;

    iget-object v3, v2, Lmm/f;->e:Ljava/lang/Object;

    check-cast v3, Le2/e;

    iget-object v2, v2, Lmm/f;->h:Ljava/lang/Object;

    check-cast v2, Landroid/view/ViewStub;

    if-nez v3, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    invoke-interface {v3}, Le2/e;->b()Ljava/lang/Class;

    move-result-object v4

    new-array v5, p1, [Ljava/lang/Class;

    const-class v6, Landroid/view/View;

    aput-object v6, v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    new-array v5, p1, [Ljava/lang/Object;

    invoke-interface {v3}, Le2/e;->a()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/ViewStub;->setLayoutResource(I)V

    invoke-virtual {v2}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v2

    aput-object v2, v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/picker/features/composable/ComposableViewHolder;

    :goto_1
    if-eqz v2, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    iput-object v1, p0, Lv1/b;->j:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final i()Lkotlinx/coroutines/DisposableHandle;
    .locals 4

    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    iget-object v0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    new-instance v1, Landroidx/activity/b;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance p0, Lv1/a;

    invoke-direct {p0}, Lv1/a;-><init>()V

    return-object p0
.end method

.method public final q(Lt1/c;)V
    .locals 1

    const-string v0, "adapter"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lv1/b;->j:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/picker/features/composable/ComposableViewHolder;

    invoke-virtual {v0, p1}, Landroidx/picker/features/composable/ComposableViewHolder;->bindAdapter(Lt1/c;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final r(Lp2/h;)V
    .locals 4

    const-string v0, "data"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lv1/m;->r(Lp2/h;)V

    iget-object v0, p0, Lv1/b;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/picker/features/composable/ComposableViewHolder;

    invoke-virtual {v1, p1}, Landroidx/picker/features/composable/ComposableViewHolder;->bindData(Lp2/h;)V

    iget-object v2, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v3, "itemView"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroidx/picker/features/composable/ComposableViewHolder;->onBind(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final s()V
    .locals 4

    invoke-super {p0}, Lv1/m;->s()V

    iget-object v0, p0, Lv1/b;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/picker/features/composable/ComposableViewHolder;

    iget-object v2, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v3, "itemView"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroidx/picker/features/composable/ComposableViewHolder;->onViewRecycled(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    return-void
.end method
