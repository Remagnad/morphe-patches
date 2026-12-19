.class public final Lhc/x1;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final h:Lcom/honeyspace/sdk/HoneySharedData;

.field public final i:Ljava/lang/String;

.field public final j:Landroidx/lifecycle/ViewModelLazy;

.field public final k:Lmm/j;

.field public final l:Landroidx/lifecycle/MutableLiveData;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 22
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "context"

    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "quickOptionUtil"

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "honeySharedData"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_POT_PARENT:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    invoke-direct {v0, v1, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;)V

    iput-object v2, v0, Lhc/x1;->e:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object v3, v0, Lhc/x1;->h:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v2, "MoreTaskPot"

    iput-object v2, v0, Lhc/x1;->i:Ljava/lang/String;

    new-instance v6, Lhc/w1;

    invoke-direct {v6, v0}, Lhc/w1;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v5, Lr9/l;

    const/16 v2, 0xb

    invoke-direct {v5, v0, v2}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance v2, Landroidx/lifecycle/ViewModelLazy;

    const-class v3, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    invoke-static {v3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v4

    const/4 v7, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v9}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v2, v0, Lhc/x1;->j:Landroidx/lifecycle/ViewModelLazy;

    new-instance v2, Lhc/c;

    const/4 v3, 0x3

    invoke-direct {v2, v3, v0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, v0, Lhc/x1;->k:Lmm/j;

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    new-instance v15, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v3, v15

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f0703fc

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v1, 0x0

    move-object/from16 v21, v15

    move v15, v1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x7ffc

    const/16 v20, 0x0

    invoke-direct/range {v3 .. v20}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    move-object/from16 v1, v21

    invoke-direct {v2, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Lhc/x1;->l:Landroidx/lifecycle/MutableLiveData;

    return-void
.end method


# virtual methods
.method public final createView()Landroid/view/View;
    .locals 7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d00c2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lec/e;

    invoke-virtual {v0, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v1, p0, Lhc/x1;->k:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lhc/u1;

    new-instance v2, Lhc/b;

    iget-object v4, p0, Lhc/x1;->j:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {v4}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->q:Lcc/c;

    iget-object v5, p0, Lhc/x1;->e:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v2, v4, v5, v6}, Lhc/b;-><init>(Lcc/c;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Landroid/content/Context;)V

    iput-object v2, v1, Lhc/u1;->o:Lhc/b;

    iget-object v2, v0, Lec/e;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/MoreTaskRecyclerView;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    new-instance v1, Landroidx/recyclerview/widget/r;

    invoke-direct {v1}, Landroidx/recyclerview/widget/r;-><init>()V

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/t1;)V

    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    const/4 v4, 0x1

    invoke-direct {v1, v4, v4, v4}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(IIZ)V

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    new-instance v1, Landroidx/recyclerview/widget/z;

    invoke-direct {v1, v4, v0}, Landroidx/recyclerview/widget/z;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/c2;)V

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_REALTIME_BLUR()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Landroid/view/SemBlurInfo$Builder;

    invoke-direct {v1, v3}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0b00c5

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/SemBlurInfo$Builder;->setRadius(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0602f7

    invoke-static {v3, v4}, Ln0/g;->b(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/SemBlurInfo$Builder;->setBackgroundColor(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v3, 0x7f0703ff

    invoke-virtual {p0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    invoke-virtual {v1, p0}, Landroid/view/SemBlurInfo$Builder;->setBackgroundCornerRadius(F)Landroid/view/SemBlurInfo$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object p0

    const-string v1, "Builder(SemBlurInfo.BLUR\u2026\n                .build()"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Landroid/view/ViewGroup;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    :cond_0
    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p0

    const-string v0, "root"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhc/x1;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final onViewCreated()V
    .locals 4

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onViewCreated()V

    iget-object v0, p0, Lhc/x1;->j:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {v0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->B:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->E:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v2, Lhc/v1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lhc/v1;-><init>(Lhc/x1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->flowCombine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method
