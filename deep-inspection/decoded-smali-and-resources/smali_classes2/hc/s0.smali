.class public final synthetic Lhc/s0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lhc/s0;->e:I

    iput-object p2, p0, Lhc/s0;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget v2, v0, Lhc/s0;->e:I

    const/4 v3, 0x0

    const/4 v4, 0x4

    iget-object v0, v0, Lhc/s0;->h:Ljava/lang/Object;

    const/4 v5, 0x0

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_14

    :pswitch_0
    check-cast v0, Lfd/y;

    const-string v2, "$editDragOperator"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "event"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 v6, 0x1

    if-nez v2, :cond_0

    goto/16 :goto_12

    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v2

    const-string v7, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo"

    invoke-static {v2, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getAction()I

    move-result v8

    const/4 v9, -0x1

    iget-object v10, v0, Lfd/y;->i:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;

    const-string v11, "Id="

    iget-object v12, v0, Lfd/y;->h:Landroidx/viewpager2/widget/ViewPager2;

    iget-object v13, v0, Lfd/y;->m:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    const-string v14, "stackedWidgetDragCallback"

    packed-switch v8, :pswitch_data_1

    goto/16 :goto_12

    :pswitch_1
    const-string v1, "ACTION_DRAG_EXITED"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v10, v6}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;->setIndicatorClickable(Z)V

    iget-object v1, v0, Lfd/y;->w:Lfd/d;

    if-eqz v1, :cond_3

    check-cast v1, Lfd/h;

    iget-object v1, v1, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iput-boolean v3, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->f0:Z

    iput-boolean v3, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->g0:Z

    iget v1, v13, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    iget v4, v0, Lfd/y;->x:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", item removed position="

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lfd/y;->w:Lfd/d;

    if-eqz v1, :cond_2

    iget v0, v0, Lfd/y;->x:I

    check-cast v1, Lfd/h;

    iget-object v1, v1, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onItemDragOut - rank: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->t:Lcom/honeyspace/sdk/HoneyState;

    sget-object v5, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v0, "fail Item Drag out. currentState is StackedWidgetEdit"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->C:Landroidx/lifecycle/MutableLiveData;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v4, v5}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->t(I)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v7, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->m:Lcom/honeyspace/common/log/SALogging;

    iget-object v8, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->e:Landroid/content/Context;

    const-string v9, "503"

    const-string v10, "5022"

    const-wide/16 v11, 0x0

    const-string v13, "2"

    const/4 v14, 0x0

    const/16 v15, 0x28

    const/16 v16, 0x0

    invoke-static/range {v7 .. v16}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :goto_0
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-virtual {v2, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_30

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto/16 :goto_12

    :cond_2
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_3
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :pswitch_2
    const-string v2, "ACTION_DRAG_ENTERED"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;->setIndicatorClickable(Z)V

    iget-object v2, v0, Lfd/y;->w:Lfd/d;

    if-eqz v2, :cond_8

    check-cast v2, Lfd/h;

    iget-object v2, v2, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iput-boolean v6, v2, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->f0:Z

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->d(Z)V

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-nez v2, :cond_4

    goto/16 :goto_12

    :cond_4
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragInfo;

    iget v2, v0, Lfd/y;->x:I

    if-eq v2, v9, :cond_5

    iget-object v15, v0, Lfd/y;->j:Lkotlinx/coroutines/CoroutineScope;

    const/16 v16, 0x0

    const/16 v17, 0x0

    new-instance v1, Lfd/p;

    invoke-direct {v1, v0, v5}, Lfd/p;-><init>(Lfd/y;Lkotlin/coroutines/Continuation;)V

    const/16 v19, 0x3

    const/16 v20, 0x0

    move-object/from16 v18, v1

    invoke-static/range {v15 .. v20}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lfd/y;->s:Lkotlinx/coroutines/Job;

    goto/16 :goto_12

    :cond_5
    invoke-virtual {v12}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v2

    add-int/2addr v2, v6

    iput v2, v0, Lfd/y;->x:I

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Drag entered at "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    iget-object v0, v0, Lfd/y;->w:Lfd/d;

    if-eqz v0, :cond_7

    check-cast v0, Lfd/h;

    iget-object v0, v0, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iput-boolean v6, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->g0:Z

    goto/16 :goto_12

    :cond_7
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_8
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :pswitch_3
    const-string v1, "ACTION_DRAG_ENDED"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v10, v6}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;->setIndicatorClickable(Z)V

    iget-object v1, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    if-nez v1, :cond_f

    invoke-virtual {v0}, Lfd/y;->c()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {v0}, Lfd/y;->d()Z

    move-result v1

    if-nez v1, :cond_f

    iget v1, v0, Lfd/y;->x:I

    if-eq v1, v9, :cond_f

    iget-object v4, v0, Lfd/y;->w:Lfd/d;

    if-eqz v4, :cond_e

    invoke-virtual {v12}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v7

    check-cast v4, Lfd/h;

    if-eq v1, v7, :cond_f

    iget-object v8, v4, Lfd/h;->o:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    add-int/2addr v8, v9

    if-ne v7, v8, :cond_9

    goto/16 :goto_4

    :cond_9
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "onItemChangeFinished from="

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " to="

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, v4, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    if-eq v1, v7, :cond_d

    iget-object v8, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v1, v11, :cond_f

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-lt v7, v11, :cond_a

    goto/16 :goto_4

    :cond_a
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "changeWidget from="

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-le v1, v7, :cond_b

    move v11, v1

    move v10, v7

    goto :goto_2

    :cond_b
    move v10, v1

    move v11, v7

    :goto_2
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    const-string v13, "_childItems[fromPosition]"

    invoke-static {v12, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Lcd/e;

    iget-object v13, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->W:Landroidx/lifecycle/MutableLiveData;

    sget-object v15, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v13, v15}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {v8, v7, v12}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    if-gt v10, v11, :cond_c

    :goto_3
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcd/e;

    iget-object v1, v1, Lcd/e;->a:Lcd/f;

    iput v10, v1, Lcd/f;->m:I

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcd/e;

    iget-object v1, v1, Lcd/e;->a:Lcd/f;

    iget v7, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    iget-object v12, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->h:Ldd/a;

    check-cast v12, Lad/e;

    invoke-virtual {v12, v1, v7}, Lad/e;->c(Lcd/f;I)V

    if-eq v10, v11, :cond_c

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_c
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v13, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v15, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->m:Lcom/honeyspace/common/log/SALogging;

    iget-object v1, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->e:Landroid/content/Context;

    const-string v17, "503"

    const-string v18, "5026"

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x38

    const/16 v24, 0x0

    move-object/from16 v16, v1

    invoke-static/range {v15 .. v24}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_4

    :cond_d
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_4

    :cond_e
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_f
    :goto_4
    iget-object v1, v0, Lfd/y;->s:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_10

    invoke-static {v1, v5, v6, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_10
    iput-object v5, v0, Lfd/y;->s:Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Lfd/y;->a()V

    invoke-virtual {v0}, Lfd/y;->b()V

    iget-object v1, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_11

    invoke-static {v1, v5, v6, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_11
    iput-object v5, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    iget-object v1, v0, Lfd/y;->r:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_12

    invoke-static {v1, v5, v6, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_12
    iput-object v5, v0, Lfd/y;->r:Lkotlinx/coroutines/Job;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_13

    goto :goto_5

    :cond_13
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_5
    iget-object v1, v0, Lfd/y;->w:Lfd/d;

    if-eqz v1, :cond_14

    check-cast v1, Lfd/h;

    iget-object v1, v1, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iput-boolean v3, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->f0:Z

    invoke-virtual {v1, v6}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->d(Z)V

    iput-object v5, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->m0:Lcd/e;

    iput-boolean v3, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->g0:Z

    iput v9, v0, Lfd/y;->x:I

    goto/16 :goto_12

    :cond_14
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :pswitch_4
    iget v4, v13, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragType;->getFromState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v7

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragType;->getFromId()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ACTION_DROP - from: "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", id: "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    if-eqz v4, :cond_16

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v3, :cond_15

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragInfo;

    goto :goto_6

    :cond_15
    move-object v1, v5

    :goto_6
    if-eqz v1, :cond_1b

    iget-object v7, v0, Lfd/y;->j:Lkotlinx/coroutines/CoroutineScope;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lfd/o;

    invoke-direct {v10, v0, v1, v5}, Lfd/o;-><init>(Lfd/y;Lcom/honeyspace/ui/common/drag/DragInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto/16 :goto_9

    :cond_16
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    const-string v4, "tempItem"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v13, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_17
    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_19

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcd/e;

    iget-object v8, v7, Lcd/e;->a:Lcd/f;

    iget-boolean v9, v8, Lcd/f;->o:Z

    if-eqz v9, :cond_17

    iget v8, v8, Lcd/f;->e:I

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    if-ne v8, v9, :cond_17

    iget v8, v13, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    const-string v9, " updateTempChild - "

    invoke-static {v11, v8, v9}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v7, Lcd/e;->a:Lcd/f;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v13, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v8, v13, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    iget-object v10, v13, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->h:Ldd/a;

    check-cast v10, Lad/e;

    invoke-virtual {v10, v9, v8}, Lad/e;->c(Lcd/f;I)V

    iget-object v7, v7, Lcd/e;->b:Landroid/view/View;

    if-eqz v7, :cond_18

    invoke-virtual {v7, v5}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_18
    iput-boolean v3, v9, Lcd/f;->o:Z

    goto :goto_7

    :cond_19
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    instance-of v4, v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v4, :cond_1a

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    goto :goto_8

    :cond_1a
    move-object v0, v5

    :goto_8
    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1b

    invoke-static {v12}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    new-instance v4, Lfd/n;

    invoke-direct {v4, v0, v3, v1, v5}, Lfd/n;-><init>(Lcom/honeyspace/ui/common/drag/DragInfo;Landroid/view/View;Landroid/view/DragEvent;Lkotlin/coroutines/Continuation;)V

    const/16 v18, 0x3

    const/16 v19, 0x0

    move-object/from16 v17, v4

    invoke-static/range {v14 .. v19}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1b
    :goto_9
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v0

    iget v1, v13, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/drag/DragType;->from(I)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDropCallback()Lum/e;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/drag/DropTarget$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$StackedWidgetEdit;

    invoke-interface {v0, v1, v2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_12

    :pswitch_5
    iget-object v2, v0, Lfd/y;->s:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_1c

    invoke-interface {v2}, Lkotlinx/coroutines/Job;->isCompleted()Z

    move-result v2

    if-ne v2, v6, :cond_1c

    move v2, v6

    goto :goto_a

    :cond_1c
    move v2, v3

    :goto_a
    if-eqz v2, :cond_30

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-nez v2, :cond_1d

    goto/16 :goto_12

    :cond_1d
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getY()F

    move-result v4

    iget-object v7, v0, Lfd/y;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;

    invoke-static {v7}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v8

    check-cast v8, Lbd/e;

    if-eqz v8, :cond_1f

    iget-object v8, v8, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v8}, Landroid/view/View;->getTop()I

    move-result v10

    int-to-float v10, v10

    cmpl-float v10, v10, v4

    if-gtz v10, :cond_1e

    invoke-virtual {v8}, Landroid/view/View;->getBottom()I

    move-result v8

    int-to-float v8, v8

    cmpg-float v4, v8, v4

    if-gez v4, :cond_1f

    :cond_1e
    move v4, v6

    goto :goto_b

    :cond_1f
    move v4, v3

    :goto_b
    if-eqz v4, :cond_20

    invoke-virtual {v0}, Lfd/y;->a()V

    invoke-virtual {v0}, Lfd/y;->b()V

    iget-object v1, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    if-nez v1, :cond_30

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_30

    iget-object v7, v0, Lfd/y;->j:Lkotlinx/coroutines/CoroutineScope;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lfd/r;

    invoke-direct {v10, v1, v0, v5}, Lfd/r;-><init>(Landroid/view/View;Lfd/y;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    goto/16 :goto_12

    :cond_20
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getX()F

    move-result v2

    invoke-static {v7}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v4

    check-cast v4, Lbd/e;

    iget-boolean v8, v0, Lfd/y;->n:Z

    if-eqz v4, :cond_22

    iget-object v4, v4, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v8, :cond_21

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {v13}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->o()I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    sub-int/2addr v4, v10

    int-to-float v4, v4

    cmpg-float v2, v4, v2

    if-gez v2, :cond_22

    goto :goto_c

    :cond_21
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    invoke-virtual {v13}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->o()I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    add-int/2addr v10, v4

    int-to-float v4, v10

    cmpl-float v2, v4, v2

    if-lez v2, :cond_22

    :goto_c
    move v2, v6

    goto :goto_d

    :cond_22
    move v2, v3

    :goto_d
    if-eqz v2, :cond_26

    iget-object v1, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_23

    invoke-static {v1, v5, v6, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_23
    iput-object v5, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Lfd/y;->b()V

    invoke-virtual {v12}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v1

    sub-int/2addr v1, v6

    iget-object v2, v0, Lfd/y;->u:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_24

    invoke-interface {v2}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v2

    if-ne v2, v6, :cond_24

    move v2, v6

    goto :goto_e

    :cond_24
    move v2, v3

    :goto_e
    if-nez v2, :cond_30

    iget-object v2, v0, Lfd/y;->r:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_25

    invoke-interface {v2}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v2

    if-ne v2, v6, :cond_25

    move v3, v6

    :cond_25
    if-nez v3, :cond_30

    if-ltz v1, :cond_30

    iget-object v2, v12, Landroidx/viewpager2/widget/ViewPager2;->t:Lw3/b;

    iget-object v2, v2, Lw3/b;->b:Lw3/e;

    iget-boolean v2, v2, Lw3/e;->m:Z

    if-nez v2, :cond_30

    invoke-virtual {v0}, Lfd/y;->d()Z

    move-result v2

    if-nez v2, :cond_30

    invoke-virtual {v12}, Landroidx/viewpager2/widget/ViewPager2;->getScrollState()I

    move-result v2

    if-nez v2, :cond_30

    invoke-virtual {v12}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v2

    iget-object v7, v0, Lfd/y;->j:Lkotlinx/coroutines/CoroutineScope;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lfd/s;

    invoke-direct {v10, v0, v2, v1, v5}, Lfd/s;-><init>(Lfd/y;IILkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lfd/y;->u:Lkotlinx/coroutines/Job;

    goto/16 :goto_12

    :cond_26
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getX()F

    move-result v1

    invoke-static {v7}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    check-cast v2, Lbd/e;

    if-eqz v2, :cond_28

    iget-object v2, v2, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v8, :cond_27

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {v13}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->o()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v2

    int-to-float v2, v4

    cmpl-float v1, v2, v1

    if-lez v1, :cond_28

    goto :goto_f

    :cond_27
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    invoke-virtual {v13}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->o()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v2, v4

    int-to-float v2, v2

    cmpg-float v1, v2, v1

    if-gez v1, :cond_28

    :goto_f
    move v1, v6

    goto :goto_10

    :cond_28
    move v1, v3

    :goto_10
    if-eqz v1, :cond_2d

    iget-object v1, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_29

    invoke-static {v1, v5, v6, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_29
    iput-object v5, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Lfd/y;->a()V

    invoke-virtual {v12}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v1

    add-int/2addr v1, v6

    iget-object v2, v0, Lfd/y;->v:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_2a

    invoke-interface {v2}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v2

    if-ne v2, v6, :cond_2a

    move v2, v6

    goto :goto_11

    :cond_2a
    move v2, v3

    :goto_11
    if-nez v2, :cond_30

    iget-object v2, v0, Lfd/y;->r:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_2b

    invoke-interface {v2}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v2

    if-ne v2, v6, :cond_2b

    move v3, v6

    :cond_2b
    if-nez v3, :cond_30

    iget-object v2, v0, Lfd/y;->w:Lfd/d;

    if-eqz v2, :cond_2c

    check-cast v2, Lfd/h;

    iget-object v2, v2, Lfd/h;->o:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v2, v9

    if-ge v1, v2, :cond_30

    iget-object v2, v12, Landroidx/viewpager2/widget/ViewPager2;->t:Lw3/b;

    iget-object v2, v2, Lw3/b;->b:Lw3/e;

    iget-boolean v2, v2, Lw3/e;->m:Z

    if-nez v2, :cond_30

    invoke-virtual {v12}, Landroidx/viewpager2/widget/ViewPager2;->getScrollState()I

    move-result v2

    if-nez v2, :cond_30

    invoke-virtual {v12}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v2

    iget-object v7, v0, Lfd/y;->j:Lkotlinx/coroutines/CoroutineScope;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lfd/s;

    invoke-direct {v10, v0, v2, v1, v5}, Lfd/s;-><init>(Lfd/y;IILkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lfd/y;->v:Lkotlinx/coroutines/Job;

    goto :goto_12

    :cond_2c
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_2d
    invoke-virtual {v0}, Lfd/y;->a()V

    invoke-virtual {v0}, Lfd/y;->b()V

    iget-object v1, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_2e

    invoke-static {v1, v5, v6, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_2e
    iput-object v5, v0, Lfd/y;->t:Lkotlinx/coroutines/Job;

    iget-object v1, v0, Lfd/y;->r:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_2f

    invoke-static {v1, v5, v6, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_2f
    iput-object v5, v0, Lfd/y;->r:Lkotlinx/coroutines/Job;

    goto :goto_12

    :pswitch_6
    const-string v1, "ACTION_DRAG_STARTED"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_30
    :goto_12
    return v6

    :pswitch_7
    check-cast v0, Lhc/q1;

    const-string v2, "this$0"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getAction()I

    move-result v2

    if-ne v2, v4, :cond_32

    invoke-virtual {v0}, Lhc/q1;->k()Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    move-result-object v2

    iget-boolean v2, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v2, :cond_32

    iget-object v2, v0, Lhc/q1;->D:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    if-eqz v2, :cond_31

    invoke-static {v2}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v2

    invoke-virtual {v2}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    goto :goto_13

    :cond_31
    const-string v0, "hotseatCellLayout"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_32
    iget-object v0, v0, Lhc/e;->i:Lic/a;

    if-eqz v0, :cond_33

    invoke-interface {v0, v1}, Lic/a;->a(Landroid/view/DragEvent;)Z

    move-result v3

    :cond_33
    return v3

    :goto_14
    check-cast v0, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    move-object/from16 v2, p1

    invoke-static {v0, v2, v1}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->a(Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;Landroid/view/View;Landroid/view/DragEvent;)Z

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
