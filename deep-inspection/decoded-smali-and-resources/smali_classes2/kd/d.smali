.class public final Lkd/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lkotlinx/coroutines/CoroutineScope;

.field public final i:Lmd/v;

.field public final j:Ljava/lang/String;

.field public final k:Lld/b;

.field public final l:Lmm/j;

.field public final m:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public final n:Ljava/util/concurrent/CopyOnWriteArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lmd/v;Lcom/honeyspace/sdk/database/HoneyDataSource;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemMaker"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkd/d;->e:Landroid/content/Context;

    iput-object p2, p0, Lkd/d;->h:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lkd/d;->i:Lmd/v;

    const-string p3, "SuggestedItemsFacade"

    iput-object p3, p0, Lkd/d;->j:Ljava/lang/String;

    new-instance p3, Lld/b;

    invoke-direct {p3, p1, p4, p2}, Lld/b;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/HoneyDataSource;Lkotlinx/coroutines/CoroutineScope;)V

    iput-object p3, p0, Lkd/d;->k:Lld/b;

    new-instance p1, Lhc/c;

    const/16 p2, 0xc

    invoke-direct {p1, p2, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lkd/d;->l:Lmm/j;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lkd/d;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lkd/d;->n:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method


# virtual methods
.method public final a(ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p4, Lkd/a;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lkd/a;

    iget v1, v0, Lkd/a;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lkd/a;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Lkd/a;

    invoke-direct {v0, p0, p4}, Lkd/a;-><init>(Lkd/d;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lkd/a;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lkd/a;->n:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lkd/a;->e:Ljava/lang/Object;

    check-cast p0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-boolean p0, v0, Lkd/a;->j:Z

    iget p1, v0, Lkd/a;->k:I

    iget-boolean p2, v0, Lkd/a;->i:Z

    iget-object p3, v0, Lkd/a;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v2, v0, Lkd/a;->e:Ljava/lang/Object;

    check-cast v2, Lkd/d;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    move v9, p2

    move p2, p0

    move-object p0, v2

    move-object v2, p4

    move p4, p1

    move p1, v9

    goto :goto_2

    :cond_3
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p4, p0, Lkd/d;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p4}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    if-eqz p2, :cond_7

    iput-object p0, v0, Lkd/a;->e:Ljava/lang/Object;

    iput-object p4, v0, Lkd/a;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput-boolean p1, v0, Lkd/a;->i:Z

    iput p3, v0, Lkd/a;->k:I

    iput-boolean p2, v0, Lkd/a;->j:Z

    iput v5, v0, Lkd/a;->n:I

    iget-object v2, p0, Lkd/d;->k:Lld/b;

    invoke-virtual {v2, p1, v5}, Lld/b;->d(ZZ)V

    invoke-virtual {v2}, Lld/b;->a()Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v2

    invoke-static {v2}, Lnm/m;->Z0(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    iget-object v6, p0, Lkd/d;->n:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "filteredItem : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v7, La2/c;

    const/16 v8, 0x19

    invoke-direct {v7, v8, p0, v5}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lcom/honeyspace/ui/common/widget/d;

    const/16 v8, 0x11

    invoke-direct {v5, v8, v7}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-virtual {v6, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_1

    :cond_4
    iget-object v2, p0, Lkd/d;->i:Lmd/v;

    invoke-virtual {v2, v6, p3, v0}, Lmd/v;->c(Ljava/util/concurrent/CopyOnWriteArrayList;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    return-object v1

    :cond_5
    move-object v9, p4

    move p4, p3

    move-object p3, v9

    :goto_2
    check-cast v2, Ljava/util/Collection;

    invoke-virtual {p3, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p3, p0, Lkd/d;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p3}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "after getFilteredDPSItems: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " / max: "

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p3, p0, Lkd/d;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p3}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p3

    if-lt p3, p4, :cond_6

    return-object v3

    :cond_6
    move p3, p4

    :cond_7
    iget-object p4, p0, Lkd/d;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput-object p4, v0, Lkd/a;->e:Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v0, Lkd/a;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput v4, v0, Lkd/a;->n:I

    invoke-virtual {p0, p1, p2, p3, v0}, Lkd/d;->b(ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_8

    return-object v1

    :cond_8
    move-object v9, p4

    move-object p4, p0

    move-object p0, v9

    :goto_3
    check-cast p4, Ljava/util/Collection;

    invoke-virtual {p0, p4}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v3
.end method

.method public final b(ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p4, Lkd/b;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lkd/b;

    iget v1, v0, Lkd/b;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lkd/b;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Lkd/b;

    invoke-direct {v0, p0, p4}, Lkd/b;-><init>(Lkd/d;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lkd/b;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lkd/b;->l:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-boolean p2, v0, Lkd/b;->i:Z

    iget-boolean p1, v0, Lkd/b;->h:Z

    iget-object p0, v0, Lkd/b;->e:Lkd/d;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p4, p0, Lkd/d;->l:Lmm/j;

    invoke-virtual {p4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmd/a0;

    invoke-virtual {v2, p3}, Lmd/a0;->b(I)V

    iput-object p0, v0, Lkd/b;->e:Lkd/d;

    iput-boolean p1, v0, Lkd/b;->h:Z

    iput-boolean p2, v0, Lkd/b;->i:Z

    iput v4, v0, Lkd/b;->l:I

    invoke-virtual {p4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lmd/a0;

    invoke-virtual {p3, v0}, Lmd/a0;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p4

    if-ne p3, p4, :cond_4

    goto :goto_1

    :cond_4
    sget-object p3, Lmm/n;->a:Lmm/n;

    :goto_1
    if-ne p3, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    iget-object p3, p0, Lkd/d;->l:Lmm/j;

    invoke-virtual {p3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lmd/a0;

    iget-object p0, p0, Lkd/d;->k:Lld/b;

    invoke-virtual {p0, p1, p2}, Lld/b;->d(ZZ)V

    invoke-virtual {p0}, Lld/b;->a()Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object p1

    invoke-static {p1}, Lnm/m;->Z0(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ljava/util/HashSet;

    iget-object p0, p0, Lld/b;->n:Ll9/d;

    iget-object p0, p0, Ll9/d;->i:Ljava/lang/Object;

    check-cast p0, Ljava/util/HashSet;

    invoke-direct {p2, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {p2}, Lnm/m;->Z0(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p0

    const/4 p2, 0x0

    iput-object p2, v0, Lkd/b;->e:Lkd/d;

    iput v3, v0, Lkd/b;->l:I

    invoke-virtual {p3, p1, p0, v0}, Lmd/a0;->e(Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    return-object p4
.end method

.method public final c(ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p4, Lkd/c;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lkd/c;

    iget v1, v0, Lkd/c;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lkd/c;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lkd/c;

    invoke-direct {v0, p0, p4}, Lkd/c;-><init>(Lkd/d;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lkd/c;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lkd/c;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p3, v0, Lkd/c;->h:I

    iget-object p0, v0, Lkd/c;->e:Lkd/d;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p0, v0, Lkd/c;->e:Lkd/d;

    iput p3, v0, Lkd/c;->h:I

    iput v3, v0, Lkd/c;->k:I

    invoke-virtual {p0, p1, p2, p3, v0}, Lkd/d;->a(ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object p2, p0, Lkd/d;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_2
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lod/a;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, p3, :cond_4

    goto :goto_3

    :cond_4
    new-instance v1, Ljc/q1;

    invoke-direct {v1, v3, v0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    new-instance v2, Lcom/honeyspace/ui/common/widget/d;

    const/16 v4, 0x10

    invoke-direct {v2, v4, v1}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    :goto_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p4

    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p2

    const-string v0, "getFinalItems() : "

    const-string v1, " / "

    const-string v2, ", "

    invoke-static {v0, p4, v1, p2, v2}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lod/a;

    iget-object p4, p3, Lod/a;->a:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object p4

    invoke-virtual {p4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p4

    iget-object p3, p3, Lod/a;->a:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getFinalItems : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_6
    return-object p1
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lkd/d;->j:Ljava/lang/String;

    return-object p0
.end method
