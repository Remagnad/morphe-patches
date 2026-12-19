.class public final Lv8/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lv8/i;


# direct methods
.method public constructor <init>(Lv8/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lv8/f;->e:Lv8/i;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lv8/f;

    iget-object p0, p0, Lv8/f;->e:Lv8/i;

    invoke-direct {p1, p0, p2}, Lv8/f;-><init>(Lv8/i;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lv8/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lv8/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lv8/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 43

    const-string v1, "display_type"

    const-string v2, "rank"

    const-string v3, "container_id"

    const-string v4, "id"

    sget-object v5, Lmm/n;->a:Lmm/n;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v0, p0

    iget-object v13, v0, Lv8/f;->e:Lv8/i;

    const-string v0, "data cache init start"

    invoke-static {v13, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v13, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object v0

    iget-object v6, v0, Lw8/c0;->e:Ljava/lang/Object;

    const/4 v7, 0x0

    const-string v8, "SELECT * FROM item_group"

    invoke-static {v7, v8}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v7

    iget-object v8, v0, Lw8/c0;->a:Ljava/lang/Object;

    check-cast v8, Lf3/d0;

    invoke-virtual {v8}, Lf3/d0;->b()V

    invoke-static {v8, v7}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v8

    :try_start_0
    invoke-static {v8, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "type"

    invoke-static {v8, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v8, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "item_group_position"

    invoke-static {v8, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v14, "grid_x"

    invoke-static {v8, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "grid_y"

    invoke-static {v8, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    move-object/from16 v16, v5

    invoke-static {v8, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    move-object/from16 v17, v2

    invoke-static {v8, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move-object/from16 v18, v3

    const-string v3, "background"

    invoke-static {v8, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move-object/from16 v19, v1

    const-string v1, "arrangement"

    invoke-static {v8, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move-object/from16 v20, v4

    const-string v4, "alpha"

    invoke-static {v8, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    move-object/from16 p0, v13

    const-string v13, "scale"

    invoke-static {v8, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    move-object/from16 p1, v7

    :try_start_1
    const-string v7, "angle"

    invoke-static {v8, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v21, v7

    const-string v7, "reference_package_name"

    invoke-static {v8, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v22, v7

    const-string v7, "extend_style"

    invoke-static {v8, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move/from16 v23, v7

    new-instance v7, Ljava/util/ArrayList;

    move/from16 v24, v13

    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    move-result v13

    invoke-direct {v7, v13}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v13

    const/16 v25, 0x0

    if-eqz v13, :cond_4

    invoke-interface {v8, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v27

    invoke-interface {v8, v10}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_0

    move-object/from16 v28, v25

    goto :goto_1

    :cond_0
    invoke-interface {v8, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v28, v13

    :goto_1
    invoke-interface {v8, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v29

    invoke-interface {v8, v12}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_1

    move-object/from16 v13, v25

    goto :goto_2

    :cond_1
    invoke-interface {v8, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    :goto_2
    move-object/from16 v26, v6

    check-cast v26, Lw8/y;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v13}, Lw8/y;->d(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v30

    invoke-interface {v8, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v31

    invoke-interface {v8, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v32

    invoke-interface {v8, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v33

    invoke-interface {v8, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    move-object/from16 v26, v6

    check-cast v26, Lw8/y;

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v13}, Lw8/y;->f(I)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v34

    invoke-interface {v8, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_2

    move/from16 v42, v2

    move-object/from16 v13, v25

    goto :goto_3

    :cond_2
    invoke-interface {v8, v3}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v13

    move/from16 v42, v2

    :goto_3
    iget-object v2, v0, Lw8/c0;->f:Ljava/lang/Object;

    check-cast v2, Loc/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v13}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v35

    invoke-interface {v8, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v36

    invoke-interface {v8, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v37

    move/from16 v2, v24

    invoke-interface {v8, v2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v38

    move/from16 v13, v21

    invoke-interface {v8, v13}, Landroid/database/Cursor;->getFloat(I)F

    move-result v39

    move-object/from16 v21, v0

    move/from16 v0, v22

    invoke-interface {v8, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v22

    if-eqz v22, :cond_3

    :goto_4
    move-object/from16 v40, v25

    goto :goto_5

    :cond_3
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v25

    goto :goto_4

    :goto_5
    move/from16 v22, v0

    move/from16 v0, v23

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v41

    move/from16 v23, v0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object/from16 v26, v0

    invoke-direct/range {v26 .. v41}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;I)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    move/from16 v24, v2

    move-object/from16 v0, v21

    move/from16 v2, v42

    move/from16 v21, v13

    goto/16 :goto_0

    :cond_4
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {p1 .. p1}, Lf3/l0;->Z()V

    invoke-static {v7}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    move-object/from16 v1, p0

    iput-object v0, v1, Lv8/i;->m:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "init itemGroups : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_6

    :cond_5
    :try_start_2
    invoke-static {v1}, Lv8/i;->a(Lv8/i;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v0, v16

    goto :goto_7

    :catchall_0
    move-exception v0

    move-object v2, v0

    invoke-static {v2}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object v0

    :goto_7
    invoke-static {v0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    iget-object v2, v1, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v0, :cond_a

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "occurred exception during load data cache "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lv8/i;->l:Ljava/util/List;

    instance-of v3, v0, Landroid/database/sqlite/SQLiteBlobTooBigException;

    if-eqz v3, :cond_9

    iget-object v7, v1, Lv8/i;->j:Landroid/content/Context;

    iget-object v8, v1, Lv8/i;->h:Lkotlinx/coroutines/CoroutineScope;

    const-string v9, "update item with 1M icon"

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v6, v1

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "SELECT id || \' - \' || component AS A FROM item WHERE length(icon) > (1024*1024)"

    const/4 v4, 0x0

    invoke-static {v4, v3}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v3

    iget-object v0, v0, Lw8/c0;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    invoke-static {v0, v3}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v4

    :try_start_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v5

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    :goto_8
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_7

    const/4 v5, 0x0

    invoke-interface {v4, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_6

    move-object/from16 v5, v25

    goto :goto_9

    :cond_6
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    :goto_9
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    goto :goto_8

    :cond_7
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    invoke-virtual {v3}, Lf3/l0;->Z()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v7, v1, Lv8/i;->j:Landroid/content/Context;

    iget-object v8, v1, Lv8/i;->h:Lkotlinx/coroutines/CoroutineScope;

    const-string v4, "update big icon item : "

    invoke-static {v4, v3}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v6, v1

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    goto :goto_a

    :cond_8
    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object v0

    iget-object v3, v0, Lw8/c0;->a:Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, Lf3/d0;

    invoke-virtual {v4}, Lf3/d0;->b()V

    iget-object v0, v0, Lw8/c0;->p:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lk/d;

    invoke-virtual {v5}, Lk/d;->c()Lk3/j;

    move-result-object v6

    invoke-virtual {v4}, Lf3/d0;->c()V

    :try_start_4
    invoke-interface {v6}, Lk3/j;->l()I

    check-cast v3, Lf3/d0;

    invoke-virtual {v3}, Lf3/d0;->p()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    invoke-virtual {v4}, Lf3/d0;->l()V

    invoke-virtual {v5, v6}, Lk/d;->h(Lk3/j;)V

    :try_start_5
    const-string v0, "reload items"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v1}, Lv8/i;->a(Lv8/i;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-object/from16 v0, v16

    goto :goto_b

    :catchall_1
    move-exception v0

    invoke-static {v0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object v0

    :goto_b
    invoke-static {v0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v7, v1, Lv8/i;->j:Landroid/content/Context;

    iget-object v8, v1, Lv8/i;->h:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "occurred exception again "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v6, v1

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object v0

    iget-object v3, v0, Lw8/c0;->a:Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, Lf3/d0;

    invoke-virtual {v4}, Lf3/d0;->b()V

    iget-object v0, v0, Lw8/c0;->q:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lk/d;

    invoke-virtual {v5}, Lk/d;->c()Lk3/j;

    move-result-object v6

    invoke-virtual {v4}, Lf3/d0;->c()V

    :try_start_6
    invoke-interface {v6}, Lk3/j;->l()I

    check-cast v3, Lf3/d0;

    invoke-virtual {v3}, Lf3/d0;->p()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    invoke-virtual {v4}, Lf3/d0;->l()V

    invoke-virtual {v5, v6}, Lk/d;->h(Lk3/j;)V

    invoke-static {v1}, Lv8/i;->a(Lv8/i;)V

    goto :goto_c

    :catchall_2
    move-exception v0

    invoke-virtual {v4}, Lf3/d0;->l()V

    invoke-virtual {v5, v6}, Lk/d;->h(Lk3/j;)V

    throw v0

    :catchall_3
    move-exception v0

    invoke-virtual {v4}, Lf3/d0;->l()V

    invoke-virtual {v5, v6}, Lk/d;->h(Lk3/j;)V

    throw v0

    :catchall_4
    move-exception v0

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    invoke-virtual {v3}, Lf3/l0;->Z()V

    throw v0

    :cond_9
    iget-object v7, v1, Lv8/i;->j:Landroid/content/Context;

    iget-object v8, v1, Lv8/i;->h:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0}, Lk9/c;->S0(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "need handle this exception "

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v6, v1

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    :cond_a
    :goto_c
    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object v0

    iget-object v2, v0, Lw8/c0;->e:Ljava/lang/Object;

    const-string v3, "SELECT * FROM multi_display_position"

    const/4 v4, 0x0

    invoke-static {v4, v3}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v3

    iget-object v0, v0, Lw8/c0;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    invoke-static {v0, v3}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v5

    move-object/from16 v6, v20

    :try_start_7
    invoke-static {v5, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v6, "item_id"

    invoke-static {v5, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    move-object/from16 v7, v19

    invoke-static {v5, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "container_type"

    invoke-static {v5, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    move-object/from16 v9, v18

    invoke-static {v5, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "position_x"

    invoke-static {v5, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "position_y"

    invoke-static {v5, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    move-object/from16 v12, v17

    invoke-static {v5, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    new-instance v13, Ljava/util/ArrayList;

    invoke-interface {v5}, Landroid/database/Cursor;->getCount()I

    move-result v14

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    :goto_d
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v14

    if-eqz v14, :cond_b

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v27

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v28

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    move-object v15, v2

    check-cast v15, Lw8/y;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v14}, Lw8/y;->f(I)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v29

    invoke-interface {v5, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    move-object v15, v2

    check-cast v15, Lw8/y;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v14}, Lw8/y;->e(I)Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v30

    invoke-interface {v5, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v31

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v32

    invoke-interface {v5, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v33

    invoke-interface {v5, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v34

    new-instance v14, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-object/from16 v26, v14

    invoke-direct/range {v26 .. v34}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIII)V

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_d

    :cond_b
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    invoke-virtual {v3}, Lf3/l0;->Z()V

    invoke-static {v13}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, v1, Lv8/i;->n:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "init multiPositions : "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_e

    :cond_c
    iget-object v0, v1, Lv8/i;->l:Ljava/util/List;

    const-string v2, "items"

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v3, 0x1

    xor-int/2addr v0, v3

    if-eqz v0, :cond_e

    iget-object v0, v1, Lv8/i;->l:Ljava/util/List;

    if-eqz v0, :cond_d

    invoke-static {v0}, Lnm/m;->N0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v0

    iget-object v5, v1, Lv8/i;->o:Lv8/a;

    iput v0, v5, Lv8/a;->a:I

    goto :goto_f

    :cond_d
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v25

    :cond_e
    :goto_f
    iget-object v0, v1, Lv8/i;->m:Ljava/util/List;

    const-string v5, "itemGroups"

    if-eqz v0, :cond_1a

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v3

    if-eqz v0, :cond_10

    iget-object v0, v1, Lv8/i;->m:Ljava/util/List;

    if-eqz v0, :cond_f

    invoke-static {v0}, Lnm/m;->N0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    iget-object v5, v1, Lv8/i;->p:Lv8/a;

    iput v0, v5, Lv8/a;->a:I

    goto :goto_10

    :cond_f
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v25

    :cond_10
    :goto_10
    iget-object v0, v1, Lv8/i;->n:Ljava/util/List;

    const-string v5, "multiPositions"

    if-eqz v0, :cond_19

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "multiPositions SIZE : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v1, Lv8/i;->n:Ljava/util/List;

    if-eqz v0, :cond_18

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v3

    if-eqz v0, :cond_17

    iget-object v0, v1, Lv8/i;->n:Ljava/util/List;

    if-eqz v0, :cond_16

    invoke-static {v0}, Lnm/m;->N0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getId()I

    move-result v0

    iget-object v6, v1, Lv8/i;->q:Lv8/a;

    iput v0, v6, Lv8/a;->a:I

    iget-object v0, v1, Lv8/i;->l:Ljava/util/List;

    if-eqz v0, :cond_15

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v6, v1, Lv8/i;->n:Ljava/util/List;

    if-eqz v6, :cond_14

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_11
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_13

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v9

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getItemId()I

    move-result v8

    if-ne v9, v8, :cond_12

    move v8, v3

    goto :goto_12

    :cond_12
    move v8, v4

    :goto_12
    if-eqz v8, :cond_11

    goto :goto_13

    :cond_13
    move-object/from16 v7, v25

    :goto_13
    check-cast v7, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v2, v7}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->setMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v6

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " with multiDisplayPosition : "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_11

    :cond_14
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v25

    :cond_15
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v25

    :cond_16
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v25

    :cond_17
    const-string v0, "data cache init end"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v16

    :cond_18
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v25

    :cond_19
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v25

    :cond_1a
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v25

    :cond_1b
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v25

    :catchall_5
    move-exception v0

    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    invoke-virtual {v3}, Lf3/l0;->Z()V

    throw v0

    :catchall_6
    move-exception v0

    goto :goto_14

    :catchall_7
    move-exception v0

    move-object/from16 p1, v7

    :goto_14
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {p1 .. p1}, Lf3/l0;->Z()V

    throw v0
.end method
