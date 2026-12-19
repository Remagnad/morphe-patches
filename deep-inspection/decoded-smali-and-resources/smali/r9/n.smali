.class public final Lr9/n;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneyScreen;
.implements Landroid/view/View$OnUnhandledKeyEventListener;


# instance fields
.field public A:Z

.field public final B:Ljava/lang/String;

.field public C:Lkotlinx/coroutines/CoroutineScope;

.field public D:Laa/a;

.field public final E:Lr9/j;

.field public final F:Lr9/h;

.field public G:Ljava/lang/Runnable;

.field public H:Landroid/view/View;

.field public final I:Lr9/h;

.field public J:I

.field public K:I

.field public final e:Lcom/honeyspace/sdk/HoneySystemController;

.field public final h:Lo9/h;

.field public honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Ly9/b;

.field public final j:Lo9/k;

.field public final k:Lf9/k2;

.field public final l:Lf9/t0;

.field public final m:Lf9/p1;

.field public final n:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

.field public final o:Lh9/b;

.field public final p:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final q:Lr9/q;

.field public final r:Lba/e;

.field public final s:Lf9/s;

.field public searchHoneyPotManager:Le9/d;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final t:Lcom/honeyspace/sdk/HoneySharedData;

.field public final u:Landroidx/lifecycle/ViewModelLazy;

.field public final v:Landroidx/lifecycle/ViewModelLazy;

.field public w:Lcom/honeyspace/sdk/HoneyState;

.field public final x:Lcom/honeyspace/sdk/FinderScreen$Normal;

.field public final y:I

