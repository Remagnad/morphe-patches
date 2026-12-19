.class public final Lfd/k0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public h:I

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lfd/v0;


# direct methods
.method public constructor <init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfd/k0;->j:Lfd/v0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lfd/k0;

    iget-object p0, p0, Lfd/k0;->j:Lfd/v0;

    invoke-direct {v0, p0, p2}, Lfd/k0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lfd/k0;->i:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfd/k0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfd/k0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfd/k0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lfd/k0;->h:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    iget-object v8, v0, Lfd/k0;->j:Lfd/v0;

    if-eqz v2, :cond_2

    if-eq v2, v7, :cond_1

    if-ne v2, v5, :cond_0

    iget v0, v0, Lfd/k0;->e:I

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v24, v3

    goto/16 :goto_b

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v2, v0, Lfd/k0;->e:I

    iget-object v9, v0, Lfd/k0;->i:Ljava/lang/Object;

    check-cast v9, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v24, v3

    goto/16 :goto_a

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lfd/k0;->i:Ljava/lang/Object;

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;

    invoke-virtual {v8}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->j()Z

    move-result v2

    if-nez v2, :cond_3

    const-string v0, "Can\'t Add Item. Item count max"

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3

    :cond_3
    invoke-virtual {v8}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v0, "Can\'t Add Item. There is no Item"

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v8}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->v()V

    return-object v3

    :cond_4
    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;->getId()I

    move-result v2

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v10

    invoke-virtual {v10}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v10

    if-ne v2, v10, :cond_17

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;->getId()I

    move-result v2

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;->getFromState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v10

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;->getFromContainerId()I

    move-result v11

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "id="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " AddToStackedWidget - fromState: "

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", fromContainerId: "

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v8, Lfd/v0;->r:Lbd/c;

    if-eqz v2, :cond_5

    iget-object v2, v2, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v2

    goto :goto_0

    :cond_5
    move v2, v6

    :goto_0
    invoke-static {v2, v6}, Ljava/lang/Integer;->max(II)I

    move-result v2

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;->getFromState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v10

    instance-of v11, v10, Lcom/honeyspace/sdk/HomeScreen$Normal;

    if-eqz v11, :cond_6

    goto :goto_1

    :cond_6
    instance-of v10, v10, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    if-eqz v10, :cond_7

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;->getFromContainerId()I

    move-result v10

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v11

    if-eq v10, v11, :cond_7

    :goto_1
    move v10, v7

    goto :goto_2

    :cond_7
    move v10, v6

    :goto_2
    invoke-virtual {v8}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v11

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;->getView()Landroid/view/View;

    move-result-object v15

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;->getWidgetItem()Lcom/honeyspace/sdk/source/entity/WidgetItem;

    move-result-object v12

    add-int/lit8 v14, v2, 0x1

    if-eqz v12, :cond_10

    iget-object v13, v11, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_a

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v4, v17

    check-cast v4, Lcd/e;

    iget-object v4, v4, Lcd/e;->a:Lcd/f;

    iget v4, v4, Lcd/f;->h:I

    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getAppWidgetId()I

    move-result v7

    if-ne v4, v7, :cond_8

    const/4 v4, 0x1

    goto :goto_4

    :cond_8
    move v4, v6

    :goto_4
    if-eqz v4, :cond_9

    goto :goto_5

    :cond_9
    const/4 v7, 0x1

    goto :goto_3

    :cond_a
    const/16 v17, 0x0

    :goto_5
    if-eqz v17, :cond_b

    iget v4, v11, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getAppWidgetId()I

    move-result v7

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "Id="

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", failed addWidget appWidgetId Duplication appWidgetId="

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object/from16 v24, v3

    goto/16 :goto_8

    :cond_b
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "addWidget - item: "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", rank: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", isTempItem: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v4, Lcd/f;

    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getAppWidgetId()I

    move-result v16

    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getComponent()Ljava/lang/String;

    move-result-object v17

    iget-object v6, v11, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    if-eqz v6, :cond_c

    iget v6, v6, Lcd/g;->b:I

    goto :goto_6

    :cond_c
    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v6

    :goto_6
    iget-object v5, v11, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    if-eqz v5, :cond_d

    iget v5, v5, Lcd/g;->c:I

    goto :goto_7

    :cond_d
    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v5

    :goto_7
    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getUser()Landroid/os/UserHandle;

    move-result-object v18

    const/16 v20, 0x0

    const/16 v22, 0x80

    move-object v12, v4

    move-object/from16 v23, v13

    move v13, v7

    move v7, v14

    move/from16 v14, v16

    move-object/from16 v24, v3

    move-object v3, v15

    move-object/from16 v15, v17

    move/from16 v16, v6

    move/from16 v17, v5

    move/from16 v19, v7

    move/from16 v21, v10

    invoke-direct/range {v12 .. v22}, Lcd/f;-><init>(IILjava/lang/String;IILandroid/os/UserHandle;IIZI)V

    instance-of v5, v3, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v5, :cond_e

    move-object v15, v3

    check-cast v15, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    iget v5, v11, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    invoke-virtual {v15, v5}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setContainerItemId(I)V

    :cond_e
    invoke-virtual {v11, v7, v3, v4}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->c(ILandroid/view/View;Lcd/f;)V

    if-nez v10, :cond_f

    iget v3, v11, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    iget-object v5, v11, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->h:Ldd/a;

    check-cast v5, Lad/e;

    invoke-virtual {v5, v4, v3}, Lad/e;->c(Lcd/f;I)V

    :cond_f
    invoke-virtual/range {v23 .. v23}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x2

    if-lt v3, v4, :cond_11

    iget-object v12, v11, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->m:Lcom/honeyspace/common/log/SALogging;

    iget-object v13, v11, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->e:Landroid/content/Context;

    const-string v14, "503"

    const-string v15, "5023"

    const-wide/16 v16, 0x0

    const-string v18, "1"

    const/16 v19, 0x0

    const/16 v20, 0x28

    const/16 v21, 0x0

    invoke-static/range {v12 .. v21}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_8

    :cond_10
    move-object/from16 v24, v3

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_11
    :goto_8
    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;->getView()Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_12

    goto :goto_9

    :cond_12
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_9
    invoke-virtual {v8}, Lfd/v0;->j()Lkotlinx/coroutines/Job;

    move-result-object v3

    iput-object v9, v0, Lfd/k0;->i:Ljava/lang/Object;

    iput v2, v0, Lfd/k0;->e:I

    const/4 v4, 0x1

    iput v4, v0, Lfd/k0;->h:I

    invoke-interface {v3, v0}, Lkotlinx/coroutines/Job;->join(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_13

    return-object v1

    :cond_13
    :goto_a
    iget-object v3, v8, Lfd/v0;->j:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    invoke-virtual {v8, v3}, Lfd/v0;->c(Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;)V

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AddToStackedWidgetEventData;->getShouldOpenEdit()Z

    move-result v3

    if-eqz v3, :cond_14

    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Lfd/v0;->f(Z)V

    goto :goto_c

    :cond_14
    const/4 v3, 0x0

    iput-object v3, v0, Lfd/k0;->i:Ljava/lang/Object;

    iput v2, v0, Lfd/k0;->e:I

    const/4 v3, 0x2

    iput v3, v0, Lfd/k0;->h:I

    const-wide/16 v3, 0x64

    invoke-static {v3, v4, v0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_15

    return-object v1

    :cond_15
    move v0, v2

    :goto_b
    iget-object v1, v8, Lfd/v0;->r:Lbd/c;

    if-eqz v1, :cond_16

    iget-object v1, v1, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetScroll()V

    :cond_16
    const/4 v1, 0x1

    add-int/2addr v0, v1

    const/16 v1, 0x190

    invoke-virtual {v8, v0, v1}, Lfd/v0;->h(II)V

    goto :goto_c

    :cond_17
    move-object/from16 v24, v3

    :goto_c
    return-object v24
.end method
