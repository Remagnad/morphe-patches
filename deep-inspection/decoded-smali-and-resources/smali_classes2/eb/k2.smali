.class public final Leb/k2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/view/KeyEvent$Callback;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/view/KeyEvent$Callback;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p6, p0, Leb/k2;->e:I

    iput-object p1, p0, Leb/k2;->h:Landroid/view/KeyEvent$Callback;

    iput-object p2, p0, Leb/k2;->i:Ljava/lang/Object;

    iput-object p3, p0, Leb/k2;->j:Ljava/lang/Object;

    iput-object p4, p0, Leb/k2;->k:Ljava/lang/Object;

    iput-object p5, p0, Leb/k2;->l:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    sget-object v1, Lmm/n;->a:Lmm/n;

    iget v2, v0, Leb/k2;->e:I

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual/range {p0 .. p0}, Leb/k2;->invoke()V

    return-object v1

    .line 2
    :pswitch_1
    invoke-virtual/range {p0 .. p0}, Leb/k2;->invoke()V

    return-object v1

    .line 3
    :goto_0
    iget-object v1, v0, Leb/k2;->h:Landroid/view/KeyEvent$Callback;

    move-object v12, v1

    check-cast v12, Lcom/honeyspace/ui/common/CellLayout;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 4
    iget-object v1, v0, Leb/k2;->i:Ljava/lang/Object;

    move-object v9, v1

    check-cast v9, Llf/h0;

    .line 5
    iget v5, v9, Llf/h0;->n:I

    .line 6
    new-instance v6, Landroid/graphics/Point;

    iget-object v1, v0, Leb/k2;->j:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, Lof/n2;

    .line 7
    iget-object v1, v8, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    .line 8
    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    .line 9
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    .line 10
    iget-object v2, v8, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    .line 11
    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v3, Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-direct {v6, v1, v3}, Landroid/graphics/Point;-><init>(II)V

    .line 12
    sget-object v1, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v1

    iget v3, v9, Llf/h0;->v:I

    const/4 v7, 0x0

    const/4 v10, 0x1

    if-ne v3, v1, :cond_0

    move v1, v10

    goto :goto_1

    :cond_0
    move v1, v7

    .line 13
    :goto_1
    iget v3, v9, Llf/h0;->r:I

    .line 14
    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z(I)I

    move-result v2

    .line 15
    iget-object v3, v8, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v11

    invoke-interface {v11}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    if-eq v2, v11, :cond_1

    .line 16
    iget-object v11, v8, Lof/n2;->y:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v11}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    add-int/2addr v3, v10

    if-ne v2, v3, :cond_2

    :cond_1
    move v7, v10

    .line 17
    :cond_2
    iget-object v2, v0, Leb/k2;->k:Ljava/lang/Object;

    move-object v10, v2

    check-cast v10, Ljava/lang/Boolean;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addWidget immediate="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " item="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " boostAppWidgetOptionChanged="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 18
    invoke-static {v8, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 19
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    .line 20
    new-instance v11, Lkotlin/jvm/internal/z;

    invoke-direct {v11}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    iput-object v3, v11, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    if-eqz v7, :cond_3

    .line 21
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    invoke-virtual {v2}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    .line 22
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    invoke-virtual {v3}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v3

    iput-object v3, v11, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    :cond_3
    move-object v14, v2

    .line 23
    invoke-static {v12}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v15

    const/16 v16, 0x0

    new-instance v17, Lof/x1;

    iget-object v0, v0, Leb/k2;->l:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    const/4 v13, 0x0

    move-object/from16 v2, v17

    move v7, v1

    invoke-direct/range {v2 .. v13}, Lof/x1;-><init>(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;Landroid/content/Context;ILandroid/graphics/Point;ZLof/n2;Llf/h0;Ljava/lang/Boolean;Lkotlin/jvm/internal/z;Lcom/honeyspace/ui/common/CellLayout;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x2

    const/16 v18, 0x0

    move-object v13, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v17

    move/from16 v17, v0

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 11

    iget v0, p0, Leb/k2;->e:I

    iget-object v1, p0, Leb/k2;->l:Ljava/lang/Object;

    const/4 v2, 0x1

    iget-object v3, p0, Leb/k2;->k:Ljava/lang/Object;

    iget-object v4, p0, Leb/k2;->j:Ljava/lang/Object;

    const/4 v5, 0x4

    iget-object v6, p0, Leb/k2;->i:Ljava/lang/Object;

    iget-object p0, p0, Leb/k2;->h:Landroid/view/KeyEvent$Callback;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    .line 24
    :pswitch_0
    check-cast p0, Landroid/view/View;

    check-cast v6, Landroid/view/View$DragShadowBuilder;

    invoke-virtual {p0, v6}, Landroid/view/View;->updateDragShadow(Landroid/view/View$DragShadowBuilder;)V

    .line 25
    invoke-virtual {p0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 26
    check-cast v4, Ljava/util/ArrayList;

    .line 27
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 28
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 29
    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    .line 30
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 31
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 32
    :cond_1
    check-cast v3, Leb/m2;

    .line 33
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 34
    invoke-virtual {v3, v0}, Leb/m2;->h(Landroid/view/View;)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 35
    iget-object v4, v3, Leb/m2;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v4, v0, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney(Lcom/honeyspace/sdk/Honey;Z)Z

    goto :goto_1

    .line 36
    :cond_3
    iget-object p0, v3, Leb/m2;->e:Lhb/i0;

    .line 37
    iget-object p0, p0, Lhb/i0;->H:Lcb/h;

    if-eqz p0, :cond_4

    .line 38
    iget-boolean p0, p0, Lcb/h;->r:Z

    if-ne p0, v2, :cond_4

    move p0, v2

    goto :goto_2

    :cond_4
    const/4 p0, 0x0

    :goto_2
    if-eqz p0, :cond_6

    .line 39
    iget-object p0, v3, Leb/m2;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    .line 40
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result p0

    if-eqz p0, :cond_6

    .line 41
    iget-object p0, v3, Leb/m2;->e:Lhb/i0;

    iget-object v0, p0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_6

    .line 42
    check-cast v1, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-eqz v1, :cond_6

    .line 43
    invoke-interface {v1}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 44
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v3, Leb/m2;->m:Landroid/view/View;

    invoke-static {v4, v1}, Lhb/i0;->M0(Landroid/view/View;Landroid/graphics/PointF;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 45
    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "checkDragPositionExited "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 46
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    .line 47
    new-instance v1, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 48
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 49
    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    .line 50
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    .line 51
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 52
    :cond_5
    new-instance v0, Leb/f2;

    invoke-direct {v0, v3, v2}, Leb/f2;-><init>(Leb/m2;I)V

    invoke-virtual {p0, v1, v0}, Lhb/i0;->q(Ljava/util/ArrayList;Lum/a;)V

    :cond_6
    return-void

    .line 53
    :goto_4
    check-cast p0, Leb/w0;

    const-string v0, "onStart"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 54
    check-cast v6, Leb/w2;

    .line 55
    iget-object v0, v6, Leb/w2;->l:Lcom/honeyspace/sdk/HoneySharedData;

    const/4 v7, 0x0

    if-eqz v0, :cond_b

    .line 56
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    new-instance v8, Leb/s0;

    invoke-direct {v8, p0, v7}, Leb/s0;-><init>(Leb/w0;Lkotlin/coroutines/Continuation;)V

    iget-object v9, p0, Leb/w0;->n:Lkotlinx/coroutines/flow/Flow;

    invoke-static {v9, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v8

    .line 58
    iget-object v9, p0, Leb/w0;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;

    invoke-static {v9}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    .line 59
    iget-boolean v8, p0, Leb/w0;->e:Z

    if-eqz v8, :cond_8

    .line 60
    sget-object v8, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {v8}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getAppExecuteNotifyFlow()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v8

    new-instance v10, Leb/t0;

    invoke-direct {v10, p0, v7}, Leb/t0;-><init>(Leb/w0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v8, v10}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v8

    .line 61
    invoke-static {v9}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    const-string v8, "ExecuteCloseExternal"

    .line 62
    invoke-static {v0, v8}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v8

    if-eqz v8, :cond_7

    new-instance v10, Leb/u0;

    invoke-direct {v10, p0, v7}, Leb/u0;-><init>(Leb/w0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v8, v10}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 63
    invoke-static {v9}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_7
    const-string v8, "CloseExternalFolder"

    .line 64
    invoke-static {v0, v8}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_8

    new-instance v8, Leb/v0;

    invoke-direct {v8, p0, v7}, Leb/v0;-><init>(Leb/w0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 65
    invoke-static {v9}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    invoke-static {v0, v7}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    .line 66
    :cond_8
    iget-object v0, v6, Leb/w2;->h:Leb/u1;

    if-eqz v0, :cond_a

    .line 67
    check-cast v4, Lcom/honeyspace/ui/common/iconview/IconView;

    check-cast v3, Landroid/content/Context;

    check-cast v1, Lcom/honeyspace/common/utils/AccessibilityUtils;

    .line 68
    invoke-interface {v0}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object v7

    invoke-static {v6, v7, v9}, Leb/w2;->a(Leb/w2;Landroid/view/View;Landroid/view/ViewGroup;)V

    if-eqz v4, :cond_9

    .line 69
    invoke-virtual {v6, v3, v9, v4}, Leb/w2;->f(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/iconview/IconView;)V

    .line 70
    :cond_9
    new-instance v4, Landroidx/emoji2/text/l;

    invoke-direct {v4, v6, v3, v5, v1}, Landroidx/emoji2/text/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v9, v4}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 71
    new-instance v1, Leb/p0;

    invoke-direct {v1, p0, v2}, Leb/p0;-><init>(Leb/w0;I)V

    invoke-interface {v0, v1}, Leb/s1;->setCloseAction(Lum/a;)V

    :cond_a
    return-void

    :cond_b
    const-string p0, "honeySharedData"

    .line 72
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
