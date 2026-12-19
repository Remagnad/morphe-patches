.class public final Ls9/p0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:Landroid/os/Handler;

.field public final d:Ls9/m0;

.field public e:Ljava/util/List;

.field public f:Z

.field public g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

.field public h:Landroid/view/View;

.field public final i:Z

.field public j:I

.field public k:Lkotlinx/coroutines/CoroutineScope;

.field public final l:Ljava/util/concurrent/CountDownLatch;

.field public m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

.field public final n:Ls9/o0;


# direct methods
.method public constructor <init>()V
    .locals 3
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ContentsUI"

    iput-object v0, p0, Ls9/p0;->a:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Ls9/p0;->b:I

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ls9/p0;->c:Landroid/os/Handler;

    new-instance v0, Ls9/m0;

    invoke-direct {v0, p0}, Ls9/m0;-><init>(Ls9/p0;)V

    iput-object v0, p0, Ls9/p0;->d:Ls9/m0;

    sget-object v0, Lnm/o;->e:Lnm/o;

    iput-object v0, p0, Ls9/p0;->e:Ljava/util/List;

    invoke-static {}, Lf9/o;->c()Z

    move-result v0

    iput-boolean v0, p0, Ls9/p0;->i:Z

    const/4 v0, 0x1

    iput v0, p0, Ls9/p0;->j:I

    const/4 v1, 0x0

    invoke-static {v1, v0, v1}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v1

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iput-object v1, p0, Ls9/p0;->k:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v1, p0, Ls9/p0;->l:Ljava/util/concurrent/CountDownLatch;

    new-instance v0, Ls9/o0;

    invoke-direct {v0, p0}, Ls9/o0;-><init>(Ls9/p0;)V

    iput-object v0, p0, Ls9/p0;->n:Ls9/o0;

    return-void
.end method

.method public static b(Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;)V
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    const-string v1, "recyclerView.context.resources.configuration"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f060514

    invoke-virtual {v3, v4, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f060515

    invoke-virtual {v3, v4, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->getVerticalScrollbarThumbDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :cond_2
    xor-int/2addr v0, v2

    invoke-virtual {p0, v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->seslSetGoToTopEnabled(ZZ)V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 2

    const-string v0, "deviceMode"

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    invoke-static {p1}, Li4/e;->C(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "setDeviceMode : "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ls9/p0;->a:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput p1, p0, Ls9/p0;->j:I

    iget-object v0, p0, Ls9/p0;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->b(I)V

    :cond_0
    iget-object p0, p0, Ls9/p0;->l:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
