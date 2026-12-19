.class public final Ljf/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/List;

.field public h:Ljava/util/Map;

.field public i:Lkotlin/jvm/internal/z;

.field public j:Lkotlin/jvm/internal/x;

.field public k:Ljava/util/List;

.field public l:Ljf/q;

.field public m:Ljava/util/Iterator;

.field public n:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public o:I

.field public final synthetic p:Ljf/q;

.field public final synthetic q:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljf/q;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljf/n;->p:Ljf/q;

    iput-object p2, p0, Ljf/n;->q:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Ljf/n;

    iget-object v0, p0, Ljf/n;->p:Ljf/q;

    iget-object p0, p0, Ljf/n;->q:Ljava/util/List;

    invoke-direct {p1, v0, p0, p2}, Ljf/n;-><init>(Ljf/q;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljf/n;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljf/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljf/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 56

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljf/n;->o:I

    const-string v3, "home_only_work_folder"

    const/4 v4, 0x1

    const/4 v5, -0x1

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v2, v0, Ljf/n;->n:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v6, v0, Ljf/n;->m:Ljava/util/Iterator;

    iget-object v7, v0, Ljf/n;->l:Ljf/q;

    iget-object v8, v0, Ljf/n;->k:Ljava/util/List;

    iget-object v9, v0, Ljf/n;->j:Lkotlin/jvm/internal/x;

    iget-object v10, v0, Ljf/n;->i:Lkotlin/jvm/internal/z;

    iget-object v11, v0, Ljf/n;->h:Ljava/util/Map;

    iget-object v12, v0, Ljf/n;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v13, v12

    move-object/from16 v12, p1

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v7, Lkotlin/jvm/internal/z;

    invoke-direct {v7}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v8

    iput-object v8, v7, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v8, Lkotlin/jvm/internal/x;

    invoke-direct {v8}, Lkotlin/jvm/internal/x;-><init>()V

    iget-object v9, v0, Ljf/n;->p:Ljf/q;

    iget-object v10, v9, Ljf/q;->e:Llf/a0;

    iget-object v10, v10, Llf/a0;->k:Landroid/content/SharedPreferences;

    invoke-interface {v10, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    iget-object v10, v9, Ljf/q;->e:Llf/a0;

    iget-object v10, v10, Llf/a0;->k:Landroid/content/SharedPreferences;

    invoke-interface {v10, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    goto :goto_0

    :cond_2
    move v10, v5

    :goto_0
    iput v10, v8, Lkotlin/jvm/internal/x;->e:I

    iget-object v10, v0, Ljf/n;->q:Ljava/util/List;

    invoke-static {v9, v10}, Ljf/q;->b(Ljf/q;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v10

    iget-object v11, v9, Ljf/q;->J:Ljava/util/List;

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move-object/from16 v54, v11

    move-object v11, v2

    move-object v2, v6

    move-object/from16 v6, v54

    move-object/from16 v55, v10

    move-object v10, v7

    move-object v7, v9

    move-object v9, v8

    move-object/from16 v8, v55

    :cond_3
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v15, v12

    check-cast v15, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v12, v7, Ljf/q;->K:Ljava/util/List;

    invoke-interface {v12, v15}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    invoke-interface {v8, v15}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    goto :goto_1

    :cond_4
    iget-object v12, v7, Ljf/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object v13, v7, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v13}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v13

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x18

    const/16 v20, 0x0

    iput-object v11, v0, Ljf/n;->e:Ljava/util/List;

    iput-object v2, v0, Ljf/n;->h:Ljava/util/Map;

    iput-object v10, v0, Ljf/n;->i:Lkotlin/jvm/internal/z;

    iput-object v9, v0, Ljf/n;->j:Lkotlin/jvm/internal/x;

    iput-object v8, v0, Ljf/n;->k:Ljava/util/List;

    iput-object v7, v0, Ljf/n;->l:Ljf/q;

    iput-object v6, v0, Ljf/n;->m:Ljava/util/Iterator;

    iput-object v15, v0, Ljf/n;->n:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v4, v0, Ljf/n;->o:I

    move-object/from16 v21, v15

    move-object/from16 v18, v0

    invoke-static/range {v12 .. v20}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v1, :cond_5

    return-object v1

    :cond_5
    move-object v13, v11

    move-object v11, v2

    move-object/from16 v2, v21

    :goto_2
    check-cast v12, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v14, v7, Ljf/q;->e:Llf/a0;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v15

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v15}, Llf/a0;->b(Landroid/os/UserHandle;)Z

    move-result v14

    if-eqz v14, :cond_8

    iget-object v14, v10, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v15

    invoke-static {v14, v15}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    iput-object v2, v10, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    :cond_6
    iget v2, v9, Lkotlin/jvm/internal/x;->e:I

    if-ne v2, v5, :cond_7

    iget-object v2, v7, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v2

    iput v2, v9, Lkotlin/jvm/internal/x;->e:I

    :cond_7
    iget v2, v9, Lkotlin/jvm/internal/x;->e:I

    iget-object v14, v7, Ljf/q;->e:Llf/a0;

    invoke-virtual {v14, v12, v2, v11}, Llf/a0;->a(Lcom/honeyspace/sdk/source/entity/AppItem;ILjava/util/Map;)V

    goto :goto_3

    :cond_8
    new-instance v2, Llf/b0;

    invoke-direct {v2, v12, v5, v5, v5}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v14, "loadRemainedItems : added "

    invoke-direct {v12, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v7, v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v2}, Ljf/q;->v(Llf/i0;)V

    :goto_3
    move-object v2, v11

    move-object v11, v13

    goto/16 :goto_1

    :cond_9
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v4

    if-eqz v1, :cond_a

    iget-object v0, v0, Ljf/n;->p:Ljf/q;

    iget-object v0, v0, Ljf/q;->e:Llf/a0;

    iget v1, v9, Lkotlin/jvm/internal/x;->e:I

    sget-object v4, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    iget-object v6, v10, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    const-string v7, "workFolderUserHandle"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Landroid/os/UserHandle;

    invoke-virtual {v4, v6}, Lcom/honeyspace/sdk/UserHandleWrapper;->getIdentifier(Landroid/os/UserHandle;)I

    move-result v19

    move/from16 v36, v19

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "remainedItems"

    invoke-static {v11, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Llf/d0;

    iget-object v6, v0, Llf/a0;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v13, 0x0

    const/4 v14, 0x0

    iget-object v7, v0, Llf/a0;->i:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getWorkFolderName()Ljava/lang/String;

    move-result-object v15

    const/16 v28, 0x0

    const/16 v17, 0x2

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v22, 0x316

    const/16 v23, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object v7, v11

    move-object v11, v6

    move v12, v1

    move-object/from16 v18, v2

    invoke-static/range {v11 .. v23}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v2

    invoke-direct {v4, v2, v5, v5, v5}, Llf/d0;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;III)V

    iget-object v2, v4, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v25

    sget-object v26, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v27

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v24, v2

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v34, 0x2

    const/16 v35, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, -0x1

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const v52, 0x7dff5f8

    const/16 v53, 0x0

    invoke-direct/range {v24 .. v53}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v5, v0, Llf/a0;->k:Landroid/content/SharedPreferences;

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "loadRemainedItems(work folder) : added "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, v0, Llf/a0;->e:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto :goto_4

    :cond_a
    move-object v7, v11

    :goto_4
    return-object v7
.end method
