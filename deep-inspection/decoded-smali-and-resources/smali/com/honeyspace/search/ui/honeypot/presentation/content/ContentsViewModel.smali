.class public final Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lo9/p;

.field public final h:Ls9/i0;

.field public final i:Lo9/q;

.field public final j:Lo9/f;

.field public final k:Lf9/f0;

.field public final l:Lf9/l0;

.field public m:Ljava/util/ArrayList;

.field public n:Ljava/util/List;

.field public o:Ljava/lang/String;

.field public p:Ls9/n0;

.field public q:Ljava/util/List;

.field public r:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lo9/p;Ls9/i0;Lo9/q;Lo9/f;Lf9/f0;Lf9/l0;)V
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "resultDataManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cardFactory"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "resultRankManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commandViewProvider"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "invalidateManager"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "netflixManager"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->e:Lo9/p;

    iput-object p3, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->h:Ls9/i0;

    iput-object p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->i:Lo9/q;

    iput-object p5, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->j:Lo9/f;

    iput-object p6, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->k:Lf9/f0;

    iput-object p7, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->l:Lf9/l0;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->m:Ljava/util/ArrayList;

    sget-object p2, Lnm/o;->e:Lnm/o;

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->n:Ljava/util/List;

    const-string p4, ""

    iput-object p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->o:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->q:Ljava/util/List;

    const/4 p2, 0x2

    iput p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->r:I

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Ls9/r0;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p1, p2}, Ls9/r0;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance p2, Ls9/t0;

    invoke-direct {p2, p0, p1}, Ls9/t0;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Landroid/content/Context;)V

    iput-object p2, p3, Ls9/i0;->n:Ls9/t0;

    iput-object p5, p3, Ls9/i0;->o:Lo9/f;

    return-void
.end method

.method public static final a(Landroid/content/Context;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Ls9/u0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Ls9/u0;

    iget v1, v0, Ls9/u0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ls9/u0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Ls9/u0;

    invoke-direct {v0, p1, p3}, Ls9/u0;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Ls9/u0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ls9/u0;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p2, v0, Ls9/u0;->h:Ljava/util/List;

    iget-object p1, v0, Ls9/u0;->e:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string v5, ",\n"

    const/4 v6, 0x0

    const/4 v7, 0x0

    sget-object v8, Lj8/j0;->G:Lj8/j0;

    const/16 v9, 0x1e

    move-object v4, p2

    invoke-static/range {v4 .. v9}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object p3

    const-string v2, "updateCardList: "

    invoke-virtual {v2, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p3, Ls9/b1;

    iget-object v2, p1, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->q:Ljava/util/List;

    invoke-direct {p3, v2, p2}, Ls9/b1;-><init>(Ljava/util/List;Ljava/util/List;)V

    new-instance v2, Ls9/y0;

    invoke-direct {v2, p1, p0}, Ls9/y0;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Landroid/content/Context;)V

    iput-object p1, v0, Ls9/u0;->e:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iput-object p2, v0, Ls9/u0;->h:Ljava/util/List;

    iput v3, v0, Ls9/u0;->k:I

    invoke-virtual {p3, v2, v0}, Ls9/b1;->a(Ls9/y0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    iget-object p0, p1, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->m:Ljava/util/ArrayList;

    new-instance p3, Le0/g;

    const/16 v0, 0x8

    invoke-direct {p3, v0, p1}, Le0/g;-><init>(ILjava/lang/Object;)V

    invoke-static {p0, p3}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p0

    iput-object p0, p1, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->m:Ljava/util/ArrayList;

    iput-object p2, p1, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->q:Ljava/util/List;

    sget-object v1, Lmm/n;->a:Lmm/n;

    :goto_2
    return-object v1
.end method


# virtual methods
.method public final b(I)V
    .locals 1

    const-string v0, "deviceMode"

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    iput p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->r:I

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->h:Ls9/i0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Ls9/i0;->h:Ls9/g;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput p1, p0, Ls9/g;->g:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object p0, p0, Ls9/g;->c:Lf9/f;

    iput-boolean p1, p0, Lf9/f;->l:Z

    invoke-virtual {p0}, Lf9/f;->a()V

    return-void
.end method

.method public final c(Ls9/z0;)V
    .locals 1

    const-string v0, "controller"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->h:Ls9/i0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    iput-object p1, p0, Ls9/e;->t:Ls9/z0;

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "ContentsViewModel"

    return-object p0
.end method
