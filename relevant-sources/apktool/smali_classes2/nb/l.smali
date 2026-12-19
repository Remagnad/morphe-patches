.class public final Lnb/l;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/sdk/HoneySharedData;

.field public final h:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final i:Ljava/lang/String;

.field public j:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

.field public k:Lnb/f;

.field public final l:Landroidx/lifecycle/ViewModelLazy;

.field public m:Lob/b;

.field public final n:Landroidx/recyclerview/widget/r;

.field public final o:Lnb/h;

.field public taskbarTips:Lcom/honeyspace/ui/common/tips/TaskbarTips;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 7
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lnb/l;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lnb/l;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string p2, "HistoryPot"

    iput-object p2, p0, Lnb/l;->i:Ljava/lang/String;

    new-instance v3, Lnb/k;

    invoke-direct {v3, p0}, Lnb/k;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v2, Lr9/l;

    const/4 p2, 0x7

    invoke-direct {v2, p0, p2}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance p2, Landroidx/lifecycle/ViewModelLazy;

    const-class p3, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    invoke-static {p3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v6}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lnb/l;->l:Landroidx/lifecycle/ViewModelLazy;

    new-instance p2, Landroidx/recyclerview/widget/r;

    invoke-direct {p2}, Landroidx/recyclerview/widget/r;-><init>()V

    iput-object p2, p0, Lnb/l;->n:Landroidx/recyclerview/widget/r;

    new-instance p2, Lnb/h;

    invoke-direct {p2, p0, p1}, Lnb/h;-><init>(Lnb/l;Landroid/content/Context;)V

    iput-object p2, p0, Lnb/l;->o:Lnb/h;

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;
    .locals 0

    iget-object p0, p0, Lnb/l;->l:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    return-object p0
.end method

