.class public final synthetic Lhj/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhj/z;


# direct methods
.method public synthetic constructor <init>(Lhj/z;I)V
    .locals 0

    iput p2, p0, Lhj/c;->e:I

    iput-object p1, p0, Lhj/c;->h:Lhj/z;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v0, Lhj/c;->e:I

    const-string v4, "event"

    const-string v5, "view"

    const-string v6, "scrollDragOperator"

    iget-object v0, v0, Lhj/c;->h:Lhj/z;

    const-string v7, "this$0"

    const/4 v8, 0x1

    const/4 v9, 0x0

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_24

    :pswitch_0
    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lhj/z;->r:Lf/o;

    if-eqz v0, :cond_0

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lf/o;->d(Landroid/view/View;Landroid/view/DragEvent;)V

    return v8

    :cond_0
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :pswitch_1
    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    const/4 v3, 0x5

    const/4 v4, 0x0

    if-ne v3, v1, :cond_2

    iget-object v1, v0, Lhj/z;->r:Lf/o;

    if-eqz v1, :cond_1

    iput v4, v1, Lf/o;->e:I

    invoke-virtual {v0, v4}, Lhj/z;->i(I)V

    goto :goto_0

    :cond_1
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_2
    :goto_0
    iget-object v1, v0, Lhj/z;->p:Lhj/c0;

    const-string v6, "dragOperator"

    if-eqz v1, :cond_4a

    invoke-virtual {v1, v2}, Lcom/honeyspace/common/ui/LongLongClickOperator;->checkLongLongClick(Landroid/view/DragEvent;)V

    iget-object v0, v0, Lhj/z;->p:Lhj/c0;

    if-eqz v0, :cond_49

    iget-object v1, v0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-nez v1, :cond_3

    iget-object v1, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-nez v1, :cond_3

    goto/16 :goto_23

    :cond_3
    iget-boolean v1, v0, Lhj/c0;->s:Z

    const/4 v6, 0x4

    if-eqz v1, :cond_5

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    const-string v3, "onDrag: "

    if-ne v1, v6, :cond_4

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lhj/c0;->l(Z)V

    goto/16 :goto_23

    :cond_4
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    if-ne v1, v8, :cond_48

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Lhj/c0;->l(Z)V

    iput-boolean v4, v0, Lhj/c0;->z:Z

    goto/16 :goto_23

    :cond_5
    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    const/4 v7, 0x3

    const/4 v10, 0x7

    const-string v11, " -> "

    const-string v12, "favoriteAdapter"

    iget-object v13, v0, Lhj/c0;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    iget-object v14, v0, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    const/4 v15, -0x1

    packed-switch v1, :pswitch_data_1

    goto/16 :goto_23

    :pswitch_2
    const-string v1, "onDragExited"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput v6, v0, Lhj/c0;->p:I

    invoke-virtual {v0}, Lhj/c0;->a()Z

    invoke-virtual {v0, v4}, Lhj/c0;->b(Z)V

    iget-boolean v1, v0, Lhj/c0;->r:Z

    if-nez v1, :cond_48

    iget v1, v0, Lhj/c0;->k:I

    if-eq v1, v15, :cond_48

    iget-object v2, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v2, :cond_6

    invoke-virtual {v2, v1, v4}, Lhj/t;->d(IZ)V

    :cond_6
    iput v15, v0, Lhj/c0;->k:I

    iput v15, v0, Lhj/c0;->m:I

    iput v15, v0, Lhj/c0;->l:I

    goto/16 :goto_23

    :pswitch_3
    const-string v1, "onDragEntered"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput v7, v0, Lhj/c0;->p:I

    goto/16 :goto_23

    :pswitch_4
    const-string v1, "onDragEnded"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lhj/c0;->l(Z)V

    iget v1, v0, Lhj/c0;->p:I

    if-ne v1, v6, :cond_8

    invoke-virtual {v0}, Lhj/c0;->a()Z

    iget-boolean v1, v0, Lhj/c0;->r:Z

    if-nez v1, :cond_7

    iget v1, v0, Lhj/c0;->k:I

    if-eq v1, v15, :cond_7

    iget-object v2, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v2, :cond_9

    iget-object v3, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {v2, v1, v3}, Lhj/t;->d(IZ)V

    goto :goto_1

    :cond_7
    iget-object v1, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {v14}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->q()Z

    move-result v1

    if-nez v1, :cond_9

    iget-boolean v1, v0, Lhj/c0;->t:Z

    if-nez v1, :cond_9

    iget-object v1, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lhj/t;->c()V

    goto :goto_1

    :cond_8
    iget-object v1, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {v14}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->q()Z

    move-result v1

    if-nez v1, :cond_9

    iget-boolean v1, v0, Lhj/c0;->t:Z

    if-nez v1, :cond_9

    iget-object v1, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lhj/t;->c()V

    :cond_9
    :goto_1
    const/4 v1, 0x2

    iput v1, v0, Lhj/c0;->p:I

    invoke-virtual {v13}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    move v2, v4

    :goto_2
    if-ge v2, v1, :cond_d

    invoke-virtual {v13, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    instance-of v5, v3, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz v5, :cond_a

    check-cast v3, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    goto :goto_3

    :cond_a
    move-object v3, v9

    :goto_3
    if-eqz v3, :cond_b

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->getIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v3

    goto :goto_4

    :cond_b
    move-object v3, v9

    :goto_4
    if-nez v3, :cond_c

    goto :goto_5

    :cond_c
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_d
    iget-object v1, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v1, :cond_10

    iget-object v1, v1, Lhj/t;->a:Lhj/z;

    iget-boolean v2, v1, Lhj/z;->j:Z

    if-nez v2, :cond_10

    iget-object v2, v1, Lhj/z;->u:Lhj/m0;

    if-eqz v2, :cond_f

    invoke-virtual {v2}, Landroidx/recyclerview/widget/w0;->getItemCount()I

    move-result v3

    if-lez v3, :cond_e

    invoke-virtual {v2}, Landroidx/recyclerview/widget/w0;->getItemCount()I

    move-result v3

    add-int/2addr v3, v15

    iget-object v5, v2, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v5, v5, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_e

    iput-boolean v4, v2, Lhj/m0;->p:Z

    invoke-virtual {v2}, Landroidx/recyclerview/widget/w0;->getItemCount()I

    move-result v3

    add-int/2addr v3, v15

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    :cond_e
    invoke-static {v1, v4}, Lhj/z;->e(Lhj/z;Z)V

    goto :goto_6

    :cond_f
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_10
    :goto_6
    sget-object v1, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->INSTANCE:Lcom/honeyspace/common/utils/KeyguardManagerHelper;

    iget-object v2, v0, Lhj/c0;->e:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->isDeviceLocked(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_11

    iget-object v1, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_11
    iget-object v1, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->S:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v13}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v1

    instance-of v2, v1, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;

    if-eqz v2, :cond_12

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;

    goto :goto_7

    :cond_12
    move-object v1, v9

    :goto_7
    if-nez v1, :cond_13

    goto :goto_8

    :cond_13
    iput-object v9, v1, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;->V:Lum/a;

    :goto_8
    invoke-virtual {v0, v4}, Lhj/c0;->b(Z)V

    goto/16 :goto_23

    :pswitch_5
    invoke-virtual {v0}, Lhj/c0;->a()Z

    move-result v1

    iget v2, v0, Lhj/c0;->p:I

    if-ne v2, v10, :cond_21

    iget v1, v0, Lhj/c0;->k:I

    iget v2, v0, Lhj/c0;->v:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "onDropFolder: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v1, v0, Lhj/c0;->v:I

    invoke-virtual {v13, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;->e(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_14

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    goto :goto_9

    :cond_14
    move-object v1, v9

    :goto_9
    instance-of v2, v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v2, :cond_15

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    goto :goto_a

    :cond_15
    move-object v1, v9

    :goto_a
    if-eqz v1, :cond_30

    iget-boolean v2, v0, Lhj/c0;->r:Z

    if-nez v2, :cond_17

    iget-object v2, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-nez v2, :cond_16

    goto :goto_b

    :cond_16
    invoke-virtual {v2, v8}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setFavorite(Z)V

    :cond_17
    :goto_b
    iget-boolean v2, v0, Lhj/c0;->r:Z

    if-eqz v2, :cond_18

    iget v15, v0, Lhj/c0;->m:I

    :cond_18
    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getType()Ljava/lang/String;

    move-result-object v2

    sget-object v5, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_19

    move v5, v8

    goto :goto_c

    :cond_19
    sget-object v5, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    :goto_c
    if-eqz v5, :cond_1d

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getStartPos()I

    move-result v1

    iget-object v2, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v2, :cond_1c

    iget-boolean v5, v0, Lhj/c0;->r:Z

    if-eqz v5, :cond_1a

    goto :goto_d

    :cond_1a
    iget-object v9, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    :goto_d
    const-string v5, "onCreateFolder : "

    const-string v6, " item="

    invoke-static {v5, v15, v11, v1, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v2, Lhj/t;->a:Lhj/z;

    invoke-static {v7, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-ne v15, v1, :cond_1b

    goto :goto_e

    :cond_1b
    iget-object v2, v2, Lhj/t;->b:Lhj/c0;

    iput-boolean v8, v2, Lhj/c0;->t:Z

    iget-object v2, v7, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v10, "createFolder : "

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v2}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    iget-object v6, v2, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->s:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v10, 0x0

    new-instance v11, Ljj/d;

    const/4 v12, 0x0

    const/16 v21, 0x0

    move-object/from16 v16, v11

    move-object/from16 v17, v2

    move/from16 v18, v15

    move/from16 v19, v1

    move-object/from16 v20, v9

    invoke-direct/range {v16 .. v21}, Ljj/d;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;Lkotlin/coroutines/Continuation;)V

    const/16 v20, 0x2

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v18, v10

    move-object/from16 v19, v11

    move-object/from16 v21, v12

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    if-eqz v9, :cond_1c

    invoke-static {v7, v9}, Lhj/z;->b(Lhj/z;Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    :cond_1c
    :goto_e
    iget v1, v0, Lhj/c0;->v:I

    iput v1, v0, Lhj/c0;->k:I

    invoke-virtual {v0, v4}, Lhj/c0;->b(Z)V

    iput-boolean v8, v0, Lhj/c0;->z:Z

    goto/16 :goto_17

    :cond_1d
    sget-object v5, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getStartPos()I

    move-result v1

    iget-boolean v2, v0, Lhj/c0;->r:Z

    if-eqz v2, :cond_1f

    iget-object v2, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v2, :cond_1e

    iget v5, v0, Lhj/c0;->k:I

    iget v6, v0, Lhj/c0;->v:I

    invoke-virtual {v2, v5, v6, v9}, Lhj/t;->e(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    :cond_1e
    invoke-virtual {v14, v15, v1, v9}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->a(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    goto :goto_f

    :cond_1f
    iget-object v2, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v2, :cond_20

    iget v5, v0, Lhj/c0;->k:I

    iget v6, v0, Lhj/c0;->v:I

    iget-object v7, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v2, v5, v6, v7}, Lhj/t;->e(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    :cond_20
    iget-object v2, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v14, v15, v1, v2}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->a(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    :goto_f
    iget v1, v0, Lhj/c0;->v:I

    iput v1, v0, Lhj/c0;->k:I

    invoke-virtual {v0, v4}, Lhj/c0;->b(Z)V

    goto/16 :goto_17

    :cond_21
    iget v2, v0, Lhj/c0;->m:I

    iget v5, v0, Lhj/c0;->l:I

    iget-boolean v6, v0, Lhj/c0;->r:Z

    const-string v7, "onDropItem : "

    const-string v10, ", isFavorite = "

    invoke-static {v7, v2, v11, v5, v10}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v2, v0, Lhj/c0;->m:I

    if-eq v2, v15, :cond_27

    iget v5, v0, Lhj/c0;->l:I

    if-eq v5, v15, :cond_27

    iget-boolean v6, v0, Lhj/c0;->r:Z

    if-eqz v6, :cond_22

    if-eq v2, v5, :cond_27

    :cond_22
    if-eqz v6, :cond_24

    if-eqz v1, :cond_23

    iget-object v1, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v1, :cond_23

    invoke-virtual {v1, v2, v5}, Lhj/t;->b(II)V

    :cond_23
    iget-object v1, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v1, :cond_30

    iget v2, v0, Lhj/c0;->m:I

    iget v4, v0, Lhj/c0;->l:I

    invoke-virtual {v1, v2, v4, v9}, Lhj/t;->a(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    goto/16 :goto_17

    :cond_24
    iget-object v1, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-nez v1, :cond_25

    goto :goto_10

    :cond_25
    invoke-virtual {v1, v8}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setFavorite(Z)V

    :goto_10
    iget-object v1, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v1, :cond_26

    iget v2, v0, Lhj/c0;->m:I

    iget v4, v0, Lhj/c0;->l:I

    iget-object v5, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v1, v2, v4, v5}, Lhj/t;->a(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    :cond_26
    iput-boolean v8, v0, Lhj/c0;->z:Z

    goto/16 :goto_17

    :cond_27
    if-ne v2, v15, :cond_30

    iget-boolean v1, v0, Lhj/c0;->r:Z

    if-nez v1, :cond_30

    iget-object v1, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2e

    iget v1, v0, Lhj/c0;->l:I

    if-eq v1, v15, :cond_2d

    invoke-virtual {v13}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    move v5, v4

    :goto_11
    if-ge v5, v2, :cond_2c

    invoke-virtual {v13, v5}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;->e(I)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_28

    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    goto :goto_12

    :cond_28
    move-object v6, v9

    :goto_12
    instance-of v7, v6, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v7, :cond_29

    check-cast v6, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    goto :goto_13

    :cond_29
    move-object v6, v9

    :goto_13
    if-eqz v6, :cond_2a

    invoke-virtual {v6}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isDummy()Z

    move-result v6

    if-ne v6, v8, :cond_2a

    move v6, v8

    goto :goto_14

    :cond_2a
    move v6, v4

    :goto_14
    if-eqz v6, :cond_2b

    goto :goto_15

    :cond_2b
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    :cond_2c
    move v5, v15

    :goto_15
    if-ne v1, v5, :cond_2d

    iget-object v1, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v1, :cond_2f

    iget v2, v0, Lhj/c0;->m:I

    iget v4, v0, Lhj/c0;->l:I

    iget-object v5, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v1, v2, v4, v5}, Lhj/t;->a(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    goto :goto_16

    :cond_2d
    iget v1, v0, Lhj/c0;->l:I

    if-ne v1, v15, :cond_2f

    invoke-virtual {v0}, Lhj/c0;->c()I

    move-result v1

    if-nez v1, :cond_2f

    iget-object v1, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v1, :cond_2f

    iget v2, v0, Lhj/c0;->m:I

    iget-object v5, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v1, v2, v4, v5}, Lhj/t;->a(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    goto :goto_16

    :cond_2e
    iget v1, v0, Lhj/c0;->l:I

    if-eq v1, v15, :cond_2f

    invoke-virtual {v0}, Lhj/c0;->c()I

    move-result v2

    if-ne v1, v2, :cond_2f

    iget-object v1, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v1, :cond_2f

    iget v2, v0, Lhj/c0;->m:I

    iget v4, v0, Lhj/c0;->l:I

    iget-object v5, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v1, v2, v4, v5}, Lhj/t;->a(IILcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;)V

    :cond_2f
    :goto_16
    iput-boolean v8, v0, Lhj/c0;->z:Z

    :cond_30
    :goto_17
    iput v3, v0, Lhj/c0;->p:I

    goto/16 :goto_23

    :pswitch_6
    iget-object v1, v0, Lhj/c0;->y:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v6, v4, 0x1

    if-ltz v4, :cond_32

    check-cast v3, Landroid/graphics/Rect;

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getX()F

    move-result v8

    float-to-int v8, v8

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getY()F

    move-result v12

    float-to-int v12, v12

    invoke-virtual {v3, v8, v12}, Landroid/graphics/Rect;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_31

    goto :goto_19

    :cond_31
    move v4, v6

    goto :goto_18

    :cond_32
    invoke-static {}, Luh/a;->k0()V

    throw v9

    :cond_33
    move v4, v15

    :goto_19
    if-ne v4, v15, :cond_34

    goto/16 :goto_22

    :cond_34
    iget v1, v0, Lhj/c0;->l:I

    const/4 v3, 0x6

    if-eq v1, v4, :cond_38

    iget-object v1, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_35

    iget-boolean v1, v0, Lhj/c0;->r:Z

    if-eqz v1, :cond_36

    :cond_35
    if-nez v4, :cond_36

    invoke-virtual {v0, v4}, Lhj/c0;->g(I)Z

    move-result v1

    if-eqz v1, :cond_36

    goto/16 :goto_22

    :cond_36
    iget-object v1, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_37

    iget-boolean v1, v0, Lhj/c0;->r:Z

    if-eqz v1, :cond_37

    invoke-virtual {v0, v4}, Lhj/c0;->g(I)Z

    move-result v1

    if-eqz v1, :cond_37

    goto/16 :goto_22

    :cond_37
    iget v1, v0, Lhj/c0;->k:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput v4, v0, Lhj/c0;->l:I

    iget v1, v0, Lhj/c0;->p:I

    if-eq v1, v10, :cond_47

    invoke-virtual {v0}, Lhj/c0;->a()Z

    iget v1, v0, Lhj/c0;->k:I

    iget v2, v0, Lhj/c0;->l:I

    invoke-virtual {v0, v1, v2}, Lhj/c0;->k(II)V

    iput v3, v0, Lhj/c0;->p:I

    goto/16 :goto_22

    :cond_38
    iget v1, v0, Lhj/c0;->k:I

    if-eq v1, v4, :cond_47

    invoke-virtual {v0, v4}, Lhj/c0;->g(I)Z

    move-result v1

    if-eqz v1, :cond_39

    goto/16 :goto_22

    :cond_39
    iget-boolean v1, v0, Lhj/c0;->q:Z

    if-nez v1, :cond_47

    invoke-virtual {v13, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget v6, v0, Lhj/c0;->p:I

    if-eq v6, v3, :cond_3a

    if-ne v6, v7, :cond_3b

    :cond_3a
    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lhj/c0;->h(Landroid/view/View;Landroid/view/DragEvent;)Z

    move-result v6

    if-eqz v6, :cond_3b

    const-string v1, "drawFolderRing"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lhj/c0;->a()Z

    iput v4, v0, Lhj/c0;->v:I

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lhj/c0;->b(Z)V

    iput v10, v0, Lhj/c0;->p:I

    goto/16 :goto_22

    :cond_3b
    iget v4, v0, Lhj/c0;->p:I

    if-ne v4, v10, :cond_47

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lhj/c0;->h(Landroid/view/View;Landroid/view/DragEvent;)Z

    move-result v1

    if-nez v1, :cond_47

    const-string v1, "hideFolderRing"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lhj/c0;->b(Z)V

    iget v1, v0, Lhj/c0;->k:I

    iget v2, v0, Lhj/c0;->l:I

    invoke-virtual {v0, v1, v2}, Lhj/c0;->k(II)V

    iput v3, v0, Lhj/c0;->p:I

    goto/16 :goto_22

    :pswitch_7
    const-string v1, "onDragStarted"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x1

    iput v1, v0, Lhj/c0;->p:I

    invoke-virtual {v0}, Lhj/c0;->e()V

    invoke-virtual {v0}, Lhj/c0;->f()V

    invoke-virtual {v0, v1}, Lhj/c0;->l(Z)V

    iget-object v2, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v2, :cond_3e

    iget-object v2, v2, Lhj/t;->a:Lhj/z;

    iget-boolean v3, v2, Lhj/z;->j:Z

    if-nez v3, :cond_3e

    iget-object v3, v2, Lhj/z;->u:Lhj/m0;

    if-eqz v3, :cond_3d

    invoke-virtual {v3}, Landroidx/recyclerview/widget/w0;->getItemCount()I

    move-result v4

    if-lez v4, :cond_3c

    invoke-virtual {v3}, Landroidx/recyclerview/widget/w0;->getItemCount()I

    move-result v4

    sub-int/2addr v4, v1

    iget-object v5, v3, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v5, v5, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3c

    iput-boolean v1, v3, Lhj/m0;->p:Z

    invoke-virtual {v3}, Landroidx/recyclerview/widget/w0;->getItemCount()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    :cond_3c
    invoke-static {v2, v1}, Lhj/z;->e(Lhj/z;Z)V

    goto :goto_1a

    :cond_3d
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_3e
    :goto_1a
    iget-object v1, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v1, :cond_3f

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->isFavorite()Z

    move-result v1

    goto :goto_1b

    :cond_3f
    const/4 v1, 0x1

    :goto_1b
    iput-boolean v1, v0, Lhj/c0;->r:Z

    iget-object v1, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v1, :cond_40

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getType()Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_40
    move-object v1, v9

    :goto_1c
    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, v0, Lhj/c0;->q:Z

    const/4 v1, 0x0

    iput-boolean v1, v0, Lhj/c0;->t:Z

    iget-boolean v1, v0, Lhj/c0;->r:Z

    if-nez v1, :cond_41

    goto :goto_1d

    :cond_41
    iget-object v1, v0, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v1, :cond_42

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getPosition()I

    move-result v1

    goto :goto_1e

    :cond_42
    :goto_1d
    move v1, v15

    :goto_1e
    iput v1, v0, Lhj/c0;->k:I

    iput v1, v0, Lhj/c0;->m:I

    iput v1, v0, Lhj/c0;->l:I

    iget-object v1, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v1, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->S:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v13}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v1

    instance-of v2, v1, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;

    if-eqz v2, :cond_43

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;

    goto :goto_1f

    :cond_43
    move-object v1, v9

    :goto_1f
    if-nez v1, :cond_44

    goto :goto_20

    :cond_44
    new-instance v2, Lhj/a0;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lhj/a0;-><init>(Lhj/c0;I)V

    iput-object v2, v1, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeGridLayoutManager;->V:Lum/a;

    :goto_20
    const/16 v1, 0x16

    invoke-virtual {v14}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->e()I

    move-result v2

    if-gt v1, v2, :cond_45

    const/4 v1, 0x1

    goto :goto_21

    :cond_45
    const/4 v1, 0x0

    :goto_21
    if-nez v1, :cond_46

    invoke-virtual {v14}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->q()Z

    move-result v1

    if-nez v1, :cond_46

    iget-object v1, v14, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_46

    iget-boolean v1, v0, Lhj/c0;->r:Z

    if-nez v1, :cond_46

    iget v1, v0, Lhj/c0;->m:I

    if-ne v1, v15, :cond_46

    iget-object v1, v0, Lhj/c0;->n:Lhj/t;

    if-eqz v1, :cond_46

    iget-object v2, v1, Lhj/t;->a:Lhj/z;

    const-string v3, "onAddDummyItem"

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v1, Lhj/t;->c:Lej/a;

    iget-object v1, v1, Lej/a;->m:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    const-string v3, "favoriteLayout"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lhj/r;

    invoke-direct {v13, v2, v9}, Lhj/r;-><init>(Lhj/z;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_46
    const/4 v1, 0x0

    iput-boolean v1, v0, Lhj/c0;->z:Z

    :cond_47
    :goto_22
    const/4 v8, 0x1

    :cond_48
    :goto_23
    return v8

    :cond_49
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_4a
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :pswitch_8
    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lhj/z;->q:Lhj/o0;

    if-eqz v0, :cond_4b

    invoke-virtual {v0, v2}, Lcom/honeyspace/common/ui/LongLongClickOperator;->checkLongLongClick(Landroid/view/DragEvent;)V

    return v8

    :cond_4b
    const-string v0, "panelContainerDragOperator"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :goto_24
    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lhj/z;->r:Lf/o;

    if-eqz v0, :cond_4c

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lf/o;->d(Landroid/view/View;Landroid/view/DragEvent;)V

    return v8

    :cond_4c
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method
