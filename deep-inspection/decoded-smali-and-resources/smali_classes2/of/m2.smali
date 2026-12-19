.class public final Lof/m2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;


# instance fields
.field public final e:Lmm/j;

.field public final synthetic h:Lof/n2;


# direct methods
.method public constructor <init>(Lof/n2;)V
    .locals 2

    iput-object p1, p0, Lof/m2;->h:Lof/n2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lof/e2;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lof/e2;-><init>(Lof/n2;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lof/m2;->e:Lmm/j;

    return-void
.end method

.method public static a(Lcom/honeyspace/ui/common/CellLayout;II)Landroid/view/View;
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v1, 0x0

    aget v2, v0, v1

    sub-int/2addr p1, v2

    const/4 v2, 0x1

    aget v0, v0, v2

    sub-int/2addr p2, v0

    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-direct {v0, v1, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->findChildByCoordinate(II)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final addToFolder(Landroid/view/View;IIZ)V
    .locals 6

    const-string v0, "sourceView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lof/m2;->h:Lof/n2;

    iget-object v1, v0, Lof/n2;->B:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    iget-object v3, v0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lof/r1;

    iget-object v4, v4, Lof/r1;->h:Lkf/k;

    iget-object v4, v4, Lkf/k;->m:Ljava/lang/Integer;

    iget-object v5, v0, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v5

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v5, :cond_3

    const/4 v4, 0x1

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_1

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_2
    check-cast v2, Lof/r1;

    if-eqz v2, :cond_7

    iget-object v0, v2, Lof/r1;->h:Lkf/k;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz v0, :cond_7

    invoke-static {v0, p2, p3}, Lof/m2;->a(Lcom/honeyspace/ui/common/CellLayout;II)Landroid/view/View;

    move-result-object p2

    instance-of p3, p2, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez p3, :cond_5

    return-void

    :cond_5
    move-object p3, p1

    check-cast p3, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {p3}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result p3

    check-cast p2, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {p2}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result p2

    invoke-virtual {v3, p3, p2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s(II)V

    if-eqz p4, :cond_6

    invoke-virtual {p0, p1}, Lof/m2;->b(Landroid/view/View;)V

    goto :goto_3

    :cond_6
    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    :cond_7
    :goto_3
    return-void
.end method

.method public final addToHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->addToHome(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    return-void
.end method

.method public final b(Landroid/view/View;)V
    .locals 7

    iget-object p0, p0, Lof/m2;->h:Lof/n2;

    iget-object v0, p0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lof/l2;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lof/l2;-><init>(Lof/n2;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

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
    .locals 16

    move-object/from16 v6, p1

    const-string v0, "sourceView"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v7, p0

    iget-object v1, v7, Lof/m2;->h:Lof/n2;

    iget-object v0, v1, Lof/n2;->B:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    iget-object v3, v1, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v8, 0x0

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lof/r1;

    iget-object v9, v9, Lof/r1;->h:Lkf/k;

    iget-object v9, v9, Lkf/k;->m:Ljava/lang/Integer;

    iget-object v10, v1, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v10

    invoke-interface {v10}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-virtual {v3, v10}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v10

    if-nez v9, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-ne v9, v10, :cond_2

    move v9, v5

    goto :goto_1

    :cond_2
    :goto_0
    move v9, v8

    :goto_1
    if-eqz v9, :cond_0

    goto :goto_2

    :cond_3
    move-object v2, v4

    :goto_2
    check-cast v2, Lof/r1;

    if-eqz v2, :cond_c

    iget-object v0, v2, Lof/r1;->h:Lkf/k;

    if-eqz v0, :cond_c

    iget-object v9, v0, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz v9, :cond_c

    move/from16 v0, p2

    move/from16 v2, p3

    invoke-static {v9, v0, v2}, Lof/m2;->a(Lcom/honeyspace/ui/common/CellLayout;II)Landroid/view/View;

    move-result-object v2

    instance-of v0, v6, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz v0, :cond_c

    instance-of v0, v2, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez v0, :cond_4

    goto/16 :goto_6

    :cond_4
    if-eqz p4, :cond_5

    invoke-static {v3}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lof/i2;

    const/4 v5, 0x0

    move-object v0, v13

    move-object/from16 v3, p1

    move-object v4, v9

    invoke-direct/range {v0 .. v5}, Lof/i2;-><init>(Lof/n2;Landroid/view/View;Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p1}, Lof/m2;->b(Landroid/view/View;)V

    goto/16 :goto_6

    :cond_5
    iget-object v0, v1, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Llf/i0;

    invoke-virtual {v9}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v9

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    move-object v10, v6

    check-cast v10, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v10}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v10

    if-ne v9, v10, :cond_7

    move v9, v5

    goto :goto_3

    :cond_7
    move v9, v8

    :goto_3
    if-eqz v9, :cond_6

    goto :goto_4

    :cond_8
    move-object v7, v4

    :goto_4
    check-cast v7, Llf/i0;

    if-eqz v7, :cond_c

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Llf/i0;

    invoke-virtual {v6}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v9}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v9

    if-ne v6, v9, :cond_a

    move v6, v5

    goto :goto_5

    :cond_a
    move v6, v8

    :goto_5
    if-eqz v6, :cond_9

    move-object v4, v1

    :cond_b
    check-cast v4, Llf/i0;

    if-eqz v4, :cond_c

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {v7}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    aput-object v1, v0, v8

    invoke-virtual {v4}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    aput-object v1, v0, v5

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C(Ljava/util/List;)V

    :cond_c
    :goto_6
    return-void
.end method

.method public final deleteFolder(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 3

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lof/m2;->h:Lof/n2;

    iget-object v0, p0, Lof/n2;->w:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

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

    iget-object p0, p0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A0(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;ZI)V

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

    iget-object v0, p0, Lof/m2;->h:Lof/n2;

    iget-object v0, v0, Lof/n2;->w:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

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

    iget-object p0, p0, Lof/m2;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    return-object p0
.end method

.method public final getFastRecyclerView()Lcom/honeyspace/ui/common/FastRecyclerView;
    .locals 2

    iget-object p0, p0, Lof/m2;->h:Lof/n2;

    iget-object p0, p0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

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

    move-object/from16 v6, p1

    const-string v0, "sourceView"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, v6, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    move-object/from16 v7, p0

    iget-object v1, v7, Lof/m2;->h:Lof/n2;

    iget-object v0, v1, Lof/n2;->B:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lof/r1;

    iget-object v8, v8, Lof/r1;->h:Lkf/k;

    iget-object v8, v8, Lkf/k;->m:Ljava/lang/Integer;

    iget-object v9, v1, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v10, v1, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v10

    invoke-interface {v10}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v9

    if-nez v8, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v9, :cond_3

    move v8, v4

    goto :goto_1

    :cond_3
    :goto_0
    move v8, v5

    :goto_1
    if-eqz v8, :cond_1

    goto :goto_2

    :cond_4
    move-object v2, v3

    :goto_2
    check-cast v2, Lof/r1;

    if-eqz v2, :cond_a

    iget-object v0, v2, Lof/r1;->h:Lkf/k;

    if-eqz v0, :cond_a

    iget-object v8, v0, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz v8, :cond_a

    invoke-virtual/range {p0 .. p0}, Lof/m2;->getFastRecyclerView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v2, v1, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentCellLayout(I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object v2

    if-eqz v2, :cond_5

    const/4 v9, 0x2

    new-array v10, v9, [I

    invoke-virtual {v0, v10}, Landroid/view/View;->getLocationOnScreen([I)V

    new-array v0, v9, [I

    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v2, Landroid/graphics/Point;

    aget v9, v0, v5

    aget v11, v10, v5

    sub-int/2addr v9, v11

    sub-int v9, p2, v9

    aget v0, v0, v4

    aget v10, v10, v4

    sub-int/2addr v0, v10

    sub-int v0, p3, v0

    invoke-direct {v2, v9, v0}, Landroid/graphics/Point;-><init>(II)V

    move-object v9, v2

    goto :goto_3

    :cond_5
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    move-object v9, v0

    :goto_3
    if-eqz p4, :cond_6

    iget-object v0, v1, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lof/j2;

    const/4 v5, 0x0

    move-object v0, v13

    move-object/from16 v2, p1

    move-object v3, v8

    move-object v4, v9

    invoke-direct/range {v0 .. v5}, Lof/j2;-><init>(Lof/n2;Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Landroid/graphics/Point;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p1}, Lof/m2;->b(Landroid/view/View;)V

    goto :goto_5

    :cond_6
    iget-object v0, v1, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Llf/i0;

    invoke-virtual {v2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v7}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v7

    if-ne v2, v7, :cond_8

    move v2, v4

    goto :goto_4

    :cond_8
    move v2, v5

    :goto_4
    if-eqz v2, :cond_7

    move-object v3, v1

    :cond_9
    check-cast v3, Llf/i0;

    if-eqz v3, :cond_a

    iget v1, v9, Landroid/graphics/Point;->x:I

    iget v2, v9, Landroid/graphics/Point;->y:I

    invoke-virtual {v3}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    const/4 v5, 0x0

    move-object v0, v8

    move-object/from16 v3, p1

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->x(IILandroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Z)V

    :cond_a
    :goto_5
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
    .locals 7

    const-string v0, "sourceView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lof/m2;->getFastRecyclerView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v0

    const-string v1, "Move"

    if-eqz v0, :cond_9

    iget-object v2, p0, Lof/m2;->h:Lof/n2;

    iget-object v2, v2, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentCellLayout(I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-static {v0, p2, p3}, Lof/m2;->a(Lcom/honeyspace/ui/common/CellLayout;II)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [I

    invoke-virtual {p0}, Lof/m2;->getFastRecyclerView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p0

    const/4 v3, 0x1

    if-eqz p0, :cond_0

    invoke-virtual {p0, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    const/4 v6, 0x0

    invoke-direct {v4, v6, v6, v5, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    aget p0, v2, v6

    sub-int/2addr p2, p0

    aget p0, v2, v3

    sub-int/2addr p3, p0

    invoke-virtual {v4, p2, p3}, Landroid/graphics/Rect;->contains(II)Z

    move-result p0

    xor-int/2addr v3, p0

    :cond_0
    if-nez v0, :cond_3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    if-eqz v3, :cond_2

    if-nez p4, :cond_2

    const-string v1, "MOVE_TO_OTHER"

    goto :goto_0

    :cond_2
    const-string v1, ""

    :goto_0
    return-object v1

    :cond_3
    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    instance-of p0, p1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz p0, :cond_5

    goto :goto_1

    :cond_5
    instance-of p0, v0, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz p0, :cond_6

    const-string v1, "Folder"

    goto :goto_1

    :cond_6
    instance-of p0, p1, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz p0, :cond_7

    goto :goto_1

    :cond_7
    instance-of p0, v0, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz p0, :cond_8

    goto :goto_1

    :cond_8
    const-string v1, "App"

    :cond_9
    :goto_1
    return-object v1
.end method

.method public final openHomeOptions(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->openHomeOptions(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/content/Context;)V

    return-void
.end method

.method public final openQuickOptions(Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
    .locals 8

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "anchorInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lof/m2;->h:Lof/n2;

    invoke-interface {p2}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/16 v7, 0x8

    move-object v2, p1

    move-object v4, p2

    invoke-static/range {v1 .. v7}, Lof/n2;->t(Lof/n2;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Ljava/lang/String;ZI)Z

    return-void
.end method

.method public final removeFromHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lof/m2;->h:Lof/n2;

    iget-object v0, p0, Lof/n2;->w:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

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
    iget-object p0, p0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B0(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public final removeItem(Landroid/view/View;)V
    .locals 8

    instance-of v0, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lof/m2;->h:Lof/n2;

    iget-object v0, p0, Lof/n2;->B:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v2, p0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lof/r1;

    iget-object v6, v6, Lof/r1;->h:Lkf/k;

    iget-object v6, v6, Lkf/k;->m:Ljava/lang/Integer;

    iget-object v7, p0, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-virtual {v2, v7}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v7

    if-nez v6, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v6, v7, :cond_3

    move v6, v3

    goto :goto_1

    :cond_3
    :goto_0
    move v6, v4

    :goto_1
    if-eqz v6, :cond_1

    goto :goto_2

    :cond_4
    move-object v1, v5

    :goto_2
    check-cast v1, Lof/r1;

    if-eqz v1, :cond_8

    iget-object p0, v1, Lof/r1;->h:Lkf/k;

    if-eqz p0, :cond_8

    iget-object p0, p0, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz p0, :cond_8

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->E(Landroid/view/View;)V

    iget-object p0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Llf/i0;

    invoke-virtual {v1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    move-object v6, p1

    check-cast v6, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v6}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v6

    if-ne v1, v6, :cond_6

    move v1, v3

    goto :goto_3

    :cond_6
    move v1, v4

    :goto_3
    if-eqz v1, :cond_5

    move-object v5, v0

    :cond_7
    check-cast v5, Llf/i0;

    if-eqz v5, :cond_8

    iget-object p0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {p0, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_8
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
    iget-object v0, p0, Lof/m2;->h:Lof/n2;

    iget-object v0, v0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v0, Lof/k2;

    iget-object v5, p0, Lof/m2;->h:Lof/n2;

    const/4 v9, 0x0

    move-object v4, v0

    move-object v6, p2

    move v7, p1

    move-object v8, p3

    invoke-direct/range {v4 .. v9}, Lof/k2;-><init>(Lof/n2;Landroid/view/View;ZLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)V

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

    iget-object v0, p0, Lof/m2;->h:Lof/n2;

    iget-object v0, v0, Lof/n2;->w:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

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
