.class public final Lr9/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Laa/g;

.field public final h:Ls9/p0;

.field public final i:Ly9/a;

.field public final j:Ly9/b;

.field public k:Landroid/graphics/Insets;

.field public l:Lp9/d;

.field public m:Ld9/z0;

.field public n:I

.field public o:I

.field public final p:F

.field public final q:F

.field public final r:F

.field public final s:F


# direct methods
.method public constructor <init>(Laa/g;Ls9/p0;Ly9/a;Ly9/b;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "inputUI"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentsUI"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gestureController"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sipController"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr9/q;->e:Laa/g;

    iput-object p2, p0, Lr9/q;->h:Ls9/p0;

    iput-object p3, p0, Lr9/q;->i:Ly9/a;

    iput-object p4, p0, Lr9/q;->j:Ly9/b;

    sget-object p1, Landroid/graphics/Insets;->NONE:Landroid/graphics/Insets;

    iput-object p1, p0, Lr9/q;->k:Landroid/graphics/Insets;

    const/4 p1, -0x1

    iput p1, p0, Lr9/q;->n:I

    const/4 p1, 0x1

    iput p1, p0, Lr9/q;->o:I

    const p1, 0x3f70a3d7    # 0.94f

    iput p1, p0, Lr9/q;->p:F

    const p1, 0x3e99999a    # 0.3f

    iput p1, p0, Lr9/q;->q:F

    const p1, 0x3fb70a3d    # 1.43f

    iput p1, p0, Lr9/q;->r:F

    const/high16 p1, 0x40400000    # 3.0f

    iput p1, p0, Lr9/q;->s:F

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;)Landroid/view/View;
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uiLifecycleOwner"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inputViewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentsViewModel"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lr9/q;->f(Landroid/content/Context;)V

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d015c

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Ld9/z0;

    iput-object p1, p0, Lr9/q;->m:Ld9/z0;

    iget-object v0, p1, Ld9/z0;->i:Landroid/widget/FrameLayout;

    const-string v3, "searchScreen.inputArea"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lr9/q;->e:Laa/g;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, p0, Lr9/q;->j:Ly9/b;

    const-string v5, "sipController"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v4, v3, Laa/g;->m:Ly9/b;

    iput-object p3, v3, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v5

    new-instance v6, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v7, 0x7f0d008b

    invoke-static {v5, v7, v6, v2}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v5

    check-cast v5, Ld9/i0;

    invoke-virtual {v5}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v5, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {v5, p3}, Ld9/i0;->c(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;)V

    new-instance v0, Le2/a;

    const/16 v6, 0xc

    invoke-direct {v0, v6, v3}, Le2/a;-><init>(ILjava/lang/Object;)V

    iget-object v6, v5, Ld9/i0;->j:Landroid/widget/ImageView;

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lv1/d;

    const/16 v6, 0xb

    invoke-direct {v0, v6, v4, v3}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object v6, v5, Ld9/i0;->k:Landroid/widget/ImageView;

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Laa/b;

    invoke-direct {v0, p3, v4}, Laa/b;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;Ly9/b;)V

    iget-object v6, v5, Ld9/i0;->h:Landroid/widget/EditText;

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    iget-object v0, p3, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->s:Lg9/a;

    iget-boolean v0, v0, Lg9/a;->a:Z

    if-eqz v0, :cond_0

    new-instance v0, Laa/c;

    invoke-direct {v0}, Laa/c;-><init>()V

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    :cond_0
    iget-object v0, v3, Laa/g;->r:[Landroid/text/InputFilter;

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    new-instance v0, Landroidx/picker/widget/o;

    const/4 v7, 0x2

    invoke-direct {v0, p3, v4, v7, v3}, Landroidx/picker/widget/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v7, v5, Ld9/i0;->e:Landroid/widget/ImageView;

    invoke-virtual {v7, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, v3, Laa/g;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "bind: input="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "InputUI"

    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "viewProvider"

    iget-object v6, v3, Laa/g;->q:Laa/e;

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v4, Ly9/b;->e:Laa/e;

    iput-object v5, v3, Laa/g;->n:Ld9/i0;

    iget-object v0, p1, Ld9/z0;->e:Landroid/widget/RelativeLayout;

    const-string v3, "searchScreen.contentArea"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lr9/q;->h:Ls9/p0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p4, v3, Ls9/p0;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    new-instance v5, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v6, 0x7f0d003f

    invoke-static {v4, v6, v5, v2}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v4

    check-cast v4, Ld9/w;

    invoke-virtual {v4}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v4, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v5, v4, Ld9/w;->e:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    iput-object v5, v3, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    if-eqz v5, :cond_1

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    :cond_1
    const-string v6, "this"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Ls9/p0;->b(Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;)V

    new-instance v6, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v5}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-direct {v6}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>()V

    invoke-virtual {v5, v6}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    new-instance v6, Lt9/b;

    invoke-direct {v6}, Lt9/b;-><init>()V

    invoke-virtual {v5, v6}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    new-instance v6, Lc2/d;

    invoke-direct {v6, v3}, Lc2/d;-><init>(Ls9/p0;)V

    invoke-virtual {v5, v6}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    invoke-virtual {v5, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/t1;)V

    sget-object v6, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v5}, Ly0/n0;->b(Landroid/view/View;)Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_2

    iget-object v6, v3, Ls9/p0;->k:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v6, v1, v7, v1}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_0

    :cond_2
    new-instance v6, Ls9/g0;

    invoke-direct {v6, v5, v3, v7}, Ls9/g0;-><init>(Landroid/view/View;Ljava/lang/Object;I)V

    invoke-virtual {v5, v6}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :goto_0
    new-instance v6, Ls9/n0;

    invoke-direct {v6, v4, v3, v5}, Ls9/n0;-><init>(Ld9/w;Ls9/p0;Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;)V

    iput-object v6, p4, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->p:Ls9/n0;

    const p4, 0x7f0a0379

    invoke-virtual {v0, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    iput-object p4, v3, Ls9/p0;->h:Landroid/view/View;

    iget-object p4, p1, Ld9/z0;->h:Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

    iget-object v0, p0, Lr9/q;->i:Ly9/a;

    invoke-virtual {p4, v0}, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->setGestureController(Ly9/a;)V

    new-instance p4, Lr9/o;

    invoke-direct {p4, v2, p0, p1}, Lr9/o;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object v2, p1, Ld9/z0;->j:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, p4}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    iget-object p3, p3, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->u:Laa/i;

    iput-object p3, v0, Ly9/a;->q:Laa/i;

    const-string p3, "scrollPositionSource"

    iget-object p4, v3, Ls9/p0;->n:Ls9/o0;

    invoke-static {p4, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p4, v0, Ly9/a;->o:Ls9/o0;

    iget-object p3, p0, Lr9/q;->l:Lp9/d;

    if-eqz p3, :cond_3

    invoke-virtual {p1, p3}, Ld9/z0;->d(Lp9/d;)V

    invoke-virtual {p1, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lr9/q;->k:Landroid/graphics/Insets;

    invoke-virtual {p1, p0}, Ld9/z0;->c(Landroid/graphics/Insets;)V

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p0

    const-string p1, "root"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_3
    const-string p0, "layoutStyle"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final b(Z)V
    .locals 3

    iget-object v0, p0, Lr9/q;->h:Ls9/p0;

    iget-object v1, v0, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;->setAnimationEnabled(Z)V

    :cond_0
    iget-object p0, p0, Lr9/q;->e:Laa/g;

    iget-object p1, p0, Laa/g;->m:Ly9/b;

    if-eqz p1, :cond_1

    const-string v1, "viewProvider"

    iget-object v2, p0, Laa/g;->q:Laa/e;

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, p1, Ly9/b;->e:Laa/e;

    :cond_1
    iget-object p1, p0, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz p1, :cond_2

    iget-object v1, p1, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    instance-of v1, v1, Laa/m;

    if-nez v1, :cond_2

    new-instance v1, Laa/m;

    iget-object v2, p1, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->e:Lo9/k0;

    invoke-direct {v1, v2}, Laa/m;-><init>(Lo9/k0;)V

    iput-object v1, p1, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    iget-object v1, p1, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object p1, p1, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    invoke-virtual {p1, v1}, Laa/p;->b(Ljava/lang/String;)V

    :cond_2
    iget-object p0, p0, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz p0, :cond_5

    iget-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x1

    if-lez v1, :cond_3

    move v1, v2

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_4

    const-string v1, "startSearchWith: 0"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v1, ""

    invoke-interface {p1, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_4
    iput-boolean v2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->r:Z

    :cond_5
    iget-object p0, v0, Ls9/p0;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    if-eqz p0, :cond_6

    iget-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->j:Lo9/f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;

    iget-object p1, p1, Lo9/f;->e:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    sget-object v0, Landroidx/lifecycle/Lifecycle$Event;->ON_RESUME:Landroidx/lifecycle/Lifecycle$Event;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    const/4 p1, 0x0

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->l:Lf9/l0;

    iput-object p1, p0, Lf9/l0;->i:Lcom/netflix/partner/NetflixPartnerRecoResults;

    :cond_6
    return-void
.end method

.method public final c(Lr9/h;)V
    .locals 1

    const-string v0, "launcherProvider"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lr9/q;->e:Laa/g;

    iput-object p1, p0, Laa/g;->p:Lr9/h;

    return-void
.end method

.method public final d(Lr9/h;)V
    .locals 1

    const-string v0, "gestureListener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lr9/q;->i:Ly9/a;

    iput-object p1, p0, Ly9/a;->p:Lr9/h;

    return-void
.end method

.method public final e(Lp9/d;)V
    .locals 0

    iput-object p1, p0, Lr9/q;->l:Lp9/d;

    return-void
.end method

.method public final f(Landroid/content/Context;)V
    .locals 3

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/WindowManager;

    iget v0, p0, Lr9/q;->o:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {p1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    goto :goto_1

    :cond_1
    invoke-interface {p1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    or-int/2addr v0, v1

    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    :cond_2
    or-int/2addr v0, v2

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lr9/q;->k:Landroid/graphics/Insets;

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "SearchUI"

    return-object p0
.end method