.field public z:Lcom/honeyspace/sdk/HoneyScreen$Name;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemController;Lo9/h;Ly9/b;Lo9/k;Lf9/k2;Lf9/t0;Lf9/p1;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;Lh9/b;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lr9/q;Lba/e;Lf9/s;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 16
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    const-string v0, "context"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemController"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPotManager"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sipController"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initializableProvider"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tipCardDataManager"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceManager"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchableManager"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "whiteBgColorUpdater"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "configurationSource"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchUI"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "privacyUI"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "foldStateManager"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_POT:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    move-object/from16 v15, p0

    invoke-direct {v15, v1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;)V

    iput-object v2, v15, Lr9/n;->e:Lcom/honeyspace/sdk/HoneySystemController;

    iput-object v3, v15, Lr9/n;->h:Lo9/h;

    iput-object v4, v15, Lr9/n;->i:Ly9/b;

    iput-object v5, v15, Lr9/n;->j:Lo9/k;

    iput-object v6, v15, Lr9/n;->k:Lf9/k2;

    iput-object v7, v15, Lr9/n;->l:Lf9/t0;

    iput-object v8, v15, Lr9/n;->m:Lf9/p1;

    iput-object v9, v15, Lr9/n;->n:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iput-object v10, v15, Lr9/n;->o:Lh9/b;

    iput-object v11, v15, Lr9/n;->p:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v12, v15, Lr9/n;->q:Lr9/q;

    iput-object v13, v15, Lr9/n;->r:Lba/e;

    iput-object v14, v15, Lr9/n;->s:Lf9/s;

    move-object/from16 v2, p15

    move-object v0, v15

    iput-object v2, v0, Lr9/n;->t:Lcom/honeyspace/sdk/HoneySharedData;

    new-instance v4, Lr9/k;

    invoke-direct {v4, v0}, Lr9/k;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v5, Lr9/l;

    const/4 v6, 0x0

    invoke-direct {v5, v0, v6}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance v7, Landroidx/lifecycle/ViewModelLazy;

    const-class v8, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    invoke-static {v8}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v8

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object/from16 p4, v7

    move-object/from16 p5, v8

    move-object/from16 p6, v5

    move-object/from16 p7, v4

    move-object/from16 p8, v9

    move/from16 p9, v10

    move-object/from16 p10, v11

    invoke-direct/range {p4 .. p10}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v7, v0, Lr9/n;->u:Landroidx/lifecycle/ViewModelLazy;

    new-instance v4, Lr9/m;

    invoke-direct {v4, v0}, Lr9/m;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v5, Lr9/l;

    const/4 v7, 0x1

    invoke-direct {v5, v0, v7}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance v8, Landroidx/lifecycle/ViewModelLazy;

    const-class v9, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    invoke-static {v9}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v9

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object/from16 p4, v8

    move-object/from16 p5, v9

    move-object/from16 p6, v5

    move-object/from16 p7, v4

    move-object/from16 p8, v10

    move/from16 p9, v11

    move-object/from16 p10, v12

    invoke-direct/range {p4 .. p10}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v8, v0, Lr9/n;->v:Landroidx/lifecycle/ViewModelLazy;

    sget-object v4, Lcom/honeyspace/sdk/FinderScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/FinderScreen$Normal;

    iput-object v4, v0, Lr9/n;->w:Lcom/honeyspace/sdk/HoneyState;

    iput-object v4, v0, Lr9/n;->x:Lcom/honeyspace/sdk/FinderScreen$Normal;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    iput v1, v0, Lr9/n;->y:I

    sget-object v1, Lcom/honeyspace/sdk/HoneyScreen$Name;->FINDER:Lcom/honeyspace/sdk/HoneyScreen$Name;

    iput-object v1, v0, Lr9/n;->z:Lcom/honeyspace/sdk/HoneyScreen$Name;

    iput-boolean v7, v0, Lr9/n;->A:Z

    const-string v1, "key_keyword"

    iput-object v1, v0, Lr9/n;->B:Ljava/lang/String;

    iput v7, v0, Lr9/n;->J:I

    new-instance v1, Landroidx/fragment/app/n0;

    invoke-direct {v1, v6, v0}, Landroidx/fragment/app/n0;-><init>(ILjava/lang/Object;)V

    iput-object v1, v0, Lr9/n;->D:Laa/a;

    const-string v1, "IsNewDex"

    invoke-static {v2, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-ne v1, v7, :cond_0

    move v1, v7

    goto :goto_0

    :cond_0
    move v1, v6

    :goto_0
    if-eqz v1, :cond_1

    const/4 v7, 0x4

    :cond_1
    iput v7, v0, Lr9/n;->J:I

    invoke-static {v7}, Li4/e;->C(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "init currentDeviceMode : "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Lr9/j;

    invoke-direct {v1, v0}, Lr9/j;-><init>(Lr9/n;)V

    iput-object v1, v0, Lr9/n;->E:Lr9/j;

    new-instance v1, Lr9/h;

    invoke-direct {v1, v0}, Lr9/h;-><init>(Lr9/n;)V

    iput-object v1, v0, Lr9/n;->F:Lr9/h;

    invoke-virtual/range {p0 .. p0}, Lr9/n;->e()I

    move-result v1

    iput v1, v0, Lr9/n;->K:I

    new-instance v1, Lr9/f;

    invoke-direct {v1, v0, v6}, Lr9/f;-><init>(Lr9/n;I)V

    iput-object v1, v0, Lr9/n;->G:Ljava/lang/Runnable;

    new-instance v1, Lr9/h;

    invoke-direct {v1, v0}, Lr9/h;-><init>(Lr9/n;)V

    iput-object v1, v3, Lo9/h;->a:Lo9/g;

    new-instance v1, Lr9/h;

    invoke-direct {v1, v0}, Lr9/h;-><init>(Lr9/n;)V

    iput-object v1, v0, Lr9/n;->I:Lr9/h;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {v1, v0, v1}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lr9/n;->C:Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lr9/n;->t:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v2, "IsNewDex"

    invoke-static {v0, v2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v2, Lr9/i;

    invoke-direct {v2, p0, v1}, Lr9/i;-><init>(Lr9/n;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v2, p0, Lr9/n;->C:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v2, :cond_0

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_0
    const-string p0, "searchHoneyPotScope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    const-string v0, "getState is null"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final b()Landroid/view/View;
    .locals 5

    new-instance v0, Lp9/d;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lr9/n;->K:I

    iget-object v3, p0, Lr9/n;->p:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-direct {v0, v1, v2, v3}, Lp9/d;-><init>(Landroid/content/Context;ILcom/honeyspace/sdk/source/DeviceStatusSource;)V

    iget-object v1, p0, Lr9/n;->q:Lr9/q;

    invoke-virtual {v1, v0}, Lr9/q;->e(Lp9/d;)V

    iget-object v0, p0, Lr9/n;->F:Lr9/h;

    invoke-virtual {v1, v0}, Lr9/q;->c(Lr9/h;)V

    iget-object v0, p0, Lr9/n;->I:Lr9/h;

    invoke-virtual {v1, v0}, Lr9/q;->d(Lr9/h;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->semDesktopModeEnabled:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iget-object v0, p0, Lr9/n;->u:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {v0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    invoke-virtual {p0}, Lr9/n;->k()Z

    move-result v4

    invoke-virtual {v3, v4, v2}, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->d(ZZ)V

    invoke-virtual {p0}, Lr9/n;->d()Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    move-result-object v2

    iget v3, p0, Lr9/n;->J:I

    invoke-virtual {v2, v3}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->b(I)V

    invoke-virtual {p0}, Lr9/n;->d()Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    move-result-object v2

    iget-object v3, p0, Lr9/n;->E:Lr9/j;

    invoke-virtual {v2, v3}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->c(Ls9/z0;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    const-string v3, "context.resources.configuration"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lr9/n;->o:Lh9/b;

    invoke-virtual {v3, v2}, Lh9/b;->a(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-interface {v0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    invoke-virtual {p0}, Lr9/n;->d()Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    move-result-object v3

    invoke-virtual {v1, v2, p0, v0, v3}, Lr9/q;->a(Landroid/content/Context;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, p0}, Landroid/view/View;->addOnUnhandledKeyEventListener(Landroid/view/View$OnUnhandledKeyEventListener;)V

    return-object v0
.end method

.method public final c()Landroid/view/View;
    .locals 3

    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getAlphaAnimView : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    const v0, 0x7f0a015d

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const-string v0, "getView().findViewById(R.id.content_area)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final cancelState()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->cancelState(Lcom/honeyspace/sdk/HoneyScreen;)V

    return-void
.end method

.method public final changeState(Lcom/honeyspace/sdk/HoneyState;ZFZLum/f;)V
    .locals 7

    const-string p4, "honeyState"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyState;->getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p4

    new-instance p5, Ljava/lang/StringBuilder;

    const-string v0, "changeState: "

    invoke-direct {p5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p4, "_"

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    sget-object p3, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->INSTANCE:Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultHome(Landroid/content/Context;)Z

    move-result p3

    and-int/2addr p2, p3

    iget-object p3, p0, Lr9/n;->q:Lr9/q;

    iget-object p4, p3, Lr9/q;->h:Ls9/p0;

    iget-object p4, p4, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    if-eqz p4, :cond_1

    invoke-virtual {p4, p2}, Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;->setAnimationEnabled(Z)V

    :cond_1
    iget-object p2, p3, Lr9/q;->e:Laa/g;

    invoke-virtual {p2}, Laa/g;->b()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getBackgroundManager()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v0

    iget v1, p0, Lr9/n;->y:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object v2, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/BackgroundManager$DefaultImpls;->updateProperties$default(Lcom/honeyspace/sdk/BackgroundManager;ILcom/honeyspace/sdk/HoneyBackground;ZZILjava/lang/Object;)V

    invoke-virtual {p0}, Lr9/n;->o()Z

    move-result p1

    if-eqz p1, :cond_2

    const-wide/16 p1, 0x96

    iget-object p0, p0, Lr9/n;->i:Ly9/b;

    invoke-virtual {p0, p1, p2}, Ly9/b;->c(J)V

    :cond_2
    return-void
.end method

.method public final checkAndUpdateBackgroundEffect(Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->checkAndUpdateBackgroundEffect(Lcom/honeyspace/sdk/HoneyScreen;Z)V

    return-void
.end method

.method public final clearHoneys()V
    .locals 1

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V

    const-string p0, "SearchHoneyPot"

    const-string v0, "clearHoneys"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final configurationChanged(Landroid/content/res/Configuration;IZ)V
    .locals 10

    const-string p2, "config"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "configurationChanged: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result p2

    const/4 p3, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    iget-object p2, p0, Lr9/n;->r:Lba/e;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p2, Lba/e;->f:Ld9/x0;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f060396

    invoke-virtual {v3, v4}, Landroid/content/Context;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    iput-boolean v0, p2, Lba/e;->k:Z

    iget-boolean v2, p2, Lba/e;->j:Z

    if-eqz v2, :cond_1

    invoke-virtual {p2}, Lba/e;->a()V

    invoke-virtual {p2, p3}, Lba/e;->c(Z)V

    goto :goto_0

    :cond_0
    const-string p0, "viewBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lr9/n;->e()I

    move-result p2

    iput p2, p0, Lr9/n;->K:I

    new-instance p2, Lp9/d;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lr9/n;->K:I

    iget-object v4, p0, Lr9/n;->p:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-direct {p2, v2, v3, v4}, Lp9/d;-><init>(Landroid/content/Context;ILcom/honeyspace/sdk/source/DeviceStatusSource;)V

    iget-object v2, p0, Lr9/n;->q:Lr9/q;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p2, v2, Lr9/q;->l:Lp9/d;

    invoke-virtual {p1}, Landroid/content/res/Configuration;->isNightModeActive()Z

    move-result p2

    sget-boolean v3, Laa/p;->k:Z

    if-eq p2, v3, :cond_2

    goto :goto_1

    :cond_2
    move p3, v0

    :goto_1
    const-string p2, "context"

    if-eqz p3, :cond_6

    invoke-virtual {p1}, Landroid/content/res/Configuration;->isNightModeActive()Z

    move-result p3

    sput-boolean p3, Laa/p;->k:Z

    sget-object p3, Laa/p;->e:Landroid/app/AlertDialog;

    if-eqz p3, :cond_6

    sget-object p3, Laa/p;->h:Landroid/content/Context;

    if-eqz p3, :cond_5

    sget-object v0, Laa/p;->i:Lum/c;

    if-eqz v0, :cond_4

    sget-object v3, Laa/p;->j:Lum/a;

    if-eqz v3, :cond_3

    invoke-static {p3, v0, v3}, Laa/p;->c(Landroid/content/Context;Lum/c;Lum/a;)V

    goto :goto_2

    :cond_3
    const-string p0, "onCanceledCallback"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    const-string p0, "onConfirmedCallback"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    invoke-static {p2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_2
    iget-object p3, v2, Lr9/q;->h:Ls9/p0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p3, p3, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    if-eqz p3, :cond_f

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroidx/recyclerview/widget/x1;->m0()Landroid/os/Parcelable;

    move-result-object v0

    goto :goto_3

    :cond_7
    move-object v0, v1

    :goto_3
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type com.honeyspace.search.ui.honeypot.presentation.content.card.CardAdapter"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v3

    check-cast v4, Lt9/b;

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "recyclerView.context.resources"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v4, Lt9/b;->i:Ljava/util/List;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_8
    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lt9/a;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget v8, v7, Lt9/a;->g:I

    const/4 v9, -0x1

    if-eq v8, v9, :cond_9

    invoke-virtual {v5, v8}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v8

    iput v8, v7, Lt9/a;->f:I

    goto :goto_6

    :cond_9
    iget-object v8, v7, Lt9/a;->v:Lum/a;

    if-eqz v8, :cond_8

    invoke-interface {v8}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    iput v8, v7, Lt9/a;->f:I

    iput v8, v7, Lt9/a;->o:I

    iget-boolean v8, v7, Lt9/a;->B:Z

    if-eqz v8, :cond_a

    iget v8, v7, Lt9/a;->z:I

    goto :goto_5

    :cond_a
    iget v8, v7, Lt9/a;->x:I

    :goto_5
    iput v8, v7, Lt9/a;->y:I

    :goto_6
    iget v8, v7, Lt9/a;->p:I

    if-eq v8, v9, :cond_b

    invoke-virtual {v5, v8}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v8

    iput v8, v7, Lt9/a;->o:I

    :cond_b
    iget v8, v7, Lt9/a;->o:I

    invoke-virtual {v7, v8}, Lt9/a;->b(I)I

    move-result v8

    iput v8, v7, Lt9/a;->x:I

    iget-boolean v9, v7, Lt9/a;->B:Z

    if-nez v9, :cond_8

    iget-object v9, v7, Lt9/a;->d:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-le v8, v9, :cond_c

    move v8, v9

    :cond_c
    iput v8, v7, Lt9/a;->y:I
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    iget-object v7, v7, Lt9/a;->u:Ljava/lang/String;

    const-string v8, "resource not found."

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :cond_d
    invoke-virtual {v4}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    invoke-virtual {p3, v3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    if-eqz v0, :cond_e

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v3

    if-eqz v3, :cond_e

    invoke-virtual {v3, v0}, Landroidx/recyclerview/widget/x1;->l0(Landroid/os/Parcelable;)V

    :cond_e
    invoke-static {p3}, Ls9/p0;->b(Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;)V

    :cond_f
    iget-object p3, v2, Lr9/q;->e:Laa/g;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p3, p3, Laa/g;->n:Ld9/i0;

    if-eqz p3, :cond_10

    invoke-virtual {p3}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p3}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v3

    const v4, 0x7f080290

    invoke-virtual {v0, v4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v3, 0x7f0603f4

    invoke-virtual {v0, v3}, Landroid/content/Context;->getColor(I)I

    move-result v3

    iget-object v4, p3, Ld9/i0;->h:Landroid/widget/EditText;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const v3, 0x7f0603e7

    invoke-virtual {v0, v3}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setHintTextColor(I)V

    iget-object v0, p3, Ld9/i0;->k:Landroid/widget/ImageView;

    const v3, 0x7f08029c

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v0, p3, Ld9/i0;->j:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object p3, p3, Ld9/i0;->e:Landroid/widget/ImageView;

    invoke-virtual {p3, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_10
    iget-object p3, v2, Lr9/q;->m:Ld9/z0;

    if-nez p3, :cond_11

    goto :goto_7

    :cond_11
    iget-object v0, v2, Lr9/q;->l:Lp9/d;

    if-eqz v0, :cond_13

    invoke-virtual {p3, v0}, Ld9/z0;->d(Lp9/d;)V

    :goto_7
    iget-object p3, p0, Lr9/n;->o:Lh9/b;

    invoke-virtual {p3, p1}, Lh9/b;->a(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Lr9/n;->d()Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->j:Lo9/f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p1, Lo9/f;->i:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_8
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_12

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p1, p0, v0, v1}, Lo9/f;->b(Landroid/content/Context;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;)Lwh/b;

    move-result-object v0

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p3, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_8

    :cond_12
    return-void

    :cond_13
    const-string p0, "layoutStyle"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final createView()Landroid/view/View;
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createView "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lr9/n;->H:Landroid/view/View;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lr9/n;->b()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lr9/n;->H:Landroid/view/View;

    :cond_0
    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lr9/n;->k()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lr9/n;->g()Le9/d;

    move-result-object v0

    new-instance v2, Lr9/f;

    invoke-direct {v2, p0, v1}, Lr9/f;-><init>(Lr9/n;I)V

    iput-object v2, v0, Le9/d;->c:Ljava/lang/Runnable;

    :cond_1
    iget-object v0, p0, Lr9/n;->r:Lba/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lr9/n;->I:Lr9/h;

    const-string v3, "gestureListener"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Lba/e;->d:Ly9/a;

    iput-object v2, v3, Ly9/a;->p:Lr9/h;

    new-instance v2, Lr9/h;

    invoke-direct {v2, p0}, Lr9/h;-><init>(Lr9/n;)V

    iput-object v2, v0, Lba/e;->g:Lr9/h;

    const-string v2, "context"

    iget-object v4, v0, Lba/e;->a:Landroid/content/Context;

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lf9/o;->a()Z

    move-result v2

    const/4 v5, 0x0

    if-nez v2, :cond_2

    move v2, v5

    goto :goto_0

    :cond_2
    const-string v2, "pref_data_confirm"

    invoke-virtual {v4, v2, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v6, "key_data_confirm_not_show_again"

    invoke-interface {v2, v6, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    :goto_0
    if-eqz v2, :cond_3

    move v2, v1

    goto :goto_1

    :cond_3
    const/4 v2, 0x3

    :goto_1
    iput v2, v0, Lba/e;->e:I

    invoke-virtual {v0, v4}, Lba/e;->b(Landroid/content/Context;)V

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v4, 0x7f0d0142

    invoke-static {v2, v4, v6, v5}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ld9/x0;

    iget-object v4, v4, Ld9/x0;->e:Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

    invoke-virtual {v4, v3}, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->setGestureController(Ly9/a;)V

    const-string v3, "inflate<PrivacyLayoutBin\u2026stureController\n        }"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ld9/x0;

    iput-object v2, v0, Lba/e;->f:Ld9/x0;

    iget-object v3, v0, Lba/e;->h:Landroid/graphics/Insets;

    invoke-virtual {v2, v3}, Ld9/x0;->c(Landroid/graphics/Insets;)V

    new-instance v3, Lr9/o;

    invoke-direct {v3, v1, v0, v2}, Lr9/o;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Ld9/x0;->i:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    invoke-virtual {v2, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v0, v0, Lba/e;->f:Ld9/x0;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "viewBinding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, p0}, Landroid/view/View;->addOnUnhandledKeyEventListener(Landroid/view/View$OnUnhandledKeyEventListener;)V

    return-object v0

    :cond_4
    const-string p0, "viewBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_5
    iget-object v0, p0, Lr9/n;->H:Landroid/view/View;

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lr9/n;->b()Landroid/view/View;

    move-result-object v0

    :cond_6
    return-object v0
.end method

.method public final d()Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;
    .locals 0

    iget-object p0, p0, Lr9/n;->v:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    return-object p0
.end method

.method public final e()I
    .locals 3

    iget p0, p0, Lr9/n;->J:I

    const/4 v0, 0x1

    const/4 v1, 0x3

    if-ne p0, v1, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    const/4 v0, 0x5

    goto :goto_1

    :cond_1
    sget-object p0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v0, 0x2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v2

    if-eqz v2, :cond_3

    move v0, v1

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFlipModel()Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 v0, 0x4

    :cond_4
    :goto_1
    return v0
.end method

.method public final f()Landroid/view/View;
    .locals 1

    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    const v0, 0x7f0a0405

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const-string v0, "getView().findViewById(R.id.privacy_area)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final g()Le9/d;
    .locals 0

    iget-object p0, p0, Lr9/n;->searchHoneyPotManager:Le9/d;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "searchHoneyPotManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getContextHash()I
    .locals 0

    iget p0, p0, Lr9/n;->y:I

    return p0
.end method

.method public final getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lr9/n;->x:Lcom/honeyspace/sdk/FinderScreen$Normal;

    return-object p0
.end method

.method public final getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lr9/n;->w:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public final getName()Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 0

    sget-object p0, Lcom/honeyspace/sdk/HoneyScreen$Name;->FINDER:Lcom/honeyspace/sdk/HoneyScreen$Name;

    return-object p0
.end method

.method public final getParent()Lcom/honeyspace/sdk/Honey;
    .locals 2

    const-string v0, "SearchHoneyPot"

    const-string v1, "getParent"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "SearchHoneyPot"

    return-object p0
.end method

.method public final getType()Ljava/lang/String;
    .locals 2

    const-string v0, "SearchHoneyPot"

    const-string v1, "getType"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final h()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f070ad2

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method public final hide()V
    .locals 10

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hide "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lr9/n;->g()Le9/d;

    move-result-object v0

    invoke-virtual {p0}, Lr9/n;->k()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iput-object v2, v0, Le9/d;->a:Ljava/lang/Runnable;

    goto :goto_0

    :cond_0
    iput-object v2, v0, Le9/d;->b:Ljava/lang/Runnable;

    :goto_0
    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p0, p0, Lr9/n;->r:Lba/e;

    if-eqz p0, :cond_2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lba/e;->j:Z

    iget-object v1, p0, Lba/e;->f:Ld9/x0;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a0070

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    invoke-virtual {v1, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    invoke-virtual {p0, v0}, Lba/e;->d(Z)Z

    invoke-virtual {p0, v0}, Lba/e;->c(Z)V

    goto :goto_1

    :cond_1
    const-string p0, "viewBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_1
    return-void

    :cond_3
    iget-object v0, p0, Lr9/n;->q:Lr9/q;

    iget-object v1, v0, Lr9/q;->e:Laa/g;

    invoke-virtual {v1}, Laa/g;->b()V

    iget-object v0, v0, Lr9/q;->h:Ls9/p0;

    iget-object v1, v0, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_4
    iget-object v0, v0, Ls9/p0;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    iget-object v3, v0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->j:Lo9/f;

    iget-object v4, v3, Lo9/f;->h:Ly1/a;

    const-string v5, "CommandLiveHost"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "releaseAll: owner="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v4, Ly1/a;->c:Ljava/lang/Object;

    check-cast v7, Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v5, v4, Ly1/a;->b:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    monitor-enter v5

    :try_start_0
    iget-object v6, v4, Ly1/a;->b:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    new-instance v7, Lcom/android/systemui/shared/condition/d;

    const/4 v8, 0x6

    invoke-direct {v7, v8, v4}, Lcom/android/systemui/shared/condition/d;-><init>(ILjava/lang/Object;)V

    invoke-interface {v6, v7}, Ljava/lang/Iterable;->forEach(Ljava/util/function/Consumer;)V

    iget-object v4, v4, Ly1/a;->b:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->clear()V

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v4, v3, Lo9/f;->i:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->clear()V

    iget-object v3, v3, Lo9/f;->e:Landroidx/lifecycle/LifecycleRegistry;

    sget-object v4, Landroidx/lifecycle/Lifecycle$Event;->ON_STOP:Landroidx/lifecycle/Lifecycle$Event;

    invoke-virtual {v3, v4}, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    iget-object v3, v0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->h:Ls9/i0;

    iget-object v3, v3, Ls9/i0;->k:Lw9/d;

    iget-object v4, v3, Lw9/d;->b:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v5

    const-string v6, "it.values"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lkotlinx/coroutines/Job;

    const-string v7, "it"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_2

    :cond_5
    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    iget-object v4, v3, Lw9/d;->c:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    iget-object v3, v3, Lw9/d;->a:Lw9/f;

    iget-object v4, v3, Lw9/f;->b:Lw9/e;

    monitor-enter v4

    :try_start_1
    iget-object v3, v3, Lw9/f;->b:Lw9/e;

    const/4 v5, -0x1

    invoke-virtual {v3, v5}, Landroidx/collection/e;->f(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v4

    iget-object v0, v0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->k:Lf9/f0;

    iget-object v3, v0, Lf9/f0;->a:Ljava/util/LinkedHashSet;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    xor-int/2addr v3, v1

    if-eqz v3, :cond_6

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    invoke-static {v3}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lf9/d0;

    invoke-direct {v7, v0, v2}, Lf9/d0;-><init>(Lf9/f0;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_3

    :catchall_0
    move-exception p0

    monitor-exit v4

    throw p0

    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :cond_6
    :goto_3
    iget-object v0, p0, Lr9/n;->i:Ly9/b;

    invoke-virtual {v0, v1}, Ly9/b;->a(Z)V

    invoke-static {}, Laa/p;->a()V

    sget-object v0, Lk9/c;->r:Landroid/app/AlertDialog;

    if-eqz v0, :cond_7

    :try_start_3
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v3, "hideDialog: error "

    const-string v4, "TipCardTermsAndConditionsDialog"

    invoke-static {v3, v0, v4}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_4
    sput-object v2, Lk9/c;->r:Landroid/app/AlertDialog;

    new-instance v0, Loc/a;

    invoke-direct {v0}, Loc/a;-><init>()V

    iget-object v3, p0, Lr9/n;->h:Lo9/h;

    iput-object v0, v3, Lo9/h;->a:Lo9/g;

    iget-object v0, p0, Lr9/n;->s:Lf9/s;

    iput-object v2, v0, Lf9/s;->a:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lr9/n;->l()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getPreviousState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p0}, Lr9/n;->l()Z

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "showFreeFormButton() isNewDex: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v3, v0, Landroid/app/Activity;

    if-eqz v3, :cond_8

    check-cast v0, Landroid/app/Activity;

    goto :goto_5

    :cond_8
    move-object v0, v2

    :goto_5
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    const-string v4, "semClearExtensionFlags(SEM_EXTENSION_FLAG_FORCE_HIDE_FLOATING_MULTIWINDOW)"

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/high16 v4, 0x4000000

    invoke-virtual {v3, v4}, Landroid/view/WindowManager$LayoutParams;->semClearExtensionFlags(I)V

    invoke-virtual {v0, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_9
    iget-object p0, p0, Lr9/n;->C:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p0, :cond_a

    invoke-static {p0, v2, v1, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-void

    :cond_a
    const-string p0, "searchHoneyPotScope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final i()V
    .locals 13

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    iget-object v1, p0, Lr9/n;->z:Lcom/honeyspace/sdk/HoneyScreen$Name;

    sget-object v2, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v1, v2, :cond_0

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-boolean p0, p0, Lr9/n;->A:Z

    xor-int/lit8 v7, p0, 0x1

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x1ba

    const/4 v12, 0x0

    invoke-static/range {v0 .. v12}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    return-void
.end method

.method public final j(F)V
    .locals 2

    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p1, v0, p1

    invoke-static {p1, v1, v0}, Landroid/util/MathUtils;->constrain(FFF)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V

    :goto_0
    return-void
.end method

.method public final k()Z
    .locals 1

    iget p0, p0, Lr9/n;->J:I

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final l()Z
    .locals 1

    iget p0, p0, Lr9/n;->J:I

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final m()Z
    .locals 5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneyScreen$Name;->FINDER:Lcom/honeyspace/sdk/HoneyScreen$Name;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_6

    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lr9/n;->r:Lba/e;

    if-eqz v0, :cond_0

    invoke-virtual {v0, v2}, Lba/e;->d(Z)Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v2, v1

    :cond_0
    if-eqz v2, :cond_5

    return v1

    :cond_1
    iget-object v0, p0, Lr9/n;->q:Lr9/q;

    iget-object v3, v0, Lr9/q;->i:Ly9/a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v3, v3, Ly9/a;->a:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {v3}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    move v3, v1

    goto :goto_0

    :cond_2
    move v3, v2

    :goto_0
    if-eqz v3, :cond_3

    move v2, v1

    goto :goto_1

    :cond_3
    iget-object v0, v0, Lr9/q;->e:Laa/g;

    iget-object v0, v0, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->a()Z

    move-result v2

    :cond_4
    :goto_1
    if-eqz v2, :cond_5

    return v1

    :cond_5
    invoke-virtual {p0}, Lr9/n;->i()V

    return v1

    :cond_6
    return v2
.end method

.method public final n()Z
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lf9/o;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "pref_data_confirm"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_data_confirm_not_show_again"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    :goto_0
    return v1
.end method

.method public final o()Z
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    invoke-static {}, Lf9/o;->c()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lr9/n;->k()Z

    move-result v0

    if-nez v0, :cond_0

    return v2

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-boolean v0, Le9/c;->d:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    move p0, v2

    goto :goto_0

    :cond_1
    const-string v0, "pref_third_party_access_permission_confirm"

    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_third_party_access_permission_confirm_allow_need_notice"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    :goto_0
    if-eqz p0, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method public final onActivityResult(Lcom/honeyspace/sdk/ActivityResultInfo;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->onActivityResult(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/ActivityResultInfo;)V

    return-void
.end method

.method public final onCancelScreenAnimation()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->onCancelScreenAnimation(Lcom/honeyspace/sdk/HoneyScreen;)V

    return-void
.end method

.method public final onCreate()V
    .locals 2

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onCreate()V

    const-string v0, "SearchHoneyPot"

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lr9/n;->u:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {v0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    invoke-virtual {p0}, Lr9/n;->d()Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->e:Lo9/p;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "resultEmitter"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->e:Lo9/k0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p0, v1, Lo9/k0;->m:Lo9/p;

    iget-object p0, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    const-string v0, ""

    invoke-virtual {p0, v0}, Laa/p;->b(Ljava/lang/String;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 3

    const-string v0, "SearchHoneyPot"

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lr9/n;->q:Lr9/q;

    iget-object v0, v0, Lr9/q;->e:Laa/g;

    iget-object v0, v0, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->e:Lo9/k0;

    iget-object v0, v0, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onDestroy()V

    return-void
.end method

.method public final onPlayStarted(Lcom/honeyspace/sdk/HoneyState;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->onPlayStarted(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;J)V

    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "outState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lr9/n;->u:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {v0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    iget-object v1, v1, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-interface {v0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    iget-object v0, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lr9/n;->B:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->onSaveInstanceState(Lcom/honeyspace/sdk/HoneyScreen;Landroid/os/Bundle;)V

    return-void
.end method

.method public final onShown()V
    .locals 26

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lr9/n;->k()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onShown isClassicDex = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual/range {p0 .. p0}, Lr9/n;->c()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual/range {p0 .. p0}, Lr9/n;->n()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual/range {p0 .. p0}, Lr9/n;->f()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual/range {p0 .. p0}, Lr9/n;->f()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual/range {p0 .. p0}, Lr9/n;->f()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    return-void

    :cond_0
    iget-object v1, v0, Lr9/n;->j:Lo9/k;

    iget-object v3, v1, Lo9/k;->b:Ljava/lang/String;

    const-string v4, "initialize: index & init"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x1

    new-array v4, v3, [Lo9/i;

    iget-object v5, v1, Lo9/k;->d:Landroid/net/Uri;

    const-string v6, "SAMSUNG_CORE_SEARCH_URI"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Lo9/i;

    const-string v7, "Bixby search"

    const-string v8, "init"

    const/4 v9, 0x0

    invoke-direct {v6, v7, v5, v8, v9}, Lo9/i;-><init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)V

    aput-object v6, v4, v2

    invoke-static {v4}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v4

    iget-object v5, v1, Lo9/k;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "context.contentResolver"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v5, v4}, Lo9/k;->a(Landroid/content/ContentResolver;Ljava/util/ArrayList;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getBackgroundManager()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/FinderScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/FinderScreen$Normal;

    iget v6, v0, Lr9/n;->y:I

    invoke-interface {v1, v4, v6, v5, v3}, Lcom/honeyspace/sdk/BackgroundManager;->checkAndUpdateBackgroundEffect(Landroid/content/res/Resources;ILcom/honeyspace/sdk/HoneyBackground;Z)V

    sget-object v1, Li9/c;->e:Li9/c;

    const-string v4, "1002"

    const-string v5, "INPUT_INIT"

    invoke-virtual {v1, v4, v5}, Li9/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v0, Lr9/n;->n:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object v1, v0, Lr9/n;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    const-string v4, "honeyWindowController"

    if-eqz v1, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-interface {v1, v5}, Lcom/honeyspace/sdk/HoneyWindowController;->getWindowInfo(Landroid/content/Context;)Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    goto :goto_0

    :cond_1
    move-object v11, v9

    :goto_0
    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->FINDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x8

    const/16 v17, 0x0

    invoke-static/range {v10 .. v17}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;->changeWhiteBgSystemUIColor$default(Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;Landroid/view/View;IZZLjava/lang/String;ILjava/lang/Object;)V

    iget-object v5, v0, Lr9/n;->n:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object v6, v0, Lr9/n;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    if-eqz v6, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-interface {v6, v4}, Lcom/honeyspace/sdk/HoneyWindowController;->getWindowInfo(Landroid/content/Context;)Landroid/view/Window;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v9

    :cond_2
    move-object/from16 v19, v9

    const/16 v20, 0x3

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v23

    const/16 v24, 0x8

    const/16 v25, 0x0

    move-object/from16 v18, v5

    invoke-static/range {v18 .. v25}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;->changeWhiteBgSystemUIColor$default(Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;Landroid/view/View;IZZLjava/lang/String;ILjava/lang/Object;)V

    new-instance v1, Lr9/h;

    invoke-direct {v1, v0}, Lr9/h;-><init>(Lr9/n;)V

    iget-object v4, v0, Lr9/n;->h:Lo9/h;

    iput-object v1, v4, Lo9/h;->a:Lo9/g;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getSavedState()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v4, v0, Lr9/n;->B:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5

    const-string v6, "query : "

    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "SearchHoneyPot"

    invoke-static {v7, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_3

    move v2, v3

    :cond_3
    if-eqz v2, :cond_5

    iget-object v2, v0, Lr9/n;->q:Lr9/q;

    iget-object v2, v2, Lr9/q;->e:Laa/g;

    iget-object v2, v2, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz v2, :cond_4

    iget-object v2, v2, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->i:Lo9/m;

    invoke-virtual {v2, v5}, Lo9/m;->a(Ljava/lang/String;)V

    :cond_4
    iget-object v2, v0, Lr9/n;->i:Ly9/b;

    invoke-virtual {v2, v3}, Ly9/b;->a(Z)V

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    :cond_5
    iget-object v1, v0, Lr9/n;->G:Ljava/lang/Runnable;

    iget-object v0, v0, Lr9/n;->s:Lf9/s;

    iput-object v1, v0, Lf9/s;->a:Ljava/lang/Runnable;

    return-void

    :cond_6
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_7
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9
.end method

.method public final onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .locals 2

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    invoke-virtual {p0}, Lr9/n;->m()Z

    move-result p0

    move p1, p0

    :cond_0
    return p1
.end method

.method public final onViewCreated()V
    .locals 2

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onViewCreated()V

    const-string v0, "SearchHoneyPot"

    const-string v1, "onViewCreated"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/honeyspace/search/ui/honeypot/presentation/SearchHoneyPot$onViewCreated$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/search/ui/honeypot/presentation/SearchHoneyPot$onViewCreated$1;-><init>(Lr9/n;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->observeUiLifecycle(Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;)V

    return-void
.end method

.method public final p()V
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-boolean v1, Le9/c;->d:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "pref_third_party_access_permission_confirm"

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "key_third_party_access_permission_confirm_allow_need_notice"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    :goto_0
    if-nez v3, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroidx/compose/ui/platform/e;

    const/16 v3, 0x18

    invoke-direct {v1, v3, p0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    new-instance v3, Lr9/b;

    invoke-direct {v3, v2, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v1, v3}, Laa/p;->c(Landroid/content/Context;Lum/c;Lum/a;)V

    return-void
.end method

.method public final play(Lcom/honeyspace/sdk/HoneyState;FZZLum/g;)V
    .locals 7

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v6, p5

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->play(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;FZZLum/g;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    sget-object v1, Lr9/g;->b:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    invoke-virtual {p0, p2}, Lr9/n;->j(F)V

    goto/16 :goto_2

    :cond_0
    if-eqz p4, :cond_6

    new-instance v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil$EnterTransitionInterpolator;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$EnterTransitionInterpolator;-><init>()V

    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$EnterTransitionInterpolator;->getInterpolation(F)F

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x2

    const v3, 0x3d75c290    # 0.060000002f

    const v4, 0x3f70a3d7    # 0.94f

    if-eq v1, v2, :cond_4

    const/4 v2, 0x3

    const/high16 v5, 0x3f800000    # 1.0f

    if-eq v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, v5}, Landroid/view/View;->setAlpha(F)V

    goto/16 :goto_1

    :cond_1
    iget-object v1, p0, Lr9/n;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getFinderAccess()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->getInApps()Z

    move-result v1

    if-eqz v1, :cond_2

    if-nez p3, :cond_2

    invoke-virtual {p0}, Lr9/n;->f()Landroid/view/View;

    move-result-object p3

    mul-float/2addr v3, v0

    add-float/2addr v3, v4

    invoke-virtual {p3, v3}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0}, Lr9/n;->f()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, v3}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0}, Lr9/n;->f()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p0}, Lr9/n;->h()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    float-to-int v1, v1

    invoke-virtual {p0}, Lr9/n;->h()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {p3, v1}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, v0}, Landroid/view/View;->setAlpha(F)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, v5}, Landroid/view/View;->setAlpha(F)V

    goto :goto_1

    :cond_3
    const-string p0, "preferenceDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_4
    invoke-virtual {p0}, Lr9/n;->f()Landroid/view/View;

    move-result-object v1

    mul-float/2addr v3, v0

    add-float/2addr v3, v4

    invoke-virtual {v1, v3}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0}, Lr9/n;->f()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0}, Lr9/n;->f()Landroid/view/View;

    move-result-object v1

    if-eqz p3, :cond_5

    invoke-virtual {p0}, Lr9/n;->h()I

    move-result p3

    invoke-virtual {p0}, Lr9/n;->h()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    float-to-int v2, v2

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Lr9/n;->h()I

    move-result p3

    int-to-float p3, p3

    mul-float/2addr p3, p2

    float-to-int p3, p3

    invoke-virtual {p0}, Lr9/n;->h()I

    move-result v2

    :goto_0
    sub-int/2addr p3, v2

    int-to-float p3, p3

    invoke-virtual {v1, p3}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, v0}, Landroid/view/View;->setAlpha(F)V

    :goto_1
    invoke-virtual {p0}, Lr9/n;->c()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, v0}, Landroid/view/View;->setAlpha(F)V

    goto :goto_2

    :cond_6
    invoke-virtual {p0, p2}, Lr9/n;->j(F)V

    :goto_2
    if-eqz p5, :cond_7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string p3, "context.getHomeContext().resources"

    invoke-static {p0, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-interface {p5, p0, p1, p2, p3}, Lum/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    return-void
.end method

.method public final playContentAnimator(Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZ)V
    .locals 3

    const-string p4, "type"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "playContentAnimator: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v0, "SearchHoneyPot"

    invoke-static {v0, p4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 p4, 0x3f800000    # 1.0f

    iget-object p0, p0, Lr9/n;->q:Lr9/q;

    if-eqz p3, :cond_1

    iget-object p0, p0, Lr9/q;->m:Ld9/z0;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p4}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, p4}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0, p4}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void

    :cond_1
    sget-object p3, Lr9/g;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, p3, p1

    const/4 p3, 0x1

    if-eq p1, p3, :cond_5

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    goto/16 :goto_1

    :cond_2
    iget-object p1, p0, Lr9/q;->m:Ld9/z0;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    iget v0, p0, Lr9/q;->n:I

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-eq v0, v1, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "it.context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lr9/q;->f(Landroid/content/Context;)V

    iget-object v0, p0, Lr9/q;->m:Ld9/z0;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v1, p0, Lr9/q;->k:Landroid/graphics/Insets;

    invoke-virtual {v0, v1}, Ld9/z0;->c(Landroid/graphics/Insets;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    iput v0, p0, Lr9/q;->n:I

    :cond_3
    iget v0, p0, Lr9/q;->q:F

    sub-float v0, p2, v0

    iget v1, p0, Lr9/q;->r:F

    mul-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lr9/q;->p:F

    sub-float v2, p4, v1

    mul-float/2addr v2, v0

    add-float/2addr v2, v1

    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleY(F)V

    cmpg-float p1, p2, p4

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 p3, 0x0

    :goto_0
    if-eqz p3, :cond_6

    const/4 p1, -0x1

    iput p1, p0, Lr9/q;->n:I

    goto :goto_1

    :cond_5
    iget-object p1, p0, Lr9/q;->m:Ld9/z0;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    iget p3, p0, Lr9/q;->s:F

    mul-float/2addr p2, p3

    invoke-static {p4, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iget p0, p0, Lr9/q;->p:F

    sub-float p0, p4, p0

    mul-float/2addr p0, p2

    sub-float/2addr p4, p0

    invoke-virtual {p1, p4}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p1, p4}, Landroid/view/View;->setScaleY(F)V

    :cond_6
    :goto_1
    return-void
.end method

.method public final preHide()V
    .locals 8

    const-string v0, "preHide"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lr9/n;->i:Ly9/b;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ly9/b;->a(Z)V

    iget-object p0, p0, Lr9/n;->k:Lf9/k2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lf9/j2;

    const/4 v0, 0x0

    invoke-direct {v5, p0, v0}, Lf9/j2;-><init>(Lf9/k2;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-boolean v0, p0, Lf9/k2;->d:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lf9/k2;->a:Landroid/content/Context;

    const-string v2, "pref_default"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "key_oem_pregrant_visible_count"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    iget v6, p0, Lf9/k2;->c:I

    if-ge v4, v6, :cond_0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    add-int/2addr v4, v1

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    iput-boolean v3, p0, Lf9/k2;->d:Z

    :cond_1
    return-void
.end method

.method public final preShown(Z)V
    .locals 2

    iget v0, p0, Lr9/n;->J:I

    invoke-static {v0}, Li4/e;->C(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "preShown "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    iput-object v0, p0, Lr9/n;->z:Lcom/honeyspace/sdk/HoneyScreen$Name;

    iput-boolean p1, p0, Lr9/n;->A:Z

    invoke-virtual {p0}, Lr9/n;->o()Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x96

    iget-object p1, p0, Lr9/n;->i:Ly9/b;

    invoke-virtual {p1, v0, v1}, Ly9/b;->c(J)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lr9/n;->p()V

    :cond_1
    :goto_0
    iget p1, p0, Lr9/n;->J:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lr9/n;->t:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "IsNewDex"

    invoke-static {p1, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-ne p1, v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0, v0}, Lr9/n;->q(Z)V

    invoke-virtual {p0}, Lr9/n;->a()V

    :cond_3
    return-void
.end method

.method public final q(Z)V
    .locals 2

    iget v0, p0, Lr9/n;->J:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    iput p1, p0, Lr9/n;->J:I

    :cond_1
    iget p1, p0, Lr9/n;->J:I

    iget-object p0, p0, Lr9/n;->q:Lr9/q;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "deviceMode"

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    iput p1, p0, Lr9/q;->o:I

    iget-object p0, p0, Lr9/q;->h:Ls9/p0;

    invoke-virtual {p0, p1}, Ls9/p0;->a(I)V

    return-void
.end method

.method public final setCurrentHoneyState(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lr9/n;->w:Lcom/honeyspace/sdk/HoneyState;

    return-void
.end method

.method public final show(Lcom/honeyspace/sdk/HoneyState;ZLum/f;)V
    .locals 3

    const-string p3, "honeyState"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lr9/n;->k()Z

    move-result p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "show "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    if-eqz p2, :cond_8

    iget-object p1, p0, Lr9/n;->t:Lcom/honeyspace/sdk/HoneySharedData;

    const-string p2, "IsNewDex"

    invoke-static {p1, p2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-ne p1, p2, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, p3

    :goto_0
    invoke-virtual {p0, p1}, Lr9/n;->q(Z)V

    invoke-virtual {p0}, Lr9/n;->a()V

    iget p1, p0, Lr9/n;->J:I

    invoke-static {p1}, Li4/e;->C(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lr9/n;->g()Le9/d;

    move-result-object p1

    invoke-virtual {p0}, Lr9/n;->k()Z

    move-result v0

    iget-object v1, p0, Lr9/n;->G:Ljava/lang/Runnable;

    const-string v2, "closeable"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iput-object v1, p1, Le9/d;->a:Ljava/lang/Runnable;

    iget-object v0, p1, Le9/d;->b:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    iput-object v2, p1, Le9/d;->b:Ljava/lang/Runnable;

    goto :goto_1

    :cond_2
    iput-object v1, p1, Le9/d;->b:Ljava/lang/Runnable;

    iget-object v0, p1, Le9/d;->a:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_3
    iput-object v2, p1, Le9/d;->a:Ljava/lang/Runnable;

    :goto_1
    invoke-virtual {p0}, Lr9/n;->n()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p0, p0, Lr9/n;->r:Lba/e;

    if-eqz p0, :cond_4

    iput-boolean p2, p0, Lba/e;->j:Z

    invoke-virtual {p0}, Lba/e;->a()V

    invoke-virtual {p0, p3}, Lba/e;->d(Z)Z

    invoke-virtual {p0, p2}, Lba/e;->c(Z)V

    :cond_4
    return-void

    :cond_5
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result p1

    xor-int/2addr p1, p2

    sget-object p2, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->INSTANCE:Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultHome(Landroid/content/Context;)Z

    move-result p2

    and-int/2addr p1, p2

    iget-object p2, p0, Lr9/n;->q:Lr9/q;

    invoke-virtual {p2, p1}, Lr9/q;->b(Z)V

    invoke-virtual {p0}, Lr9/n;->l()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "hideFreeFormButton()"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_6

    move-object v2, p1

    check-cast v2, Landroid/app/Activity;

    :cond_6
    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    const-string p3, "semAddExtensionFlags(SEM_EXTENSION_FLAG_FORCE_HIDE_FLOATING_MULTIWINDOW)"

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/high16 p3, 0x4000000

    invoke-virtual {p2, p3}, Landroid/view/WindowManager$LayoutParams;->semAddExtensionFlags(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_7
    sget-object p1, Li9/c;->e:Li9/c;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p3, "context"

    invoke-static {p2, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p3, p0, Lr9/n;->l:Lf9/t0;

    const-string v0, "preferenceManager"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lr9/n;->m:Lf9/p1;

    const-string v0, "searchableManager"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroidx/emoji2/text/l;

    const/4 v1, 0x3

    invoke-direct {v0, p2, p3, v1, p0}, Landroidx/emoji2/text/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/common/log/LoggingThread;->launchLogging(Ljava/lang/Runnable;)V

    :cond_8
    return-void
.end method

.method public final updateData(Lcom/honeyspace/sdk/HoneyData;)V
    .locals 1

    const-string v0, "honeyData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    const-string p0, "SearchHoneyPot"

    const-string p1, "updateData"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
