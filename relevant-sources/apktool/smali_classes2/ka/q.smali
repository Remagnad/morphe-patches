.class public final Lka/q;
.super Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;
.source "SourceFile"

# interfaces
.implements Lma/c;


# instance fields
.field public final A:Lmm/j;

.field public B:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public final i:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final j:Landroidx/lifecycle/LifecycleOwner;

.field public final k:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final l:Lkotlinx/coroutines/CoroutineScope;

.field public final m:Lcom/honeyspace/sdk/HoneySharedData;

.field public final n:Ljava/lang/String;

.field public final o:Ljava/util/ArrayList;

.field public final p:Ljava/util/ArrayList;

.field public final q:Ljava/util/ArrayList;

.field public final r:Ljava/lang/String;

.field public final s:Lla/a;

.field public final t:Lla/b;

.field public final u:Ljava/util/HashMap;

.field public final v:Ljava/util/HashMap;

.field public final w:Z

.field public final x:Lka/k;

.field public final y:Lka/i;

.field public final z:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcom/honeyspace/common/utils/AccessibilityUtils;)V
    .locals 11

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    const-string v8, "context"

    invoke-static {p1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "viewModel"

    invoke-static {p2, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "parentHoney"

    invoke-static {p3, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "applistPotLifeCycle"

    invoke-static {p4, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "quickOptionUtil"

    invoke-static {v5, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "scope"

    invoke-static {v6, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "honeySharedData"

    invoke-static {v7, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "vibratorUtil"

    move-object/from16 v9, p9

    invoke-static {v9, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "accessibilityUtils"

    move-object/from16 v10, p10

    invoke-static {v10, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;-><init>()V

    iput-object v1, v0, Lka/q;->e:Landroid/content/Context;

    iput-object v2, v0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput-object v3, v0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object v4, v0, Lka/q;->j:Landroidx/lifecycle/LifecycleOwner;

    iput-object v5, v0, Lka/q;->k:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object v6, v0, Lka/q;->l:Lkotlinx/coroutines/CoroutineScope;

    iput-object v7, v0, Lka/q;->m:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "AppListFastRecyclerViewAdapter"

    iput-object v1, v0, Lka/q;->n:Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lka/q;->o:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lka/q;->p:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lka/q;->q:Ljava/util/ArrayList;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/Honey;->getType()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lka/q;->r:Ljava/lang/String;

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, v0, Lka/q;->u:Ljava/util/HashMap;

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, v0, Lka/q;->v:Ljava/util/HashMap;

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->OVERLAY_APPS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    iput-boolean v3, v0, Lka/q;->w:Z

    new-instance v3, Lka/k;

    invoke-direct {v3, p0}, Lka/k;-><init>(Lka/q;)V

    iput-object v3, v0, Lka/q;->x:Lka/k;

    new-instance v4, Lka/i;

    invoke-direct {v4, p0}, Lka/i;-><init>(Lka/q;)V

    iput-object v4, v0, Lka/q;->y:Lka/i;

    new-instance v5, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;

    invoke-direct {v5}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;-><init>()V

    iput-object v5, v0, Lka/q;->z:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;

    new-instance v5, Lka/c;

    const/4 v6, 0x1

    invoke-direct {v5, p0, v6}, Lka/c;-><init>(Lka/q;I)V

    invoke-static {v5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v5

    iput-object v5, v0, Lka/q;->A:Lmm/j;

    new-instance v5, Lka/p;

    invoke-direct {v5, p0}, Lka/p;-><init>(Lka/q;)V

    iput-object v5, v0, Lka/q;->B:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    iget-object v5, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v5, v3}, Landroidx/databinding/ObservableList;->addOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iput-object v0, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h0:Lma/c;

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->r0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v2, v4}, Landroidx/databinding/ObservableList;->addOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lha/e;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lka/q;->r:Ljava/lang/String;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->APP_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v1, Lla/c;

    iget-object v2, v0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v3, v0, Lka/q;->q:Ljava/util/ArrayList;

    iget-object v4, v0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-object/from16 v5, p5

    invoke-direct {v1, v2, v3, v4, v5}, Lla/c;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/ArrayList;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyActionController;)V

    iput-object v1, v0, Lka/q;->s:Lla/a;

    new-instance v1, Lla/h;

    iget-object v2, v0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v3, v0, Lka/q;->q:Ljava/util/ArrayList;

    iget-object v4, v0, Lka/q;->o:Ljava/util/ArrayList;

    iget-object v5, v0, Lka/q;->k:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v6, v0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-object p1, v1

    move-object p2, v2

    move-object p3, v3

    move-object p4, v4

    move-object/from16 p5, v5

    move-object/from16 p6, v6

    move-object/from16 p7, p9

    invoke-direct/range {p1 .. p7}, Lla/h;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/util/VibratorUtil;)V

    iput-object v1, v0, Lka/q;->t:Lla/b;

    goto :goto_1

    :cond_1
    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->OVERLAY_APPS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Lla/i;

    iget-object v2, v0, Lka/q;->e:Landroid/content/Context;

    iget-object v3, v0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-direct {v1, v2, v3}, Lla/i;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    iput-object v1, v0, Lka/q;->s:Lla/a;

    new-instance v1, Lla/l;

    iget-object v2, v0, Lka/q;->e:Landroid/content/Context;

    iget-object v3, v0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v4, v0, Lka/q;->l:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, v0, Lka/q;->m:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-direct {v1, v2, v3, v4, v5}, Lla/l;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V

    iput-object v1, v0, Lka/q;->t:Lla/b;

    :cond_2
    :goto_1
    iget-object v1, v0, Lka/q;->z:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getCurrentState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    iget-object v2, v0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, Lka/q;->z:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;

    new-instance v2, Lka/c;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lka/c;-><init>(Lka/q;I)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->addTabKeyCallback(Lum/a;)V

    return-void
.end method

.method public static s(Ljava/util/List;Z)Ljava/util/List;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/e;

    new-instance v2, Lha/l;

    invoke-virtual {v1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-virtual {v1}, Lha/e;->d()I

    move-result v4

    invoke-virtual {v1}, Lha/e;->e()I

    move-result v1

    invoke-direct {v2, v3, v4, v1, p1}, Lha/l;-><init>(IIIZ)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Lha/e;)Lcom/honeyspace/sdk/Honey;
    .locals 4

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v1

    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    if-ne v1, v3, :cond_1

    const/4 v2, 0x1

    :cond_1
    if-eqz v2, :cond_0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    check-cast v0, Lcom/honeyspace/sdk/Honey;

    return-object v0
.end method

.method public final addPage(Landroidx/recyclerview/widget/t2;I)V
    .locals 2

    check-cast p1, Lka/d;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "addPage "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lka/q;->o:Ljava/util/ArrayList;

    iget-object v1, p1, Lka/d;->e:Lga/a;

    invoke-virtual {v0, p2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object p0, p0, Lka/q;->p:Ljava/util/ArrayList;

    invoke-virtual {p0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public final bindEmptyViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 1

    check-cast p1, Lka/d;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lka/d;->e:Lga/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onBindViewHolder "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final bindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 4

    check-cast p1, Lka/d;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lka/d;->e:Lga/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const-string v0, "holder.binding.cellLayout"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lka/q;->q:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lha/e;

    invoke-virtual {v3}, Lha/e;->d()I

    move-result v3

    if-ne v3, p2, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/e;

    invoke-virtual {p0, p1, v1}, Lka/q;->g(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Lha/e;)V

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onBindViewHolder "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final createViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 3

    const-string p2, "parent"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lga/a;->i:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    const v1, 0x7f0d001a

    const/4 v2, 0x0

    invoke-static {p2, v1, p1, v2, v0}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lga/a;

    iget-object p2, p0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {p1, p2}, Lga/a;->c(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    iget v0, p2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    iget v1, p2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    iget-object v2, p1, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {v2, v0, v1}, Lcom/honeyspace/ui/common/CellLayout;->setGridSize(II)V

    iget-object v0, p0, Lka/q;->A:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    const-string v1, "commonSettingsDataSource"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, v2, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput-object v0, v2, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->i:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object p0, p0, Lka/q;->j:Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance p0, Lka/d;

    invoke-direct {p0, p1}, Lka/d;-><init>(Lga/a;)V

    return-object p0
.end method

.method public final d(Lha/e;)Landroid/view/View;
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v3, v0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v4, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2, v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->setMultiSelectMode(Landroidx/lifecycle/MutableLiveData;)V

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Object;

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    new-instance v6, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lha/q;

    const/4 v8, 0x0

    if-eqz v3, :cond_0

    iget-object v9, v3, Lha/q;->r:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v9, :cond_0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x7fff

    const/16 v26, 0x0

    invoke-static/range {v9 .. v26}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v8

    :goto_0
    invoke-direct {v6, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    const/4 v3, 0x1

    aput-object v2, v5, v3

    invoke-static {v5}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v13

    invoke-virtual/range {p0 .. p1}, Lka/q;->n(Lha/e;)V

    iget-object v9, v0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v10, 0x0

    sget-object v5, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v12

    const/4 v14, 0x1

    const/4 v15, 0x0

    invoke-static/range {v9 .. v15}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v5

    iget-boolean v6, v0, Lka/q;->w:Z

    if-eqz v6, :cond_1

    iget-object v9, v0, Lka/q;->v:Ljava/util/HashMap;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v10

    invoke-virtual {v9, v10, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    if-nez v5, :cond_2

    const-string v1, "HoneyIcon is null..."

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v8

    :cond_2
    invoke-interface {v5}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v8

    sget-object v5, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v5, v2, v8}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V

    if-eqz v6, :cond_3

    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v9

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v5, v9}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isPromisedState(Lcom/honeyspace/sdk/source/entity/IconState;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v8, v7}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v8, v7}, Landroid/view/View;->setEnabled(Z)V

    :cond_3
    new-instance v5, Landroidx/picker/widget/o;

    const/4 v7, 0x4

    invoke-direct {v5, v0, v1, v7, v2}, Landroidx/picker/widget/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v8, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Lka/a;

    invoke-direct {v5, v0, v1, v3}, Lka/a;-><init>(Lka/q;Lha/e;I)V

    invoke-virtual {v8, v5}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance v5, Lka/b;

    invoke-direct {v5, v0, v2, v3, v1}, Lka/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v8, v5}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v3, v0, Lka/q;->z:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;

    invoke-virtual {v8, v3}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    instance-of v3, v8, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    if-eqz v3, :cond_4

    if-nez v6, :cond_4

    move-object v7, v8

    check-cast v7, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    new-instance v9, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    const-string v3, "App"

    new-instance v5, Lka/c;

    invoke-direct {v5, v0, v4}, Lka/c;-><init>(Lka/q;I)V

    iget-object v6, v0, Lka/q;->B:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    iget-object v10, v0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-object v0, v9

    move-object/from16 v1, p1

    move-object v4, v5

    move-object v5, v6

    move-object v6, v10

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;-><init>(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-interface {v7, v9}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setUniversalSwitchInfo(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;)V

    :cond_4
    return-object v8
.end method

.method public final e()V
    .locals 0

    invoke-virtual {p0}, Lka/q;->h()V

    return-void
.end method

.method public final f(Lha/e;)Landroid/view/View;
    .locals 35

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v3, v0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v4, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2, v4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->setMultiSelectMode(Landroidx/lifecycle/MutableLiveData;)V

    const/4 v4, 0x2

    new-array v14, v4, [Ljava/lang/Object;

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v4

    const/4 v15, 0x0

    aput-object v4, v14, v15

    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lha/q;

    const/16 v16, 0x0

    if-eqz v5, :cond_0

    iget-object v5, v5, Lha/q;->r:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v5, :cond_0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x7fff

    const/16 v34, 0x0

    move-object/from16 v17, v5

    invoke-static/range {v17 .. v34}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v5

    goto :goto_0

    :cond_0
    move-object/from16 v5, v16

    :goto_0
    invoke-direct {v4, v5}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    sget-object v6, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    new-instance v7, Lka/h;

    invoke-direct {v7, v0, v2}, Lka/h;-><init>(Lka/q;Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->OVERLAY_APPS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lka/q;->r:Ljava/lang/String;

    invoke-static {v5, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v13, 0x3

    const/4 v12, 0x1

    if-eqz v4, :cond_2

    sget-object v4, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {v4}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getMode()I

    move-result v4

    if-ne v4, v12, :cond_1

    const/4 v4, 0x4

    move v8, v4

    goto :goto_1

    :cond_1
    move v8, v13

    goto :goto_1

    :cond_2
    move v8, v12

    :goto_1
    const/4 v9, 0x0

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    const/4 v11, 0x0

    const/16 v3, 0x50

    const/16 v17, 0x0

    new-instance v18, Lcom/honeyspace/sdk/source/entity/FolderOption;

    move-object/from16 v4, v18

    move-object v5, v2

    move/from16 v19, v12

    move v12, v3

    move v3, v13

    move-object/from16 v13, v17

    invoke-direct/range {v4 .. v13}, Lcom/honeyspace/sdk/source/entity/FolderOption;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZILkotlin/jvm/internal/f;)V

    aput-object v18, v14, v19

    invoke-static {v14}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v24

    invoke-virtual/range {p0 .. p1}, Lka/q;->n(Lha/e;)V

    iget-object v4, v0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v21, 0x0

    sget-object v5, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v23

    const/16 v25, 0x1

    const/16 v26, 0x0

    move-object/from16 v20, v4

    invoke-static/range {v20 .. v26}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v4

    if-nez v4, :cond_3

    const-string v1, "HoneyIcon is null..."

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v16

    :cond_3
    invoke-interface {v4}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v7

    new-instance v4, Lka/a;

    invoke-direct {v4, v0, v1, v15}, Lka/a;-><init>(Lka/q;Lha/e;I)V

    invoke-virtual {v7, v4}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance v4, Lka/b;

    invoke-direct {v4, v0, v2, v15, v1}, Lka/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v7, v4}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v2, v0, Lka/q;->z:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;

    invoke-virtual {v7, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    instance-of v2, v7, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    if-eqz v2, :cond_4

    iget-boolean v2, v0, Lka/q;->w:Z

    if-nez v2, :cond_4

    move-object v8, v7

    check-cast v8, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    new-instance v9, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    const/4 v2, 0x0

    const-string v4, "Apps_Folder"

    new-instance v5, Lka/c;

    invoke-direct {v5, v0, v3}, Lka/c;-><init>(Lka/q;I)V

    iget-object v6, v0, Lka/q;->B:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    iget-object v10, v0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-object v0, v9

    move-object/from16 v1, p1

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v10

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;-><init>(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-interface {v8, v9}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setUniversalSwitchInfo(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;)V

    :cond_4
    return-object v7
.end method

.method public final findCloseTarget(Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;Lan/c;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 10

    const-string v0, "targetItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pageList"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lha/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lha/c;

    iget-object v0, v0, Lha/c;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    move-object v4, v0

    goto :goto_0

    :cond_0
    move-object v4, v1

    :goto_0
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move-object v3, v1

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    move-object v0, p2

    check-cast v0, Lnm/t;

    invoke-virtual {v0}, Lnm/t;->a()I

    move-result v0

    iget-object v2, p0, Lka/q;->o:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lga/a;

    iget-object v0, v0, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const-string v2, "pageItems[currentPage].cellLayout"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v2, :cond_1

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    const-string v7, "getChildAt(index)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v7, v6, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz v7, :cond_2

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v7}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v8

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v9

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    if-ne v8, v9, :cond_2

    invoke-interface {v7}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v3

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "findCloseTarget : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v3, v6

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    if-eqz v3, :cond_4

    new-instance v1, Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/sdk/transition/CloseTarget$Value;-><init>(Landroid/view/View;Landroid/content/ComponentName;ZILkotlin/jvm/internal/f;)V

    :cond_4
    return-object v1
.end method

.method public final g(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Lha/e;)V
    .locals 8

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    const-string v2, " "

    const/4 v3, 0x0

    iget-boolean v4, p0, Lka/q;->w:Z

    if-eqz v1, :cond_8

    if-eqz v4, :cond_5

    iget-object v0, p0, Lka/q;->v:Ljava/util/HashMap;

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    const-string v4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v1, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/Honey;

    if-eqz v1, :cond_4

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-static {v5, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_0

    const/4 v7, 0x1

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    goto :goto_0

    :cond_0
    move-object v6, v3

    :goto_0
    instance-of v7, v6, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v7, :cond_1

    move-object v3, v6

    check-cast v3, Lcom/honeyspace/sdk/source/entity/IconItem;

    :cond_1
    if-eqz v3, :cond_2

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getContrastWord()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-interface {v3, v6}, Lcom/honeyspace/sdk/source/entity/IconItem;->setContrastWord(Landroidx/lifecycle/MutableLiveData;)V

    :cond_2
    invoke-interface {v1, v4}, Lcom/honeyspace/sdk/Honey;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    :cond_3
    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_1

    :cond_4
    invoke-virtual {p0, p2}, Lka/q;->d(Lha/e;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    move-object v3, v0

    goto :goto_1

    :cond_5
    invoke-virtual {p0, p2}, Lka/q;->d(Lha/e;)Landroid/view/View;

    move-result-object v3

    :cond_6
    :goto_1
    if-eqz v3, :cond_d

    invoke-virtual {p2}, Lha/e;->b()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object p0, p0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n0:F

    iget p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->o0:F

    invoke-virtual {p2}, Lha/e;->e()I

    move-result v1

    invoke-virtual {p1, v3, v0, p0, v1}, Lcom/honeyspace/ui/common/CellLayout;->addViewToCellWithAnimation(Landroid/view/View;FFI)V

    invoke-virtual {p2}, Lha/e;->f()V

    goto/16 :goto_4

    :cond_7
    :try_start_0
    invoke-virtual {p2}, Lha/e;->e()I

    move-result v0

    invoke-virtual {p1, v3, v0}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_4

    :catch_0
    move-exception p1

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p2

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AppItem IllegalStateException "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_8
    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v0, :cond_c

    if-eqz v4, :cond_a

    iget-object v0, p0, Lka/q;->u:Ljava/util/HashMap;

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    const-string v4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v1, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_9

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    :goto_2
    move-object v3, v1

    goto :goto_3

    :cond_9
    invoke-virtual {p0, p2}, Lka/q;->f(Lha/e;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_a
    invoke-virtual {p0, p2}, Lka/q;->f(Lha/e;)Landroid/view/View;

    move-result-object v3

    :cond_b
    :goto_3
    if-eqz v3, :cond_d

    :try_start_1
    invoke-virtual {p2}, Lha/e;->e()I

    move-result v0

    invoke-virtual {p1, v3, v0}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :catch_1
    move-exception p1

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p2

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FolderItem IllegalStateException "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_c
    const-string p1, "invalid type"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_d
    :goto_4
    return-void
.end method

.method public final getItemCount()I
    .locals 2

    iget-object p0, p0, Lka/q;->q:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/e;

    invoke-virtual {v1}, Lha/e;->d()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lka/q;->n:Ljava/lang/String;

    return-object p0
.end method

.method public final getUniversalSwitchAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;
    .locals 0

    iget-object p0, p0, Lka/q;->B:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    return-object p0
.end method

.method public final getViewHolder(I)Landroidx/recyclerview/widget/t2;
    .locals 1

    iget-object p0, p0, Lka/q;->p:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lka/d;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public final h()V
    .locals 5

    iget-object v0, p0, Lka/q;->o:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_0
    const/4 v2, -0x1

    if-ge v2, v0, :cond_4

    iget-object v2, p0, Lka/q;->q:Ljava/util/ArrayList;

    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    move v4, v1

    goto :goto_2

    :cond_1
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lha/e;

    invoke-virtual {v3}, Lha/e;->d()I

    move-result v3

    const/4 v4, 0x0

    if-ne v3, v0, :cond_3

    move v3, v1

    goto :goto_1

    :cond_3
    move v3, v4

    :goto_1
    if-eqz v3, :cond_2

    :goto_2
    if-eqz v4, :cond_4

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->notifyRemoveViewHolder(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public final j(Ljava/util/List;Ljava/util/List;ZZZZLum/a;Lg1/r;)V
    .locals 16

    move-object/from16 v7, p0

    move-object/from16 v8, p2

    move/from16 v5, p5

    const-string v0, "removed"

    move-object/from16 v9, p1

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "updated"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v5, :cond_0

    iget-object v0, v7, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->M1:Z

    if-nez v1, :cond_0

    iget-object v1, v7, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v1, v2, :cond_0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lgi/k;->c(Ljava/lang/Float;F)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move v10, v0

    new-instance v11, Landroid/animation/AnimatorSet;

    invoke-direct {v11}, Landroid/animation/AnimatorSet;-><init>()V

    new-instance v0, Lka/m;

    invoke-direct {v0, v5, v7}, Lka/m;-><init>(ZLka/q;)V

    invoke-virtual {v11, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v12, Lka/l;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move/from16 v3, p4

    move/from16 v4, p6

    move/from16 v5, p5

    move-object/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Lka/l;-><init>(Lka/q;Ljava/util/List;ZZZLum/a;)V

    invoke-virtual {v11, v12}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lha/e;

    iget-object v9, v7, Lka/q;->q:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lha/e;

    move-object/from16 v12, p8

    invoke-virtual {v12, v0, v4}, Lg1/r;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_3
    move-object/from16 v12, p8

    move-object v2, v3

    :goto_2
    move-object v13, v2

    check-cast v13, Lha/e;

    if-eqz v13, :cond_1

    if-eqz p3, :cond_6

    if-eqz v10, :cond_5

    invoke-virtual {v7, v0}, Lka/q;->a(Lha/e;)Lcom/honeyspace/sdk/Honey;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-interface {v4}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v1, :cond_4

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    :cond_4
    move-object v14, v3

    if-eqz v14, :cond_6

    new-instance v15, Lr9/p;

    const/4 v5, 0x2

    move-object v0, v15

    move-object v1, v14

    move-object/from16 v2, p0

    move-object v3, v13

    invoke-direct/range {v0 .. v5}, Lr9/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v14, v15}, Lcom/honeyspace/ui/common/iconview/IconView;->getRemoveAnimation(Lum/a;)Landroid/animation/AnimatorSet;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_3

    :cond_5
    invoke-virtual {v7, v13}, Lka/q;->q(Lha/e;)Lmm/n;

    invoke-virtual {v7, v0}, Lka/q;->n(Lha/e;)V

    :cond_6
    :goto_3
    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_7
    if-eqz v10, :cond_8

    invoke-virtual {v11}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :cond_8
    move/from16 v0, p4

    invoke-static {v8, v0}, Lka/q;->s(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v7, v0}, Lka/q;->t(Ljava/util/List;)V

    if-eqz p6, :cond_9

    invoke-virtual/range {p0 .. p0}, Lka/q;->h()V

    :cond_9
    if-eqz p7, :cond_a

    invoke-interface/range {p7 .. p7}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_a
    return-void
.end method

.method public final k(Lha/e;Lcom/honeyspace/sdk/source/entity/AppItem;)V
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyLocateApp() item: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", itemInFolder: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lka/q;->a(Lha/e;)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    if-eqz p0, :cond_1

    instance-of p1, p0, Lcom/honeyspace/sdk/ItemSearchable;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/honeyspace/sdk/ItemSearchable;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-interface {p0, p2}, Lcom/honeyspace/sdk/ItemSearchable;->locateApp(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    :cond_1
    return-void
.end method

.method public final m(Ljava/util/List;)V
    .locals 1

    const-string v0, "positions"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lka/q;->t(Ljava/util/List;)V

    return-void
.end method

.method public final n(Lha/e;)V
    .locals 3

    invoke-virtual {p0, p1}, Lka/q;->a(Lha/e;)Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    iget-object p0, p0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v1, v0, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public final o(Lha/e;Lr9/p;)V
    .locals 0

    invoke-virtual {p0, p1}, Lka/q;->a(Lha/e;)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p2}, Lcom/honeyspace/sdk/Honey;->onDataChanged(Lum/a;)V

    :cond_0
    return-void
.end method

.method public final p()V
    .locals 0

    invoke-virtual {p0}, Lka/q;->h()V

    return-void
.end method

.method public final q(Lha/e;)Lmm/n;
    .locals 2

    invoke-virtual {p0, p1}, Lka/q;->a(Lha/e;)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/CellLayout;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout;

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/CellLayout;->removeView(Landroid/view/View;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    move-object p1, p0

    :cond_1
    return-object p1
.end method

.method public final r(Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z
    .locals 10

    iget-boolean v0, p0, Lka/q;->w:Z

    if-nez v0, :cond_0

    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Select;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v1, p0, Lka/q;->k:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v4, p0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x38

    const/4 v9, 0x0

    move-object v2, p2

    move-object v3, p1

    invoke-static/range {v1 .. v9}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->showForIcon$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZILjava/lang/Object;)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final release()V
    .locals 3

    iget-object v0, p0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D:Landroidx/databinding/ObservableArrayList;

    iget-object v2, p0, Lka/q;->x:Lka/k;

    invoke-interface {v1, v2}, Landroidx/databinding/ObservableList;->removeOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->r0:Landroidx/databinding/ObservableArrayList;

    iget-object p0, p0, Lka/q;->y:Lka/i;

    invoke-interface {v0, p0}, Landroidx/databinding/ObservableList;->removeOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    return-void
.end method

.method public final removePage(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removePage "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lka/q;->o:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object p0, p0, Lka/q;->p:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method public final setUniversalSwitchAction(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lka/q;->B:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    return-void
.end method

.method public final t(Ljava/util/List;)V
    .locals 12

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/l;

    iget-object v2, p0, Lka/q;->q:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lha/e;

    invoke-virtual {v6}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    iget v8, v1, Lha/l;->a:I

    if-ne v7, v8, :cond_3

    invoke-virtual {v6}, Lha/e;->e()I

    move-result v7

    iget v8, v1, Lha/l;->c:I

    if-ne v7, v8, :cond_2

    invoke-virtual {v6}, Lha/e;->d()I

    move-result v6

    iget v7, v1, Lha/l;->b:I

    if-eq v6, v7, :cond_3

    :cond_2
    const/4 v6, 0x1

    goto :goto_1

    :cond_3
    move v6, v4

    :goto_1
    if-eqz v6, :cond_1

    goto :goto_2

    :cond_4
    move-object v3, v5

    :goto_2
    move-object v8, v3

    check-cast v8, Lha/e;

    if-eqz v8, :cond_0

    iget-object v2, p0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-boolean v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k1:Z

    if-eqz v3, :cond_8

    invoke-virtual {v8}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    instance-of v3, v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v3, :cond_6

    iget-object v3, p0, Lka/q;->v:Ljava/util/HashMap;

    invoke-virtual {v8}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    const-string v7, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v6, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/Honey;

    if-eqz v3, :cond_5

    invoke-interface {v3}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_9

    :cond_5
    invoke-virtual {p0, v8}, Lka/q;->a(Lha/e;)Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-interface {v3}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    goto :goto_3

    :cond_6
    iget-object v3, p0, Lka/q;->u:Ljava/util/HashMap;

    invoke-virtual {v8}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    const-string v7, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v6, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-nez v3, :cond_9

    invoke-virtual {p0, v8}, Lka/q;->a(Lha/e;)Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-interface {v3}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    goto :goto_3

    :cond_7
    move-object v3, v5

    goto :goto_3

    :cond_8
    invoke-virtual {p0, v8}, Lka/q;->a(Lha/e;)Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    if-eqz v3, :cond_a

    invoke-interface {v3}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    :cond_9
    :goto_3
    move-object v7, v3

    goto :goto_4

    :cond_a
    move-object v7, v5

    :goto_4
    if-eqz v7, :cond_0

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v7, v3}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v9, v6, Landroid/view/ViewGroup;

    if-eqz v9, :cond_b

    move-object v5, v6

    check-cast v5, Landroid/view/ViewGroup;

    :cond_b
    if-eqz v5, :cond_c

    invoke-virtual {v5, v7, v3}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    :cond_c
    invoke-static {v7}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    iget-boolean v5, v1, Lha/l;->d:Z

    invoke-virtual {v8}, Lha/e;->d()I

    move-result v6

    iget v9, v1, Lha/l;->b:I

    if-eq v6, v9, :cond_d

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l1:Ljava/lang/String;

    sget-object v6, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->ALPHABETIC_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-virtual {v6}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    move v11, v4

    goto :goto_5

    :cond_d
    move v11, v5

    :goto_5
    iget v2, v1, Lha/l;->b:I

    invoke-virtual {v8, v2}, Lha/e;->g(I)V

    iget v1, v1, Lha/l;->c:I

    invoke-virtual {v8, v1}, Lha/e;->h(I)V

    new-instance v1, Lka/f;

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerX()I

    move-result v9

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result v10

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lka/f;-><init>(Landroid/view/View;Lha/e;IIZ)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_e
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lka/f;

    iget-object v1, p0, Lka/q;->o:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget-object v3, v0, Lka/f;->b:Lha/e;

    invoke-virtual {v3}, Lha/e;->d()I

    move-result v3

    iget-object v4, v0, Lka/f;->b:Lha/e;

    if-gt v2, v3, :cond_f

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v4}, Lha/e;->d()I

    move-result v3

    if-gt v2, v3, :cond_f

    :goto_7
    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->notifyAddEmptyViewHolder(I)V

    if-eq v2, v3, :cond_f

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_f
    iget-boolean v2, v0, Lka/f;->e:Z

    iget-object v3, v0, Lka/f;->a:Landroid/view/View;

    if-eqz v2, :cond_10

    invoke-virtual {v4}, Lha/e;->d()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lga/a;

    iget-object v1, v1, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    iget v2, v0, Lka/f;->c:I

    int-to-float v2, v2

    iget v0, v0, Lka/f;->d:I

    int-to-float v0, v0

    invoke-virtual {v4}, Lha/e;->e()I

    move-result v4

    invoke-virtual {v1, v3, v2, v0, v4}, Lcom/honeyspace/ui/common/CellLayout;->addViewToCellWithAnimation(Landroid/view/View;FFI)V

    goto :goto_6

    :cond_10
    invoke-virtual {v4}, Lha/e;->d()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lga/a;

    iget-object v0, v0, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {v4}, Lha/e;->e()I

    move-result v1

    invoke-virtual {v0, v3, v1}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    goto :goto_6

    :cond_11
    return-void
.end method

.method public final updateItemAccessibility(I)V
    .locals 5

    iget-object p0, p0, Lka/q;->p:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lka/d;

    iget-object v1, v1, Lka/d;->e:Lga/a;

    iget-object v1, v1, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const-string v1, "cellLayout"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const-string v4, "getChildAt(index)"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Landroid/view/View;->setImportantForAccessibility(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final updateItemForKeyboard(I)V
    .locals 5

    iget-object p0, p0, Lka/q;->p:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lka/d;

    iget-object v1, v1, Lka/d;->e:Lga/a;

    iget-object v1, v1, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const-string v1, "cellLayout"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const-string v4, "getChildAt(index)"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Landroid/view/View;->setFocusable(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final updatePageAccessibility(I)V
    .locals 2

    iget-object p0, p0, Lka/q;->p:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lka/d;

    iget-object v1, v1, Lka/d;->e:Lga/a;

    iget-object v1, v1, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {v1, p1}, Landroid/view/View;->setImportantForAccessibility(I)V

    sget-object v1, Lmm/n;->a:Lmm/n;

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method
