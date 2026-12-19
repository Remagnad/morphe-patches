.class public final Lpf/i1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Llf/i0;

.field public i:Ljava/util/Map;

.field public j:I

.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final synthetic n:Ljava/util/List;

.field public final synthetic o:Lcom/honeyspace/sdk/source/entity/PackageOperation;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpf/i1;->m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object p2, p0, Lpf/i1;->n:Ljava/util/List;

    iput-object p3, p0, Lpf/i1;->o:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Lpf/i1;

    iget-object v1, p0, Lpf/i1;->n:Ljava/util/List;

    iget-object v2, p0, Lpf/i1;->o:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object p0, p0, Lpf/i1;->m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-direct {v0, p0, v1, v2, p2}, Lpf/i1;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lpf/i1;->l:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/content/pm/LauncherActivityInfo;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpf/i1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpf/i1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpf/i1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28

    move-object/from16 v9, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v10

    iget v0, v9, Lpf/i1;->k:I

    sget-object v11, Lmm/n;->a:Lmm/n;

    const-string v12, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    const-string v1, "activityInfo.user"

    const/4 v2, 0x1

    const/4 v13, 0x0

    iget-object v14, v9, Lpf/i1;->m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v9, Lpf/i1;->l:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_8

    :pswitch_1
    iget-object v0, v9, Lpf/i1;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v1, v9, Lpf/i1;->l:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v15, v1

    move-object v1, v0

    move-object/from16 v0, p1

    goto/16 :goto_7

    :pswitch_2
    iget-object v0, v9, Lpf/i1;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v1, v9, Lpf/i1;->l:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v2, v1

    move-object/from16 v1, p1

    goto/16 :goto_6

    :pswitch_3
    iget-object v0, v9, Lpf/i1;->l:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_4
    iget v0, v9, Lpf/i1;->j:I

    iget-object v1, v9, Lpf/i1;->i:Ljava/util/Map;

    iget-object v2, v9, Lpf/i1;->h:Llf/i0;

    iget-object v3, v9, Lpf/i1;->e:Ljava/lang/Object;

    check-cast v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v4, v9, Lpf/i1;->l:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v19, v2

    move-object v15, v4

    move-object v2, v1

    move v1, v0

    move-object/from16 v0, p1

    goto/16 :goto_3

    :pswitch_5
    iget-object v0, v9, Lpf/i1;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v3, v9, Lpf/i1;->l:Ljava/lang/Object;

    check-cast v3, Landroid/content/pm/LauncherActivityInfo;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    :cond_0
    move-object v15, v0

    goto :goto_0

    :pswitch_6
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, v9, Lpf/i1;->l:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/content/pm/LauncherActivityInfo;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v3}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    const-string v5, "activityInfo.componentName"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v5

    invoke-static {v5, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v4, v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    iget-boolean v4, v14, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    if-eqz v4, :cond_d

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Package changed [ADDED] : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, v9, Lpf/i1;->n:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v1, "skip add app - exist in hotesat"

    invoke-static {v14, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_1
    iget-object v5, v9, Lpf/i1;->o:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    check-cast v5, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getInfoList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, v2, :cond_2

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ne v4, v2, :cond_2

    const-string v1, "skip add app - hotseat item will be replaced"

    invoke-static {v14, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_2
    iput-object v3, v9, Lpf/i1;->l:Ljava/lang/Object;

    iput-object v0, v9, Lpf/i1;->e:Ljava/lang/Object;

    iput v2, v9, Lpf/i1;->k:I

    invoke-static {v14, v0, v9}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v10, :cond_0

    return-object v10

    :goto_0
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, v14, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h:Llf/a0;

    invoke-virtual {v3}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-static {v3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Llf/a0;->b(Landroid/os/UserHandle;)Z

    move-result v0

    iget-object v1, v14, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    if-eqz v0, :cond_a

    iget-object v0, v14, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h:Llf/a0;

    iget-object v3, v0, Llf/a0;->k:Landroid/content/SharedPreferences;

    const-string v4, "home_only_work_folder"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    const/4 v3, -0x1

    iget-object v0, v0, Llf/a0;->k:Landroid/content/SharedPreferences;

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    iget-object v0, v14, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Llf/i0;

    invoke-virtual {v4}, Llf/i0;->isFolderItem()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v4}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    if-ne v4, v8, :cond_4

    move v4, v2

    goto :goto_1

    :cond_4
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_3

    goto :goto_2

    :cond_5
    move-object v3, v13

    :goto_2
    move-object v7, v3

    check-cast v7, Llf/i0;

    if-eqz v7, :cond_8

    invoke-virtual {v7}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-static {v0, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v6

    iget-object v0, v14, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A:Lcom/honeyspace/ui/common/model/AppItemCreator;

    check-cast v1, Ljf/q;

    invoke-virtual {v1}, Ljf/q;->q()I

    move-result v1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v16, 0x18

    const/16 v17, 0x0

    iput-object v15, v9, Lpf/i1;->l:Ljava/lang/Object;

    iput-object v14, v9, Lpf/i1;->e:Ljava/lang/Object;

    iput-object v7, v9, Lpf/i1;->h:Llf/i0;

    iput-object v6, v9, Lpf/i1;->i:Ljava/util/Map;

    iput v8, v9, Lpf/i1;->j:I

    const/4 v3, 0x2

    iput v3, v9, Lpf/i1;->k:I

    move-object v3, v15

    move-object/from16 v18, v6

    move-object/from16 v6, p0

    move-object/from16 v19, v7

    move/from16 v7, v16

    move/from16 v16, v8

    move-object/from16 v8, v17

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_6

    return-object v10

    :cond_6
    move-object v3, v14

    move/from16 v1, v16

    move-object/from16 v2, v18

    :goto_3
    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h:Llf/a0;

    invoke-virtual {v3, v0, v1, v2}, Llf/a0;->a(Lcom/honeyspace/sdk/source/entity/AppItem;ILjava/util/Map;)V

    invoke-virtual/range {v19 .. v19}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    invoke-static {v1, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getAddItemToLastRank()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    const/16 v22, 0x1

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x1c

    const/16 v27, 0x0

    move-object/from16 v20, v2

    move-object/from16 v21, v0

    invoke-direct/range {v20 .. v27}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZILkotlin/jvm/internal/f;)V

    iput-object v15, v9, Lpf/i1;->l:Ljava/lang/Object;

    iput-object v13, v9, Lpf/i1;->e:Ljava/lang/Object;

    iput-object v13, v9, Lpf/i1;->h:Llf/i0;

    iput-object v13, v9, Lpf/i1;->i:Ljava/util/Map;

    const/4 v0, 0x3

    iput v0, v9, Lpf/i1;->k:I

    invoke-interface {v1, v2, v9}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_7

    return-object v10

    :cond_7
    move-object v0, v15

    :goto_4
    move-object v13, v11

    goto :goto_5

    :cond_8
    move-object v0, v15

    :goto_5
    if-nez v13, :cond_e

    iget-object v1, v14, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    iput-object v0, v9, Lpf/i1;->l:Ljava/lang/Object;

    iput-object v14, v9, Lpf/i1;->e:Ljava/lang/Object;

    const/4 v2, 0x4

    iput v2, v9, Lpf/i1;->k:I

    check-cast v1, Ljf/q;

    invoke-virtual {v1, v0, v9}, Ljf/q;->u(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v10, :cond_9

    return-object v10

    :cond_9
    move-object v2, v0

    move-object v0, v14

    :goto_6
    check-cast v1, Llf/i0;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u(Llf/i0;)V

    move-object v0, v2

    goto :goto_8

    :cond_a
    iput-object v15, v9, Lpf/i1;->l:Ljava/lang/Object;

    iput-object v14, v9, Lpf/i1;->e:Ljava/lang/Object;

    const/4 v0, 0x5

    iput v0, v9, Lpf/i1;->k:I

    check-cast v1, Ljf/q;

    invoke-virtual {v1, v15, v9}, Ljf/q;->u(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_b

    return-object v10

    :cond_b
    move-object v1, v14

    :goto_7
    check-cast v0, Llf/i0;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u(Llf/i0;)V

    :cond_c
    move-object v0, v15

    goto :goto_8

    :cond_d
    iput-object v0, v9, Lpf/i1;->l:Ljava/lang/Object;

    const/4 v1, 0x6

    iput v1, v9, Lpf/i1;->k:I

    invoke-static {v14, v3, v0, v9}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->b(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Landroid/content/pm/LauncherActivityInfo;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v10, :cond_e

    return-object v10

    :cond_e
    :goto_8
    invoke-static {v14, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    return-object v11

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
