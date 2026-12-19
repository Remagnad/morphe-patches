.class public final Lpf/p0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public h:Lcom/honeyspace/sdk/source/entity/FolderItem;

.field public i:Ljava/util/Iterator;

.field public j:Lcom/honeyspace/sdk/source/entity/AppItem;

.field public k:I

.field public final synthetic l:Z

.field public final synthetic m:Lcom/honeyspace/sdk/source/entity/BaseItem;

.field public final synthetic n:Lcom/honeyspace/sdk/source/entity/FolderItem;

.field public final synthetic o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final synthetic p:Llf/d0;


# direct methods
.method public constructor <init>(ZLcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/d0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-boolean p1, p0, Lpf/p0;->l:Z

    iput-object p2, p0, Lpf/p0;->m:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iput-object p3, p0, Lpf/p0;->n:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iput-object p4, p0, Lpf/p0;->o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object p5, p0, Lpf/p0;->p:Llf/d0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lpf/p0;

    iget-boolean v1, p0, Lpf/p0;->l:Z

    iget-object v2, p0, Lpf/p0;->m:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v3, p0, Lpf/p0;->n:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v4, p0, Lpf/p0;->o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v5, p0, Lpf/p0;->p:Llf/d0;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lpf/p0;-><init>(ZLcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Llf/d0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpf/p0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpf/p0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpf/p0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lpf/p0;->k:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v7, :cond_2

    if-eq v2, v6, :cond_1

    if-ne v2, v5, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Lpf/p0;->i:Ljava/util/Iterator;

    iget-object v8, v0, Lpf/p0;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v9, v0, Lpf/p0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    iget-object v2, v0, Lpf/p0;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v8, v0, Lpf/p0;->i:Ljava/util/Iterator;

    iget-object v9, v0, Lpf/p0;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v10, v0, Lpf/p0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v11, v10

    move-object/from16 v10, p1

    goto :goto_1

    :cond_3
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean v2, v0, Lpf/p0;->l:Z

    if-eqz v2, :cond_9

    iget-object v2, v0, Lpf/p0;->m:Lcom/honeyspace/sdk/source/entity/BaseItem;

    check-cast v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    iget-object v9, v0, Lpf/p0;->o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v8, v0, Lpf/p0;->n:Lcom/honeyspace/sdk/source/entity/FolderItem;

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    const-string v11, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v10, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v15, v10

    check-cast v15, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v10, v9, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v11, -0x1

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v12

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/AppItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v13

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/sdk/source/entity/IconStyle;

    const/4 v14, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x0

    iput-object v9, v0, Lpf/p0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v8, v0, Lpf/p0;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iput-object v2, v0, Lpf/p0;->i:Ljava/util/Iterator;

    iput-object v15, v0, Lpf/p0;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput v7, v0, Lpf/p0;->k:I

    move-object/from16 v18, v15

    move-object v15, v0

    invoke-static/range {v10 .. v17}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_4

    return-object v1

    :cond_4
    move-object v11, v9

    move-object v9, v8

    move-object v8, v2

    move-object/from16 v2, v18

    :goto_1
    move-object v13, v10

    check-cast v13, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    invoke-virtual {v13, v10}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v10, :cond_5

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/IconState;->isGrayOrDimState()Z

    move-result v10

    if-ne v10, v7, :cond_5

    move v10, v7

    goto :goto_2

    :cond_5
    const/4 v10, 0x0

    :goto_2
    if-eqz v10, :cond_6

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v12

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_6
    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->setLabel(Landroidx/lifecycle/MutableLiveData;)V

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getAddItemToLastRank()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    new-instance v10, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x18

    const/16 v19, 0x0

    move-object v12, v10

    invoke-direct/range {v12 .. v19}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZILkotlin/jvm/internal/f;)V

    iput-object v11, v0, Lpf/p0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v9, v0, Lpf/p0;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iput-object v8, v0, Lpf/p0;->i:Ljava/util/Iterator;

    iput-object v4, v0, Lpf/p0;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput v6, v0, Lpf/p0;->k:I

    invoke-interface {v2, v10, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_7

    return-object v1

    :cond_7
    move-object v2, v8

    move-object v8, v9

    move-object v9, v11

    goto/16 :goto_0

    :cond_8
    iget-object v2, v0, Lpf/p0;->n:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getNotifyItemChanged()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    iput-object v4, v0, Lpf/p0;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v4, v0, Lpf/p0;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iput-object v4, v0, Lpf/p0;->i:Ljava/util/Iterator;

    iput v5, v0, Lpf/p0;->k:I

    invoke-interface {v2, v3, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_9

    return-object v1

    :cond_9
    :goto_3
    iget-boolean v1, v0, Lpf/p0;->l:Z

    iget-object v2, v0, Lpf/p0;->p:Llf/d0;

    iget-object v0, v0, Lpf/p0;->o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eqz v1, :cond_a

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v4, Ljf/q;

    invoke-virtual {v4, v2}, Ljf/q;->v(Llf/i0;)V

    goto :goto_4

    :cond_a
    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    check-cast v4, Ljf/q;

    invoke-virtual {v4, v2}, Ljf/q;->D(Llf/i0;)V

    :goto_4
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "createNewItem, "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", insert : "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3
.end method
