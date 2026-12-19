.class public final Ls9/t0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

.field public final synthetic b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Ls9/t0;->a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iput-object p2, p0, Ls9/t0;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p2, Ls9/s0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ls9/s0;

    iget v1, v0, Ls9/s0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ls9/s0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Ls9/s0;

    invoke-direct {v0, p0, p2}, Ls9/s0;-><init>(Ls9/t0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Ls9/s0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ls9/s0;->k:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Ls9/s0;->h:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    iget-object p1, v0, Ls9/s0;->e:Ls9/t0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Ls9/s0;->h:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    iget-object p0, v0, Ls9/s0;->e:Ls9/t0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Ls9/t0;->a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iget-object p2, p2, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->e:Lo9/p;

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object p0, v0, Ls9/s0;->e:Ls9/t0;

    iput-object p1, v0, Ls9/s0;->h:Ljava/lang/Object;

    iput v5, v0, Ls9/s0;->k:I

    invoke-virtual {p2, v2}, Lo9/p;->c(Ljava/util/List;)V

    if-ne v3, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    iget-object p2, p0, Ls9/t0;->a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iget-object p2, p2, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->n:Ljava/util/List;

    invoke-static {p2}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p2

    new-instance v2, Lf3/a;

    invoke-direct {v2, p1, v5}, Lf3/a;-><init>(Ljava/lang/String;I)V

    new-instance p1, Lu4/o0;

    const/16 v5, 0x14

    invoke-direct {p1, v5, v2}, Lu4/o0;-><init>(ILum/c;)V

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-static {p2}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Ls9/t0;->a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iget-object v2, p2, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->p:Ls9/n0;

    if-eqz v2, :cond_5

    iget-object v2, v2, Ls9/n0;->a:Ld9/w;

    invoke-virtual {v2}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v5, "binding.root.context"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    iget-object v2, p0, Ls9/t0;->b:Landroid/content/Context;

    :goto_2
    iput-object p0, v0, Ls9/s0;->e:Ls9/t0;

    iput-object p1, v0, Ls9/s0;->h:Ljava/lang/Object;

    iput v4, v0, Ls9/s0;->k:I

    invoke-static {v2, p2, p1, v0}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->a(Landroid/content/Context;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_6

    return-object v1

    :cond_6
    move-object v6, p1

    move-object p1, p0

    move-object p0, v6

    :goto_3
    iget-object p1, p1, Ls9/t0;->a:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iput-object p0, p1, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->n:Ljava/util/List;

    iget-object p0, p1, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->p:Ls9/n0;

    if-eqz p0, :cond_7

    iget-object p1, p1, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->m:Ljava/util/ArrayList;

    invoke-static {p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Ls9/n0;->a(Ljava/util/List;Z)V

    :cond_7
    return-object v3
.end method
