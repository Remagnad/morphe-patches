.class public final Lv8/w;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Z

.field public final synthetic i:Lv8/i0;

.field public final synthetic j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public final synthetic k:Z


# direct methods
.method public constructor <init>(ZLv8/i0;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-boolean p1, p0, Lv8/w;->h:Z

    iput-object p2, p0, Lv8/w;->i:Lv8/i0;

    iput-object p3, p0, Lv8/w;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-boolean p4, p0, Lv8/w;->k:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lv8/w;

    iget-boolean v1, p0, Lv8/w;->h:Z

    iget-object v2, p0, Lv8/w;->i:Lv8/i0;

    iget-object v3, p0, Lv8/w;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-boolean v4, p0, Lv8/w;->k:Z

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lv8/w;-><init>(ZLv8/i0;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lv8/w;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lv8/w;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lv8/w;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 30

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lv8/w;->e:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto/16 :goto_9

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto/16 :goto_8

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_6

    :cond_3
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean v2, v0, Lv8/w;->h:Z

    if-eqz v2, :cond_a

    iget-object v2, v0, Lv8/w;->i:Lv8/i0;

    iget-object v2, v2, Lv8/i0;->h:Lcom/honeyspace/data/db/IconDB;

    invoke-virtual {v2}, Lcom/honeyspace/data/db/IconDB;->s()Lw8/o;

    move-result-object v2

    iget-object v6, v0, Lv8/w;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "componentKey.componentName.flattenToShortString()"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, v0, Lv8/w;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v7

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v8, "SELECT * FROM icon WHERE component_name = ? AND profile_id = ?"

    invoke-static {v4, v8}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v8

    invoke-virtual {v8, v5, v6}, Lf3/l0;->i(ILjava/lang/String;)V

    int-to-long v5, v7

    invoke-virtual {v8, v4, v5, v6}, Lf3/l0;->x(IJ)V

    iget-object v5, v2, Lw8/o;->a:Lf3/d0;

    invoke-virtual {v5}, Lf3/d0;->b()V

    invoke-static {v5, v8}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v5

    :try_start_0
    const-string v6, "component_name"

    invoke-static {v5, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "profile_id"

    invoke-static {v5, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v9, "last_updated"

    invoke-static {v5, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "version"

    invoke-static {v5, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "icon"

    invoke-static {v5, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "icon_color"

    invoke-static {v5, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "label"

    invoke-static {v5, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "system_state"

    invoke-static {v5, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "theme"

    invoke-static {v5, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v16

    const/16 v17, 0x0

    if-eqz v16, :cond_9

    invoke-interface {v5, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v16

    if-eqz v16, :cond_4

    move-object/from16 v19, v17

    goto :goto_0

    :cond_4
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v19, v6

    :goto_0
    invoke-interface {v5, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v5, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v21

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v23

    invoke-interface {v5, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_5

    move-object/from16 v6, v17

    goto :goto_1

    :cond_5
    invoke-interface {v5, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v6

    :goto_1
    iget-object v2, v2, Lw8/o;->c:Loc/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v25

    invoke-interface {v5, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v26

    invoke-interface {v5, v13}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_6

    move-object/from16 v27, v17

    goto :goto_2

    :cond_6
    invoke-interface {v5, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v27, v2

    :goto_2
    invoke-interface {v5, v14}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_7

    move-object/from16 v28, v17

    goto :goto_3

    :cond_7
    invoke-interface {v5, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v28, v2

    :goto_3
    invoke-interface {v5, v15}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_8

    :goto_4
    move-object/from16 v29, v17

    goto :goto_5

    :cond_8
    invoke-interface {v5, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v17

    goto :goto_4

    :goto_5
    new-instance v17, Lcom/honeyspace/sdk/database/entity/IconData;

    move-object/from16 v18, v17

    invoke-direct/range {v18 .. v29}, Lcom/honeyspace/sdk/database/entity/IconData;-><init>(Ljava/lang/String;IJJLandroid/graphics/Bitmap;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_9
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    invoke-virtual {v8}, Lf3/l0;->Z()V

    goto :goto_7

    :catchall_0
    move-exception v0

    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    invoke-virtual {v8}, Lf3/l0;->Z()V

    throw v0

    :cond_a
    iget-object v2, v0, Lv8/w;->i:Lv8/i0;

    iget-object v2, v2, Lv8/i0;->h:Lcom/honeyspace/data/db/IconDB;

    invoke-virtual {v2}, Lcom/honeyspace/data/db/IconDB;->s()Lw8/o;

    move-result-object v2

    iget-object v6, v0, Lv8/w;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "componentKey.componentName.flattenToShortString()"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, v0, Lv8/w;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v7

    iput v5, v0, Lv8/w;->e:I

    invoke-virtual {v2, v7, v6, v0}, Lw8/o;->a(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_b

    return-object v1

    :cond_b
    :goto_6
    move-object/from16 v17, v2

    check-cast v17, Lcom/honeyspace/sdk/database/entity/IconData;

    :goto_7
    if-eqz v17, :cond_c

    new-instance v1, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    invoke-virtual/range {v17 .. v17}, Lcom/honeyspace/sdk/database/entity/IconData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual/range {v17 .. v17}, Lcom/honeyspace/sdk/database/entity/IconData;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;-><init>(Landroid/graphics/Bitmap;Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lv8/w;->i:Lv8/i0;

    iget-object v3, v2, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    iget-object v0, v0, Lv8/w;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    monitor-enter v3

    :try_start_1
    iget-object v2, v2, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v3

    goto :goto_a

    :catchall_1
    move-exception v0

    monitor-exit v3

    throw v0

    :cond_c
    iget-boolean v2, v0, Lv8/w;->k:Z

    if-eqz v2, :cond_e

    iget-object v2, v0, Lv8/w;->i:Lv8/i0;

    iget-object v3, v0, Lv8/w;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v4, v0, Lv8/w;->e:I

    invoke-virtual {v2, v3}, Lv8/i0;->x(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object v0

    if-ne v0, v1, :cond_d

    return-object v1

    :cond_d
    :goto_8
    move-object v1, v0

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    goto :goto_a

    :cond_e
    iget-object v2, v0, Lv8/w;->i:Lv8/i0;

    iget-object v4, v0, Lv8/w;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v3, v0, Lv8/w;->e:I

    invoke-virtual {v2, v4, v0}, Lv8/i0;->w(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_f

    return-object v1

    :cond_f
    :goto_9
    move-object v1, v0

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    :goto_a
    return-object v1
.end method
