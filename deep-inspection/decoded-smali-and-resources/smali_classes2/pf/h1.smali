.class public final Lpf/h1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public i:Ljava/util/Map;

.field public j:Llf/a0;

.field public k:I

.field public l:I

.field public synthetic m:Ljava/lang/Object;

.field public final synthetic n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final synthetic o:Lcom/honeyspace/sdk/source/entity/PackageOperation;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p2, p0, Lpf/h1;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object p1, p0, Lpf/h1;->o:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lpf/h1;

    iget-object v1, p0, Lpf/h1;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object p0, p0, Lpf/h1;->o:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    invoke-direct {v0, p0, v1, p2}, Lpf/h1;-><init>(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lpf/h1;->m:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/content/pm/LauncherActivityInfo;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpf/h1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpf/h1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpf/h1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28

    move-object/from16 v9, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v10

    iget v0, v9, Lpf/h1;->l:I

    sget-object v11, Lmm/n;->a:Lmm/n;

    const/4 v12, 0x4

    const/4 v1, 0x3

    const/4 v13, 0x2

    const/4 v2, 0x1

    const/4 v14, 0x0

    iget-object v15, v9, Lpf/h1;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_3

    if-eq v0, v13, :cond_2

    if-eq v0, v1, :cond_1

    if-ne v0, v12, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_9

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v9, Lpf/h1;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v1, v9, Lpf/h1;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v2, v9, Lpf/h1;->m:Ljava/lang/Object;

    check-cast v2, Landroid/content/pm/LauncherActivityInfo;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v12, v1

    move-object/from16 v1, p1

    goto/16 :goto_6

    :cond_2
    iget-object v0, v9, Lpf/h1;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v1, v9, Lpf/h1;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v2, v9, Lpf/h1;->m:Ljava/lang/Object;

    check-cast v2, Landroid/content/pm/LauncherActivityInfo;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v3, v2

    move-object v2, v1

    move-object v1, v0

    move-object/from16 v0, p1

    goto/16 :goto_4

    :cond_3
    iget v0, v9, Lpf/h1;->k:I

    iget-object v1, v9, Lpf/h1;->j:Llf/a0;

    iget-object v2, v9, Lpf/h1;->i:Ljava/util/Map;

    iget-object v3, v9, Lpf/h1;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v4, v9, Lpf/h1;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v5, v9, Lpf/h1;->m:Ljava/lang/Object;

    check-cast v5, Landroid/content/pm/LauncherActivityInfo;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v12, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v1

    move v1, v0

    move-object/from16 v0, p1

    goto/16 :goto_2

    :cond_4
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, v9, Lpf/h1;->m:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Landroid/content/pm/LauncherActivityInfo;

    new-instance v7, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v8}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    const-string v3, "it.componentName"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    const-string v4, "it.user"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v7, v0, v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Package added : "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, v15, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    if-eqz v0, :cond_12

    invoke-virtual {v8}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v15, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h:Llf/a0;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Llf/a0;->b(Landroid/os/UserHandle;)Z

    move-result v0

    iget-object v3, v15, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    if-eqz v0, :cond_d

    iget-object v0, v6, Llf/a0;->k:Landroid/content/SharedPreferences;

    const-string v4, "home_only_work_folder"

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, -0x1

    iget-object v1, v6, Llf/a0;->k:Landroid/content/SharedPreferences;

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    iget-object v0, v15, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Llf/i0;

    invoke-virtual {v4}, Llf/i0;->isFolderItem()Z

    move-result v16

    if-eqz v16, :cond_6

    invoke-virtual {v4}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    if-ne v4, v5, :cond_6

    move v4, v2

    goto :goto_0

    :cond_6
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_5

    goto :goto_1

    :cond_7
    move-object v1, v14

    :goto_1
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v4

    iget-object v0, v15, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A:Lcom/honeyspace/ui/common/model/AppItemCreator;

    check-cast v3, Ljf/q;

    invoke-virtual {v3}, Ljf/q;->q()I

    move-result v1

    const/4 v3, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x18

    const/16 v19, 0x0

    iput-object v8, v9, Lpf/h1;->m:Ljava/lang/Object;

    iput-object v7, v9, Lpf/h1;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v15, v9, Lpf/h1;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v4, v9, Lpf/h1;->i:Ljava/util/Map;

    iput-object v6, v9, Lpf/h1;->j:Llf/a0;

    iput v5, v9, Lpf/h1;->k:I

    iput v2, v9, Lpf/h1;->l:I

    move-object v2, v3

    move-object v3, v7

    move-object/from16 v20, v4

    move/from16 v4, v16

    move/from16 v16, v5

    move/from16 v5, v17

    move-object/from16 v17, v6

    move-object/from16 v6, p0

    move-object v12, v7

    move/from16 v7, v18

    move-object/from16 v21, v8

    move-object/from16 v8, v19

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_8

    return-object v10

    :cond_8
    move-object v4, v15

    move/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v20

    move-object/from16 v5, v21

    :goto_2
    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2, v0, v1, v3}, Llf/a0;->a(Lcom/honeyspace/sdk/source/entity/AppItem;ILjava/util/Map;)V

    invoke-virtual {v4, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object v0

    if-eqz v0, :cond_9

    iget-object v1, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T1:Lpf/n;

    invoke-interface {v1, v0, v14}, Lpf/n;->l(Llf/i0;Lum/a;)V

    :cond_9
    move-object v2, v5

    move-object v0, v11

    move-object v1, v12

    goto :goto_3

    :cond_a
    move-object v12, v7

    move-object/from16 v21, v8

    move-object v1, v12

    move-object v0, v14

    move-object/from16 v2, v21

    :goto_3
    if-nez v0, :cond_c

    iget-object v0, v15, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    iput-object v2, v9, Lpf/h1;->m:Ljava/lang/Object;

    iput-object v1, v9, Lpf/h1;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v15, v9, Lpf/h1;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v14, v9, Lpf/h1;->i:Ljava/util/Map;

    iput-object v14, v9, Lpf/h1;->j:Llf/a0;

    iput v13, v9, Lpf/h1;->l:I

    check-cast v0, Ljf/q;

    invoke-virtual {v0, v1, v9}, Ljf/q;->u(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_b

    return-object v10

    :cond_b
    move-object v3, v2

    move-object v2, v1

    move-object v1, v15

    :goto_4
    check-cast v0, Llf/i0;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u(Llf/i0;)V

    move-object v7, v2

    move-object v8, v3

    goto/16 :goto_7

    :cond_c
    move-object v7, v1

    move-object v8, v2

    goto/16 :goto_7

    :cond_d
    move-object v12, v7

    move-object/from16 v21, v8

    iget-object v0, v15, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v23

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x6

    const/16 v27, 0x0

    move-object/from16 v22, v0

    invoke-static/range {v22 .. v27}, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;->getAppItems$default(Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;ZILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v6, v9, Lpf/h1;->o:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getUser()Landroid/os/UserHandle;

    move-result-object v6

    invoke-virtual {v5, v7, v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_f
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "skip add app - exist in hotesat"

    invoke-static {v15, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v7, v12

    move-object/from16 v8, v21

    goto :goto_7

    :cond_10
    move-object/from16 v0, v21

    iput-object v0, v9, Lpf/h1;->m:Ljava/lang/Object;

    iput-object v12, v9, Lpf/h1;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v15, v9, Lpf/h1;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput v1, v9, Lpf/h1;->l:I

    check-cast v3, Ljf/q;

    invoke-virtual {v3, v12, v9}, Ljf/q;->u(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v10, :cond_11

    return-object v10

    :cond_11
    move-object v2, v0

    move-object v0, v15

    :goto_6
    check-cast v1, Llf/i0;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u(Llf/i0;)V

    move-object v8, v2

    move-object v7, v12

    :goto_7
    invoke-static {v15, v7}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    goto :goto_8

    :cond_12
    move-object v12, v7

    move-object v0, v8

    :goto_8
    iget-boolean v0, v15, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->U1:Z

    if-nez v0, :cond_13

    iput-object v14, v9, Lpf/h1;->m:Ljava/lang/Object;

    iput-object v14, v9, Lpf/h1;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v14, v9, Lpf/h1;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v14, v9, Lpf/h1;->i:Ljava/util/Map;

    iput-object v14, v9, Lpf/h1;->j:Llf/a0;

    const/4 v0, 0x4

    iput v0, v9, Lpf/h1;->l:I

    invoke-static {v15, v8, v7, v9}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->b(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Landroid/content/pm/LauncherActivityInfo;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_13

    return-object v10

    :cond_13
    :goto_9
    return-object v11
.end method
