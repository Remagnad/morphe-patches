.class public final Lg9/d3;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Lf9/u1;

.field public final l:Lf9/t0;

.field public final m:Lf9/f0;

.field public n:I

.field public final o:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lf9/u1;Lf9/t0;Lf9/f0;)V
    .locals 2

    const-string v0, "settingSuggestionManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "invalidateManager"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "SUGGESTED_TAG"

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lg9/d3;->k:Lf9/u1;

    iput-object p2, p0, Lg9/d3;->l:Lf9/t0;

    iput-object p3, p0, Lg9/d3;->m:Lf9/f0;

    const-string p1, "SearchEngineSettingsTag"

    iput-object p1, p0, Lg9/d3;->o:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final d(Lg9/v;)Ljava/lang/Object;
    .locals 13

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lg9/b3;

    const/4 v6, 0x0

    invoke-direct {v3, p0, v6}, Lg9/b3;-><init>(Lg9/d3;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v7, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lg9/c3;

    invoke-direct {v10, p0, v6}, Lg9/c3;-><init>(Lg9/d3;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    iget-object p1, p0, Lg9/d3;->l:Lf9/t0;

    invoke-virtual {p1}, Lf9/t0;->e()Z

    move-result p1

    const-string p2, "SUGGESTED_TAG"

    if-nez p1, :cond_0

    new-instance p1, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, p2, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_0
    new-instance p1, Lc9/w0;

    iget-object v0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, p2, v0}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p1, Lc9/w0;->e:Ljava/util/ArrayList;

    iget-object p0, p0, Lg9/d3;->k:Lf9/u1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    invoke-virtual {p0}, Lf9/u1;->a()Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lk9/b;

    iget-object v4, v4, Lk9/b;->a:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    new-array v1, v0, [Lum/c;

    sget-object v3, Lj8/j0;->r:Lj8/j0;

    const/4 v4, 0x0

    aput-object v3, v1, v4

    sget-object v3, Lj8/j0;->s:Lj8/j0;

    const/4 v5, 0x1

    aput-object v3, v1, v5

    invoke-static {v1}, Lgi/k;->p([Lum/c;)Lcom/honeyspace/ui/common/widget/c;

    move-result-object v1

    invoke-static {v2, v1}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lk9/b;

    new-instance v6, Lc9/a0;

    iget-object v7, v3, Lk9/b;->b:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-direct {v6, v7}, Lc9/a0;-><init>(I)V

    iget-object v7, v3, Lk9/b;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lc9/i0;->i(Ljava/lang/String;)V

    iget v7, v6, Lc9/a0;->m:I

    if-eq v7, v0, :cond_4

    if-ne v7, v5, :cond_3

    goto :goto_2

    :cond_3
    move v7, v4

    goto :goto_3

    :cond_4
    :goto_2
    move v7, v5

    :goto_3
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    iget-object v9, p0, Lf9/u1;->h:Landroid/content/ComponentName;

    invoke-virtual {v8, v9}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const v9, 0x10008000

    invoke-virtual {v8, v9}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object v9, p0, Lf9/u1;->i:Ljava/lang/String;

    iget-object v3, v3, Lk9/b;->a:Ljava/lang/String;

    invoke-virtual {v8, v9, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz v7, :cond_5

    iget-object v3, p0, Lf9/u1;->j:Ljava/lang/String;

    iget-object v7, p0, Lf9/u1;->k:Ljava/lang/String;

    invoke-virtual {v8, v3, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_5
    iput-object v8, v6, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    sget-object v2, Lnm/o;->e:Lnm/o;

    :cond_6
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :goto_4
    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
