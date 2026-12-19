.class public final Ls9/y0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

.field public final synthetic b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Ls9/y0;->a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iput-object p2, p0, Ls9/y0;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 6

    const/4 v1, 0x0

    const/4 v3, 0x0

    sget-object v4, Lj8/j0;->H:Lj8/j0;

    const/16 v5, 0x1f

    const/4 v2, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "result onAdded: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ls9/y0;->a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    new-instance v2, Ls9/w0;

    iget-object p0, p0, Ls9/y0;->b:Landroid/content/Context;

    invoke-direct {v2, p0, v1, p1, v3}, Ls9/w0;-><init>(Landroid/content/Context;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/BuildersKt;->runBlocking(Lkotlin/coroutines/CoroutineContext;Lum/e;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-static {p0}, Lnm/m;->G0(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p0

    iget-object p1, v1, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->m:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public final b(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    sget-object v4, Lj8/j0;->I:Lj8/j0;

    const/16 v5, 0x1f

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "result onRemoved: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Ls9/y0;->a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->m:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lt9/a;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lc9/w0;

    invoke-virtual {v5}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Lt9/a;->s:Ljava/lang/String;

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v3, 0x0

    :goto_2
    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->m:Ljava/util/ArrayList;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    return-object v1
.end method

.method public final c(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12

    instance-of v0, p2, Ls9/x0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ls9/x0;

    iget v1, v0, Ls9/x0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ls9/x0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Ls9/x0;

    invoke-direct {v0, p0, p2}, Ls9/x0;-><init>(Ls9/y0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Ls9/x0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ls9/x0;->k:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Ls9/x0;->e:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p1, v0, Ls9/x0;->h:Ljava/util/List;

    iget-object p0, v0, Ls9/x0;->e:Ljava/lang/Object;

    check-cast p0, Ls9/y0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    sget-object v9, Lj8/j0;->J:Lj8/j0;

    const/16 v10, 0x1f

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object p2

    const-string v2, "result onUpdated: "

    invoke-virtual {v2, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object v2, p0, Ls9/y0;->a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    invoke-static {v2, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p0, v0, Ls9/x0;->e:Ljava/lang/Object;

    iput-object p1, v0, Ls9/x0;->h:Ljava/util/List;

    iput v4, v0, Ls9/x0;->k:I

    invoke-virtual {p0, p1}, Ls9/y0;->b(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p2

    if-ne p2, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p2, Ljava/util/List;

    iput-object p2, v0, Ls9/x0;->e:Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v0, Ls9/x0;->h:Ljava/util/List;

    iput v3, v0, Ls9/x0;->k:I

    invoke-virtual {p0, p1}, Ls9/y0;->a(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    if-ne p0, v1, :cond_5

    return-object v1

    :cond_5
    move-object v11, p2

    move-object p2, p0

    move-object p0, v11

    :goto_2
    check-cast p2, Ljava/util/List;

    const/16 p1, 0xa

    invoke-static {p0, p1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result p1

    invoke-static {p1}, Lzn/a;->Q(I)I

    move-result p1

    const/16 v0, 0x10

    if-ge p1, v0, :cond_6

    move p1, v0

    :cond_6
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, p1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    const-string v1, "_"

    if-eqz p1, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt9/a;

    iget-object v2, p1, Lt9/a;->s:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lt9/a;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    iget-object v3, p1, Lt9/a;->w:Ljava/lang/String;

    iget-boolean p1, p1, Lt9/a;->B:Z

    invoke-virtual {v2, v3, p1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_7
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt9/a;

    iget-object p2, p1, Lt9/a;->s:Ljava/lang/String;

    invoke-static {p2, v1}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p1, Lt9/a;->b:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Bundle;

    if-eqz p2, :cond_8

    iget-object v2, p1, Lt9/a;->w:Ljava/lang/String;

    invoke-virtual {p2, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lt9/a;->B:Z

    if-eqz p2, :cond_9

    iget p2, p1, Lt9/a;->z:I

    goto :goto_5

    :cond_9
    iget p2, p1, Lt9/a;->x:I

    :goto_5
    iput p2, p1, Lt9/a;->y:I

    goto :goto_4

    :cond_a
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
