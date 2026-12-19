.class public final Lmd/a0;
.super Lmd/l;
.source "SourceFile"


# instance fields
.field public final k:Ljava/lang/String;

.field public final l:Ljava/util/ArrayList;

.field public final m:Lmd/n;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lmd/v;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemMaker"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lmd/l;-><init>(Landroid/content/Context;Lmd/v;)V

    const-string v0, "SuggestedAppsProvider"

    iput-object v0, p0, Lmd/a0;->k:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmd/a0;->l:Ljava/util/ArrayList;

    new-instance v1, Lmd/n;

    invoke-direct {v1, p1, p2}, Lmd/n;-><init>(Landroid/content/Context;Lmd/v;)V

    iput-object v1, p0, Lmd/a0;->m:Lmd/n;

    new-instance p0, Lmd/k;

    new-instance v2, Lmd/x;

    invoke-direct {v2, v1}, Lmd/x;-><init>(Lmd/n;)V

    invoke-direct {p0, p1, p2, p3, v2}, Lmd/k;-><init>(Landroid/content/Context;Lmd/v;Lkotlinx/coroutines/CoroutineScope;Lmd/x;)V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p0, Lmd/e0;

    invoke-direct {p0, p1, p2}, Lmd/e0;-><init>(Landroid/content/Context;Lmd/v;)V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p0, Lmd/n;

    invoke-direct {p0, p1, p2}, Lmd/n;-><init>(Landroid/content/Context;Lmd/v;)V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p0, Lmd/r;

    invoke-direct {p0, p1, p2}, Lmd/r;-><init>(Landroid/content/Context;Lmd/v;)V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final b(I)V
    .locals 1

    iput p1, p0, Lmd/l;->i:I

    iget-object p0, p0, Lmd/a0;->l:Ljava/util/ArrayList;

    new-instance v0, Lmd/w;

    invoke-direct {v0, p1}, Lmd/w;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p1, Lmd/z;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lmd/z;

    iget v1, v0, Lmd/z;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lmd/z;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lmd/z;

    invoke-direct {v0, p0, p1}, Lmd/z;-><init>(Lmd/a0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lmd/z;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lmd/z;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lmd/z;->e:Ljava/util/Iterator;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lmd/a0;->l:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmd/l;

    iput-object p0, v0, Lmd/z;->e:Ljava/util/Iterator;

    iput v3, v0, Lmd/z;->j:I

    invoke-virtual {p1, v0}, Lmd/l;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final e(Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p3, Lmd/y;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lmd/y;

    iget v1, v0, Lmd/y;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lmd/y;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Lmd/y;

    invoke-direct {v0, p0, p3}, Lmd/y;-><init>(Lmd/a0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lmd/y;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lmd/y;->n:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lmd/y;->k:Ljava/util/Iterator;

    iget-object p1, v0, Lmd/y;->j:Ljava/util/Set;

    iget-object p2, v0, Lmd/y;->i:Ljava/util/Set;

    iget-object v2, v0, Lmd/y;->h:Ljava/util/Set;

    iget-object v4, v0, Lmd/y;->e:Lmd/a0;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p3, p1

    move-object p1, v4

    move-object v7, v0

    move-object v0, p2

    move-object p2, v2

    move-object v2, v1

    move-object v1, v7

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p3, Ljava/util/LinkedHashSet;

    invoke-direct {p3}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v2, p0, Lmd/a0;->l:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v7, p1

    move-object p1, p0

    move-object p0, v2

    move-object v2, v1

    move-object v1, v0

    move-object v0, p2

    move-object p2, v7

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmd/l;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Collecting Start : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, v1, Lmd/y;->e:Lmd/a0;

    iput-object p2, v1, Lmd/y;->h:Ljava/util/Set;

    iput-object v0, v1, Lmd/y;->i:Ljava/util/Set;

    iput-object p3, v1, Lmd/y;->j:Ljava/util/Set;

    iput-object p0, v1, Lmd/y;->k:Ljava/util/Iterator;

    iput v3, v1, Lmd/y;->n:I

    invoke-virtual {v4, p3, p2, v0, v1}, Lmd/l;->a(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v2, :cond_4

    return-object v2

    :cond_4
    :goto_1
    new-instance v4, Lld/e;

    invoke-direct {v4, v3}, Lld/e;-><init>(I)V

    invoke-interface {p3, v4}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-interface {p3}, Ljava/util/Set;->size()I

    move-result v4

    iget v5, p1, Lmd/l;->i:I

    if-lt v4, v5, :cond_3

    :cond_5
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object p1, p1, Lmd/a0;->m:Lmd/n;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p2}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    const-string p3, "synchronizedList(ArrayList(items))"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p1, Lmd/n;->l:Ljava/util/List;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lmd/a0;->k:Ljava/lang/String;

    return-object p0
.end method
