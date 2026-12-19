.class public final Lma/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public h:Lha/e;

.field public i:Lha/e;

.field public j:I

.field public final synthetic k:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public final synthetic l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public final synthetic m:Ljava/util/ArrayList;

.field public final synthetic n:Ljava/util/List;

.field public final synthetic o:I

.field public final synthetic p:Lcom/honeyspace/sdk/database/entity/ItemData;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/ArrayList;Ljava/util/List;ILcom/honeyspace/sdk/database/entity/ItemData;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lma/f;->k:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object p2, p0, Lma/f;->l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput-object p3, p0, Lma/f;->m:Ljava/util/ArrayList;

    iput-object p4, p0, Lma/f;->n:Ljava/util/List;

    iput p5, p0, Lma/f;->o:I

    iput-object p6, p0, Lma/f;->p:Lcom/honeyspace/sdk/database/entity/ItemData;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance p1, Lma/f;

    iget-object v1, p0, Lma/f;->k:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v2, p0, Lma/f;->l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v3, p0, Lma/f;->m:Ljava/util/ArrayList;

    iget-object v4, p0, Lma/f;->n:Ljava/util/List;

    iget v5, p0, Lma/f;->o:I

    iget-object v6, p0, Lma/f;->p:Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v0, p1

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lma/f;-><init>(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/ArrayList;Ljava/util/List;ILcom/honeyspace/sdk/database/entity/ItemData;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lma/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lma/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lma/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lma/f;->j:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const-string v4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    iget-object v5, v0, Lma/f;->l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v6, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v6, :cond_0

    iget-object v1, v0, Lma/f;->i:Lha/e;

    iget-object v2, v0, Lma/f;->h:Lha/e;

    iget-object v6, v0, Lma/f;->e:Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lma/f;->k:Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz v2, :cond_a

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v7, v8, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "targetFolderData type is wrong : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3

    :cond_2
    iget-object v7, v0, Lma/f;->n:Ljava/util/List;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    if-eqz v9, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v12, v9

    check-cast v12, Lha/e;

    invoke-virtual {v12}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v12

    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v12

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v13

    if-ne v12, v13, :cond_4

    move v12, v6

    goto :goto_0

    :cond_4
    move v12, v11

    :goto_0
    if-eqz v12, :cond_3

    goto :goto_1

    :cond_5
    move-object v9, v10

    :goto_1
    move-object v2, v9

    check-cast v2, Lha/e;

    if-eqz v2, :cond_a

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lha/e;

    invoke-virtual {v9}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v9

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    iget v12, v0, Lma/f;->o:I

    if-ne v9, v12, :cond_7

    move v9, v6

    goto :goto_2

    :cond_7
    move v9, v11

    :goto_2
    if-eqz v9, :cond_6

    move-object v10, v8

    :cond_8
    move-object v7, v10

    check-cast v7, Lha/e;

    if-eqz v7, :cond_a

    iget-object v8, v5, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v8, v7}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v8, v0, Lma/f;->m:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-static {v8, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getAddItemToLastRank()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v8

    new-instance v15, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    invoke-virtual {v7}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v10

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x1c

    const/16 v17, 0x0

    move-object v9, v15

    move-object/from16 v18, v15

    move/from16 v15, v16

    move-object/from16 v16, v17

    invoke-direct/range {v9 .. v16}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZILkotlin/jvm/internal/f;)V

    iget-object v9, v0, Lma/f;->p:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v9, v0, Lma/f;->e:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v2, v0, Lma/f;->h:Lha/e;

    iput-object v7, v0, Lma/f;->i:Lha/e;

    iput v6, v0, Lma/f;->j:I

    move-object/from16 v6, v18

    invoke-interface {v8, v6, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_9

    return-object v1

    :cond_9
    move-object v1, v7

    move-object v6, v9

    :goto_3
    if-eqz v6, :cond_a

    invoke-virtual {v2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-static {v2, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v4

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    iget-object v6, v0, Lma/f;->l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v7, v0, Lma/f;->m:Ljava/util/ArrayList;

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x70

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Ljava/util/List;ZZZI)V

    invoke-static {v5}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    return-object v3
.end method
