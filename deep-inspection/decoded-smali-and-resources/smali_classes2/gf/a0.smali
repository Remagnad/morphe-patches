.class public final Lgf/a0;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnUnhandledKeyEventListener;


# instance fields
.field public final e:Lcom/honeyspace/common/log/SALogging;

.field public final h:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field public honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Ljava/lang/String;

.field public final j:Landroidx/lifecycle/ViewModelLazy;

.field public final k:Landroidx/lifecycle/ViewModelLazy;

.field public final l:Landroidx/lifecycle/ViewModelLazy;

.field public m:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

.field public n:Lgf/h;

.field public o:Lef/e0;

.field public p:Lef/g0;

.field public q:Lgf/f;

.field public r:Lef/g;

.field public final s:Lgf/u;

.field public final t:Landroidx/picker/widget/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 21
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "context"

    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "saLogging"

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "taskbarUtil"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_POT:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    invoke-direct {v0, v1, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;)V

    iput-object v2, v0, Lgf/a0;->e:Lcom/honeyspace/common/log/SALogging;

    iput-object v3, v0, Lgf/a0;->h:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    const-string v2, "WidgetListPot"

    iput-object v2, v0, Lgf/a0;->i:Ljava/lang/String;

    new-instance v6, Lgf/y;

    invoke-direct {v6, v0}, Lgf/y;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v5, Lr9/l;

    const/16 v2, 0x16

    invoke-direct {v5, v0, v2}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance v2, Landroidx/lifecycle/ViewModelLazy;

    const-class v3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-static {v3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v4

    const/4 v11, 0x0

    const/16 v12, 0x8

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v9}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v2, v0, Lgf/a0;->j:Landroidx/lifecycle/ViewModelLazy;

    new-instance v2, Lgf/z;

    invoke-direct {v2, v0}, Lgf/z;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v3, Lr9/l;

    const/16 v4, 0x17

    invoke-direct {v3, v0, v4}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance v4, Landroidx/lifecycle/ViewModelLazy;

    const-class v5, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    invoke-static {v5}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v15

    const/16 v18, 0x0

    const/16 v19, 0x8

    const/16 v20, 0x0

    move-object v14, v4

    move-object/from16 v16, v3

    move-object/from16 v17, v2

    invoke-direct/range {v14 .. v20}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v4, v0, Lgf/a0;->k:Landroidx/lifecycle/ViewModelLazy;

    new-instance v10, Lgf/x;

    invoke-direct {v10, v0}, Lgf/x;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    new-instance v9, Lka/r1;

    const/4 v2, 0x5

    invoke-direct {v9, v0, v2}, Lka/r1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;I)V

    new-instance v2, Landroidx/lifecycle/ViewModelLazy;

    const-class v3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    invoke-static {v3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v8

    move-object v7, v2

    invoke-direct/range {v7 .. v13}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v2, v0, Lgf/a0;->l:Landroidx/lifecycle/ViewModelLazy;

    new-instance v2, Lgf/u;

    const/4 v3, 0x3

    invoke-direct {v2, v0, v3}, Lgf/u;-><init>(Lgf/a0;I)V

    iput-object v2, v0, Lgf/a0;->s:Lgf/u;

    new-instance v2, Landroidx/picker/widget/f;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v0, v1}, Landroidx/picker/widget/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v2, v0, Lgf/a0;->t:Landroidx/picker/widget/f;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;)Lmm/n;
    .locals 10

    iget-object v0, p0, Lgf/a0;->r:Lef/g;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "doOnAddWidgetLoaded: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lgf/a0;->e()Lgf/f;

    move-result-object v6

    iget-object v2, v0, Lef/g;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/AddWidgetView;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, v2, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/AddWidgetView;->h:Lef/g;

    iget-object v3, v0, Lef/g;->m:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    const/4 v4, 0x0

    iget-object v5, v0, Lef/g;->k:Lef/c;

    if-eqz v3, :cond_0

    iget-object v3, v5, Lef/c;->h:Lef/u;

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v3, v7}, Lef/u;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/widget/WidgetListData;

    iget-object v7, v5, Lef/c;->i:Lef/w;

    invoke-virtual {v7, v3}, Lef/w;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/widget/WidgetListData;

    iget-object v7, v5, Lef/c;->e:Lef/s;

    invoke-virtual {v7, v3}, Lef/s;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    :cond_0
    const-string v3, "addWidgetPotBinding.addW\u2026stData[0]\n        }\n    }"

    invoke-static {v5, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Lef/g;->l:Lef/e;

    iget-object v5, v3, Lef/e;->e:Lef/i;

    iget-object v7, v0, Lef/g;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    move-object v8, v5

    check-cast v8, Lef/j;

    iput-object v7, v8, Lef/i;->h:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iget-object v7, v0, Lef/g;->m:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {v5, v7}, Lef/i;->c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    iget-object v5, v3, Lef/e;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iget-object v7, v3, Lef/e;->e:Lef/i;

    const-string v3, "this.listExpand"

    invoke-static {v7, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x0

    new-instance v9, Lgf/a;

    invoke-direct {v9, v4, v2}, Lgf/a;-><init>(ILjava/lang/Object;)V

    move-object v3, v5

    move-object v4, p1

    move-object v5, v7

    move v7, v8

    move-object v8, v9

    invoke-virtual/range {v3 .. v8}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->c(Ljava/util/ArrayList;Lef/i;Lgf/f;ILum/a;)V

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    if-eqz p0, :cond_1

    iget-object p1, v0, Lef/g;->i:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->x(Landroid/view/ViewGroup;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object p1

    iget-object p0, p0, Lff/d;->i:Lff/a;

    iget v0, p0, Lff/a;->e:I

    iget p0, p0, Lff/a;->u:I

    invoke-virtual {p1, p0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->C(I)V

    sget-object v1, Lmm/n;->a:Lmm/n;

    :cond_1
    return-object v1

    :cond_2
    const-string p0, "addWidgetViewBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final b(Ljava/util/ArrayList;)Lgf/h;
    .locals 3

    iget-object v0, p0, Lgf/a0;->m:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "doOnListLoaded: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lgf/a0;->h(Ljava/util/ArrayList;)Lgf/h;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "listRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;
    .locals 0

    iget-object p0, p0, Lgf/a0;->j:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    return-object p0
.end method

.method public final changeState(Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 5

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lcom/honeyspace/sdk/WidgetListMode;

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->z:Landroidx/lifecycle/MutableLiveData;

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->B:Landroidx/lifecycle/MutableLiveData;

    const v3, 0x3ecccccc    # 0.39999998f

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    const p0, 0x3f19999a    # 0.6f

    mul-float/2addr v3, p2

    add-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    mul-float/2addr p2, v4

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    instance-of p1, p1, Lcom/honeyspace/sdk/AddWidgetMode;

    if-eqz p1, :cond_1

    mul-float/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    const/high16 p1, 0x42c80000    # 100.0f

    mul-float/2addr p2, p1

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->D:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    mul-float/2addr v3, p2

    sub-float p0, v4, v3

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    mul-float/2addr p2, v4

    sub-float/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public final createView()Landroid/view/View;
    .locals 22

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createView itemId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v1

    iget-object v2, v0, Lgf/a0;->k:Landroidx/lifecycle/ViewModelLazy;

    iget-object v3, v0, Lgf/a0;->h:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v1, :cond_8

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lcom/honeyspace/ui/common/data/WidgetListOption;

    if-eqz v7, :cond_0

    check-cast v6, Lcom/honeyspace/ui/common/data/WidgetListOption;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/data/WidgetListOption;->getState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v6

    instance-of v6, v6, Lcom/honeyspace/sdk/AddWidgetMode;

    if-eqz v6, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v6, 0x7f0d0016

    invoke-static {v1, v6, v5, v4}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Lef/g;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lcom/honeyspace/ui/common/data/WidgetListOption;

    if-eqz v7, :cond_1

    check-cast v6, Lcom/honeyspace/ui/common/data/WidgetListOption;

    invoke-virtual {v0, v6}, Lgf/a0;->i(Lcom/honeyspace/ui/common/data/WidgetListOption;)V

    goto :goto_0

    :cond_2
    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v4

    new-instance v6, Lff/d;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->e()Z

    move-result v8

    invoke-direct {v6, v7, v8, v3}, Lff/d;-><init>(Landroid/content/Context;ZLcom/honeyspace/ui/common/util/TaskbarUtil;)V

    iput-object v6, v4, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    iget-object v3, v4, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->r:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v3

    iget-boolean v3, v3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->h:Z

    if-nez v3, :cond_3

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->f()V

    goto :goto_1

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->n:Lcom/honeyspace/ui/common/data/WidgetListOption;

    if-eqz v3, :cond_4

    invoke-virtual {v0, v3}, Lgf/a0;->i(Lcom/honeyspace/ui/common/data/WidgetListOption;)V

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->g(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;)V

    :goto_1
    iget-object v3, v1, Lef/g;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/AddWidgetView;

    invoke-virtual {v3, v0}, Landroid/view/View;->addOnUnhandledKeyEventListener(Landroid/view/View$OnUnhandledKeyEventListener;)V

    iput-object v1, v0, Lgf/a0;->r:Lef/g;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setRootView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v3

    invoke-virtual {v1, v3}, Lef/g;->c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    invoke-interface {v2}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    move-object v3, v1

    check-cast v3, Lef/h;

    iput-object v2, v3, Lef/g;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    invoke-virtual {v1, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->r:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    if-eqz v2, :cond_5

    invoke-virtual {v0, v2}, Lgf/a0;->a(Ljava/util/ArrayList;)Lmm/n;

    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v2

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    goto :goto_2

    :cond_6
    new-instance v2, Lgf/s;

    invoke-direct {v2, v1, v0, v5}, Lgf/s;-><init>(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;Lgf/a0;Lkotlin/coroutines/Continuation;)V

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->r:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :goto_2
    iget-object v0, v0, Lgf/a0;->r:Lef/g;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "addWidgetViewBinding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_7
    const-string v0, "addWidgetViewBinding"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_8
    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    iget-boolean v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->p:Z

    const/16 v6, 0x1b

    const/16 v7, 0x19

    const/4 v8, 0x1

    const-string v9, "bindingPool"

    const-string v10, "listRecyclerView"

    const-string v11, "searchBar"

    const-string v12, "loading: "

    if-eqz v1, :cond_10

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v13, 0x7f0d023e

    invoke-static {v1, v13, v5, v4}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Lef/g0;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v13

    invoke-virtual {v13}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v13

    if-eqz v13, :cond_a

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_9
    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    instance-of v15, v14, Lcom/honeyspace/ui/common/data/WidgetListOption;

    if-eqz v15, :cond_9

    check-cast v14, Lcom/honeyspace/ui/common/data/WidgetListOption;

    invoke-virtual {v0, v14}, Lgf/a0;->i(Lcom/honeyspace/ui/common/data/WidgetListOption;)V

    goto :goto_3

    :cond_a
    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v13

    new-instance v14, Lff/d;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-virtual {v13}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->e()Z

    move-result v5

    invoke-direct {v14, v15, v5, v3}, Lff/d;-><init>(Landroid/content/Context;ZLcom/honeyspace/ui/common/util/TaskbarUtil;)V

    iput-object v14, v13, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    iget-object v3, v13, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->r:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v13, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v3

    iget-boolean v3, v3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->h:Z

    if-nez v3, :cond_b

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->f()V

    goto :goto_4

    :cond_b
    invoke-virtual/range {p0 .. p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->n:Lcom/honeyspace/ui/common/data/WidgetListOption;

    if-eqz v3, :cond_c

    invoke-virtual {v0, v3}, Lgf/a0;->i(Lcom/honeyspace/ui/common/data/WidgetListOption;)V

    :cond_c
    invoke-virtual/range {p0 .. p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v3

    invoke-virtual {v13, v3}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->g(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;)V

    :goto_4
    iget-object v3, v1, Lef/g0;->m:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/WidgetListContainer;

    invoke-virtual {v3, v0}, Landroid/view/View;->addOnUnhandledKeyEventListener(Landroid/view/View$OnUnhandledKeyEventListener;)V

    iput-object v1, v0, Lgf/a0;->p:Lef/g0;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setRootView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v3

    invoke-virtual {v1, v3}, Lef/g0;->c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    invoke-interface {v2}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    move-object v3, v1

    check-cast v3, Lef/h0;

    iput-object v2, v3, Lef/g0;->o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iget-object v2, v1, Lef/g0;->i:Lef/i0;

    invoke-static {v2, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lgf/a0;->f(Lef/i0;)V

    invoke-virtual {v1, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v1, v1, Lef/g0;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

    invoke-static {v1, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lgf/a0;->m:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->e()Lgf/f;

    move-result-object v2

    iput-object v2, v0, Lgf/a0;->q:Lgf/f;

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    new-instance v3, Lgf/u;

    invoke-direct {v3, v0, v8}, Lgf/u;-><init>(Lgf/a0;I)V

    new-instance v5, Lcom/honeyspace/ui/common/d;

    invoke-direct {v5, v7, v3}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v2, v0, v5}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    new-instance v3, Lgf/u;

    invoke-direct {v3, v0, v4}, Lgf/u;-><init>(Lgf/a0;I)V

    new-instance v4, Lcom/honeyspace/ui/common/d;

    invoke-direct {v4, v6, v3}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v2, v0, v4}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    new-instance v2, Lgf/q;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v0, Lgf/a0;->p:Lef/g0;

    const-string v5, "listViewBindingTablet"

    if-eqz v4, :cond_f

    iget-object v6, v0, Lgf/a0;->q:Lgf/f;

    if-eqz v6, :cond_e

    invoke-direct {v2, v3, v4, v6}, Lgf/q;-><init>(Ljava/util/ArrayList;Lef/g0;Lgf/f;)V

    iput-object v2, v0, Lgf/a0;->n:Lgf/h;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->g()V

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->x:Landroidx/lifecycle/MutableLiveData;

    new-instance v2, Lgf/u;

    const/4 v3, 0x2

    invoke-direct {v2, v0, v3}, Lgf/u;-><init>(Lgf/a0;I)V

    new-instance v3, Lcom/honeyspace/ui/common/d;

    const/16 v4, 0x1a

    invoke-direct {v3, v4, v2}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v1, v0, v3}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    iget-object v0, v0, Lgf/a0;->p:Lef/g0;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "listViewBindingTablet.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_d
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_e
    const/4 v1, 0x0

    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_f
    const/4 v1, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_10
    move-object v1, v5

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v5

    const v13, 0x7f0d023d

    invoke-static {v5, v13, v1, v4}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v5

    check-cast v5, Lef/e0;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_12

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_12

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    instance-of v14, v13, Lcom/honeyspace/ui/common/data/WidgetListOption;

    if-eqz v14, :cond_11

    check-cast v13, Lcom/honeyspace/ui/common/data/WidgetListOption;

    invoke-virtual {v0, v13}, Lgf/a0;->i(Lcom/honeyspace/ui/common/data/WidgetListOption;)V

    goto :goto_5

    :cond_12
    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    new-instance v13, Lff/d;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->e()Z

    move-result v15

    invoke-direct {v13, v14, v15, v3}, Lff/d;-><init>(Landroid/content/Context;ZLcom/honeyspace/ui/common/util/TaskbarUtil;)V

    iput-object v13, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->r:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v3

    iget-boolean v3, v3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->h:Z

    if-nez v3, :cond_13

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->f()V

    goto :goto_6

    :cond_13
    invoke-virtual/range {p0 .. p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->n:Lcom/honeyspace/ui/common/data/WidgetListOption;

    if-eqz v3, :cond_14

    invoke-virtual {v0, v3}, Lgf/a0;->i(Lcom/honeyspace/ui/common/data/WidgetListOption;)V

    :cond_14
    invoke-virtual/range {p0 .. p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->g(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;)V

    :goto_6
    iget-object v1, v5, Lef/e0;->j:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/WidgetListContainer;

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnUnhandledKeyEventListener(Landroid/view/View$OnUnhandledKeyEventListener;)V

    iput-object v5, v0, Lgf/a0;->o:Lef/e0;

    invoke-virtual {v5}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setRootView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    invoke-virtual {v5, v1}, Lef/e0;->c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    invoke-interface {v2}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    move-object v2, v5

    check-cast v2, Lef/f0;

    iput-object v1, v2, Lef/e0;->l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iget-object v1, v5, Lef/e0;->i:Lef/i0;

    invoke-static {v1, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lgf/a0;->f(Lef/i0;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    new-instance v1, Lgf/w;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lgf/w;-><init>(Lgf/a0;Lkotlin/coroutines/Continuation;)V

    const/16 v20, 0x3

    const/16 v21, 0x0

    move-object/from16 v19, v1

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v5, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v1, v5, Lef/e0;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

    invoke-static {v1, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lgf/a0;->m:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->e()Lgf/f;

    move-result-object v2

    iput-object v2, v0, Lgf/a0;->q:Lgf/f;

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    new-instance v3, Lgf/u;

    invoke-direct {v3, v0, v8}, Lgf/u;-><init>(Lgf/a0;I)V

    new-instance v5, Lcom/honeyspace/ui/common/d;

    invoke-direct {v5, v7, v3}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v2, v0, v5}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    new-instance v3, Lgf/u;

    invoke-direct {v3, v0, v4}, Lgf/u;-><init>(Lgf/a0;I)V

    new-instance v4, Lcom/honeyspace/ui/common/d;

    invoke-direct {v4, v6, v3}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v2, v0, v4}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    new-instance v2, Lgf/p;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v0, Lgf/a0;->o:Lef/e0;

    const-string v5, "listViewBinding"

    if-eqz v4, :cond_17

    iget-object v6, v0, Lgf/a0;->q:Lgf/f;

    if-eqz v6, :cond_16

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v2, v3, v4, v6, v7}, Lgf/p;-><init>(Ljava/util/ArrayList;Lef/e0;Lgf/f;Landroid/content/Context;)V

    iput-object v2, v0, Lgf/a0;->n:Lgf/h;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    invoke-virtual/range {p0 .. p0}, Lgf/a0;->g()V

    iget-object v0, v0, Lgf/a0;->o:Lef/e0;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "listViewBinding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_7
    return-object v0

    :cond_15
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_16
    const/4 v0, 0x0

    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_17
    const/4 v0, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;
    .locals 0

    iget-object p0, p0, Lgf/a0;->l:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    return-object p0
.end method

.method public final doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 7

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->j:Lcom/honeyspace/sdk/HoneyState;

    instance-of v0, p1, Lcom/honeyspace/sdk/WidgetListMode;

    if-nez v0, :cond_0

    instance-of v0, p1, Lcom/honeyspace/sdk/AddWidgetMode;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->a()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lgf/a0;->onDestroy()V

    goto :goto_2

    :cond_0
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$EditStackWidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$EditStackWidgetList;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$CreateStackWidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$CreateStackWidgetList;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_1
    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p1

    iget p1, p1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->G:I

    const/4 v0, 0x1

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ge p1, v1, :cond_2

    move p1, v0

    goto :goto_0

    :cond_2
    move p1, v2

    :goto_0
    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p1

    const v3, 0x7f1303b9

    invoke-static {p1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p0

    iget p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->G:I

    if-ge p1, v1, :cond_3

    goto :goto_1

    :cond_3
    move v0, v2

    :goto_1
    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lhf/p;

    const/4 p1, 0x0

    invoke-direct {v4, p0, p1}, Lhf/p;-><init>(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_5
    :goto_2
    return-void
.end method

.method public final doOnStateChangeStart(Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 0

    const-string p2, "honeyState"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p1, Lcom/honeyspace/sdk/WidgetListMode;

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p2

    iget-object p1, p1, Lff/d;->i:Lff/a;

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iget p3, p1, Lff/b;->c:I

    int-to-float p3, p3

    const/high16 p4, 0x3f800000    # 1.0f

    mul-float/2addr p3, p4

    invoke-virtual {p2, p3}, Landroid/view/View;->setPivotY(F)V

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    iget p1, p1, Lff/b;->b:I

    int-to-float p1, p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    invoke-virtual {p0, p1}, Landroid/view/View;->setPivotX(F)V

    goto :goto_1

    :cond_2
    sget-object p1, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->hideKeyboard(Landroid/content/Context;Landroid/view/View;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final e()Lgf/f;
    .locals 8

    new-instance v0, Lgf/f;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lgf/f;-><init>(Landroid/view/LayoutInflater;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v2, v0, Lgf/f;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lgf/e;

    const/4 p0, 0x0

    const/4 v1, 0x5

    invoke-direct {v5, v1, v0, p0}, Lgf/e;-><init>(ILgf/f;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v0
.end method

.method public final f(Lef/i0;)V
    .locals 9

    iget-object v0, p0, Lgf/a0;->honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;

    if-eqz v0, :cond_0

    iget-object v1, p1, Lef/i0;->j:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;->setSystemController(Lcom/honeyspace/sdk/HoneySystemController;)V

    iget-object v0, p0, Lgf/a0;->s:Lgf/u;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;->setResultCallback(Lum/c;)V

    sget-object v2, Lcom/honeyspace/ui/common/util/EditTitleFilter;->INSTANCE:Lcom/honeyspace/ui/common/util/EditTitleFilter;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object p1, p1, Lef/i0;->i:Landroid/widget/EditText;

    const-string v0, "searchEdit"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v5, 0x64

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v4, p1

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->getFilter$default(Lcom/honeyspace/ui/common/util/EditTitleFilter;Landroid/content/Context;Landroid/view/View;IZILjava/lang/Object;)[Landroid/text/InputFilter;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    iget-object p0, p0, Lgf/a0;->t:Landroidx/picker/widget/f;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void

    :cond_0
    const-string p0, "honeySystemController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final g()V
    .locals 6

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v0

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->r:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v1, :cond_4

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    if-eqz v1, :cond_3

    invoke-virtual {p0, v1}, Lgf/a0;->b(Ljava/util/ArrayList;)Lgf/h;

    iget v4, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_3

    iget-boolean v5, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->p:Z

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v4, v4, -0x1

    :goto_0
    iget-object v5, p0, Lgf/a0;->n:Lgf/h;

    if-eqz v5, :cond_1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v4

    invoke-virtual {v5, v1, v4}, Lgf/h;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    :cond_1
    iget-object v1, p0, Lgf/a0;->m:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

    if-eqz v1, :cond_2

    new-instance v2, Lgf/r;

    invoke-direct {v2, p0, v0, v3}, Lgf/r;-><init>(Lgf/a0;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :cond_2
    const-string p0, "listRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    goto :goto_2

    :cond_4
    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->o:Lcom/honeyspace/ui/common/data/WidgetListOption;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/data/WidgetListOption;->getLoadSuggestion()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    move v3, v1

    :cond_5
    if-eqz v3, :cond_6

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->t:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lgf/v;

    invoke-direct {v1, p0, v2}, Lgf/v;-><init>(Lgf/a0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_6
    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->r:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lgf/t;

    invoke-direct {v1, p0, v2}, Lgf/t;-><init>(Lgf/a0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :goto_2
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lgf/a0;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Ljava/util/ArrayList;)Lgf/h;
    .locals 5

    iget-object v0, p0, Lgf/a0;->n:Lgf/h;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "refreshWidgetListData: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Lgf/h;->b()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v0}, Lgf/h;->b()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    iget-object p0, p0, Lgf/a0;->m:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    goto :goto_0

    :cond_0
    const-string p0, "listRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    move-object v0, v1

    :goto_0
    return-object v0
.end method

.method public final i(Lcom/honeyspace/ui/common/data/WidgetListOption;)V
    .locals 2

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/data/WidgetListOption;->getState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "<set-?>"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->o:Lcom/honeyspace/ui/common/data/WidgetListOption;

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->o:Lcom/honeyspace/ui/common/data/WidgetListOption;

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->o:Lcom/honeyspace/ui/common/data/WidgetListOption;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setOptionData: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 4

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onDestroy()V

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    instance-of v0, v0, Lcom/honeyspace/sdk/AddWidgetMode;

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->isKeyboardOpen(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->K:Z

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    iget-boolean v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->p:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lgf/a0;->p:Lef/g0;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lef/g0;->i:Lef/i0;

    iget-object v1, v1, Lef/i0;->i:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v1

    goto :goto_0

    :cond_1
    const-string p0, "listViewBindingTablet"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    iget-object v1, p0, Lgf/a0;->o:Lef/e0;

    if-eqz v1, :cond_a

    iget-object v1, v1, Lef/e0;->i:Lef/i0;

    iget-object v1, v1, Lef/i0;->i:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v1

    :goto_0
    iput v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->L:I

    :goto_1
    invoke-virtual {p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v0

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->j:Lcom/honeyspace/sdk/HoneyState;

    instance-of v2, v1, Lcom/honeyspace/sdk/AppScreen$AddWidgetPopupFolder;

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    move v2, v3

    goto :goto_2

    :cond_3
    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    :goto_2
    if-eqz v2, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->a()V

    goto/16 :goto_4

    :cond_4
    instance-of v2, v1, Lcom/honeyspace/sdk/WidgetListMode;

    if-eqz v2, :cond_5

    move v1, v3

    goto :goto_3

    :cond_5
    instance-of v1, v1, Lcom/honeyspace/sdk/AddWidgetMode;

    :goto_3
    if-eqz v1, :cond_9

    invoke-virtual {p0}, Lgf/a0;->d()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    move-result-object v0

    iput-boolean v3, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->h:Z

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    if-eqz v1, :cond_6

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->i:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_6
    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_7

    const-string v1, ""

    :cond_7
    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->k:Ljava/lang/String;

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->r:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->l:Z

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->u:Ljava/util/ArrayList;

    const-string v2, "<set-?>"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->m:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->o:Lcom/honeyspace/ui/common/data/WidgetListOption;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->n:Lcom/honeyspace/ui/common/data/WidgetListOption;

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object v1

    iget v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    iput v1, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->o:I

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p0

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_8

    new-instance v2, Lgf/a;

    invoke-direct {v2, v1, v0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2}, Lgf/a;->invoke()Ljava/lang/Object;

    :cond_8
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->u:Ljava/util/ArrayList;

    new-instance v0, Lgf/a;

    invoke-direct {v0, v1, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0}, Lgf/a;->invoke()Ljava/lang/Object;

    goto :goto_4

    :cond_9
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;->a()V

    :goto_4
    return-void

    :cond_a
    const-string p0, "listViewBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .locals 10

    const/4 p1, 0x1

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x6f

    if-ne v0, v1, :cond_2

    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_2

    const-string v6, "1"

    iget-object v0, p0, Lgf/a0;->e:Lcom/honeyspace/common/log/SALogging;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    instance-of p1, p1, Lcom/honeyspace/sdk/AddWidgetMode;

    if-eqz p1, :cond_1

    const-string p1, "406"

    goto :goto_0

    :cond_1
    const-string p1, "501"

    :goto_0
    move-object v2, p1

    const-string v3, "5009"

    const-wide/16 v4, 0x0

    invoke-virtual {p0}, Lgf/a0;->c()Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    instance-of p0, p0, Lcom/honeyspace/sdk/AddWidgetMode;

    const/4 v7, 0x0

    const/16 v8, 0x28

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    return p1
.end method
