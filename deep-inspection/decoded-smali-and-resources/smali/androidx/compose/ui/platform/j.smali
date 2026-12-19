.class public final Landroidx/compose/ui/platform/j;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Z

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/io/Serializable;


# direct methods
.method public constructor <init>(Lhc/h0;Ljava/util/ArrayList;Z)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Landroidx/compose/ui/platform/j;->e:I

    iput-object p1, p0, Landroidx/compose/ui/platform/j;->i:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/compose/ui/platform/j;->j:Ljava/io/Serializable;

    iput-boolean p3, p0, Landroidx/compose/ui/platform/j;->h:Z

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Landroidx/compose/ui/platform/j;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Landroidx/compose/ui/platform/j;->invoke()V

    return-object v0

    .line 2
    :goto_0
    invoke-virtual {p0}, Landroidx/compose/ui/platform/j;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 20

    move-object/from16 v0, p0

    iget v1, v0, Landroidx/compose/ui/platform/j;->e:I

    iget-object v2, v0, Landroidx/compose/ui/platform/j;->j:Ljava/io/Serializable;

    iget-object v3, v0, Landroidx/compose/ui/platform/j;->i:Ljava/lang/Object;

    iget-boolean v0, v0, Landroidx/compose/ui/platform/j;->h:Z

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-eqz v0, :cond_0

    .line 3
    check-cast v3, Lh3/d;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "key"

    .line 4
    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iget-object v0, v3, Lh3/d;->a:Lm/g;

    invoke-virtual {v0, v2}, Lm/g;->u(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void

    .line 6
    :goto_0
    check-cast v3, Lhc/h0;

    check-cast v2, Ljava/util/ArrayList;

    .line 7
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    iget-object v5, v3, Lhc/h0;->y:Ljava/util/ArrayList;

    iget-object v6, v3, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v4, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfc/i;

    .line 9
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Lfc/i;

    .line 10
    invoke-virtual {v11}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v11

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v11

    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v12

    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v12

    if-ne v11, v12, :cond_3

    move v11, v8

    goto :goto_2

    :cond_3
    move v11, v7

    :goto_2
    if-eqz v11, :cond_2

    goto :goto_3

    :cond_4
    move-object v9, v10

    :goto_3
    check-cast v9, Lfc/i;

    if-eqz v9, :cond_1

    .line 11
    invoke-virtual {v9}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    instance-of v5, v5, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v5, :cond_d

    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    instance-of v5, v5, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v5, :cond_d

    .line 12
    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    const-string v11, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v5, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v9}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v12

    invoke-static {v12, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Lcom/honeyspace/sdk/source/entity/FolderItem;

    .line 13
    iget-boolean v11, v6, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v11, :cond_b

    .line 14
    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result v11

    if-nez v11, :cond_b

    .line 15
    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v11

    invoke-virtual {v11}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    if-eqz v11, :cond_5

    .line 16
    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v13

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    invoke-static {v11, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    .line 17
    invoke-static {v6}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    new-instance v13, Lhc/f0;

    invoke-direct {v13, v12, v11, v10}, Lhc/f0;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Ljava/lang/CharSequence;Lkotlin/coroutines/Continuation;)V

    const/16 v18, 0x3

    const/16 v19, 0x0

    move-object/from16 v17, v13

    invoke-static/range {v14 .. v19}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 18
    :cond_5
    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object v11

    invoke-virtual {v11}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    if-eqz v11, :cond_7

    .line 19
    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object v13

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    invoke-static {v11, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getOptions()I

    move-result v11

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getOptions()I

    move-result v13

    if-eq v11, v13, :cond_7

    .line 20
    :cond_6
    invoke-static {v6}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    new-instance v6, Lhc/g0;

    invoke-direct {v6, v12, v5, v10}, Lhc/g0;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/source/entity/FolderItem;Lkotlin/coroutines/Continuation;)V

    const/16 v18, 0x3

    const/16 v19, 0x0

    move-object/from16 v17, v6

    invoke-static/range {v14 .. v19}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 21
    :cond_7
    iget-object v6, v3, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v13, v11

    check-cast v13, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v13}, Lcom/honeyspace/sdk/Honey;->getData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v13

    if-eqz v13, :cond_9

    invoke-virtual {v13}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v13

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v14

    if-ne v13, v14, :cond_9

    move v13, v8

    goto :goto_4

    :cond_9
    move v13, v7

    :goto_4
    if-eqz v13, :cond_8

    move-object v10, v11

    :cond_a
    check-cast v10, Lcom/honeyspace/sdk/Honey;

    if-eqz v10, :cond_b

    .line 22
    sget-object v6, Lf9/y1;->A:Lf9/y1;

    invoke-interface {v10, v6}, Lcom/honeyspace/sdk/Honey;->onDataChanged(Lum/a;)V

    .line 23
    :cond_b
    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_c

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    .line 24
    :cond_c
    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    .line 25
    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->setFolderEvent(Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;)V

    .line 26
    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/FolderItem;->isLocked()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->setLocked(Landroidx/lifecycle/MutableLiveData;)V

    .line 27
    :cond_d
    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    .line 28
    invoke-virtual {v9}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->setIcon(Landroidx/lifecycle/MutableLiveData;)V

    .line 29
    invoke-virtual {v9}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->setLabel(Landroidx/lifecycle/MutableLiveData;)V

    .line 30
    invoke-virtual {v9}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getBadgeCount()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->setBadgeCount(Landroidx/lifecycle/MutableLiveData;)V

    .line 31
    invoke-virtual {v9}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getBadgeType()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->setBadgeType(Landroidx/lifecycle/MutableLiveData;)V

    .line 32
    invoke-virtual {v9}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    .line 33
    invoke-virtual {v9}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->setSupplier(Landroidx/lifecycle/MutableLiveData;)V

    .line 34
    invoke-virtual {v9}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    goto/16 :goto_1

    .line 35
    :cond_e
    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 36
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 37
    iget-boolean v1, v6, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    iget-object v2, v3, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    if-eqz v1, :cond_10

    .line 38
    iget-object v0, v3, Lhc/h0;->r:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    .line 39
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_f

    .line 40
    invoke-virtual {v3}, Lhc/h0;->r()V

    .line 41
    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfc/m;

    if-eqz v0, :cond_f

    .line 42
    iget-object v0, v0, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v0, :cond_f

    .line 43
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v0

    .line 44
    invoke-virtual {v3, v0}, Lhc/h0;->o(I)V

    .line 45
    invoke-virtual {v3, v0}, Lhc/h0;->p(I)V

    .line 46
    :cond_f
    invoke-virtual {v2, v8, v7}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->r(ZZ)V

    goto :goto_5

    .line 47
    :cond_10
    sget v1, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w:I

    .line 48
    invoke-virtual {v2, v0, v8}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->r(ZZ)V

    :goto_5
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
