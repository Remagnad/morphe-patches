.class public final Lhb/p0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

.field public h:I

.field public i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhb/p0;->k:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lhb/p0;

    iget-object p0, p0, Lhb/p0;->k:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    invoke-direct {v0, p0, p2}, Lhb/p0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lhb/p0;->j:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhb/p0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhb/p0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhb/p0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v6, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    iget v0, v6, Lhb/p0;->i:I

    sget-object v10, Lmm/n;->a:Lmm/n;

    const/4 v13, 0x3

    const/4 v14, 0x0

    const/4 v1, 0x2

    const/4 v15, 0x1

    const/4 v8, 0x0

    iget-object v7, v6, Lhb/p0;->k:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    if-eqz v0, :cond_2

    if-eq v0, v15, :cond_1

    if-ne v0, v1, :cond_0

    iget v0, v6, Lhb/p0;->h:I

    iget-object v1, v6, Lhb/p0;->e:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    iget-object v2, v6, Lhb/p0;->j:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v12, v0

    move-object v15, v8

    move-object/from16 v0, p1

    move-object/from16 p1, v7

    move-object v7, v1

    goto/16 :goto_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v6, Lhb/p0;->j:Ljava/lang/Object;

    check-cast v0, Lhb/i0;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v11, v7

    move-object v15, v8

    move-object v7, v0

    move-object/from16 v0, p1

    goto/16 :goto_7

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, v6, Lhb/p0;->j:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getTarget()Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->FOLDER:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    if-eq v2, v3, :cond_3

    return-object v10

    :cond_3
    const-string v2, "folderId"

    invoke-virtual {v0, v2}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v2

    iget v3, v7, Lhb/i0;->i:I

    if-eq v2, v3, :cond_4

    return-object v10

    :cond_4
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getActionType()Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    move-result-object v2

    sget-object v3, Lhb/o0;->b:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v2, v3, v2

    if-eq v2, v15, :cond_17

    iget-object v3, v7, Lhb/i0;->e:Landroid/content/Context;

    iget-object v4, v7, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->D0:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string v5, "item is not exist in DB. "

    if-eq v2, v1, :cond_11

    if-eq v2, v13, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "not supported ExternalMethodActionType. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_c

    :cond_5
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getItemId()I

    move-result v2

    invoke-interface {v4, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v2

    if-nez v2, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v10

    :cond_6
    const-string v5, "replaceId"

    invoke-virtual {v0, v5}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v5

    const/4 v11, -0x1

    if-ne v5, v11, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "replace id is invalid. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v10

    :cond_7
    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v11

    if-nez v11, :cond_8

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "replace item is not exist. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v10

    :cond_8
    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v4

    sget-object v12, Lhb/o0;->a:[I

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aget v4, v12, v4

    if-eq v4, v15, :cond_b

    if-eq v4, v1, :cond_9

    goto :goto_0

    :cond_9
    invoke-static {v2, v3, v8, v1, v8}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v1

    invoke-virtual {v7}, Lhb/i0;->P0()Z

    move-result v2

    invoke-virtual {v7, v1, v0, v2, v14}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v0

    move-object/from16 p1, v7

    move-object v15, v8

    move-object v8, v0

    goto :goto_2

    :cond_a
    :goto_0
    move-object/from16 p1, v7

    move-object v15, v8

    goto :goto_2

    :cond_b
    iget-object v3, v7, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->M0:Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getItemId()I

    move-result v4

    new-instance v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v8

    invoke-direct {v12, v0, v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    const/4 v8, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x10

    const/16 v18, 0x0

    iput-object v11, v6, Lhb/p0;->j:Ljava/lang/Object;

    iput-object v7, v6, Lhb/p0;->e:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    iput v5, v6, Lhb/p0;->h:I

    iput v1, v6, Lhb/p0;->i:I

    move-object v0, v3

    move v1, v4

    move-object v3, v12

    move v4, v8

    move v12, v5

    move/from16 v5, v16

    move-object/from16 v6, p0

    move-object v8, v7

    move/from16 v7, v17

    move-object/from16 p1, v8

    const/4 v15, 0x0

    move-object/from16 v8, v18

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_c

    return-object v9

    :cond_c
    move-object/from16 v7, p1

    move-object v2, v11

    :goto_1
    check-cast v0, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lhb/i0;->P0()Z

    move-result v2

    invoke-virtual {v7, v1, v0, v2, v14}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v8

    move v5, v12

    :goto_2
    if-eqz v8, :cond_1c

    move-object/from16 v11, p1

    iget-object v0, v11, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcb/n;

    invoke-virtual {v3}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    if-ne v3, v5, :cond_e

    const/4 v3, 0x1

    goto :goto_4

    :cond_e
    move v3, v14

    :goto_4
    if-eqz v3, :cond_d

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_f
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v2, v11, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    iget-object v3, v11, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->x0:Lab/i;

    if-eqz v1, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcb/n;

    invoke-virtual {v2, v1}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    const-string v2, "item"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "external method - replace"

    invoke-virtual {v3, v1, v2}, Lab/i;->c(Lcb/n;Ljava/lang/String;)V

    goto :goto_5

    :cond_10
    iget v0, v11, Lhb/i0;->i:I

    invoke-virtual {v3, v8, v0}, Lab/i;->b(Lcb/n;I)V

    invoke-virtual {v2, v8}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v11, v8, v15}, Lhb/i0;->m(Lcb/n;Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;)V

    const-wide/16 v0, 0x0

    invoke-static {v11, v0, v1, v14, v13}, Lhb/i0;->v1(Lhb/i0;JZI)V

    goto/16 :goto_c

    :cond_11
    move-object v11, v7

    move-object v15, v8

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getItemId()I

    move-result v2

    invoke-interface {v4, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v2

    if-nez v2, :cond_12

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v10

    :cond_12
    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v4

    sget-object v5, Lhb/o0;->a:[I

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aget v4, v5, v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_15

    if-eq v4, v1, :cond_13

    goto :goto_6

    :cond_13
    invoke-static {v2, v3, v15, v1, v15}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v0

    if-eqz v0, :cond_14

    iget-object v1, v11, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v11}, Lhb/i0;->P0()Z

    move-result v2

    invoke-virtual {v11, v1, v0, v2, v14}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v8

    goto :goto_8

    :cond_14
    :goto_6
    move-object v8, v15

    goto :goto_8

    :cond_15
    iget-object v1, v11, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->M0:Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getItemId()I

    move-result v3

    new-instance v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v5

    invoke-direct {v4, v0, v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    const/4 v5, 0x1

    const/4 v7, 0x0

    const/16 v8, 0x10

    const/4 v12, 0x0

    iput-object v11, v6, Lhb/p0;->j:Ljava/lang/Object;

    const/4 v0, 0x1

    iput v0, v6, Lhb/p0;->i:I

    move-object v0, v1

    move v1, v3

    move-object v3, v4

    move v4, v5

    move v5, v7

    move-object/from16 v6, p0

    move v7, v8

    move-object v8, v12

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_16

    return-object v9

    :cond_16
    move-object v7, v11

    :goto_7
    check-cast v0, Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v1, v11, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v11}, Lhb/i0;->P0()Z

    move-result v2

    invoke-virtual {v7, v1, v0, v2, v14}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v8

    :goto_8
    if-eqz v8, :cond_1c

    iget-object v0, v11, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->x0:Lab/i;

    iget v1, v11, Lhb/i0;->i:I

    invoke-virtual {v0, v8, v1}, Lab/i;->b(Lcb/n;I)V

    iget-object v0, v11, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0, v8}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v11, v8, v15}, Lhb/i0;->m(Lcb/n;Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;)V

    const-wide/16 v0, 0x0

    invoke-static {v11, v0, v1, v14, v13}, Lhb/i0;->v1(Lhb/i0;JZI)V

    goto/16 :goto_c

    :cond_17
    move-object v11, v7

    const-string v1, "IdList"

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getIntList(Ljava/lang/String;)[I

    move-result-object v1

    if-eqz v1, :cond_18

    invoke-static {v1}, Lnm/j;->l1([I)Ljava/util/List;

    move-result-object v1

    goto :goto_9

    :cond_18
    sget-object v1, Lnm/o;->e:Lnm/o;

    :goto_9
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    if-eqz v2, :cond_1c

    invoke-virtual {v11}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "initExternalMethodEvent: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v11, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_19
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcb/n;

    invoke-virtual {v4}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_1a
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcb/n;

    iget-object v3, v11, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v3, v1}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_1b
    invoke-static {v11, v2}, Lhb/i0;->Z0(Lhb/i0;Ljava/util/List;)V

    :cond_1c
    :goto_c
    return-object v10
.end method
