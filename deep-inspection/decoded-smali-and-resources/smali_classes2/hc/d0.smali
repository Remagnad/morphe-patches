.class public final Lhc/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;


# instance fields
.field public final e:Lmm/j;

.field public final synthetic h:Lhc/h0;


# direct methods
.method public constructor <init>(Lhc/h0;)V
    .locals 2

    iput-object p1, p0, Lhc/d0;->h:Lhc/h0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lhc/p;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Lhc/p;-><init>(Lhc/h0;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lhc/d0;->e:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a(II)Landroid/view/View;
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget-object p0, p0, Lhc/d0;->h:Lhc/h0;

    iget-object v1, p0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v1, 0x0

    aget v2, v0, v1

    sub-int/2addr p1, v2

    const/4 v2, 0x1

    aget v0, v0, v2

    sub-int/2addr p2, v0

    new-instance v0, Landroid/graphics/Rect;

    iget-object v2, p0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    iget-object v3, p0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-direct {v0, v1, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    iget-object p0, p0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->findChildByCoordinate(II)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final addToFolder(Landroid/view/View;IIZ)V
    .locals 10

    const-string v0, "sourceView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2, p3}, Lhc/d0;->a(II)Landroid/view/View;

    move-result-object v3

    instance-of p2, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz p2, :cond_1

    instance-of p2, v3, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lhc/d0;->h:Lhc/h0;

    iget-object p2, p2, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {p2}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v0, 0x0

    new-instance v8, Lhc/x;

    iget-object v5, p0, Lhc/d0;->h:Lhc/h0;

    const/4 v6, 0x0

    move-object v1, v8

    move-object v2, p1

    move-object v4, p0

    move v7, p4

    invoke-direct/range {v1 .. v7}, Lhc/x;-><init>(Landroid/view/View;Landroid/view/View;Lhc/d0;Lhc/h0;Lkotlin/coroutines/Continuation;Z)V

    const/4 p0, 0x3

    const/4 v9, 0x0

    move-object v4, p2

    move-object v5, p3

    move-object v6, v0

    move-object v7, v8

    move v8, p0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    :goto_0
    return-void
.end method

.method public final addToHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->addToHome(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    return-void
.end method

.method public final b(Landroid/view/View;)V
    .locals 7

    iget-object p0, p0, Lhc/d0;->h:Lhc/h0;

    iget-object v0, p0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lhc/c0;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lhc/c0;-><init>(Lhc/h0;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final checkPosition(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->checkPosition(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method

.method public final createFolder(Landroid/view/View;IIZ)V
    .locals 9

    const-string v0, "sourceView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2, p3}, Lhc/d0;->a(II)Landroid/view/View;

    move-result-object v2

    instance-of p2, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz p2, :cond_1

    instance-of p2, v2, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lhc/d0;->h:Lhc/h0;

    iget-object p2, p2, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {p2}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v0, 0x0

    new-instance v8, Lhc/y;

    iget-object v5, p0, Lhc/d0;->h:Lhc/h0;

    const/4 v6, 0x0

    move-object v1, v8

    move-object v3, p1

    move-object v4, p0

    move v7, p4

    invoke-direct/range {v1 .. v7}, Lhc/y;-><init>(Landroid/view/View;Landroid/view/View;Lhc/d0;Lhc/h0;Lkotlin/coroutines/Continuation;Z)V

    const/4 v7, 0x3

    const/4 p0, 0x0

    move-object v3, p2

    move-object v4, p3

    move-object v5, v0

    move-object v6, v8

    move-object v8, p0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    :goto_0
    return-void
.end method

.method public final deleteFolder(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 3

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhc/d0;->h:Lhc/h0;

    iget-object v0, p0, Lhc/h0;->C:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x2

    iget-object p0, p0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Z(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

    return-void
.end method

.method public final disable(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "componentName"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhc/d0;->h:Lhc/h0;

    iget-object v0, v0, Lhc/h0;->C:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->disable(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V

    return-void
.end method

.method public final getDisableCandidateAppCache()Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;
    .locals 0

    iget-object p0, p0, Lhc/d0;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    return-object p0
.end method

.method public final getFastRecyclerView()Lcom/honeyspace/ui/common/FastRecyclerView;
    .locals 2

    iget-object p0, p0, Lhc/d0;->h:Lhc/h0;

    iget-object p0, p0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    instance-of v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;

    if-nez v0, :cond_2

    if-nez p0, :cond_1

    return-object v1

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_2
    check-cast p0, Lcom/honeyspace/ui/common/FastRecyclerView;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->getTag(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final moveItem(Landroid/view/View;IIZ)V
    .locals 16

    move-object/from16 v0, p1

    const-string v1, "sourceView"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x2

    new-array v1, v1, [I

    move-object/from16 v2, p0

    iget-object v3, v2, Lhc/d0;->h:Lhc/h0;

    iget-object v4, v3, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v4, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v4, 0x0

    aget v5, v1, v4

    sub-int v5, p2, v5

    const/4 v6, 0x1

    if-gez v5, :cond_0

    move v5, v6

    :cond_0
    aget v1, v1, v6

    sub-int v1, p3, v1

    if-gez v1, :cond_1

    move v1, v6

    :cond_1
    iget-object v7, v3, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v8

    if-le v1, v8, :cond_2

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v1, v6

    :cond_2
    new-instance v8, Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v9

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v10

    invoke-direct {v8, v4, v4, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v8, v5, v1}, Landroid/graphics/Rect;->contains(II)Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_3

    invoke-virtual {v7, v5, v1}, Lcom/honeyspace/ui/common/CellLayout;->findChildByCoordinate(II)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_3
    move-object v1, v9

    :goto_0
    instance-of v5, v0, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez v5, :cond_4

    return-void

    :cond_4
    if-eqz p4, :cond_b

    if-nez v1, :cond_5

    iget-object v5, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v5}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lhc/z;

    invoke-direct {v13, v3, v0, v9}, Lhc/z;-><init>(Lhc/h0;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_5
    instance-of v5, v1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez v5, :cond_6

    return-void

    :cond_6
    iget-object v5, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v5, v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    iget-object v7, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v7

    if-ge v5, v7, :cond_17

    iget-object v5, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v5, v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lfc/i;

    invoke-virtual {v8}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v10}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v10

    if-ne v8, v10, :cond_8

    move v8, v6

    goto :goto_1

    :cond_8
    move v8, v4

    :goto_1
    if-eqz v8, :cond_7

    goto :goto_2

    :cond_9
    move-object v7, v9

    :goto_2
    check-cast v7, Lfc/i;

    if-eqz v7, :cond_a

    iget-object v1, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lhc/a0;

    invoke-direct {v13, v3, v0, v7, v9}, Lhc/a0;-><init>(Lhc/h0;Landroid/view/View;Lfc/i;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_a
    invoke-virtual/range {p0 .. p1}, Lhc/d0;->b(Landroid/view/View;)V

    goto/16 :goto_8

    :cond_b
    if-nez v1, :cond_f

    iget-object v2, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lfc/i;

    invoke-virtual {v7}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v8}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v8

    if-ne v7, v8, :cond_d

    move v7, v6

    goto :goto_3

    :cond_d
    move v7, v4

    :goto_3
    if-eqz v7, :cond_c

    goto :goto_4

    :cond_e
    move-object v5, v9

    :goto_4
    check-cast v5, Lfc/i;

    if-eqz v5, :cond_f

    iget-object v2, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v2, v7, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v2, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v5, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    iget-object v7, v3, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v7, v0, v5}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X()V

    :cond_f
    instance-of v2, v1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez v2, :cond_10

    return-void

    :cond_10
    iget-object v2, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lfc/i;

    invoke-virtual {v7}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v8}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v8

    if-ne v7, v8, :cond_12

    move v7, v6

    goto :goto_5

    :cond_12
    move v7, v4

    :goto_5
    if-eqz v7, :cond_11

    goto :goto_6

    :cond_13
    move-object v5, v9

    :goto_6
    check-cast v5, Lfc/i;

    if-eqz v5, :cond_17

    iget-object v1, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lfc/i;

    invoke-virtual {v7}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v8}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v8

    if-ne v7, v8, :cond_15

    move v7, v6

    goto :goto_7

    :cond_15
    move v7, v4

    :goto_7
    if-eqz v7, :cond_14

    move-object v9, v2

    :cond_16
    check-cast v9, Lfc/i;

    if-eqz v9, :cond_17

    iget-object v1, v3, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->x(Landroid/view/View;)V

    iget-object v2, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v5}, Lfc/i;->c()I

    move-result v4

    invoke-virtual {v3, v4, v9}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v5}, Lfc/i;->c()I

    move-result v3

    invoke-virtual {v1, v0, v3}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X()V

    :cond_17
    :goto_8
    return-void
.end method

.method public final moveNextPage(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->moveNextPage(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;)V

    return-void
.end method

.method public final movePreviousPage(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->movePreviousPage(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;)V

    return-void
.end method

.method public final moveThis(Landroid/view/View;IIZ)Ljava/lang/String;
    .locals 5

    const-string v0, "sourceView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2, p3}, Lhc/d0;->a(II)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [I

    iget-object p0, p0, Lhc/d0;->h:Lhc/h0;

    iget-object p0, p0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    const/4 v4, 0x0

    invoke-direct {v2, v4, v4, v3, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    aget p0, v1, v4

    sub-int/2addr p2, p0

    const/4 p0, 0x1

    aget v1, v1, p0

    sub-int/2addr p3, v1

    invoke-virtual {v2, p2, p3}, Landroid/graphics/Rect;->contains(II)Z

    move-result p2

    xor-int/2addr p0, p2

    const-string p2, "Move"

    if-nez v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    if-nez p4, :cond_1

    const-string p2, "MOVE_TO_OTHER"

    goto :goto_0

    :cond_1
    const-string p2, ""

    :goto_0
    return-object p2

    :cond_2
    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_3
    instance-of p0, p1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    instance-of p0, v0, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz p0, :cond_5

    const-string p2, "Folder"

    goto :goto_1

    :cond_5
    const-string p2, "App"

    :goto_1
    return-object p2
.end method

.method public final openHomeOptions(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->openHomeOptions(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;)V

    return-void
.end method

.method public final openQuickOptions(Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
    .locals 6

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "anchorInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p2, Lfc/i;

    if-eqz v0, :cond_0

    check-cast p2, Lfc/i;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    move-object v3, p2

    if-nez v3, :cond_1

    return-void

    :cond_1
    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    iget-object v0, p0, Lhc/d0;->h:Lhc/h0;

    invoke-virtual {v3}, Lfc/i;->c()I

    move-result v4

    const/4 v5, 0x1

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lhc/h0;->n(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;Lfc/i;IZ)Z

    return-void
.end method

.method public final removeFromHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhc/d0;->h:Lhc/h0;

    iget-object v0, p0, Lhc/h0;->C:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iget-object p0, p0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->a0(Ljava/util/List;)V

    return-void
.end method

.method public final removeItem(Landroid/view/View;)V
    .locals 5

    instance-of v0, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lhc/d0;->h:Lhc/h0;

    iget-object v0, p0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lfc/i;

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    move-object v4, p1

    check-cast v4, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v4}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v4

    if-ne v3, v4, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_1

    goto :goto_1

    :cond_3
    move-object v1, v2

    :goto_1
    check-cast v1, Lfc/i;

    if-eqz v1, :cond_4

    iget-object v0, p0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->x(Landroid/view/View;)V

    iget-object p0, p0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 p1, 0x3

    invoke-static {v0, v2, p1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lum/a;I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X()V

    :cond_4
    return-void
.end method

.method public final sendMoveToOther(ZLandroid/view/View;Landroid/os/Bundle;)V
    .locals 10

    const-string v0, "sourceView"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bundle"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p2, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lhc/d0;->h:Lhc/h0;

    iget-object v0, v0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v0, Lhc/b0;

    iget-object v5, p0, Lhc/d0;->h:Lhc/h0;

    const/4 v9, 0x0

    move-object v4, v0

    move-object v6, p2

    move v7, p1

    move-object v8, p3

    invoke-direct/range {v4 .. v9}, Lhc/b0;-><init>(Lhc/h0;Landroid/view/View;ZLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final uninstall(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "componentName"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhc/d0;->h:Lhc/h0;

    iget-object v0, v0, Lhc/h0;->C:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->uninstall(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V

    return-void
.end method
