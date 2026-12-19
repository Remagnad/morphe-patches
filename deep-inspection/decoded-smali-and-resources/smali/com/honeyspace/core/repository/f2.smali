.class public final Lcom/honeyspace/core/repository/f2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/database/PostPositionDataSource;


# instance fields
.field public final a:Lkotlinx/coroutines/CoroutineScope;

.field public final b:Lkotlinx/coroutines/CoroutineDispatcher;

.field public database:Lcom/honeyspace/data/db/PostPositionDB;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/data/db/PostPositionDB;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/f2;->database:Lcom/honeyspace/data/db/PostPositionDB;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "database"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final deleteAllOnApps()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/core/repository/t1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/core/repository/t1;-><init>(Lcom/honeyspace/core/repository/f2;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final deleteAllOnFrontHome()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/core/repository/u1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/core/repository/u1;-><init>(Lcom/honeyspace/core/repository/f2;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final deleteAllOnHome()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/core/repository/v1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/core/repository/v1;-><init>(Lcom/honeyspace/core/repository/f2;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final deleteFromApps(Ljava/lang/String;)V
    .locals 7

    const-string v0, "componentName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/core/repository/w1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/core/repository/w1;-><init>(Lcom/honeyspace/core/repository/f2;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final deleteFromFrontHome(Ljava/lang/String;)V
    .locals 7

    const-string v0, "componentName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/core/repository/x1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/core/repository/x1;-><init>(Lcom/honeyspace/core/repository/f2;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final deleteFromHome(Ljava/lang/String;)V
    .locals 7

    const-string v0, "componentName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/core/repository/y1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/core/repository/y1;-><init>(Lcom/honeyspace/core/repository/f2;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getAppsItem(Ljava/lang/String;)Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;
    .locals 14

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/f2;->a()Lcom/honeyspace/data/db/PostPositionDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/PostPositionDB;->r()Lw8/x;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    const-string v1, "SELECT * FROM apps WHERE component_name LIKE ? || \'/%\'"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lf3/l0;->i(ILjava/lang/String;)V

    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->b()V

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    const-string p1, "component_name"

    invoke-static {p0, p1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result p1

    const-string v2, "is_preloaded_folder"

    invoke-static {p0, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    const-string v3, "folder_name"

    invoke-static {p0, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "page_index"

    invoke-static {p0, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "result_state"

    invoke-static {p0, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_4

    invoke-interface {p0, p1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v9, v7

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    move-object v9, p1

    :goto_0
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    move v10, v0

    goto :goto_1

    :cond_1
    move v10, v2

    :goto_1
    invoke-interface {p0, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result p1

    if-eqz p1, :cond_2

    :goto_2
    move-object v11, v7

    goto :goto_3

    :cond_2
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    :goto_3
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    invoke-interface {p0, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    if-eqz p1, :cond_3

    move v13, v0

    goto :goto_4

    :cond_3
    move v13, v2

    :goto_4
    new-instance v7, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;

    move-object v8, v7

    invoke-direct/range {v8 .. v13}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;-><init>(Ljava/lang/String;ZLjava/lang/String;IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    return-object v7

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw p1
.end method

.method public final getFrontHomeItems(Ljava/lang/String;)Ljava/util/List;
    .locals 33

    move-object/from16 v0, p1

    const-string v1, "packageName"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/core/repository/f2;->a()Lcom/honeyspace/data/db/PostPositionDB;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/data/db/PostPositionDB;->r()Lw8/x;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x1

    const-string v3, "SELECT * FROM frontHome WHERE component_name LIKE ? || \'/%\'"

    invoke-static {v2, v3}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v3

    invoke-virtual {v3, v2, v0}, Lf3/l0;->i(ILjava/lang/String;)V

    iget-object v0, v1, Lw8/x;->a:Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    invoke-static {v0, v3}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_0
    const-string v0, "component_name"

    invoke-static {v1, v0}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v4, "item_type"

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "is_preloaded_folder"

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "folder_name"

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "is_new_page_needed"

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "is_replaceable"

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "page_index"

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "cell_x"

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "cell_y"

    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "span_x"

    invoke-static {v1, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "span_y"

    invoke-static {v1, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "shortcut_title"

    invoke-static {v1, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "shortcut_icon"

    invoke-static {v1, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    const-string v2, "result_state"

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v3

    :try_start_1
    new-instance v3, Ljava/util/ArrayList;

    move/from16 p1, v2

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    const/16 v17, 0x0

    if-eqz v2, :cond_0

    move-object/from16 v19, v17

    goto :goto_1

    :cond_0
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v19, v2

    :goto_1
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    const/16 v18, 0x0

    if-eqz v2, :cond_1

    const/16 v21, 0x1

    goto :goto_2

    :cond_1
    move/from16 v21, v18

    :goto_2
    invoke-interface {v1, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object/from16 v22, v17

    goto :goto_3

    :cond_2
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v22, v2

    :goto_3
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-eqz v2, :cond_3

    const/16 v23, 0x1

    goto :goto_4

    :cond_3
    move/from16 v23, v18

    :goto_4
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-eqz v2, :cond_4

    const/16 v24, 0x1

    goto :goto_5

    :cond_4
    move/from16 v24, v18

    :goto_5
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v26

    invoke-interface {v1, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v27

    invoke-interface {v1, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v28

    invoke-interface {v1, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v29

    invoke-interface {v1, v14}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_5

    move-object/from16 v30, v17

    goto :goto_6

    :cond_5
    invoke-interface {v1, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v30, v2

    :goto_6
    invoke-interface {v1, v15}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_6

    :goto_7
    move/from16 v2, p1

    move-object/from16 v31, v17

    goto :goto_8

    :cond_6
    invoke-interface {v1, v15}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v17

    goto :goto_7

    :goto_8
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    move/from16 p1, v0

    if-eqz v17, :cond_7

    const/16 v32, 0x1

    goto :goto_9

    :cond_7
    move/from16 v32, v18

    :goto_9
    new-instance v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    move-object/from16 v18, v0

    invoke-direct/range {v18 .. v32}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZ)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move/from16 v0, p1

    move/from16 p1, v2

    goto/16 :goto_0

    :cond_8
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    return-object v3

    :catchall_0
    move-exception v0

    goto :goto_a

    :catchall_1
    move-exception v0

    move-object/from16 v16, v3

    :goto_a
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final getHomeItems(Ljava/lang/String;)Ljava/util/List;
    .locals 33

    move-object/from16 v0, p1

    const-string v1, "packageName"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/core/repository/f2;->a()Lcom/honeyspace/data/db/PostPositionDB;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/data/db/PostPositionDB;->r()Lw8/x;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x1

    const-string v3, "SELECT * FROM home WHERE component_name LIKE ? || \'/%\'"

    invoke-static {v2, v3}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v3

    invoke-virtual {v3, v2, v0}, Lf3/l0;->i(ILjava/lang/String;)V

    iget-object v0, v1, Lw8/x;->a:Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    invoke-static {v0, v3}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_0
    const-string v0, "component_name"

    invoke-static {v1, v0}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v4, "item_type"

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "is_preloaded_folder"

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "folder_name"

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "is_new_page_needed"

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "is_replaceable"

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "page_index"

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "cell_x"

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "cell_y"

    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "span_x"

    invoke-static {v1, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "span_y"

    invoke-static {v1, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "shortcut_title"

    invoke-static {v1, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "shortcut_icon"

    invoke-static {v1, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    const-string v2, "result_state"

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v3

    :try_start_1
    new-instance v3, Ljava/util/ArrayList;

    move/from16 p1, v2

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    const/16 v17, 0x0

    if-eqz v2, :cond_0

    move-object/from16 v19, v17

    goto :goto_1

    :cond_0
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v19, v2

    :goto_1
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    const/16 v18, 0x0

    if-eqz v2, :cond_1

    const/16 v21, 0x1

    goto :goto_2

    :cond_1
    move/from16 v21, v18

    :goto_2
    invoke-interface {v1, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object/from16 v22, v17

    goto :goto_3

    :cond_2
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v22, v2

    :goto_3
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-eqz v2, :cond_3

    const/16 v23, 0x1

    goto :goto_4

    :cond_3
    move/from16 v23, v18

    :goto_4
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-eqz v2, :cond_4

    const/16 v24, 0x1

    goto :goto_5

    :cond_4
    move/from16 v24, v18

    :goto_5
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v26

    invoke-interface {v1, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v27

    invoke-interface {v1, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v28

    invoke-interface {v1, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v29

    invoke-interface {v1, v14}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_5

    move-object/from16 v30, v17

    goto :goto_6

    :cond_5
    invoke-interface {v1, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v30, v2

    :goto_6
    invoke-interface {v1, v15}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_6

    :goto_7
    move/from16 v2, p1

    move-object/from16 v31, v17

    goto :goto_8

    :cond_6
    invoke-interface {v1, v15}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v17

    goto :goto_7

    :goto_8
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    move/from16 p1, v0

    if-eqz v17, :cond_7

    const/16 v32, 0x1

    goto :goto_9

    :cond_7
    move/from16 v32, v18

    :goto_9
    new-instance v0, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;

    move-object/from16 v18, v0

    invoke-direct/range {v18 .. v32}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZ)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move/from16 v0, p1

    move/from16 p1, v2

    goto/16 :goto_0

    :cond_8
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    return-object v3

    :catchall_0
    move-exception v0

    goto :goto_a

    :catchall_1
    move-exception v0

    move-object/from16 v16, v3

    :goto_a
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final insert(Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;)V
    .locals 7

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/core/repository/a2;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/core/repository/a2;-><init>(Lcom/honeyspace/core/repository/f2;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final insert(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V
    .locals 7

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/core/repository/b2;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/core/repository/b2;-><init>(Lcom/honeyspace/core/repository/f2;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final insert(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V
    .locals 7

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/core/repository/z1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/core/repository/z1;-><init>(Lcom/honeyspace/core/repository/f2;Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final isExistOnApps(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/f2;->a()Lcom/honeyspace/data/db/PostPositionDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/PostPositionDB;->r()Lw8/x;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    const-string v1, "SELECT COUNT(*) FROM apps WHERE component_name LIKE ? || \'/%\'"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lf3/l0;->i(ILjava/lang/String;)V

    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->b()V

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    if-lez p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    return v0

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw p1
.end method

.method public final isExistOnFrontHome(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/f2;->a()Lcom/honeyspace/data/db/PostPositionDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/PostPositionDB;->r()Lw8/x;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    const-string v1, "SELECT COUNT(*) FROM frontHome WHERE component_name LIKE ? || \'/%\'"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lf3/l0;->i(ILjava/lang/String;)V

    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->b()V

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    if-lez p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    return v0

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw p1
.end method

.method public final isExistOnHome(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/f2;->a()Lcom/honeyspace/data/db/PostPositionDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/PostPositionDB;->r()Lw8/x;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    const-string v1, "SELECT COUNT(*) FROM home WHERE component_name LIKE ? || \'/%\'"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    invoke-virtual {v1, v0, p1}, Lf3/l0;->i(ILjava/lang/String;)V

    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->b()V

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    if-lez p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    return v0

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw p1
.end method

.method public final isItemExistOnApps()Z
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/f2;->a()Lcom/honeyspace/data/db/PostPositionDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/PostPositionDB;->r()Lw8/x;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    const-string v1, "SELECT COUNT(*) FROM apps"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->b()V

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    return v0

    :catchall_0
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final isItemExistOnFrontHome()Z
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/f2;->a()Lcom/honeyspace/data/db/PostPositionDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/PostPositionDB;->r()Lw8/x;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    const-string v1, "SELECT COUNT(*) FROM frontHome"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->b()V

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    return v0

    :catchall_0
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final isItemExistOnHome()Z
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/core/repository/f2;->a()Lcom/honeyspace/data/db/PostPositionDB;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/data/db/PostPositionDB;->r()Lw8/x;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    const-string v1, "SELECT COUNT(*) FROM home"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->b()V

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    return v0

    :catchall_0
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final update(Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;)V
    .locals 7

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/core/repository/d2;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/core/repository/d2;-><init>(Lcom/honeyspace/core/repository/f2;Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final update(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V
    .locals 7

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/core/repository/e2;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/core/repository/e2;-><init>(Lcom/honeyspace/core/repository/f2;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final update(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V
    .locals 7

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v1, p0, Lcom/honeyspace/core/repository/f2;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/core/repository/f2;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/core/repository/c2;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/core/repository/c2;-><init>(Lcom/honeyspace/core/repository/f2;Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
