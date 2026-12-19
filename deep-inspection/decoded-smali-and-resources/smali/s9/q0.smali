.class public final Ls9/q0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

.field public final synthetic j:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/q0;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iput-object p2, p0, Ls9/q0;->j:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Ls9/q0;

    iget-object v1, p0, Ls9/q0;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iget-object p0, p0, Ls9/q0;->j:Landroid/content/Context;

    invoke-direct {v0, v1, p0, p2}, Ls9/q0;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Ls9/q0;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/List;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ls9/q0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ls9/q0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ls9/q0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ls9/q0;->e:I

    const/4 v2, 0x1

    iget-object v3, p0, Ls9/q0;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object p0, p0, Ls9/q0;->h:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ls9/q0;->h:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "observed "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v3, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->n:Ljava/util/List;

    iget-object v1, v3, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->p:Ls9/n0;

    if-eqz v1, :cond_2

    iget-object v1, v1, Ls9/n0;->a:Ld9/w;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "binding.root.context"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Ls9/q0;->j:Landroid/content/Context;

    :goto_0
    iput-object p1, p0, Ls9/q0;->h:Ljava/lang/Object;

    iput v2, p0, Ls9/q0;->e:I

    invoke-static {v1, v3, p1, p0}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->a(Landroid/content/Context;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    move-object p0, p1

    :goto_1
    iget-object p1, v3, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->m:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v2

    if-eqz p1, :cond_5

    iget-object p1, v3, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->m:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lt9/a;

    iget-object v1, v1, Lt9/a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object v0, v3, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->h:Ls9/i0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, v0, Ls9/i0;->m:Ljava/util/List;

    :cond_5
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v2

    if-eqz p1, :cond_6

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lc9/w0;

    iget-object p0, p0, Lc9/w0;->b:Ljava/lang/String;

    goto :goto_3

    :cond_6
    const-string p0, ""

    :goto_3
    iget-object p1, v3, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->o:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v2

    iput-object p0, v3, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->o:Ljava/lang/String;

    iget-object p0, v3, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->p:Ls9/n0;

    if-eqz p0, :cond_7

    iget-object v0, v3, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->m:Ljava/util/ArrayList;

    invoke-static {v0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Ls9/n0;->a(Ljava/util/List;Z)V

    :cond_7
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
