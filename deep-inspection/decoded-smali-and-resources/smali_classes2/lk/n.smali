.class public final Llk/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/ArrayList;

.field public h:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public i:Llk/t;

.field public j:Ljava/util/Iterator;

.field public k:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public l:I

.field public final synthetic m:Llk/t;


# direct methods
.method public constructor <init>(Llk/t;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Llk/n;->m:Llk/t;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Llk/n;

    iget-object p0, p0, Llk/n;->m:Llk/t;

    invoke-direct {p1, p0, p2}, Llk/n;-><init>(Llk/t;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Llk/n;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Llk/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Llk/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Llk/n;->l:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v2, v0, Llk/n;->k:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v4, v0, Llk/n;->j:Ljava/util/Iterator;

    iget-object v5, v0, Llk/n;->i:Llk/t;

    iget-object v6, v0, Llk/n;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v7, v0, Llk/n;->e:Ljava/util/ArrayList;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v10, v2

    move-object v2, v7

    move-object/from16 v7, p1

    goto/16 :goto_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object v2, Lpi/i;->a:Ljava/util/HashMap;

    iget-object v2, v0, Llk/n;->m:Llk/t;

    iget-object v4, v2, Llk/t;->e:Landroid/content/Context;

    iget-object v5, v2, Llk/t;->l:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v4, v5}, Lpi/i;->b(Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)Ljava/util/ArrayList;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, v2, Llk/t;->k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v7

    invoke-static {v7}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-object v7, Lcom/honeyspace/sdk/database/field/HiddenType;->USER_AND_GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-interface {v6, v7}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems(Lcom/honeyspace/sdk/database/field/HiddenType;)Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v6, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object/from16 v20, v5

    move-object v5, v2

    move-object v2, v4

    move-object/from16 v4, v20

    :cond_2
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v15, v7

    check-cast v15, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object v7, v5, Llk/t;->i:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v14, 0x18

    const/16 v16, 0x0

    iput-object v2, v0, Llk/n;->e:Ljava/util/ArrayList;

    iput-object v6, v0, Llk/n;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput-object v5, v0, Llk/n;->i:Llk/t;

    iput-object v4, v0, Llk/n;->j:Ljava/util/Iterator;

    iput-object v15, v0, Llk/n;->k:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v3, v0, Llk/n;->l:I

    move-object v10, v15

    move-object v13, v0

    move-object/from16 v17, v15

    move-object/from16 v15, v16

    invoke-static/range {v7 .. v15}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_3

    return-object v1

    :cond_3
    move-object/from16 v10, v17

    :goto_1
    move-object v9, v7

    check-cast v9, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x1fc

    const/16 v19, 0x0

    new-instance v7, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v8, v7

    invoke-direct/range {v8 .. v19}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZILkotlin/jvm/internal/f;)V

    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isValid()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v6, v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    return-object v6
.end method
