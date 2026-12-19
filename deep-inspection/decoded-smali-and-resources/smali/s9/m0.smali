.class public final Ls9/m0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public e:Lt9/b;

.field public final synthetic h:Ls9/p0;


# direct methods
.method public constructor <init>(Ls9/p0;)V
    .locals 0

    iput-object p1, p0, Ls9/m0;->h:Ls9/p0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    iget-object v0, p0, Ls9/m0;->h:Ls9/p0;

    iget-object v1, v0, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget v3, v0, Ls9/p0;->b:I

    invoke-virtual {v1, v3}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v1

    xor-int/2addr v1, v2

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iget-boolean v3, v0, Ls9/p0;->f:Z

    or-int/2addr v1, v3

    iget-object v3, v0, Ls9/p0;->c:Landroid/os/Handler;

    invoke-virtual {v3, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v4, p0, Ls9/m0;->e:Lt9/b;

    const/4 v5, 0x0

    const-string v6, "adapter"

    if-eqz v4, :cond_c

    iget-object v13, v0, Ls9/p0;->e:Ljava/util/List;

    iget-object v14, v0, Ls9/p0;->k:Lkotlinx/coroutines/CoroutineScope;

    const-string v7, "list"

    invoke-static {v13, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "cardListScope"

    invoke-static {v14, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    sget-object v11, Lj8/j0;->K:Lj8/j0;

    const/16 v12, 0x1f

    move-object v7, v13

    invoke-static/range {v7 .. v12}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "setCards: "

    invoke-virtual {v8, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v4, Lt9/b;->e:Ljava/lang/String;

    invoke-static {v8, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object v14, v4, Lt9/b;->h:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v13}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    iget-object v8, v4, Lt9/b;->i:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    const/4 v10, 0x0

    if-lez v9, :cond_1

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    if-lez v9, :cond_1

    invoke-interface {v7, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lt9/a;

    iget-object v9, v9, Lt9/a;->a:Ljava/lang/String;

    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lt9/a;

    iget-object v11, v11, Lt9/a;->a:Ljava/lang/String;

    invoke-static {v9, v11}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    new-instance v9, Lt1/e;

    invoke-direct {v9, v8, v7, v2}, Lt1/e;-><init>(Ljava/util/List;Ljava/util/List;I)V

    invoke-static {v9}, Lk9/a;->g(Lzn/a;)Landroidx/recyclerview/widget/t;

    move-result-object v9

    invoke-interface {v8}, Ljava/util/List;->clear()V

    invoke-interface {v8, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    new-instance v7, Landroidx/recyclerview/widget/y0;

    invoke-direct {v7, v4}, Landroidx/recyclerview/widget/y0;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v9, v7}, Landroidx/recyclerview/widget/t;->a(Landroidx/recyclerview/widget/x0;)V

    goto :goto_1

    :cond_1
    invoke-interface {v8}, Ljava/util/List;->clear()V

    invoke-interface {v8, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v4}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    :goto_1
    iget-object p0, p0, Ls9/m0;->e:Lt9/b;

    if-eqz p0, :cond_b

    iget-object p0, p0, Lt9/b;->i:Ljava/util/List;

    instance-of v4, p0, Ljava/util/Collection;

    if-eqz v4, :cond_2

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lt9/a;

    iget-object v4, v4, Lt9/a;->a:Ljava/lang/String;

    const-string v5, "DUMMY"

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v2

    if-eqz v4, :cond_3

    move v2, v10

    :cond_4
    :goto_2
    const/16 p0, 0x8

    if-eqz v2, :cond_7

    iget-object v2, v0, Ls9/p0;->h:Landroid/view/View;

    if-nez v2, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v2, v10}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    iget-object v2, v0, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    if-nez v2, :cond_6

    goto :goto_5

    :cond_6
    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_5

    :cond_7
    iget-object v2, v0, Ls9/p0;->h:Landroid/view/View;

    if-nez v2, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {v2, p0}, Landroid/view/View;->setVisibility(I)V

    :goto_4
    iget-object p0, v0, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    if-nez p0, :cond_9

    goto :goto_5

    :cond_9
    invoke-virtual {p0, v10}, Landroid/view/View;->setVisibility(I)V

    :goto_5
    if-eqz v1, :cond_a

    new-instance p0, Landroidx/activity/b;

    const/16 v1, 0x15

    invoke-direct {p0, v1, v0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v3, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iput-boolean v10, v0, Ls9/p0;->f:Z

    :cond_a
    return-void

    :cond_b
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_c
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method
