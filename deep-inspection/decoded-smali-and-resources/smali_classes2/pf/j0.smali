.class public final Lpf/j0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public i:Ljava/util/Iterator;

.field public j:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public k:I

.field public final synthetic l:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public final synthetic m:Lkotlin/jvm/internal/z;

.field public final synthetic n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final synthetic o:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/database/entity/ItemData;Lkotlin/jvm/internal/z;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpf/j0;->l:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object p2, p0, Lpf/j0;->m:Lkotlin/jvm/internal/z;

    iput-object p3, p0, Lpf/j0;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput p4, p0, Lpf/j0;->o:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lpf/j0;

    iget-object v1, p0, Lpf/j0;->l:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v2, p0, Lpf/j0;->m:Lkotlin/jvm/internal/z;

    iget-object v3, p0, Lpf/j0;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget v4, p0, Lpf/j0;->o:I

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lpf/j0;-><init>(Lcom/honeyspace/sdk/database/entity/ItemData;Lkotlin/jvm/internal/z;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpf/j0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpf/j0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpf/j0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v6, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    iget v0, v6, Lpf/j0;->k:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v10, -0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_1

    if-ne v0, v1, :cond_0

    iget-object v0, v6, Lpf/j0;->j:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v3, v6, Lpf/j0;->i:Ljava/util/Iterator;

    iget-object v4, v6, Lpf/j0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v5, v6, Lpf/j0;->e:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v7, p1

    goto/16 :goto_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v6, Lpf/j0;->e:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/z;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v12, v0

    move-object/from16 v0, p1

    goto/16 :goto_2

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v3, v6, Lpf/j0;->l:Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v4, Lpf/i0;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v4, v0

    iget-object v4, v6, Lpf/j0;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eq v0, v2, :cond_9

    const/4 v5, 0x3

    if-eq v0, v5, :cond_3

    goto/16 :goto_3

    :cond_3
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v5, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v7, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v3

    invoke-interface {v5, v7, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v7

    sget-object v8, Lpf/i0;->a:[I

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    aget v7, v8, v7

    if-eq v7, v2, :cond_5

    if-eq v7, v1, :cond_4

    iget-object v7, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->t:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string v8, "item is wrong type by external method"

    invoke-interface {v7, v5, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    iget-object v7, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    const/4 v8, 0x0

    invoke-static {v5, v7, v8, v1, v8}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v7

    if-nez v7, :cond_7

    goto :goto_0

    :cond_5
    iget-object v12, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0xe

    const/16 v18, 0x0

    iput-object v0, v6, Lpf/j0;->e:Ljava/lang/Object;

    iput-object v4, v6, Lpf/j0;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v3, v6, Lpf/j0;->i:Ljava/util/Iterator;

    iput-object v5, v6, Lpf/j0;->j:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput v1, v6, Lpf/j0;->k:I

    move-object v11, v5

    move-object/from16 v16, v6

    invoke-static/range {v11 .. v18}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Lum/c;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v9, :cond_6

    return-object v9

    :cond_6
    move-object/from16 v24, v5

    move-object v5, v0

    move-object/from16 v0, v24

    :goto_1
    move-object/from16 v24, v5

    move-object v5, v0

    move-object/from16 v0, v24

    :cond_7
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_8
    new-instance v1, Llf/d0;

    iget-object v2, v6, Lpf/j0;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v11, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iget-object v3, v6, Lpf/j0;->l:Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    new-instance v3, Lpf/h0;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v4}, Lpf/h0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    const/16 v22, 0x1b6

    const/16 v23, 0x0

    move-object/from16 v18, v0

    move-object/from16 v21, v3

    invoke-static/range {v11 .. v23}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v0

    invoke-direct {v1, v0, v10, v10, v10}, Llf/d0;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;III)V

    iget-object v0, v6, Lpf/j0;->m:Lkotlin/jvm/internal/z;

    iput-object v1, v0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    goto :goto_3

    :cond_9
    iget-object v0, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->A:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget v1, v6, Lpf/j0;->o:I

    new-instance v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v7

    invoke-direct {v4, v5, v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x18

    const/4 v11, 0x0

    iget-object v12, v6, Lpf/j0;->m:Lkotlin/jvm/internal/z;

    iput-object v12, v6, Lpf/j0;->e:Ljava/lang/Object;

    iput v2, v6, Lpf/j0;->k:I

    move-object v2, v3

    move-object v3, v4

    move v4, v5

    move v5, v7

    move-object/from16 v6, p0

    move v7, v8

    move-object v8, v11

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_a

    return-object v9

    :cond_a
    :goto_2
    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-instance v1, Llf/b0;

    invoke-direct {v1, v0, v10, v10, v10}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    iput-object v1, v12, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    :goto_3
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