.method public final changeState(Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 6

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$WidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$WidgetList;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Grid;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    :goto_1
    if-eqz v0, :cond_2

    move p1, v1

    goto :goto_2

    :cond_2
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$OpenFolder;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    :goto_2
    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const-string v5, "recyclerView"

    if-eqz p1, :cond_6

    iget-object p1, p0, Lnb/l;->j:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p1

    cmpg-float p1, p1, v2

    if-nez p1, :cond_3

    move p1, v1

    goto :goto_3

    :cond_3
    move p1, v3

    :goto_3
    if-nez p1, :cond_9

    iget-object p1, p0, Lnb/l;->j:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

    if-eqz p1, :cond_4

    mul-float/2addr p2, v4

    sub-float/2addr v4, p2

    invoke-virtual {p1, v4}, Landroid/view/View;->setAlpha(F)V

    goto :goto_5

    :cond_4
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_6
    iget-object p1, p0, Lnb/l;->j:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p1

    cmpg-float p1, p1, v4

    if-nez p1, :cond_7

    move p1, v1

    goto :goto_4

    :cond_7
    move p1, v3

    :goto_4
    if-nez p1, :cond_9

    iget-object p1, p0, Lnb/l;->j:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

    if-eqz p1, :cond_8

    mul-float/2addr p2, v4

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_5

    :cond_8
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_9
    :goto_5
    iget-object p0, p0, Lnb/l;->j:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p1

    cmpg-float p1, p1, v2

    if-nez p1, :cond_a

    goto :goto_6

    :cond_a
    move v1, v3

    :goto_6
    if-eqz v1, :cond_b

    const/16 v3, 0x8

    :cond_b
    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_c
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_d
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final createView()Landroid/view/View;
    .locals 11

    new-instance v0, Lob/b;

    invoke-direct {v0}, Lob/b;-><init>()V

    iput-object v0, p0, Lnb/l;->m:Lob/b;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d0085

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lkb/a;

    new-instance v1, Lnb/f;

    invoke-virtual {p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v4

    iget-object v6, v4, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v4

    iget-object v7, v4, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->w:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v4

    iget-object v8, v4, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->u:Landroidx/lifecycle/MutableLiveData;

    iget-object v9, p0, Lnb/l;->o:Lnb/h;

    iget-object v10, p0, Lnb/l;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    move-object v4, v1

    move-object v5, p0

    invoke-direct/range {v4 .. v10}, Lnb/f;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Landroidx/lifecycle/MutableLiveData;Lkotlinx/coroutines/flow/MutableStateFlow;Landroidx/lifecycle/MutableLiveData;Lnb/h;Lcom/honeyspace/sdk/HoneySystemSource;)V

    iget-object v4, v0, Lkb/a;->e:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

    invoke-virtual {v4, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    new-instance v4, Lcom/honeyspace/ui/honeypots/history/presentation/LinearLayoutManagerWrapper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    invoke-direct {v4}, Lcom/honeyspace/ui/honeypots/history/presentation/LinearLayoutManagerWrapper;-><init>()V

    iget-object v5, v0, Lkb/a;->e:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

    invoke-virtual {v5, v4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    invoke-virtual {v5, v3}, Landroid/view/View;->setFocusable(I)V

    iput-object v5, p0, Lnb/l;->j:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

    const/4 v3, 0x5

    invoke-virtual {v5, v3}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    iput-object v1, p0, Lnb/l;->k:Lnb/f;

    invoke-virtual {v0, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->s:Landroidx/lifecycle/MutableLiveData;

    new-instance v4, La2/c;

    const/16 v5, 0x16

    invoke-direct {v4, v5, p0, v0}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lcom/honeyspace/ui/common/d;

    const/4 v6, 0x4

    invoke-direct {v5, v6, v4}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v3, p0, v5}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual {p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->G:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v4, Lnb/j;

    invoke-direct {v4, p0, v1, v2}, Lnb/j;-><init>(Lnb/l;Lnb/f;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p0

    const-string v0, "root"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lnb/l;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final onDestroy()V
    .locals 1

    invoke-virtual {p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->s:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onDestroy()V

    return-void
.end method

.method public final refresh(I)V
    .locals 10

    invoke-virtual {p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->r:Landroidx/lifecycle/MutableLiveData;

    new-instance v2, Lpb/g;

    const-string v3, "Update"

    invoke-direct {v2, v3}, Lpb/g;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lpb/k;

    const/4 v1, 0x0

    invoke-direct {v7, v0, v1}, Lpb/k;-><init>(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->refresh(I)V

    goto :goto_2

    :cond_3
    return-void
.end method

.method public final updateData(Lcom/honeyspace/sdk/HoneyData;)V
    .locals 24

    move-object/from16 v0, p0

    const-string v1, "honeyData"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_a

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move v6, v3

    const/4 v5, 0x1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "updateData iconSize = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", itemWidth = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual/range {p0 .. p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v15, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v5, v15

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object/from16 v23, v15

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x7ffc

    const/16 v22, 0x0

    invoke-direct/range {v5 .. v22}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    move-object/from16 v5, v23

    invoke-virtual {v4, v5}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->w:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    const/4 v11, 0x0

    const-string v5, "historyAdapter"

    if-eq v4, v1, :cond_3

    invoke-virtual/range {p0 .. p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->w:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v4, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, Lnb/l;->k:Lnb/f;

    if-eqz v1, :cond_2

    iget-object v4, v1, Lnb/f;->o:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lnb/b;

    iget-object v6, v6, Lnb/b;->h:Lcom/honeyspace/sdk/Honey;

    if-eqz v6, :cond_0

    invoke-interface {v6}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    goto :goto_1

    :cond_0
    move-object v6, v11

    :goto_1
    if-nez v6, :cond_1

    goto :goto_0

    :cond_1
    iget-object v7, v1, Lnb/f;->j:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    iput v7, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_0

    :cond_2
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v11

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->b()I

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual/range {p0 .. p0}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v1

    const-wide/16 v6, 0x0

    const/4 v4, 0x3

    invoke-static {v1, v6, v7, v11, v4}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->e(Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;JLjava/lang/String;I)V

    :cond_4
    iget-object v1, v0, Lnb/l;->k:Lnb/f;

    if-eqz v1, :cond_9

    iget-object v4, v1, Lnb/f;->o:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lnb/b;

    iget-object v5, v7, Lnb/b;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    instance-of v6, v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v6, :cond_6

    sget-object v5, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    iget-object v6, v1, Lnb/f;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v8, v7, Lnb/b;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v9, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v8, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    move-result-object v8

    if-eqz v8, :cond_5

    iget-object v5, v7, Lnb/b;->h:Lcom/honeyspace/sdk/Honey;

    if-eqz v5, :cond_5

    invoke-interface {v5}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_5

    instance-of v6, v5, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v6, :cond_5

    invoke-static {v5}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Lnb/d;

    const/4 v10, 0x0

    move-object v5, v15

    move-object v6, v1

    move v9, v3

    invoke-direct/range {v5 .. v10}, Lnb/d;-><init>(Lnb/f;Lnb/b;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;ILkotlin/coroutines/Continuation;)V

    const/16 v16, 0x3

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    :cond_6
    if-eqz v5, :cond_7

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx0/h;

    goto :goto_3

    :cond_7
    move-object v5, v11

    :goto_3
    instance-of v6, v5, Lcom/honeyspace/ui/common/iconview/IconSupplier;

    if-eqz v6, :cond_8

    check-cast v5, Lcom/honeyspace/ui/common/iconview/IconSupplier;

    goto :goto_4

    :cond_8
    move-object v5, v11

    :goto_4
    if-eqz v5, :cond_5

    invoke-interface {v5, v3}, Lcom/honeyspace/ui/common/iconview/IconSupplier;->updateIconSize(I)V

    goto :goto_2

    :cond_9
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v11

    :cond_a
    invoke-super/range {p0 .. p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    return-void
.end method
