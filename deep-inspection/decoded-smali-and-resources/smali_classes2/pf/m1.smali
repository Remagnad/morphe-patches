.class public final Lpf/m1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:[I

.field public h:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public i:Ljava/util/Map;

.field public j:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public k:Ljava/util/Iterator;

.field public l:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public m:I

.field public synthetic n:Ljava/lang/Object;

.field public final synthetic o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpf/m1;->o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lpf/m1;

    iget-object p0, p0, Lpf/m1;->o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-direct {v0, p0, p2}, Lpf/m1;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lpf/m1;->n:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpf/m1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpf/m1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpf/m1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32

    move-object/from16 v9, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v10

    iget v0, v9, Lpf/m1;->m:I

    sget-object v11, Lmm/n;->a:Lmm/n;

    const/4 v12, 0x0

    const-string v13, "positionY"

    const-string v14, "positionX"

    const-string v15, "containerId"

    const/4 v2, 0x2

    const/4 v8, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v8, :cond_1

    if-ne v0, v2, :cond_0

    iget-object v0, v9, Lpf/m1;->l:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v3, v9, Lpf/m1;->k:Ljava/util/Iterator;

    iget-object v4, v9, Lpf/m1;->j:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v5, v9, Lpf/m1;->i:Ljava/util/Map;

    iget-object v6, v9, Lpf/m1;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v7, v9, Lpf/m1;->e:[I

    iget-object v1, v9, Lpf/m1;->n:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v8, p1

    goto/16 :goto_4

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v9, Lpf/m1;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v1, v9, Lpf/m1;->e:[I

    iget-object v2, v9, Lpf/m1;->n:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v19, v0

    move v12, v8

    move-object/from16 v0, p1

    goto/16 :goto_7

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, v9, Lpf/m1;->n:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getTarget()Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->WORKSPACE:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    if-eq v0, v1, :cond_3

    return-object v11

    :cond_3
    const-string v0, "addedPage"

    invoke-virtual {v7, v0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getIntList(Ljava/lang/String;)[I

    move-result-object v0

    if-nez v0, :cond_4

    new-array v0, v12, [I

    :cond_4
    move-object v6, v0

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getActionType()Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    move-result-object v0

    sget-object v1, Lpf/l1;->b:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x4

    const/4 v3, 0x3

    iget-object v4, v9, Lpf/m1;->o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eq v0, v8, :cond_a

    if-eq v0, v2, :cond_6

    if-eq v0, v3, :cond_6

    if-eq v0, v1, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "not supported ExternalMethodActionType. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_d

    :cond_5
    invoke-virtual {v7, v15}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "remove page by external method"

    invoke-virtual {v4, v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C0(ILjava/lang/String;)V

    goto/16 :goto_d

    :cond_6
    const-string v0, "IdList"

    invoke-virtual {v7, v0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getIntList(Ljava/lang/String;)[I

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-static {v0}, Lnm/j;->l1([I)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_7
    sget-object v0, Lnm/o;->e:Lnm/o;

    :goto_0
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v8

    if-eqz v1, :cond_1d

    iget-object v1, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Llf/i0;

    invoke-virtual {v5}, Llf/i0;->getId()I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_9
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    iget-object v2, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v2, v1}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_a
    iget-object v0, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getItemId()I

    move-result v5

    invoke-interface {v0, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v5

    if-nez v5, :cond_b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "item is not exist in DB. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v11

    :cond_b
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v17, Lpf/l1;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v17, v0

    if-eq v0, v8, :cond_15

    if-eq v0, v2, :cond_13

    if-eq v0, v3, :cond_12

    if-eq v0, v1, :cond_c

    move v12, v8

    const/4 v1, 0x0

    goto/16 :goto_8

    :cond_c
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v3

    iget-object v12, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v12, v1, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v3, v1

    move-object v1, v7

    move-object v7, v6

    move-object v6, v5

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v12

    sget-object v18, Lpf/l1;->a:[I

    invoke-virtual {v12}, Ljava/lang/Enum;->ordinal()I

    move-result v12

    aget v12, v18, v12

    if-eq v12, v8, :cond_e

    if-eq v12, v2, :cond_d

    iget-object v12, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string v8, "item is wrong type by external method"

    invoke-interface {v12, v5, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_5

    :cond_d
    iget-object v8, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    const/4 v12, 0x0

    invoke-static {v5, v8, v12, v2, v12}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v8

    if-nez v8, :cond_10

    goto :goto_5

    :cond_e
    iget-object v8, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0xe

    const/16 v25, 0x0

    iput-object v1, v9, Lpf/m1;->n:Ljava/lang/Object;

    iput-object v7, v9, Lpf/m1;->e:[I

    iput-object v6, v9, Lpf/m1;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v0, v9, Lpf/m1;->i:Ljava/util/Map;

    iput-object v4, v9, Lpf/m1;->j:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v3, v9, Lpf/m1;->k:Ljava/util/Iterator;

    iput-object v5, v9, Lpf/m1;->l:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput v2, v9, Lpf/m1;->m:I

    move-object/from16 v18, v5

    move-object/from16 v19, v8

    move-object/from16 v23, v9

    invoke-static/range {v18 .. v25}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Lum/c;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v10, :cond_f

    return-object v10

    :cond_f
    move-object/from16 v31, v5

    move-object v5, v0

    move-object/from16 v0, v31

    :goto_4
    move-object/from16 v31, v5

    move-object v5, v0

    move-object/from16 v0, v31

    :cond_10
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v8, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5
    const/4 v8, 0x1

    goto :goto_3

    :cond_11
    new-instance v2, Llf/d0;

    iget-object v3, v9, Lpf/m1;->o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v4, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v19

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v22

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    new-instance v5, Lpf/h0;

    const/4 v8, 0x6

    invoke-direct {v5, v3, v8}, Lpf/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    const/16 v29, 0x1b6

    const/16 v30, 0x0

    move-object/from16 v18, v4

    move-object/from16 v25, v0

    move-object/from16 v28, v5

    invoke-static/range {v18 .. v30}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v0

    invoke-virtual {v1, v15}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v14}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v13}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v2, v0, v3, v4, v5}, Llf/d0;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;III)V

    move-object v5, v6

    move-object v6, v7

    const/4 v12, 0x1

    move-object v7, v1

    move-object v1, v2

    goto/16 :goto_8

    :cond_12
    new-instance v1, Llf/h0;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v19

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAppWidgetId()I

    move-result v20

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v22

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v23

    invoke-virtual {v7, v15}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v24

    invoke-virtual {v7, v14}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v25

    invoke-virtual {v7, v13}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v26

    sget-object v0, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v27

    move-object/from16 v18, v1

    invoke-direct/range {v18 .. v27}, Llf/h0;-><init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;)V

    goto :goto_6

    :cond_13
    iget-object v0, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v5, v0, v1, v2, v1}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v0

    if-eqz v0, :cond_14

    new-instance v1, Llf/f0;

    invoke-virtual {v7, v15}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v7, v14}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v7, v13}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v1, v0, v2, v3, v4}, Llf/f0;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V

    :cond_14
    :goto_6
    const/4 v12, 0x1

    goto :goto_8

    :cond_15
    iget-object v0, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A:Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getItemId()I

    move-result v1

    new-instance v3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v4

    invoke-direct {v3, v2, v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/16 v12, 0x18

    const/16 v16, 0x0

    iput-object v7, v9, Lpf/m1;->n:Ljava/lang/Object;

    iput-object v6, v9, Lpf/m1;->e:[I

    iput-object v5, v9, Lpf/m1;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    const/4 v2, 0x1

    iput v2, v9, Lpf/m1;->m:I

    move/from16 v18, v2

    move-object v2, v5

    move-object/from16 v19, v5

    move v5, v8

    move-object/from16 v20, v6

    move-object/from16 v6, p0

    move-object/from16 v21, v7

    move v7, v12

    move/from16 v12, v18

    move-object/from16 v8, v16

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_16

    return-object v10

    :cond_16
    move-object/from16 v1, v20

    move-object/from16 v2, v21

    :goto_7
    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2, v15}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v14}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v13}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getInt(Ljava/lang/String;)I

    move-result v5

    new-instance v6, Llf/b0;

    invoke-direct {v6, v0, v3, v4, v5}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    move-object v7, v2

    move-object/from16 v5, v19

    move-object/from16 v31, v6

    move-object v6, v1

    move-object/from16 v1, v31

    :goto_8
    if-eqz v1, :cond_1d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "add item by external method : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v9, Lpf/m1;->o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result v0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_18

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v0

    if-eq v0, v3, :cond_18

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v0

    if-ne v0, v3, :cond_17

    goto :goto_9

    :cond_17
    const/4 v8, 0x0

    goto :goto_a

    :cond_18
    :goto_9
    move v8, v12

    :goto_a
    if-eqz v8, :cond_19

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u(Llf/i0;)V

    goto :goto_d

    :cond_19
    array-length v0, v6

    if-nez v0, :cond_1a

    move v8, v12

    goto :goto_b

    :cond_1a
    const/4 v8, 0x0

    :goto_b
    xor-int/lit8 v0, v8, 0x1

    if-eqz v0, :cond_1b

    array-length v0, v6

    const/4 v12, 0x0

    :goto_c
    if-ge v12, v0, :cond_1b

    aget v3, v6, v12

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v4, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_c

    :cond_1b
    const-string v0, "add_by_postposition"

    invoke-virtual {v7, v0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-static {v2, v5, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->m(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/database/entity/ItemData;Llf/i0;)V

    goto :goto_d

    :cond_1c
    iget-object v0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v0, v1}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_1d
    :goto_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "externalMethodEventSource "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v9, Lpf/m1;->o:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v11
.end method
