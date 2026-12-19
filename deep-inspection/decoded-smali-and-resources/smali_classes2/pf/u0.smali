.class public final Lpf/u0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final synthetic i:I

.field public final synthetic j:I

.field public final synthetic k:I

.field public final synthetic l:Lcom/honeyspace/sdk/source/entity/BaseItem;

.field public final synthetic m:Landroid/view/View;

.field public final synthetic n:Z

.field public final synthetic o:Lcom/honeyspace/ui/common/drag/DragType;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;IIILcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ZLcom/honeyspace/ui/common/drag/DragType;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpf/u0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput p2, p0, Lpf/u0;->i:I

    iput p3, p0, Lpf/u0;->j:I

    iput p4, p0, Lpf/u0;->k:I

    iput-object p5, p0, Lpf/u0;->l:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iput-object p6, p0, Lpf/u0;->m:Landroid/view/View;

    iput-boolean p7, p0, Lpf/u0;->n:Z

    iput-object p8, p0, Lpf/u0;->o:Lcom/honeyspace/ui/common/drag/DragType;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10

    new-instance p1, Lpf/u0;

    iget-object v1, p0, Lpf/u0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget v2, p0, Lpf/u0;->i:I

    iget v3, p0, Lpf/u0;->j:I

    iget v4, p0, Lpf/u0;->k:I

    iget-object v5, p0, Lpf/u0;->l:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v6, p0, Lpf/u0;->m:Landroid/view/View;

    iget-boolean v7, p0, Lpf/u0;->n:Z

    iget-object v8, p0, Lpf/u0;->o:Lcom/honeyspace/ui/common/drag/DragType;

    move-object v0, p1

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lpf/u0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;IIILcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ZLcom/honeyspace/ui/common/drag/DragType;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpf/u0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpf/u0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpf/u0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lpf/u0;->e:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lpf/u0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Llf/i0;

    invoke-virtual {v7}, Llf/i0;->isStackedWidgetItem()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v7}, Llf/i0;->c()I

    move-result v8

    iget v9, v0, Lpf/u0;->i:I

    if-ne v8, v9, :cond_3

    invoke-virtual {v7}, Llf/i0;->d()I

    move-result v8

    iget v9, v0, Lpf/u0;->j:I

    if-ne v8, v9, :cond_3

    invoke-virtual {v7}, Llf/i0;->e()I

    move-result v7

    iget v8, v0, Lpf/u0;->k:I

    if-ne v7, v8, :cond_3

    move v7, v3

    goto :goto_0

    :cond_3
    const/4 v7, 0x0

    :goto_0
    if-eqz v7, :cond_2

    goto :goto_1

    :cond_4
    const/4 v5, 0x0

    :goto_1
    check-cast v5, Llf/i0;

    if-eqz v5, :cond_a

    iget v13, v0, Lpf/u0;->i:I

    iget v14, v0, Lpf/u0;->j:I

    iget v15, v0, Lpf/u0;->k:I

    iget-boolean v4, v0, Lpf/u0;->n:Z

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "dropToStackedWidget stackedWidget="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v7, v0, Lpf/u0;->l:Lcom/honeyspace/sdk/source/entity/BaseItem;

    instance-of v12, v7, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v12, :cond_5

    new-instance v11, Llf/h0;

    iget-object v10, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    move-object v8, v10

    check-cast v8, Ljf/q;

    invoke-virtual {v8}, Ljf/q;->q()I

    move-result v8

    check-cast v7, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result v9

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    const-string v3, "item.componentName.flattenToShortString()"

    invoke-static {v6, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanX()I

    move-result v3

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanY()I

    move-result v16

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getUser()Landroid/os/UserHandle;

    move-result-object v17

    move-object v7, v11

    move-object/from16 v18, v10

    move-object v10, v6

    move-object v6, v11

    move v11, v3

    move v3, v12

    move/from16 v12, v16

    move-object/from16 v16, v17

    invoke-direct/range {v7 .. v16}, Llf/h0;-><init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;)V

    move-object/from16 v10, v18

    check-cast v10, Ljf/q;

    invoke-virtual {v10, v6}, Ljf/q;->v(Llf/i0;)V

    move-object/from16 v19, v6

    goto :goto_2

    :cond_5
    move v3, v12

    instance-of v6, v7, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    if-eqz v6, :cond_6

    check-cast v7, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    move-object/from16 v19, v7

    goto :goto_2

    :cond_6
    const/16 v19, 0x0

    :goto_2
    if-eqz v19, :cond_a

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->n:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v6, "AddToStackedWidget"

    invoke-static {v2, v6}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    if-eqz v2, :cond_a

    new-instance v6, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;

    invoke-virtual {v5}, Llf/i0;->getId()I

    move-result v17

    if-eqz v3, :cond_7

    const/16 v18, 0x0

    goto :goto_3

    :cond_7
    iget-object v3, v0, Lpf/u0;->m:Landroid/view/View;

    move-object/from16 v18, v3

    :goto_3
    iget-object v3, v0, Lpf/u0;->o:Lcom/honeyspace/ui/common/drag/DragType;

    if-eqz v3, :cond_8

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragType;->getFromState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v5

    move-object/from16 v21, v5

    goto :goto_4

    :cond_8
    const/16 v21, 0x0

    :goto_4
    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragType;->getFromId()I

    move-result v3

    move/from16 v22, v3

    goto :goto_5

    :cond_9
    const/16 v22, 0x1

    :goto_5
    move-object/from16 v16, v6

    move/from16 v20, v4

    invoke-direct/range {v16 .. v22}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;-><init>(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/WidgetItem;ZLcom/honeyspace/sdk/HoneyState;I)V

    const/4 v3, 0x1

    iput v3, v0, Lpf/u0;->e:I

    invoke-interface {v2, v6, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_a

    return-object v1

    :cond_a
    :goto_6
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
